CREATE OR REPLACE FUNCTION ingenium.create_fi__ep(debug boolean DEFAULT false) RETURNS integer AS $$
---
--- Linking table: fi_figure <-> ep_epoch
--- Places a figure on the time scale.
---
DECLARE
  flag BIGINT;
BEGIN
  DROP TABLE IF EXISTS ingenium.fi__ep;
  CREATE TABLE ingenium.fi__ep
  (
    fi_id   INTEGER NOT NULL REFERENCES ingenium.fi_figure(fi_id),
    ep_id   INTEGER NOT NULL REFERENCES ingenium.ep_epoch(ep_id),
    PRIMARY KEY (fi_id, ep_id)
  );
  COMMENT ON TABLE  fi__ep       IS 'Links fi_figure to ep_epoch. Places a figure on the time scale.';
  COMMENT ON COLUMN fi__ep.fi_id IS 'FK to fi_figure.';
  COMMENT ON COLUMN fi__ep.ep_id IS 'FK to ep_epoch.';
  SELECT reltuples::bigint INTO flag FROM pg_class WHERE oid = 'ingenium.fi__ep'::regclass;
  RETURN flag;
END;
$$ LANGUAGE plpgsql;
