-- Sprint 1.5: destination map coordinates and verification metadata
ALTER TABLE destinations ADD COLUMN latitude REAL;
ALTER TABLE destinations ADD COLUMN longitude REAL;
ALTER TABLE destinations ADD COLUMN location_verified INTEGER NOT NULL DEFAULT 0;
ALTER TABLE destinations ADD COLUMN location_notes TEXT;
