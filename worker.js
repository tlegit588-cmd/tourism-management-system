// Cloudflare Worker API - Tourism Management System
// Bindings: env.DB (D1), env.ASSETS (static assets)
// NOTE: Prototype API. Authentication and authorization are not yet implemented.
const cors = {'Access-Control-Allow-Origin':'*','Access-Control-Allow-Methods':'GET,POST,PATCH,DELETE,OPTIONS','Access-Control-Allow-Headers':'Content-Type'};
const json=(data,status=200)=>new Response(JSON.stringify(data),{status,headers:{'Content-Type':'application/json',...cors}});
export default {
 async fetch(req,env){
  if(req.method==='OPTIONS') return new Response(null,{headers:cors});
  const url=new URL(req.url); const path=url.pathname; const db=env.DB;
  try{
   if(path==='/api/health') return json({ok:true,app:env.APP_NAME||'Emerald of the Equator'});
   if(path==='/api/destinations'&&req.method==='GET'){
     let q='SELECT * FROM destinations WHERE 1=1'; const p=[];
     if(url.searchParams.get('search')){q+=' AND (name LIKE ? OR country LIKE ?)';p.push(`%${url.searchParams.get('search')}%`,`%${url.searchParams.get('search')}%`);}
     if(url.searchParams.get('category')){q+=' AND category=?';p.push(url.searchParams.get('category'));}
     if(url.searchParams.get('minRating')){q+=' AND rating>=?';p.push(Number(url.searchParams.get('minRating')));}
     const r=await db.prepare(q).bind(...p).all(); return json(r.results);
   }
   if(path==='/api/packages'&&req.method==='GET'){const r=await db.prepare('SELECT * FROM packages').all(); return json(r.results.map(x=>({...x,itinerary:JSON.parse(x.itinerary||'[]'),inclusions:JSON.parse(x.inclusions||'[]'),exclusions:JSON.parse(x.exclusions||'[]')})));}
   if(path==='/api/bookings'&&req.method==='GET'){const r=await db.prepare('SELECT * FROM bookings ORDER BY created_at DESC').all(); return json(r.results);}
   if(path==='/api/bookings'&&req.method==='POST'){
     const b=await req.json(); if(!b.customer_name||!b.email||!b.package_id) return json({error:'Missing fields'},400);
     const pkg=await db.prepare('SELECT * FROM packages WHERE id=?').bind(b.package_id).first(); if(!pkg) return json({error:'Package not found'},404);
     if(pkg.seats_left < b.travellers) return json({error:'Not enough seats'},400);
     const total=pkg.price*b.travellers; const code='BK-'+(1000+Math.floor(Math.random()*9000));
     await db.prepare('INSERT INTO bookings (booking_code,customer_name,email,phone,package_id,package_title,destination,travel_date,travellers,total_price,status,payment_status,special_requests) VALUES (?,?,?,?,?,?,?,?,?,?,?,?,?)').bind(code,b.customer_name,b.email,b.phone||'',pkg.id,pkg.title,pkg.destination,b.travel_date,b.travellers,total,'Confirmed','Pending',b.special_requests||'').run();
     await db.prepare('UPDATE packages SET seats_left=seats_left-? WHERE id=?').bind(b.travellers,pkg.id).run();
     await db.prepare('INSERT INTO customers (name,email,phone,country,total_bookings,total_spent,last_trip) VALUES (?,?,?,?,1,?,?) ON CONFLICT(email) DO UPDATE SET total_bookings=total_bookings+1,total_spent=total_spent+excluded.total_spent,last_trip=excluded.last_trip').bind(b.customer_name,b.email,b.phone||'',b.country||'',total,b.travel_date).run();
     return json({ok:true,booking_code:code,total_price:total},201);
   }
   if(path.startsWith('/api/bookings/')&&req.method==='PATCH'){
     const id=path.split('/').pop(); const b=await req.json();
     const cur=await db.prepare('SELECT * FROM bookings WHERE id=?').bind(id).first(); if(!cur) return json({error:'Not found'},404);
     if(b.status==='Cancelled' && cur.status!=='Cancelled'){ await db.prepare('UPDATE packages SET seats_left=seats_left+? WHERE id=?').bind(cur.travellers,cur.package_id).run(); await db.prepare('UPDATE bookings SET status=?, payment_status=? WHERE id=?').bind('Cancelled','Refunded',id).run(); }
     else { await db.prepare('UPDATE bookings SET status=COALESCE(?,status), payment_status=COALESCE(?,payment_status) WHERE id=?').bind(b.status||null,b.payment_status||null,id).run(); }
     return json({ok:true});
   }
   if(path==='/api/guides'&&req.method==='GET'){const r=await db.prepare('SELECT * FROM guides').all(); return json(r.results);}
   if(path==='/api/guides'&&req.method==='POST'){const g=await req.json(); await db.prepare('INSERT INTO guides (name,specialty,languages,experience,rating,status,phone,email,photo,bio) VALUES (?,?,?,?,?,?,?,?,?,?)').bind(g.name,g.specialty,g.languages||'English',g.experience||3,g.rating||4.5,g.status||'Available',g.phone||'',g.email||'',g.photo||'',g.bio||'').run(); return json({ok:true},201);}
   if(path==='/api/customers'&&req.method==='GET'){const r=await db.prepare('SELECT *, CASE WHEN total_spent>=5000 THEN "Platinum" WHEN total_spent>=1500 THEN "Gold" WHEN total_spent>=500 THEN "Silver" ELSE "Bronze" END as tier FROM customers ORDER BY total_spent DESC').all(); return json(r.results);}
   if(path==='/api/reports'&&req.method==='GET'){
     const rev=await db.prepare("SELECT strftime('%Y-%m',created_at) as month, SUM(total_price) as revenue, COUNT(*) as bookings FROM bookings WHERE status!='Cancelled' GROUP BY month ORDER BY month DESC LIMIT 12").all();
     const cat=await db.prepare("SELECT p.category as category, COUNT(*) as bookings, SUM(b.total_price) as revenue FROM bookings b JOIN packages p ON b.package_id=p.id GROUP BY p.category").all();
     const top=await db.prepare("SELECT destination, COUNT(*) as bookings, SUM(total_price) as revenue FROM bookings GROUP BY destination ORDER BY bookings DESC LIMIT 5").all();
     return json({revenueByMonth:rev.results,bookingsByCategory:cat.results,topDestinations:top.results});
   }
   if(path==='/api/admin/tours'&&req.method==='POST'){const t=await req.json(); await db.prepare('INSERT INTO packages (title,destination,category,price,duration,max_group,seats_left,rating,image,description,itinerary,inclusions,exclusions) VALUES (?,?,?,?,?,?,?,?,?,?,?,?,?)').bind(t.title,t.destination,t.category,t.price,t.duration,t.max_group||20,t.max_group||20,t.rating||4.5,t.image||'',t.description||'',JSON.stringify(t.itinerary||[]),JSON.stringify(t.inclusions||[]),JSON.stringify(t.exclusions||[])).run(); return json({ok:true},201);}
   if(path.startsWith('/api/admin/tours/')&&req.method==='DELETE'){await db.prepare('DELETE FROM packages WHERE id=?').bind(path.split('/').pop()).run(); return json({ok:true});}
   if(!path.startsWith('/api/')) return env.ASSETS.fetch(req);
   return json({error:'Not found'},404);
  }catch(e){ return json({error:'Internal server error'},500); }
 }
};
