CREATE OR REPLACE FUNCTION ingenium.create_wo_work(debug boolean DEFAULT false) RETURNS integer AS $$
---
--- A specific work or achievement by a figure.
--- e.g. Beethoven's 9th Symphony, Newton's Principia, Hamlet.
--- Linked to fi_figure via the wo__fi linking table (a work
--- may have multiple creators, e.g. collaborations).
---
DECLARE
  flag BIGINT;

BEGIN

  DROP TABLE IF EXISTS ingenium.wo_work;

  CREATE TABLE ingenium.wo_work
  (
    wo_id           INTEGER NOT NULL GENERATED ALWAYS AS IDENTITY,
    wo_do_id        INTEGER NOT NULL REFERENCES ingenium.do_domain(do_id),
    wo_title        TEXT    NOT NULL,
    wo_year         INTEGER,
    wo_year_moe     INTEGER NOT NULL DEFAULT 0,
    wo_description  TEXT,
    PRIMARY KEY (wo_id)
  );

  COMMENT ON TABLE  wo_work              IS 'A specific work or achievement within a domain. Linked to figures via wo__fi.';
  COMMENT ON COLUMN wo_work.wo_do_id     IS 'Domain this work belongs to. FK to do_domain.';
  COMMENT ON COLUMN wo_work.wo_title     IS 'Title of the work (e.g. Principia Mathematica, Hamlet).';
  COMMENT ON COLUMN wo_work.wo_year      IS 'Year of completion or publication. Negative = BC.';
  COMMENT ON COLUMN wo_work.wo_year_moe  IS 'Margin of error on wo_year, plus or minus years.';


  SELECT reltuples::bigint INTO flag
  FROM   pg_class
  WHERE  oid = 'ingenium.wo_work'::regclass;

  RETURN flag;

END;
$$ LANGUAGE plpgsql;
