--
-- populate the ingenium schema
-- setting debug := true sets LIMIT 1 on queries that populate tables
--

CREATE OR REPLACE FUNCTION ingenium.populate_ingenium(debug boolean DEFAULT false) RETURNS boolean AS $$

DECLARE
  tmp text;

BEGIN

  -- prepend 'ingenium' to the search_path
  SELECT INTO tmp set_config(
       'search_path',
       'ingenium,' || current_setting('search_path'),
       false
  ) WHERE current_setting('search_path') !~ '(^|,)ingenium(,|$)';


  -- ----------------------------------------------------------------
  -- CREATE all tables first, then populate
  -- ----------------------------------------------------------------

  /* list tables */
  PERFORM ingenium.create_and_populate_list_bibliography_entry_type();
  PERFORM ingenium.create_and_populate_list_narrative_type();

  /* time scale tables */
  PERFORM ingenium.create_ag_age(debug);
  PERFORM ingenium.create_ep_epoch(debug);
  PERFORM ingenium.create_pe_period(debug);

  /* core content tables */
  PERFORM ingenium.create_tr_tradition(debug);
  PERFORM ingenium.create_do_domain(debug);
  PERFORM ingenium.create_fi_figure(debug);
  PERFORM ingenium.create_sc_score(debug);
  PERFORM ingenium.create_wo_work(debug);
  PERFORM ingenium.create_pl_place(debug);
  PERFORM ingenium.create_mi_meta_invention(debug);
  PERFORM ingenium.create_st_stream(debug);

  /* bibliography and narrative (FKs added later via sp_add_*_fk_constraints) */
  PERFORM ingenium.create_bib_bibliography(debug);
  PERFORM ingenium.create_n_narrative(debug);

  /* linking tables */
  PERFORM ingenium.create_fi__do(debug);
  PERFORM ingenium.create_fi__ep(debug);
  PERFORM ingenium.create_fi__pl(debug);
  PERFORM ingenium.create_wo__fi(debug);
  PERFORM ingenium.create_mi__do(debug);
  PERFORM ingenium.create_st__ep(debug);
  PERFORM ingenium.create_st__do(debug);
  PERFORM ingenium.create_st__pl(debug);

  /* add deferred FK constraints to bib and narrative (all tables now exist) */
  PERFORM ingenium.sp_add_bib_fk_constraints();
  PERFORM ingenium.sp_add_narrative_fk_constraints();


  -- ----------------------------------------------------------------
  -- POPULATE all tables (order matters: parents before children)
  -- ----------------------------------------------------------------

  /* time scale */
  PERFORM ingenium.populate_ag_age(debug);
  PERFORM ingenium.populate_ep_epoch(debug);
  PERFORM ingenium.populate_pe_period(debug);

  /* core content */
  PERFORM ingenium.populate_tr_tradition(debug);
  PERFORM ingenium.populate_do_domain(debug);
  PERFORM ingenium.populate_pl_place(debug);
  PERFORM ingenium.populate_fi_figure(debug);
  PERFORM ingenium.populate_mi_meta_invention(debug);

  /* scores (requires fi_figure and do_domain to be populated) */
  PERFORM ingenium.populate_sc_score(debug);

  /* linking tables (requires all core tables populated) */
  PERFORM ingenium.populate_fi__do(debug);
  PERFORM ingenium.populate_fi__ep(debug);
  PERFORM ingenium.populate_fi__pl(debug);
  PERFORM ingenium.populate_mi__do(debug);

  /* streams not yet populated */
  -- PERFORM ingenium.populate_st_stream(debug);

  /* views last, after all tables and data exist */
  PERFORM ingenium.create_ingenium_views();


  RETURN true;

END;
$$ LANGUAGE plpgsql;
