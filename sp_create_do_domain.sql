CREATE OR REPLACE FUNCTION ingenium.create_do_domain(debug boolean DEFAULT false) RETURNS integer AS $$
---
--- Domain of accomplishment, child of tr_tradition.
--- Murray scores figures within a domain, not across all domains.
--- e.g. Western Music, Western Art, Physics, Chemistry, Mathematics
---
DECLARE
  flag BIGINT;

BEGIN

  DROP TABLE IF EXISTS ingenium.do_domain;

  CREATE TABLE ingenium.do_domain
  (
    do_id           INTEGER NOT NULL GENERATED ALWAYS AS IDENTITY,
    do_tr_id        INTEGER NOT NULL REFERENCES ingenium.tr_tradition(tr_id),
    do_name         TEXT    NOT NULL,
    do_description  TEXT,
    PRIMARY KEY (do_id),
    UNIQUE (do_name)
  );

  COMMENT ON TABLE  do_domain          IS 'Domain of accomplishment within a Tradition. Murray scores figures within a domain.';
  COMMENT ON COLUMN do_domain.do_tr_id IS 'Parent Tradition. FK to tr_tradition.';
  COMMENT ON COLUMN do_domain.do_name  IS 'Domain name (e.g. Western Music, Physics, Western Art).';


  SELECT reltuples::bigint INTO flag
  FROM   pg_class
  WHERE  oid = 'ingenium.do_domain'::regclass;

  RETURN flag;

END;
$$ LANGUAGE plpgsql;
