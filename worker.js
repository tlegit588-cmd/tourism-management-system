// Emerald of the Equator — Cloudflare Worker API
// Bindings: env.DB (D1), env.ASSETS (static assets), env.ADMIN_SETUP_TOKEN (secret)
// Admin setup: POST /api/admin/setup with {email,password} and x-admin-setup-token header.
// Admin sessions are opaque, hashed in D1, HttpOnly, Secure and SameSite=Strict.
const SESSION_COOKIE = "__Host-eoe_session";
const SESSION_TTL = 8 * 60 * 60;
const PBKDF2_ITERATIONS = 120000;
const MAX_BODY_BYTES = 16 * 1024;

const json = (data, status = 200, headers = {}) =>
  new Response(JSON.stringify(data), {
    status,
    headers: { "Content-Type": "application/json; charset=utf-8", "Cache-Control": "no-store", ...headers }
  });

const bytesToHex = (bytes) => [...new Uint8Array(bytes)].map((b) => b.toString(16).padStart(2, "0")).join("");
const hexToBytes = (hex) => new Uint8Array(hex.match(/.{1,2}/g).map((x) => parseInt(x, 16)));
const randomHex = (length) => bytesToHex(crypto.getRandomValues(new Uint8Array(length)));
const sha256 = async (value) => bytesToHex(await crypto.subtle.digest("SHA-256", new TextEncoder().encode(value)));

async function passwordHash(password, salt = randomHex(16)) {
  const material = await crypto.subtle.importKey("raw", new TextEncoder().encode(password), "PBKDF2", false, ["deriveBits"]);
  const bits = await crypto.subtle.deriveBits(
    { name: "PBKDF2", salt: hexToBytes(salt), iterations: PBKDF2_ITERATIONS, hash: "SHA-256" },
    material,
    256
  );
  return `pbkdf2$${PBKDF2_ITERATIONS}$${salt}$${bytesToHex(bits)}`;
}

async function verifyPassword(password, stored) {
  const [scheme, iterationsText, salt, expected] = String(stored || "").split("$");
  if (scheme !== "pbkdf2" || Number(iterationsText) !== PBKDF2_ITERATIONS || !salt || !expected) return false;
  const material = await crypto.subtle.importKey("raw", new TextEncoder().encode(password), "PBKDF2", false, ["deriveBits"]);
  const bits = await crypto.subtle.deriveBits(
    { name: "PBKDF2", salt: hexToBytes(salt), iterations: PBKDF2_ITERATIONS, hash: "SHA-256" },
    material,
    256
  );
  const actual = bytesToHex(bits);
  if (actual.length !== expected.length) return false;
  let diff = 0;
  for (let i = 0; i < actual.length; i++) diff |= actual.charCodeAt(i) ^ expected.charCodeAt(i);
  return diff === 0;
}

function cookieValue(request, name) {
  const cookie = request.headers.get("Cookie") || "";
  for (const part of cookie.split(";")) {
    const index = part.indexOf("=");
    if (index >= 0 && part.slice(0, index).trim() === name) return part.slice(index + 1).trim();
  }
  return null;
}

function sessionCookie(value, maxAge = SESSION_TTL) {
  return `${SESSION_COOKIE}=${value}; Path=/; HttpOnly; Secure; SameSite=Strict; Max-Age=${maxAge}`;
}

function sameOrigin(request) {
  const origin = request.headers.get("Origin");
  if (!origin) return true; // Non-browser clients may omit Origin; cookie policy still applies.
  try { return new URL(origin).origin === new URL(request.url).origin; } catch { return false; }
}

async function readJson(request) {
  const raw = await request.text();
  if (new TextEncoder().encode(raw).byteLength > MAX_BODY_BYTES) throw new Error("Request body too large");
  let body;
  try { body = JSON.parse(raw); } catch { throw new SyntaxError("Malformed JSON"); }
  if (!body || typeof body !== "object" || Array.isArray(body)) throw new Error("Invalid JSON body");
  return body;
}

async function requireAdmin(request, env) {
  const token = cookieValue(request, SESSION_COOKIE);
  if (!token || !env.DB) return null;
  const tokenHash = await sha256(token);
  const now = Math.floor(Date.now() / 1000);
  const row = await env.DB.prepare(
    "SELECT a.id, a.email FROM admin_sessions s JOIN admins a ON a.id=s.admin_id WHERE s.token_hash=? AND s.expires_at>?"
  ).bind(tokenHash, now).first();
  if (!row) return null;
  await env.DB.prepare("UPDATE admin_sessions SET last_used_at=? WHERE token_hash=?").bind(now, tokenHash).run();
  return row;
}

function validEmail(email) {
  return typeof email === "string" && email.length <= 254 && /^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(email);
}

