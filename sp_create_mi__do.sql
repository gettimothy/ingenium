CREATE OR REPLACE FUNCTION ingenium.create_mi__do(debug boolean DEFAULT false) RETURNS integer AS $$
---
--- Linking table: mi_meta_invention <-> do_domain
--- A meta-invention may unlock accomplishment across multiple domains.
---
DECLARE
  flag BIGINT;
BEGIN
  DROP TABLE IF EXISTS ingenium.mi__do;
  CREATE TABLE ingenium.mi__do
  (
    mi_id   INTEGER NOT NULL REFERENCES ingenium.mi_meta_invention(mi_id),
    do_id   INTEGER NOT NULL REFERENCES ingenium.do_domain(do_id),
    PRIMARY KEY (mi_id, do_id)
  );
  COMMENT ON TABLE  mi__do       IS 'Links mi_meta_invention to do_domain. One meta-invention may unlock multiple domains.';
  COMMENT ON COLUMN mi__do.mi_id IS 'FK to mi_meta_invention.';
  COMMENT ON COLUMN mi__do.do_id IS 'FK to do_domain.';
  SELECT reltuples::bigint INTO flag FROM pg_class WHERE oid = 'ingenium.mi__do'::regclass;
  RETURN flag;
END;
$$ LANGUAGE plpgsql;
