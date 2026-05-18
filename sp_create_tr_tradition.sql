CREATE OR REPLACE FUNCTION ingenium.create_tr_tradition(debug boolean DEFAULT false) RETURNS integer AS $$
---
--- Cultural tradition. Murray's top-level grouping of domains.
--- e.g. Western, Chinese, Japanese, Arabic, Indian
---
DECLARE
  flag BIGINT;

BEGIN

  DROP TABLE IF EXISTS ingenium.tr_tradition;

  CREATE TABLE ingenium.tr_tradition
  (
    tr_id           INTEGER NOT NULL GENERATED ALWAYS AS IDENTITY,
    tr_name         TEXT    NOT NULL,
    tr_description  TEXT,
    PRIMARY KEY (tr_id),
    UNIQUE (tr_name)
  );

  COMMENT ON TABLE  tr_tradition             IS 'Cultural tradition. Murray''s top-level grouping of domains (e.g. Western, Chinese, Japanese, Arabic, Indian).';
  COMMENT ON COLUMN tr_tradition.tr_name     IS 'Name of the tradition (e.g. Western, Chinese).';


  SELECT reltuples::bigint INTO flag
  FROM   pg_class
  WHERE  oid = 'ingenium.tr_tradition'::regclass;

  RETURN flag;

END;
$$ LANGUAGE plpgsql;