function safeHttpUrl(value, maxLength = 1000) {
  if (typeof value !== "string" || !value.trim()) return "";
  try {
    const parsed = new URL(value.trim());
    return ["http:", "https:"].includes(parsed.protocol) ? parsed.href.slice(0, maxLength) : "";
  } catch { return ""; }
}

export default {
  async fetch(request, env) {
    const url = new URL(request.url);
    const path = url.pathname;
    const method = request.method.toUpperCase();

    if (!path.startsWith("/api/")) return env.ASSETS.fetch(request);
    if (!env.DB) return json({ error: "Database binding is unavailable" }, 503);
    if (["POST", "PATCH", "DELETE"].includes(method) && !sameOrigin(request)) {
      return json({ error: "Cross-origin request rejected" }, 403);
    }

    try {
      if (method === "GET" && path === "/api/health") {
        return json({ ok: true, app: env.APP_NAME || "Emerald of the Equator" });
      }

      if (method === "POST" && path === "/api/admin/setup") {
        if (!env.ADMIN_SETUP_TOKEN) return json({ error: "Admin setup is not enabled. Configure ADMIN_SETUP_TOKEN first." }, 503);
        const supplied = request.headers.get("x-admin-setup-token") || "";
        if (supplied.length !== env.ADMIN_SETUP_TOKEN.length) return json({ error: "Unauthorized" }, 401);
        let mismatch = 0;
        for (let i = 0; i < supplied.length; i++) mismatch |= supplied.charCodeAt(i) ^ env.ADMIN_SETUP_TOKEN.charCodeAt(i);
        if (mismatch !== 0) return json({ error: "Unauthorized" }, 401);
        const existing = await env.DB.prepare("SELECT COUNT(*) AS total FROM admins").first();
        if (Number(existing?.total || 0) > 0) return json({ error: "Administrator is already configured" }, 409);
        const body = await readJson(request);
        const email = String(body.email || "").trim().toLowerCase();
        const password = body.password;
        if (!validEmail(email) || typeof password !== "string" || password.length < 12 || password.length > 256) {
          return json({ error: "Provide a valid email and a password between 12 and 256 characters" }, 400);
        }
        const hash = await passwordHash(password);
        const created = await env.DB.prepare(
          "INSERT INTO admins (email,password_hash) SELECT ?,? WHERE NOT EXISTS (SELECT 1 FROM admins)"
        ).bind(email, hash).run();
        if (Number(created.meta?.changes || 0) !== 1) return json({ error: "Administrator is already configured" }, 409);
        return json({ ok: true, message: "Administrator created. Sign in at /api/admin/login." }, 201);
      }

      if (method === "POST" && path === "/api/admin/login") {
        const body = await readJson(request);
        const email = String(body.email || "").trim().toLowerCase();
        const password = typeof body.password === "string" ? body.password : "";
        if (!validEmail(email) || !password || password.length > 256) return json({ error: "Invalid email or password" }, 400);

        const ip = request.headers.get("CF-Connecting-IP") || "unknown";
        const now = Math.floor(Date.now() / 1000);
        const attempt = await env.DB.prepare("SELECT attempts, window_started_at FROM admin_login_attempts WHERE ip=?").bind(ip).first();
        if (attempt && now - Number(attempt.window_started_at) < 900 && Number(attempt.attempts) >= 8) {
          return json({ error: "Too many login attempts. Try again in 15 minutes." }, 429, { "Retry-After": "900" });
        }

        const admin = await env.DB.prepare("SELECT id,email,password_hash FROM admins WHERE email=?").bind(email).first();
        const valid = admin ? await verifyPassword(password, admin.password_hash) : false;
        if (!valid) {
          await env.DB.prepare(
            "INSERT INTO admin_login_attempts (ip,attempts,window_started_at) VALUES (?,1,?) ON CONFLICT(ip) DO UPDATE SET attempts=CASE WHEN window_started_at<? THEN 1 ELSE attempts+1 END, window_started_at=CASE WHEN window_started_at<? THEN excluded.window_started_at ELSE window_started_at END"
          ).bind(ip, now, now - 900, now - 900).run();
          return json({ error: "Invalid email or password" }, 401);
        }

        await env.DB.prepare("DELETE FROM admin_login_attempts WHERE ip=?").bind(ip).run();
        const token = randomHex(32);
        const expiresAt = now + SESSION_TTL;
        await env.DB.batch([
          env.DB.prepare("DELETE FROM admin_sessions WHERE expires_at<=?").bind(now),
          env.DB.prepare("INSERT INTO admin_sessions (admin_id,token_hash,expires_at,last_used_at) VALUES (?,?,?,?)").bind(admin.id, await sha256(token), expiresAt, now)
        ]);
        return json({ ok: true, admin: { email: admin.email } }, 200, { "Set-Cookie": sessionCookie(token) });
      }

      if (method === "POST" && path === "/api/admin/logout") {
        const token = cookieValue(request, SESSION_COOKIE);
        if (token) await env.DB.prepare("DELETE FROM admin_sessions WHERE token_hash=?").bind(await sha256(token)).run();
        return json({ ok: true }, 200, { "Set-Cookie": sessionCookie("", 0) });
      }

      if (method === "GET" && path === "/api/admin/me") {
        const admin = await requireAdmin(request, env);
        return admin ? json({ authenticated: true, admin: { email: admin.email } }) : json({ authenticated: false }, 401);
      }

      if (path === "/api/admin/accommodations" && method === "GET") {
        if (!await requireAdmin(request, env)) return json({ error: "Authentication required" }, 401);
        const result = await env.DB.prepare("SELECT * FROM accommodations ORDER BY island,name").all();
        return json(result.results.map(item => ({ ...item, amenities: safeArray(item.amenities) })));
      }

      if (path === "/api/admin/accommodations" && method === "POST") {
        if (!await requireAdmin(request, env)) return json({ error: "Authentication required" }, 401);
        const body = await readJson(request);
        const record = normalizeAccommodation(body);
        if (record.error) return json({ error: record.error }, 400);
        await env.DB.prepare(
          "INSERT INTO accommodations (name,island,locality,accommodation_type,description,amenities,price_from,price_currency,website_url,email,phone,whatsapp,booking_url,image,image_credit,image_license,image_source_url,image_license_url,latitude,longitude,location_verified,is_verified,listing_status,listing_source_url,verification_notes,updated_at) VALUES (?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,CURRENT_TIMESTAMP)"
        ).bind(...record.values).run();
        return json({ ok: true }, 201);
      }

      if (path.startsWith("/api/admin/accommodations/") && method === "PATCH") {
        if (!await requireAdmin(request, env)) return json({ error: "Authentication required" }, 401);
        const id = Number(path.split("/").pop());
        if (!Number.isInteger(id) || id < 1) return json({ error: "Invalid accommodation ID" }, 400);
        const body = await readJson(request);
        const record = normalizeAccommodation(body);
        if (record.error) return json({ error: record.error }, 400);
        const result = await env.DB.prepare(
          "UPDATE accommodations SET name=?,island=?,locality=?,accommodation_type=?,description=?,amenities=?,price_from=?,price_currency=?,website_url=?,email=?,phone=?,whatsapp=?,booking_url=?,image=?,image_credit=?,image_license=?,image_source_url=?,image_license_url=?,latitude=?,longitude=?,location_verified=?,is_verified=?,listing_status=?,listing_source_url=?,verification_notes=?,updated_at=CURRENT_TIMESTAMP WHERE id=?"
        ).bind(...record.values,id).run();
        return Number(result.meta?.changes||0) ? json({ ok: true }) : json({ error: "Accommodation not found" }, 404);
      }

      if (method === "GET" && path === "/api/accommodations") {
        const result = await env.DB.prepare(
          "SELECT id,name,island,locality,accommodation_type,description,amenities,price_from,price_currency,website_url,email,phone,whatsapp,booking_url,image,image_credit,image_license,image_source_url,image_license_url,latitude,longitude,location_verified FROM accommodations WHERE listing_status='published' AND is_verified=1 ORDER BY island,name"
        ).all();
        return json(result.results.map(item => ({ ...item, amenities: safeArray(item.amenities) })));
      }


      if (path === "/api/admin/providers" && method === "GET") {
        if (!await requireAdmin(request, env)) return json({ error: "Authentication required" }, 401);
        const result = await env.DB.prepare("SELECT * FROM tourism_providers ORDER BY provider_type,island,name").all();
        return json(result.results.map(item => ({ ...item, services: safeArray(item.services), languages: safeArray(item.languages) })));
      }
      if (path === "/api/admin/providers" && method === "POST") {
        if (!await requireAdmin(request, env)) return json({ error: "Authentication required" }, 401);
        const record = normalizeProvider(await readJson(request));
        if (record.error) return json({ error: record.error }, 400);
        await env.DB.prepare("INSERT INTO tourism_providers (name,provider_type,island,locality,description,services,languages,website_url,email,phone,whatsapp,contact_consent,profile_consent,is_verified,listing_status,listing_source_url,verified_on,verification_contact,verification_method,verification_notes,updated_at) VALUES (?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,CURRENT_TIMESTAMP)").bind(...record.values).run();
        return json({ ok: true }, 201);
      }
      if (path.startsWith("/api/admin/providers/") && method === "PATCH") {
        if (!await requireAdmin(request, env)) return json({ error: "Authentication required" }, 401);
        const id = Number(path.split("/").pop());
        if (!Number.isInteger(id) || id < 1) return json({ error: "Invalid provider ID" }, 400);
        const record = normalizeProvider(await readJson(request));
        if (record.error) return json({ error: record.error }, 400);
        const result = await env.DB.prepare("UPDATE tourism_providers SET name=?,provider_type=?,island=?,locality=?,description=?,services=?,languages=?,website_url=?,email=?,phone=?,whatsapp=?,contact_consent=?,profile_consent=?,is_verified=?,listing_status=?,listing_source_url=?,verified_on=?,verification_contact=?,verification_method=?,verification_notes=?,updated_at=CURRENT_TIMESTAMP WHERE id=?").bind(...record.values,id).run();
        return Number(result.meta?.changes||0) ? json({ ok: true }) : json({ error: "Provider not found" }, 404);
      }
      if (method === "GET" && path === "/api/providers") {
        const result = await env.DB.prepare("SELECT id,name,provider_type,island,locality,description,services,languages,website_url,CASE WHEN contact_consent=1 THEN email ELSE NULL END AS email,CASE WHEN contact_consent=1 THEN phone ELSE NULL END AS phone,CASE WHEN contact_consent=1 THEN whatsapp ELSE NULL END AS whatsapp FROM tourism_providers WHERE listing_status='published' AND is_verified=1 AND profile_consent=1 ORDER BY provider_type,island,name").all();
        return json(result.results.map(item => ({ ...item, services: safeArray(item.services), languages: safeArray(item.languages) })));
      }

      if (method === "GET" && path === "/api/admin/destinations") {
        if (!await requireAdmin(request, env)) return json({ error: "Authentication required" }, 401);
        const result = await env.DB.prepare(
          "SELECT id,name,country,category,price,rating,duration,best_season,description,image,image_credit,image_license,image_source_url,image_license_url,latitude,longitude,location_verified,location_notes FROM destinations WHERE lower(country) LIKE '%sao tome%' OR lower(country) LIKE '%são tomé%' OR lower(country) LIKE '%principe%' OR lower(country) LIKE '%príncipe%' ORDER BY name"
        ).all();
        return json(result.results);
      }

      if (method === "POST" && path === "/api/admin/destinations") {
        if (!await requireAdmin(request, env)) return json({ error: "Authentication required" }, 401);
        const body = await readJson(request);
        const name = String(body.name || "").trim();
        const country = String(body.country || "").trim();
        const category = String(body.category || "").trim();
        const price = Number(body.price ?? 0);
        const latitude = body.latitude === "" || body.latitude == null ? null : Number(body.latitude);
        const longitude = body.longitude === "" || body.longitude == null ? null : Number(body.longitude);
        const verified = body.location_verified === true;
        const notes = String(body.location_notes || "").trim().slice(0, 500);
        if (name.length < 2 || name.length > 160 || !/sao\s*tome|são\s*tomé|principe|príncipe/i.test(country) ||
            category.length < 2 || category.length > 80 || !Number.isFinite(price) || price < 0 || price > 1000000) {
          return json({ error: "Provide a valid destination name, São Tomé and Príncipe country, category and price" }, 400);
        }
        if ((latitude === null) !== (longitude === null) ||
            (latitude !== null && (!Number.isFinite(latitude) || latitude < -90 || latitude > 90 ||
             !Number.isFinite(longitude) || longitude < -180 || longitude > 180))) {
          return json({ error: "Enter both valid latitude and longitude coordinates, or leave both blank" }, 400);
        }
        if (verified && latitude === null) return json({ error: "Coordinates are required before marking a location verified" }, 400);
        await env.DB.prepare(
          "INSERT INTO destinations (name,country,category,price,rating,duration,best_season,description,image,image_credit,image_license,image_source_url,image_license_url,latitude,longitude,location_verified,location_notes) VALUES (?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?)"
        ).bind(name,country,category,price,Math.max(0,Math.min(5,Number(body.rating)||0)),String(body.duration||"").slice(0,80),String(body.best_season||"").slice(0,80),String(body.description||"").slice(0,2000),safeHttpUrl(body.image,1000),String(body.image_credit||"").trim().slice(0,160),String(body.image_license||"").trim().slice(0,80),safeHttpUrl(body.image_source_url,1000),safeHttpUrl(body.image_license_url,500),latitude,longitude,verified?1:0,notes).run();
        return json({ ok: true }, 201);
      }

      if (path.startsWith("/api/admin/destinations/") && method === "PATCH") {
        if (!await requireAdmin(request, env)) return json({ error: "Authentication required" }, 401);
        const id = Number(path.split("/").pop());
        if (!Number.isInteger(id) || id < 1) return json({ error: "Invalid destination ID" }, 400);
        const body = await readJson(request);
        const name = String(body.name || "").trim();
        const country = String(body.country || "").trim();
        const category = String(body.category || "").trim();
        const price = Number(body.price ?? 0);
        const latitude = body.latitude === "" || body.latitude == null ? null : Number(body.latitude);
        const longitude = body.longitude === "" || body.longitude == null ? null : Number(body.longitude);
        const verified = body.location_verified === true;
        if (name.length < 2 || name.length > 160 || !/sao\s*tome|são\s*tomé|principe|príncipe/i.test(country) ||
            category.length < 2 || category.length > 80 || !Number.isFinite(price) || price < 0 || price > 1000000) {
          return json({ error: "Provide a valid destination name, São Tomé and Príncipe country, category and price" }, 400);
        }
        if ((latitude === null) !== (longitude === null) ||
            (latitude !== null && (!Number.isFinite(latitude) || latitude < -90 || latitude > 90 ||
             !Number.isFinite(longitude) || longitude < -180 || longitude > 180))) {
          return json({ error: "Enter both valid latitude and longitude coordinates, or leave both blank" }, 400);
        }
        if (verified && latitude === null) return json({ error: "Coordinates are required before marking a location verified" }, 400);
        const result = await env.DB.prepare(
          "UPDATE destinations SET name=?,country=?,category=?,price=?,rating=?,duration=?,best_season=?,description=?,image=?,image_credit=?,image_license=?,image_source_url=?,image_license_url=?,latitude=?,longitude=?,location_verified=?,location_notes=? WHERE id=?"
        ).bind(name,country,category,price,Math.max(0,Math.min(5,Number(body.rating)||0)),String(body.duration||"").slice(0,80),String(body.best_season||"").slice(0,80),String(body.description||"").slice(0,2000),safeHttpUrl(body.image,1000),String(body.image_credit||"").trim().slice(0,160),String(body.image_license||"").trim().slice(0,80),safeHttpUrl(body.image_source_url,1000),safeHttpUrl(body.image_license_url,500),latitude,longitude,verified?1:0,String(body.location_notes||"").trim().slice(0,500),id).run();
        return Number(result.meta?.changes||0) ? json({ ok: true }) : json({ error: "Destination not found" }, 404);
      }

      if (method === "GET" && path === "/api/destinations") {
        let sql = "SELECT id,name,country,category,price,rating,duration,best_season,description,image,image_credit,image_license,image_source_url,image_license_url,latitude,longitude,location_verified FROM destinations WHERE 1=1";
        const values = [];
        const search = url.searchParams.get("search");
        const category = url.searchParams.get("category");
        const minRating = url.searchParams.get("minRating");
        if (search) { sql += " AND (name LIKE ? OR country LIKE ?)"; values.push(`%${search.slice(0, 80)}%`, `%${search.slice(0, 80)}%`); }
        if (category) { sql += " AND category=?"; values.push(category.slice(0, 60)); }
        if (minRating && Number.isFinite(Number(minRating))) { sql += " AND rating>=?"; values.push(Math.max(0, Math.min(5, Number(minRating)))); }
        const result = await env.DB.prepare(sql + " ORDER BY name").bind(...values).all();
        return json(result.results);
      }

      if (method === "GET" && path === "/api/packages") {
        const result = await env.DB.prepare(
          "SELECT id,title,destination_id,destination,category,price,duration,max_group,seats_left,rating,image,description,itinerary,inclusions,exclusions FROM packages ORDER BY title"
        ).all();
        return json(result.results.map((item) => ({
          ...item,
          itinerary: safeArray(item.itinerary),
          inclusions: safeArray(item.inclusions),
          exclusions: safeArray(item.exclusions)
        })));
      }

      if (method === "GET" && path === "/api/guides") {
        const result = await env.DB.prepare(
          "SELECT id,name,specialty,languages,experience,rating,tours_completed,status,photo,bio FROM guides ORDER BY name"
        ).all();
        return json(result.results);
      }

      if (method === "POST" && path === "/api/bookings") {
        const body = await readJson(request);
        const packageId = Number(body.package_id);
        const travellers = Number(body.travellers);
        const travelDate = String(body.travel_date || "");
        const customerName = String(body.customer_name || "").trim();
        const email = String(body.email || "").trim().toLowerCase();
        if (!Number.isInteger(packageId) || packageId < 1 ||
            !Number.isInteger(travellers) || travellers < 1 || travellers > 20 ||
            customerName.length < 2 || customerName.length > 120 ||
            !validEmail(email) || !/^\d{4}-\d{2}-\d{2}$/.test(travelDate) ||
            travelDate < new Date().toISOString().slice(0, 10)) {
          return json({ error: "Please provide valid booking details and a future travel date" }, 400);
        }
        const pkg = await env.DB.prepare("SELECT id,title,destination,price,seats_left,max_group FROM packages WHERE id=?").bind(packageId).first();
        if (!pkg) return json({ error: "Package not found" }, 404);
        if (travellers > Number(pkg.max_group || 20)) return json({ error: "Traveller count exceeds the package group limit" }, 400);
        const total = Number(pkg.price) * travellers;
        if (!Number.isFinite(total) || total <= 0) return json({ error: "Package price is invalid" }, 400);
        const bookingCode = "EOE-" + crypto.randomUUID().replace(/-/g, "").slice(0, 12).toUpperCase();
        const phone = String(body.phone || "").trim().slice(0, 40);
        const country = String(body.country || "").trim().slice(0, 80);
        const requests = String(body.special_requests || "").trim().slice(0, 1000);
        const results = await env.DB.batch([
          env.DB.prepare("UPDATE packages SET seats_left=seats_left-? WHERE id=? AND seats_left>=?").bind(travellers, packageId, travellers),
          env.DB.prepare(
            "INSERT INTO bookings (booking_code,customer_name,email,phone,package_id,package_title,destination,travel_date,travellers,total_price,status,payment_status,special_requests) SELECT ?,?,?,?,?,?,?,?,?,?,'Pending','Pending',? FROM packages WHERE id=? AND changes()>0"
          ).bind(bookingCode, customerName, email, phone, pkg.id, pkg.title, pkg.destination, travelDate, travellers, total, requests, packageId),
          env.DB.prepare(
            "INSERT INTO customers (name,email,phone,country,total_bookings,total_spent,last_trip) SELECT ?,?,?,?,1,?,? WHERE changes()>0 ON CONFLICT(email) DO UPDATE SET total_bookings=total_bookings+1,total_spent=total_spent+excluded.total_spent,last_trip=excluded.last_trip"
          ).bind(customerName, email, phone, country, total, travelDate)
        ]);
        if (Number(results[1]?.meta?.changes || 0) !== 1) return json({ error: "No seats remain for this package" }, 409);
        return json({ ok: true, booking_code: bookingCode, total_price: total, status: "Pending" }, 201);
      }

      if (method === "GET" && path === "/api/bookings") {
        if (!await requireAdmin(request, env)) return json({ error: "Authentication required" }, 401);
        const result = await env.DB.prepare("SELECT id,booking_code,customer_name,email,phone,package_id,package_title,destination,travel_date,travellers,total_price,status,payment_status,special_requests,created_at FROM bookings ORDER BY created_at DESC").all();
        return json(result.results);
      }

      if (path.startsWith("/api/bookings/") && method === "PATCH") {
        if (!await requireAdmin(request, env)) return json({ error: "Authentication required" }, 401);
        const id = Number(path.split("/").pop());
        if (!Number.isInteger(id) || id < 1) return json({ error: "Invalid booking ID" }, 400);
        const body = await readJson(request);
        const allowed = ["Pending", "Confirmed", "Completed", "Cancelled"];
        if (!allowed.includes(body.status)) return json({ error: "Invalid booking status" }, 400);
        const current = await env.DB.prepare("SELECT id,package_id,travellers,status FROM bookings WHERE id=?").bind(id).first();
        if (!current) return json({ error: "Booking not found" }, 404);
        if (current.status === "Cancelled" && body.status !== "Cancelled") return json({ error: "Cancelled bookings cannot be reopened" }, 409);
        if (body.status === "Cancelled" && current.status !== "Cancelled") {
          await env.DB.batch([
            env.DB.prepare("UPDATE bookings SET status='Cancelled',payment_status='Cancelled' WHERE id=? AND status<>'Cancelled'").bind(id),
            env.DB.prepare("UPDATE packages SET seats_left=MIN(max_group,seats_left+?) WHERE id=? AND changes()>0").bind(current.travellers, current.package_id)
          ]);
        } else {
          await env.DB.prepare("UPDATE bookings SET status=? WHERE id=?").bind(body.status, id).run();
        }
        return json({ ok: true });
      }

      if (method === "POST" && path === "/api/guides") {
        if (!await requireAdmin(request, env)) return json({ error: "Authentication required" }, 401);
        const guide = await readJson(request);
        const name = String(guide.name || "").trim();
        if (name.length < 2 || name.length > 120) return json({ error: "Valid guide name is required" }, 400);
        await env.DB.prepare(
          "INSERT INTO guides (name,specialty,languages,experience,rating,status,phone,email,photo,bio) VALUES (?,?,?,?,?,?,?,?,?,?)"
        ).bind(name, String(guide.specialty || "").slice(0, 100), String(guide.languages || "Portuguese, English").slice(0, 120), Math.max(0, Math.min(60, Number(guide.experience) || 0)), 4.5, "Available", "", "", String(guide.photo || "").slice(0, 500), String(guide.bio || "").slice(0, 1000)).run();
        return json({ ok: true }, 201);
      }

      if (method === "GET" && ["/api/customers", "/api/reports"].includes(path)) {
        if (!await requireAdmin(request, env)) return json({ error: "Authentication required" }, 401);
        if (path === "/api/customers") {
          const result = await env.DB.prepare(
            "SELECT id,name,email,phone,country,total_bookings,total_spent,last_trip,CASE WHEN total_spent>=5000 THEN 'Platinum' WHEN total_spent>=1500 THEN 'Gold' WHEN total_spent>=500 THEN 'Silver' ELSE 'Bronze' END AS tier FROM customers ORDER BY total_spent DESC"
          ).all();
          return json(result.results);
        }
        const revenue = await env.DB.prepare("SELECT strftime('%Y-%m',created_at) AS month,SUM(total_price) AS revenue,COUNT(*) AS bookings FROM bookings WHERE status<>'Cancelled' GROUP BY month ORDER BY month DESC LIMIT 12").all();
        const categories = await env.DB.prepare("SELECT p.category AS category,COUNT(*) AS bookings,SUM(b.total_price) AS revenue FROM bookings b JOIN packages p ON b.package_id=p.id WHERE b.status<>'Cancelled' GROUP BY p.category").all();
        const destinations = await env.DB.prepare("SELECT destination,COUNT(*) AS bookings,SUM(total_price) AS revenue FROM bookings WHERE status<>'Cancelled' GROUP BY destination ORDER BY bookings DESC LIMIT 5").all();
        return json({ revenueByMonth: revenue.results, bookingsByCategory: categories.results, topDestinations: destinations.results });
      }

      if (method === "POST" && path === "/api/admin/tours") {
        if (!await requireAdmin(request, env)) return json({ error: "Authentication required" }, 401);
        const tour = await readJson(request);
        const title = String(tour.title || "").trim();
        const destination = String(tour.destination || "").trim();
        const price = Number(tour.price);
        const maxGroup = Number(tour.max_group || 20);
        if (title.length < 3 || title.length > 160 || destination.length < 2 || destination.length > 120 ||
            !Number.isFinite(price) || price <= 0 || price > 1000000 ||
            !Number.isInteger(maxGroup) || maxGroup < 1 || maxGroup > 100) {
          return json({ error: "Please provide a valid tour title, destination, price and group size" }, 400);
        }
        await env.DB.prepare(
          "INSERT INTO packages (title,destination,category,price,duration,max_group,seats_left,rating,image,description,itinerary,inclusions,exclusions) VALUES (?,?,?,?,?,?,?,?,?,?,?,?,?)"
        ).bind(title, destination, String(tour.category || "Experience").slice(0, 80), price, String(tour.duration || "").slice(0, 80), maxGroup, maxGroup, 4.5, String(tour.image || "").slice(0, 500), String(tour.description || "").slice(0, 2000), JSON.stringify(Array.isArray(tour.itinerary) ? tour.itinerary : []), JSON.stringify(Array.isArray(tour.inclusions) ? tour.inclusions : []), JSON.stringify(Array.isArray(tour.exclusions) ? tour.exclusions : [])).run();
        return json({ ok: true }, 201);
      }

      if (method === "DELETE" && path.startsWith("/api/admin/tours/")) {
        if (!await requireAdmin(request, env)) return json({ error: "Authentication required" }, 401);
        const id = Number(path.split("/").pop());
        if (!Number.isInteger(id) || id < 1) return json({ error: "Invalid tour ID" }, 400);
        try {
          const result = await env.DB.prepare("DELETE FROM packages WHERE id=?").bind(id).run();
          return Number(result.meta?.changes || 0) ? json({ ok: true }) : json({ error: "Tour not found" }, 404);
        } catch {
          return json({ error: "This tour has booking history and cannot be deleted" }, 409);
        }
      }

      return json({ error: "Not found" }, 404);
    } catch (error) {
      if (error?.message === "Request body too large") return json({ error: error.message }, 413);
      if (error instanceof SyntaxError) return json({ error: "Malformed JSON" }, 400);
      console.error("API request failed:", error);
      return json({ error: "Internal server error" }, 500);
    }
  }
};


