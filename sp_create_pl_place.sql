CREATE OR REPLACE FUNCTION ingenium.create_pl_place(debug boolean DEFAULT false) RETURNS integer AS $$
---
--- A geographical place associated with a figure's activity.
--- Historical names change (Byzantium/Constantinople/Istanbul);
--- pl_modern_name anchors each to the present.
--- Coordinates use decimal degrees; negative longitude = West,
--- negative latitude = South.
---
DECLARE
  flag BIGINT;

BEGIN

  DROP TABLE IF EXISTS ingenium.pl_place;

  CREATE TABLE ingenium.pl_place
  (
    pl_id           INTEGER      NOT NULL GENERATED ALWAYS AS IDENTITY,
    pl_name         TEXT         NOT NULL,     -- historical name
    pl_modern_name  TEXT,                      -- modern equivalent
    pl_latitude     NUMERIC(9,6),
    pl_longitude    NUMERIC(9,6),
    PRIMARY KEY (pl_id),
    UNIQUE (pl_name)
  );

  COMMENT ON TABLE  pl_place                  IS 'Geographical place associated with figure activity. Historical and modern names tracked separately.';
  COMMENT ON COLUMN pl_place.pl_name          IS 'Historical place name as it would have been known in the period.';
  COMMENT ON COLUMN pl_place.pl_modern_name   IS 'Modern name of the same location (e.g. Constantinople -> Istanbul).';
  COMMENT ON COLUMN pl_place.pl_latitude      IS 'Decimal degrees latitude. Negative = South.';
  COMMENT ON COLUMN pl_place.pl_longitude     IS 'Decimal degrees longitude. Negative = West.';


  SELECT reltuples::bigint INTO flag
  FROM   pg_class
  WHERE  oid = 'ingenium.pl_place'::regclass;

  RETURN flag;

END;
$$ LANGUAGE plpgsql;
