CREATE OR REPLACE FUNCTION ingenium.create_st_stream(debug boolean DEFAULT false) RETURNS integer AS $$
---
--- A stream: Murray's term for a period and place where accomplishment
--- clusters unusually densely within a domain.
--- e.g. Viennese Classical Music 1750-1827, Athenian Philosophy 450-300 BC.
--- Linked to epochs and domains via st__ep and st__do.
--- Linked to places via st__pl.
---
DECLARE
  flag BIGINT;

BEGIN

  DROP TABLE IF EXISTS ingenium.st_stream;

  CREATE TABLE ingenium.st_stream
  (
    st_id           INTEGER NOT NULL GENERATED ALWAYS AS IDENTITY,
    st_name         TEXT    NOT NULL,
    st_start_year   INTEGER NOT NULL,
    st_start_moe    INTEGER NOT NULL DEFAULT 0,
    st_end_year     INTEGER,
    st_end_moe      INTEGER NOT NULL DEFAULT 0,
    st_description  TEXT,
    PRIMARY KEY (st_id),
    UNIQUE (st_name)
  );

  COMMENT ON TABLE  st_stream                IS 'A stream: a dense clustering of accomplishment in a domain, place, and time.';
  COMMENT ON COLUMN st_stream.st_start_year  IS 'Start year of the stream. Negative = BC.';
  COMMENT ON COLUMN st_stream.st_start_moe   IS 'Margin of error on st_start_year, plus or minus years.';
  COMMENT ON COLUMN st_stream.st_end_moe     IS 'Margin of error on st_end_year, plus or minus years.';


  SELECT reltuples::bigint INTO flag
  FROM   pg_class
  WHERE  oid = 'ingenium.st_stream'::regclass;

  RETURN flag;

END;
$$ LANGUAGE plpgsql;