function normalizeProvider(body) {
 const name=String(body.name||"").trim(),type=String(body.provider_type||"").trim(),island=String(body.island||"").trim(),status=String(body.listing_status||"pending_review");
 const verified=body.is_verified===true,profileConsent=body.profile_consent===true,contactConsent=body.contact_consent===true;
 const list=(v,max)=>[...new Set((Array.isArray(v)?v:String(v||"").split(",")).map(x=>String(x).trim().slice(0,max)).filter(Boolean))];
 const services=list(body.services,100).slice(0,30),languages=list(body.languages,60).slice(0,15);
 if(name.length<2||name.length>160||!["tour_operator","local_guide","experience_provider","community_organization"].includes(type)||!["São Tomé","Príncipe"].includes(island)||!["draft","pending_review","published","archived"].includes(status)) return {error:"Enter a valid provider name, type, island and listing status"};
 if(status==="published"&&(!verified||!profileConsent||!/^\d{4}-\d{2}-\d{2}$/.test(String(body.verified_on||""))||!String(body.verification_contact||"").trim()||!String(body.verification_method||"").trim())) return {error:"Publishing requires verification, profile permission, a confirmation date, a representative and a verification method"};
 const email=String(body.email||"").trim().slice(0,254);if(email&&!validEmail(email))return {error:"Enter a valid provider email address"};
 const url=v=>safeHttpUrl(String(v||""))||null;
 return {values:[name,type,island,String(body.locality||"").trim().slice(0,160),String(body.description||"").trim().slice(0,2500),JSON.stringify(services),JSON.stringify(languages),url(body.website_url),email||null,String(body.phone||"").trim().slice(0,60)||null,String(body.whatsapp||"").trim().slice(0,60)||null,contactConsent?1:0,profileConsent?1:0,verified?1:0,status,url(body.listing_source_url),/^\d{4}-\d{2}-\d{2}$/.test(String(body.verified_on||""))?String(body.verified_on):null,String(body.verification_contact||"").trim().slice(0,160)||null,String(body.verification_method||"").trim().slice(0,80)||null,String(body.verification_notes||"").trim().slice(0,1200)||null]};
}

