CREATE OR REPLACE FUNCTION ingenium.create_ag_age(debug boolean DEFAULT false) RETURNS integer AS $$
---
--- Top level of the ingenium time scale.
--- Broad historical ages spanning Murray's 800 BC to 1950 AD scope.
--- Year convention: INTEGER, negative = BC  (e.g. -800 = 800 BC)
---
DECLARE
  flag BIGINT;

BEGIN

  DROP TABLE IF EXISTS ingenium.ag_age;

  CREATE TABLE ingenium.ag_age
  (
    ag_id           INTEGER NOT NULL GENERATED ALWAYS AS IDENTITY,
    ag_name         TEXT    NOT NULL,
    ag_start_year   INTEGER NOT NULL,
    ag_start_moe    INTEGER NOT NULL DEFAULT 0,
    ag_end_year     INTEGER,
    ag_end_moe      INTEGER NOT NULL DEFAULT 0,
    PRIMARY KEY (ag_id),
    UNIQUE (ag_name)
  );

  COMMENT ON TABLE  ag_age            IS 'Top level of the ingenium time scale. Broad historical ages.';
  COMMENT ON COLUMN ag_age.ag_start_year IS 'Year as INTEGER. Negative values are BC (e.g. -800 = 800 BC).';
  COMMENT ON COLUMN ag_age.ag_start_moe  IS 'Margin of error on ag_start_year, plus or minus years.';
  COMMENT ON COLUMN ag_age.ag_end_moe    IS 'Margin of error on ag_end_year, plus or minus years.';


  SELECT reltuples::bigint INTO flag
  FROM   pg_class
  WHERE  oid = 'ingenium.ag_age'::regclass;

  RETURN flag;

END;
$$ LANGUAGE plpgsql;
