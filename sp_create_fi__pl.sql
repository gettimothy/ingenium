CREATE OR REPLACE FUNCTION ingenium.create_fi__pl(debug boolean DEFAULT false) RETURNS integer AS $$
---
--- Linking table: fi_figure <-> pl_place
--- A figure may be associated with multiple places (born, educated, active, died).
---
DECLARE
  flag BIGINT;
BEGIN
  DROP TABLE IF EXISTS ingenium.fi__pl;
  CREATE TABLE ingenium.fi__pl
  (
    fi_id   INTEGER NOT NULL REFERENCES ingenium.fi_figure(fi_id),
    pl_id   INTEGER NOT NULL REFERENCES ingenium.pl_place(pl_id),
    PRIMARY KEY (fi_id, pl_id)
  );
  COMMENT ON TABLE  fi__pl       IS 'Links fi_figure to pl_place. A figure may be associated with multiple places.';
  COMMENT ON COLUMN fi__pl.fi_id IS 'FK to fi_figure.';
  COMMENT ON COLUMN fi__pl.pl_id IS 'FK to pl_place.';
  SELECT reltuples::bigint INTO flag FROM pg_class WHERE oid = 'ingenium.fi__pl'::regclass;
  RETURN flag;
END;
$$ LANGUAGE plpgsql;
