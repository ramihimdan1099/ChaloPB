-- Add route geometry storage columns used by routeGeometryService.
-- Safe to run multiple times.

ALTER TABLE routes
  ADD COLUMN IF NOT EXISTS route_geometry_json JSONB,
  ADD COLUMN IF NOT EXISTS route_geometry_distance_m DOUBLE PRECISION,
  ADD COLUMN IF NOT EXISTS route_geometry_duration_s DOUBLE PRECISION,
  ADD COLUMN IF NOT EXISTS route_geometry_updated_at TIMESTAMP;
