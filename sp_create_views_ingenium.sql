CREATE OR REPLACE FUNCTION ingenium.create_ingenium_views() RETURNS void AS $$
---
--- Creates all ingenium views.
--- Called from populate_ingenium() after all tables are created and populated.
--- Views must be created after tables exist; this function ensures that ordering.
---
BEGIN

  -- Full time scale hierarchy (ag -> ep -> pe)
  CREATE OR REPLACE VIEW ingenium.v_time_scale AS
  SELECT
      a.ag_name                           AS age,
      a.ag_start_year                     AS age_start,
      a.ag_end_year                       AS age_end,
      e.ep_name                           AS epoch,
      e.ep_start_year                     AS epoch_start,
      e.ep_end_year                       AS epoch_end,
      p.pe_name                           AS period,
      p.pe_start_year                     AS period_start,
      p.pe_end_year                       AS period_end
  FROM      ingenium.ag_age    a
  JOIN      ingenium.ep_epoch  e ON e.ep_ag_id = a.ag_id
  LEFT JOIN ingenium.pe_period p ON p.pe_ep_id = e.ep_id
  ORDER BY  a.ag_start_year, e.ep_start_year, p.pe_start_year;


  -- Ranked figures by domain
  CREATE OR REPLACE VIEW ingenium.v_score_ranked AS
  SELECT
      t.tr_name                                                          AS tradition,
      d.do_name                                                          AS domain,
      f.fi_last_name,
      f.fi_first_name,
      COALESCE(f.fi_birth_year, f.fi_active_year)                       AS born,
      f.fi_death_year                                                    AS died,
      s.sc_score,
      s.sc_rank,
      ROUND(PERCENT_RANK() OVER (
          PARTITION BY s.sc_do_id ORDER BY s.sc_score DESC
      )::NUMERIC * 100, 1)                                              AS percentile_from_top
  FROM      ingenium.sc_score     s
  JOIN      ingenium.fi_figure    f ON f.fi_id  = s.sc_fi_id
  JOIN      ingenium.do_domain    d ON d.do_id  = s.sc_do_id
  JOIN      ingenium.tr_tradition t ON t.tr_id  = d.do_tr_id
  ORDER BY  t.tr_name, d.do_name, s.sc_rank;


  -- Cross-domain figures (Aristotle, Newton, Galileo, Leonardo...)
  CREATE OR REPLACE VIEW ingenium.v_cross_domain_figures AS
  SELECT
      f.fi_last_name,
      f.fi_first_name,
      COUNT(DISTINCT s.sc_do_id)                                         AS domain_count,
      STRING_AGG(d.do_name, ', ' ORDER BY s.sc_score DESC)              AS domains,
      ROUND(AVG(s.sc_score), 2)                                          AS avg_score,
      MAX(s.sc_score)                                                    AS peak_score
  FROM      ingenium.sc_score   s
  JOIN      ingenium.fi_figure  f ON f.fi_id = s.sc_fi_id
  JOIN      ingenium.do_domain  d ON d.do_id = s.sc_do_id
  GROUP BY  f.fi_id, f.fi_last_name, f.fi_first_name
  HAVING    COUNT(DISTINCT s.sc_do_id) > 1
  ORDER BY  domain_count DESC, peak_score DESC;

END;
$$ LANGUAGE plpgsql;
