-- initialize SCHEMA ingenium
-- ingenium: Latin for natural talent, genius, accomplishment
-- Models human accomplishment across the arts and sciences, 800 BC to 1950
-- Based on Charles Murray, "Human Accomplishment" (2003)
--
-- Year convention: INTEGER, negative values = BC (e.g. -800 = 800 BC)

DROP SCHEMA IF EXISTS ingenium CASCADE;
CREATE SCHEMA ingenium;

SELECT set_config(
     'search_path',
     'ingenium,' || current_setting('search_path'),
     false
) WHERE current_setting('search_path') !~ '(^|,)ingenium(,|$)';


/* development functions -- DO NOT deploy */
\ir sp_dev_truncate_tables.sql


/* list tables */
\ir sp_create_and_populate_list_bibliography_entry_type.sql
\ir sp_create_and_populate_list_narrative_type.sql


/* time scale tables  (largest -> smallest) */
\ir sp_create_ag_age.sql
\ir sp_create_ep_epoch.sql
\ir sp_create_pe_period.sql


/* core content tables */
\ir sp_create_tr_tradition.sql
\ir sp_create_do_domain.sql
\ir sp_create_fi_figure.sql
\ir sp_create_sc_score.sql
\ir sp_create_wo_work.sql
\ir sp_create_pl_place.sql
\ir sp_create_mi_meta_invention.sql
\ir sp_create_st_stream.sql


/* bibliography and narrative */
\ir sp_create_bib_bibliography.sql
\ir sp_create_n_narrative.sql


/* linking tables */
\ir sp_create_fi__do.sql
\ir sp_create_fi__ep.sql
\ir sp_create_fi__pl.sql
\ir sp_create_wo__fi.sql
\ir sp_create_mi__do.sql
\ir sp_create_st__ep.sql
\ir sp_create_st__do.sql
\ir sp_create_st__pl.sql


/* load master population function */
\ir populate_ingenium.sql

/* populate scripts -- loaded here so populate_ingenium() can call them */
\ir sp_populate_ag_age.sql
\ir sp_populate_ep_epoch.sql
\ir sp_populate_pe_period.sql
\ir sp_populate_tr_tradition_and_do_domain.sql
\ir sp_populate_pl_place.sql
\ir sp_populate_fi_figure.sql
\ir sp_populate_mi_meta_invention.sql
\ir sp_populate_sc_score.sql
\ir sp_populate_linking_tables.sql

/* example queries and stored procedures */
\ir sp_queries_ingenium.sql
\ir sp_create_views_ingenium.sql
