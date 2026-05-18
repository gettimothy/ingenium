CREATE OR REPLACE FUNCTION ingenium.create_pe_period(debug boolean DEFAULT false) RETURNS integer AS $$
---
--- Third level of the ingenium time scale, child of ep_epoch.
--- Finer-grained named periods within an Epoch.
--- Year convention: INTEGER, negative = BC
---
DECLARE
  flag BIGINT;

BEGIN

  DROP TABLE IF EXISTS ingenium.pe_period;

  CREATE TABLE ingenium.pe_period
  (
    pe_id           INTEGER NOT NULL GENERATED ALWAYS AS IDENTITY,
    pe_ep_id        INTEGER NOT NULL REFERENCES ingenium.ep_epoch(ep_id),
    pe_name         TEXT    NOT NULL,
    pe_start_year   INTEGER NOT NULL,
    pe_start_moe    INTEGER NOT NULL DEFAULT 0,
    pe_end_year     INTEGER,
    pe_end_moe      INTEGER NOT NULL DEFAULT 0,
    PRIMARY KEY (pe_id),
    UNIQUE (pe_name)
  );

  COMMENT ON TABLE  pe_period              IS 'Third level of the ingenium time scale. Named periods within an Epoch.';
  COMMENT ON COLUMN pe_period.pe_ep_id     IS 'Parent Epoch. FK to ep_epoch.';
  COMMENT ON COLUMN pe_period.pe_start_moe IS 'Margin of error on pe_start_year, plus or minus years.';
  COMMENT ON COLUMN pe_period.pe_end_moe   IS 'Margin of error on pe_end_year, plus or minus years.';


  SELECT reltuples::bigint INTO flag
  FROM   pg_class
  WHERE  oid = 'ingenium.pe_period'::regclass;

  RETURN flag;

END;
$$ LANGUAGE plpgsql;
