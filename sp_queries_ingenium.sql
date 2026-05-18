-- sp_queries_ingenium.sql
-- Example queries and stored procedures for the ingenium database.
-- These demonstrate the database and serve as regression tests.
-- Add this file to CLAUDE.md as reference.


-- Views are in sp_create_views_ingenium.sql, created after tables exist.

-- ============================================================
-- STORED PROCEDURES (parameterized queries)
-- ============================================================

-- Top N figures in a given domain
CREATE OR REPLACE FUNCTION ingenium.sp_top_figures(
    p_domain  TEXT,
    p_top_n   INTEGER DEFAULT 10
)
RETURNS TABLE (
    rank        INTEGER,
    last_name   TEXT,
    first_name  TEXT,
    born        INTEGER,
    died        INTEGER,
    score       NUMERIC,
    tradition   TEXT
) AS $$
BEGIN
  RETURN QUERY
  SELECT
      s.sc_rank,
      f.fi_last_name,
      f.fi_first_name,
      COALESCE(f.fi_birth_year, f.fi_active_year),
      f.fi_death_year,
      s.sc_score,
      t.tr_name
  FROM      ingenium.sc_score    s
  JOIN      ingenium.fi_figure   f ON f.fi_id  = s.sc_fi_id
  JOIN      ingenium.do_domain   d ON d.do_id  = s.sc_do_id
  JOIN      ingenium.tr_tradition t ON t.tr_id = d.do_tr_id
  WHERE     d.do_name = p_domain
  ORDER BY  s.sc_rank
  LIMIT     p_top_n;
END;
$$ LANGUAGE plpgsql;

-- Usage:
-- SELECT * FROM ingenium.sp_top_figures('Western Music');
-- SELECT * FROM ingenium.sp_top_figures('Physics', 5);


-- All figures active in a given epoch
CREATE OR REPLACE FUNCTION ingenium.sp_figures_by_epoch(
    p_epoch  TEXT
)
RETURNS TABLE (
    last_name   TEXT,
    first_name  TEXT,
    born        INTEGER,
    died        INTEGER,
    domains     TEXT,
    peak_score  NUMERIC
) AS $$
BEGIN
  RETURN QUERY
  SELECT
      f.fi_last_name,
      f.fi_first_name,
      COALESCE(f.fi_birth_year, f.fi_active_year),
      f.fi_death_year,
      STRING_AGG(DISTINCT d.do_name, ', ' ORDER BY d.do_name),
      MAX(s.sc_score)
  FROM      ingenium.fi__ep     fe
  JOIN      ingenium.ep_epoch   e  ON e.ep_id  = fe.ep_id
  JOIN      ingenium.fi_figure  f  ON f.fi_id  = fe.fi_id
  LEFT JOIN ingenium.sc_score   s  ON s.sc_fi_id = f.fi_id
  LEFT JOIN ingenium.do_domain  d  ON d.do_id    = s.sc_do_id
  WHERE     e.ep_name = p_epoch
  GROUP BY  f.fi_id, f.fi_last_name, f.fi_first_name, f.fi_birth_year,
            f.fi_active_year, f.fi_death_year
  ORDER BY  MAX(s.sc_score) DESC NULLS LAST;
END;
$$ LANGUAGE plpgsql;

-- Usage:
-- SELECT * FROM ingenium.sp_figures_by_epoch('Renaissance');
-- SELECT * FROM ingenium.sp_figures_by_epoch('Viennese Classical');


-- Domain summary: figure count and score range per domain
CREATE OR REPLACE FUNCTION ingenium.sp_domain_summary()
RETURNS TABLE (
    tradition       TEXT,
    domain          TEXT,
    figure_count    BIGINT,
    top_figure      TEXT,
    top_score       NUMERIC,
    avg_score       NUMERIC,
    year_span_start INTEGER,
    year_span_end   INTEGER
) AS $$
BEGIN
  RETURN QUERY
  SELECT
      t.tr_name,
      d.do_name,
      COUNT(DISTINCT s.sc_fi_id),
      MAX(f.fi_last_name) FILTER (WHERE s.sc_rank = 1),
      MAX(s.sc_score),
      ROUND(AVG(s.sc_score), 2),
      MIN(COALESCE(f.fi_birth_year, f.fi_active_year)),
      MAX(f.fi_death_year)
  FROM      ingenium.do_domain    d
  JOIN      ingenium.tr_tradition t  ON t.tr_id   = d.do_tr_id
  LEFT JOIN ingenium.sc_score     s  ON s.sc_do_id = d.do_id
  LEFT JOIN ingenium.fi_figure    f  ON f.fi_id    = s.sc_fi_id
  GROUP BY  t.tr_name, d.do_name
  ORDER BY  t.tr_name, d.do_name;
