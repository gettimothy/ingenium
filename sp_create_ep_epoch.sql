CREATE OR REPLACE FUNCTION ingenium.create_ep_epoch(debug boolean DEFAULT false) RETURNS integer AS $$
---
--- Second level of the ingenium time scale, child of ag_age.
--- Named historical epochs within each Age.
--- Year convention: INTEGER, negative = BC
---
DECLARE
  flag BIGINT;

BEGIN

  DROP TABLE IF EXISTS ingenium.ep_epoch;

  CREATE TABLE ingenium.ep_epoch
  (
    ep_id           INTEGER NOT NULL GENERATED ALWAYS AS IDENTITY,
    ep_ag_id        INTEGER NOT NULL REFERENCES ingenium.ag_age(ag_id),
    ep_name         TEXT    NOT NULL,
    ep_start_year   INTEGER NOT NULL,
    ep_start_moe    INTEGER NOT NULL DEFAULT 0,
    ep_end_year     INTEGER,
    ep_end_moe      INTEGER NOT NULL DEFAULT 0,
    PRIMARY KEY (ep_id),
    UNIQUE (ep_name)
  );

  COMMENT ON TABLE  ep_epoch              IS 'Second level of the ingenium time scale. Named epochs within an Age.';
  COMMENT ON COLUMN ep_epoch.ep_ag_id     IS 'Parent Age. FK to ag_age.';
  COMMENT ON COLUMN ep_epoch.ep_start_moe IS 'Margin of error on ep_start_year, plus or minus years.';
  COMMENT ON COLUMN ep_epoch.ep_end_moe   IS 'Margin of error on ep_end_year, plus or minus years.';


  SELECT reltuples::bigint INTO flag
  FROM   pg_class
  WHERE  oid = 'ingenium.ep_epoch'::regclass;

  RETURN flag;

END;
$$ LANGUAGE plpgsql;
