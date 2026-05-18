CREATE OR REPLACE FUNCTION ingenium.create_mi_meta_invention(debug boolean DEFAULT false) RETURNS integer AS $$
---
--- A meta-invention: Murray's concept of an enabling discovery or invention
--- that unlocks cascades of further accomplishment in one or more domains.
--- e.g. the printing press, mathematical notation, perspective in painting.
--- Linked to domains via mi__do.
---
DECLARE
  flag BIGINT;

BEGIN

  DROP TABLE IF EXISTS ingenium.mi_meta_invention;

  CREATE TABLE ingenium.mi_meta_invention
  (
    mi_id           INTEGER NOT NULL GENERATED ALWAYS AS IDENTITY,
    mi_name         TEXT    NOT NULL,
    mi_year         INTEGER,
    mi_year_moe     INTEGER NOT NULL DEFAULT 0,
    mi_description  TEXT,
    PRIMARY KEY (mi_id),
    UNIQUE (mi_name)
  );

  COMMENT ON TABLE  mi_meta_invention              IS 'Murray''s meta-inventions: enabling discoveries that unlock cascades of accomplishment.';
  COMMENT ON COLUMN mi_meta_invention.mi_name      IS 'Name of the meta-invention (e.g. The Printing Press, Mathematical Notation).';
  COMMENT ON COLUMN mi_meta_invention.mi_year      IS 'Approximate year of the meta-invention. Negative = BC.';
  COMMENT ON COLUMN mi_meta_invention.mi_year_moe  IS 'Margin of error on mi_year, plus or minus years.';


  SELECT reltuples::bigint INTO flag
  FROM   pg_class
  WHERE  oid = 'ingenium.mi_meta_invention'::regclass;

  RETURN flag;

END;
$$ LANGUAGE plpgsql;