END;
$$ LANGUAGE plpgsql;

-- Usage:
-- SELECT * FROM ingenium.sp_domain_summary();


-- Figures active in a given year range, across all domains
CREATE OR REPLACE FUNCTION ingenium.sp_figures_by_year_range(
    p_start INTEGER,
    p_end   INTEGER
)
RETURNS TABLE (
    last_name   TEXT,
    first_name  TEXT,
    born        INTEGER,
    died        INTEGER,
    domain      TEXT,
    score       NUMERIC,
    rank_in_domain INTEGER
) AS $$
BEGIN
  RETURN QUERY
  SELECT
      f.fi_last_name,
      f.fi_first_name,
      COALESCE(f.fi_birth_year, f.fi_active_year),
      f.fi_death_year,
      d.do_name,
      s.sc_score,
      s.sc_rank
  FROM      ingenium.fi_figure   f
  JOIN      ingenium.sc_score    s ON s.sc_fi_id = f.fi_id
  JOIN      ingenium.do_domain   d ON d.do_id    = s.sc_do_id
  WHERE     COALESCE(f.fi_birth_year, f.fi_active_year) BETWEEN p_start AND p_end
     OR     f.fi_death_year BETWEEN p_start AND p_end
  ORDER BY  s.sc_score DESC;
END;
$$ LANGUAGE plpgsql;

-- Usage:
-- SELECT * FROM ingenium.sp_figures_by_year_range(1750, 1830);  -- Viennese Classical era
-- SELECT * FROM ingenium.sp_figures_by_year_range(-400, -300);  -- Golden Age of Athens


-- Meta-inventions and the domains they enabled
CREATE OR REPLACE FUNCTION ingenium.sp_meta_invention_impact()
RETURNS TABLE (
    invention   TEXT,
    inv_year    INTEGER,
    domains     TEXT,
    domain_count BIGINT
) AS $$
BEGIN
  RETURN QUERY
  SELECT
      m.mi_name,
      m.mi_year,
      STRING_AGG(d.do_name, ', ' ORDER BY d.do_name),
      COUNT(d.do_id)
  FROM      ingenium.mi_meta_invention  m
  JOIN      ingenium.mi__do             md ON md.mi_id = m.mi_id
  JOIN      ingenium.do_domain          d  ON d.do_id  = md.do_id
  GROUP BY  m.mi_id, m.mi_name, m.mi_year
  ORDER BY  m.mi_year;
END;
$$ LANGUAGE plpgsql;

-- Usage:
-- SELECT * FROM ingenium.sp_meta_invention_impact();


-- ============================================================
-- QUICK SANITY CHECKS  (run after populate to verify data)
-- ============================================================

-- Row counts across all tables
-- SELECT relname AS table_name, n_live_tup AS row_count
-- FROM pg_stat_user_tables WHERE schemaname = 'ingenium' ORDER BY relname;

-- Figures with no domain score (data quality)
-- SELECT fi_last_name, fi_first_name FROM ingenium.fi_figure
-- WHERE fi_id NOT IN (SELECT sc_fi_id FROM ingenium.sc_score);

-- Orphaned bib entries (all FKs NULL)
-- SELECT bib_id FROM ingenium.bib_bibliography
-- WHERE bib_ag_id IS NULL AND bib_ep_id IS NULL AND bib_pe_id IS NULL
--   AND bib_tr_id IS NULL AND bib_do_id IS NULL AND bib_fi_id IS NULL
--   AND bib_sc_id IS NULL AND bib_wo_id IS NULL AND bib_pl_id IS NULL
--   AND bib_mi_id IS NULL AND bib_st_id IS NULL;
