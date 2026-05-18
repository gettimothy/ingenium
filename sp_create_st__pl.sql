CREATE OR REPLACE FUNCTION ingenium.create_st__pl(debug boolean DEFAULT false) RETURNS integer AS $$
---
--- Linking table: st_stream <-> pl_place
--- A stream is geographically anchored.
---
DECLARE
  flag BIGINT;
BEGIN
  DROP TABLE IF EXISTS ingenium.st__pl;
  CREATE TABLE ingenium.st__pl
  (
    st_id   INTEGER NOT NULL REFERENCES ingenium.st_stream(st_id),
    pl_id   INTEGER NOT NULL REFERENCES ingenium.pl_place(pl_id),
    PRIMARY KEY (st_id, pl_id)
  );
  COMMENT ON TABLE  st__pl       IS 'Links st_stream to pl_place. A stream is geographically anchored.';
  COMMENT ON COLUMN st__pl.st_id IS 'FK to st_stream.';
  COMMENT ON COLUMN st__pl.pl_id IS 'FK to pl_place.';
  SELECT reltuples::bigint INTO flag FROM pg_class WHERE oid = 'ingenium.st__pl'::regclass;
  RETURN flag;
END;
$$ LANGUAGE plpgsql;
