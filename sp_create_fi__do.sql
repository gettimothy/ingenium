CREATE OR REPLACE FUNCTION ingenium.create_fi__do(debug boolean DEFAULT false) RETURNS integer AS $$
---
--- Linking table: fi_figure <-> do_domain
--- A figure may be significant in more than one domain
--- (e.g. Leonardo da Vinci in Western Art and natural science).
--- The quantitative score lives in sc_score; this table
--- establishes the membership relationship independently.
---
DECLARE
  flag BIGINT;

BEGIN

  DROP TABLE IF EXISTS ingenium.fi__do;

  CREATE TABLE ingenium.fi__do
  (
    fi_id   INTEGER NOT NULL REFERENCES ingenium.fi_figure(fi_id),
    do_id   INTEGER NOT NULL REFERENCES ingenium.do_domain(do_id),
    PRIMARY KEY (fi_id, do_id)
  );

  COMMENT ON TABLE  fi__do        IS 'Links fi_figure to do_domain. A figure may belong to multiple domains.';
  COMMENT ON COLUMN fi__do.fi_id  IS 'FK to fi_figure.';
  COMMENT ON COLUMN fi__do.do_id  IS 'FK to do_domain.';


  SELECT reltuples::bigint INTO flag
  FROM   pg_class
  WHERE  oid = 'ingenium.fi__do'::regclass;

  RETURN flag;

END;
$$ LANGUAGE plpgsql;
