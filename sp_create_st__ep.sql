CREATE OR REPLACE FUNCTION ingenium.create_st__ep(debug boolean DEFAULT false) RETURNS integer AS $$
---
--- Linking table: st_stream <-> ep_epoch
--- Places a stream on the time scale.
---
DECLARE
  flag BIGINT;
BEGIN
  DROP TABLE IF EXISTS ingenium.st__ep;
  CREATE TABLE ingenium.st__ep
  (
    st_id   INTEGER NOT NULL REFERENCES ingenium.st_stream(st_id),
    ep_id   INTEGER NOT NULL REFERENCES ingenium.ep_epoch(ep_id),
    PRIMARY KEY (st_id, ep_id)
  );
  COMMENT ON TABLE  st__ep       IS 'Links st_stream to ep_epoch. Places a stream on the time scale.';
  COMMENT ON COLUMN st__ep.st_id IS 'FK to st_stream.';
  COMMENT ON COLUMN st__ep.ep_id IS 'FK to ep_epoch.';
  SELECT reltuples::bigint INTO flag FROM pg_class WHERE oid = 'ingenium.st__ep'::regclass;
  RETURN flag;
END;
$$ LANGUAGE plpgsql;
