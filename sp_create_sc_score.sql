CREATE OR REPLACE FUNCTION ingenium.create_sc_score(debug boolean DEFAULT false) RETURNS integer AS $$
---
--- Murray's quantitative inventory score for a figure within a domain.
--- Scores are normalized 0-100 within each domain.
--- A figure may have scores in multiple domains (e.g. Leonardo da Vinci:
--- Western Art AND a presence in science).
--- sc_index_count: number of reference works that cite this figure --
---   the raw input to Murray's normalization method.
---
DECLARE
  flag BIGINT;

BEGIN

  DROP TABLE IF EXISTS ingenium.sc_score;

  CREATE TABLE ingenium.sc_score
  (
    sc_id           INTEGER       NOT NULL GENERATED ALWAYS AS IDENTITY,
    sc_fi_id        INTEGER       NOT NULL REFERENCES ingenium.fi_figure(fi_id),
    sc_do_id        INTEGER       NOT NULL REFERENCES ingenium.do_domain(do_id),
    sc_score        NUMERIC(6,2)  NOT NULL,       -- normalized 0.00 to 100.00
    sc_rank         INTEGER,                      -- rank within domain
    sc_index_count  INTEGER,                      -- raw reference work citation count
    PRIMARY KEY (sc_id),
    UNIQUE (sc_fi_id, sc_do_id)                   -- one score per figure per domain
  );

  COMMENT ON TABLE  sc_score                 IS 'Murray inventory score for a figure within a domain. Normalized 0-100.';
  COMMENT ON COLUMN sc_score.sc_fi_id        IS 'Scored figure. FK to fi_figure.';
  COMMENT ON COLUMN sc_score.sc_do_id        IS 'Domain in which the figure is scored. FK to do_domain.';
  COMMENT ON COLUMN sc_score.sc_score        IS 'Normalized inventory score, 0.00 to 100.00.';
  COMMENT ON COLUMN sc_score.sc_rank         IS 'Rank of this figure within their domain.';
  COMMENT ON COLUMN sc_score.sc_index_count  IS 'Raw count of reference works citing this figure. Input to normalization.';


  SELECT reltuples::bigint INTO flag
  FROM   pg_class
  WHERE  oid = 'ingenium.sc_score'::regclass;

  RETURN flag;

END;
$$ LANGUAGE plpgsql;
