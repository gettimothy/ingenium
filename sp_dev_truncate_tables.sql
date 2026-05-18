-- sp_dev_truncate_tables.sql
-- Development utility: truncate all ingenium tables in dependency order.
-- DO NOT deploy to production.

CREATE OR REPLACE FUNCTION ingenium.dev_truncate_tables() RETURNS void AS $$
BEGIN
  TRUNCATE
      ingenium.bib_bibliography,
      ingenium.n_narrative,
      ingenium.fi__do,
      ingenium.fi__ep,
      ingenium.fi__pl,
      ingenium.wo__fi,
      ingenium.mi__do,
      ingenium.st__ep,
      ingenium.st__do,
      ingenium.st__pl,
      ingenium.sc_score,
      ingenium.wo_work,
      ingenium.st_stream,
      ingenium.mi_meta_invention,
      ingenium.fi_figure,
      ingenium.pl_place,
      ingenium.do_domain,
      ingenium.tr_tradition,
      ingenium.pe_period,
      ingenium.ep_epoch,
      ingenium.ag_age,
      ingenium.list_narrative_type,
      ingenium.list_bibliography_entry_type
  RESTART IDENTITY CASCADE;
END;
$$ LANGUAGE plpgsql;