function normalizeAccommodation(body) {
  const name = String(body.name || "").trim();
  const island = String(body.island || "").trim();
  const type = String(body.accommodation_type || "").trim();
  const locality = String(body.locality || "").trim().slice(0,160);
  const status = String(body.listing_status || "pending_review");
  const price = body.price_from === "" || body.price_from == null ? null : Number(body.price_from);
  const latitude = body.latitude === "" || body.latitude == null ? null : Number(body.latitude);
  const longitude = body.longitude === "" || body.longitude == null ? null : Number(body.longitude);
  const verified = body.is_verified === true;
  const locationVerified = body.location_verified === true;
  const amenities = Array.isArray(body.amenities) ? body.amenities : String(body.amenities || "").split(",");
  const cleanAmenities = [...new Set(amenities.map(x => String(x).trim().slice(0,60)).filter(Boolean))].slice(0,20);
  if (name.length < 2 || name.length > 160 || !["São Tomé","Príncipe"].includes(island) ||
      type.length < 2 || type.length > 80 || !["draft","pending_review","published","archived"].includes(status)) {
    return { error: "Enter a valid property name, island, accommodation type and listing status" };
  }
  if (price !== null && (!Number.isFinite(price) || price < 0 || price > 1000000)) return { error: "Enter a valid nightly price or leave it blank" };
  if ((latitude === null) !== (longitude === null) ||
      (latitude !== null && (!Number.isFinite(latitude) || latitude < -90 || latitude > 90 || !Number.isFinite(longitude) || longitude < -180 || longitude > 180))) {
    return { error: "Enter both valid coordinates or leave both blank" };
  }
  if (locationVerified && latitude === null) return { error: "Coordinates are required before verifying a map location" };
  if (status === "published" && !verified) return { error: "Verify the property before publishing it" };
  const email = String(body.email || "").trim().slice(0,254);
  if (email && !validEmail(email)) return { error: "Enter a valid contact email address" };
  const url = (value,max=1000) => safeHttpUrl(String(value || ""),max) || null;
  return { values: [
    name,island,locality,type,String(body.description||"").trim().slice(0,2500),JSON.stringify(cleanAmenities),
    price,String(body.price_currency||"EUR").trim().slice(0,3).toUpperCase()||"EUR",
    url(body.website_url),email||null,String(body.phone||"").trim().slice(0,60)||null,
    String(body.whatsapp||"").trim().slice(0,60)||null,url(body.booking_url),
    url(body.image),String(body.image_credit||"").trim().slice(0,160)||null,
    String(body.image_license||"").trim().slice(0,80)||null,url(body.image_source_url),url(body.image_license_url,500),
    latitude,longitude,locationVerified?1:0,verified?1:0,status,url(body.listing_source_url),
    String(body.verification_notes||"").trim().slice(0,1000)||null
  ]};
}

function safeArray(value) {
  try { const parsed = JSON.parse(value || "[]"); return Array.isArray(parsed) ? parsed : []; }
  catch { return []; }
}
