CREATE OR REPLACE FUNCTION ingenium.create_st__do(debug boolean DEFAULT false) RETURNS integer AS $$
---
--- Linking table: st_stream <-> do_domain
--- A stream is always associated with one or more domains.
---
DECLARE
  flag BIGINT;
BEGIN
  DROP TABLE IF EXISTS ingenium.st__do;
  CREATE TABLE ingenium.st__do
  (
    st_id   INTEGER NOT NULL REFERENCES ingenium.st_stream(st_id),
    do_id   INTEGER NOT NULL REFERENCES ingenium.do_domain(do_id),
    PRIMARY KEY (st_id, do_id)
  );
  COMMENT ON TABLE  st__do       IS 'Links st_stream to do_domain. A stream is associated with one or more domains.';
  COMMENT ON COLUMN st__do.st_id IS 'FK to st_stream.';
  COMMENT ON COLUMN st__do.do_id IS 'FK to do_domain.';
  SELECT reltuples::bigint INTO flag FROM pg_class WHERE oid = 'ingenium.st__do'::regclass;
  RETURN flag;
END;
$$ LANGUAGE plpgsql;
