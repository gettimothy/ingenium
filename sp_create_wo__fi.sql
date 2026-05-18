CREATE OR REPLACE FUNCTION ingenium.create_wo__fi(debug boolean DEFAULT false) RETURNS integer AS $$
---
--- Linking table: wo_work <-> fi_figure
--- Supports collaborative works with multiple creators.
---
DECLARE
  flag BIGINT;
BEGIN
  DROP TABLE IF EXISTS ingenium.wo__fi;
  CREATE TABLE ingenium.wo__fi
  (
    wo_id   INTEGER NOT NULL REFERENCES ingenium.wo_work(wo_id),
    fi_id   INTEGER NOT NULL REFERENCES ingenium.fi_figure(fi_id),
    PRIMARY KEY (wo_id, fi_id)
  );
  COMMENT ON TABLE  wo__fi       IS 'Links wo_work to fi_figure. Supports collaborative works with multiple creators.';
  COMMENT ON COLUMN wo__fi.wo_id IS 'FK to wo_work.';
  COMMENT ON COLUMN wo__fi.fi_id IS 'FK to fi_figure.';
  SELECT reltuples::bigint INTO flag FROM pg_class WHERE oid = 'ingenium.wo__fi'::regclass;
  RETURN flag;
END;
$$ LANGUAGE plpgsql;
