CREATE OR REPLACE FUNCTION ingenium.create_bib_bibliography(debug boolean DEFAULT false) RETURNS integer AS $$
---
--- Bibliography entry table.
--- FKs to entity tables are added via ALTER TABLE after all tables exist.
--- This decouples bib_bibliography creation from table creation order.
--- bet_id drives the entry type (HYPERLINK, ETYMOLOGY, SYNOPSIS, etc.)
---
DECLARE
  flag BIGINT;

BEGIN

  DROP TABLE IF EXISTS ingenium.bib_bibliography;

  CREATE TABLE ingenium.bib_bibliography
  (
    bib_id      INTEGER NOT NULL GENERATED ALWAYS AS IDENTITY,
    bib_bet_id  TEXT    NOT NULL REFERENCES ingenium.list_bibliography_entry_type(bet_id),
    bib_text    TEXT    NOT NULL,

    -- nullable FKs added after all tables exist via sp_add_bib_fk_constraints()
    bib_ag_id   INTEGER,
    bib_ep_id   INTEGER,
    bib_pe_id   INTEGER,
    bib_tr_id   INTEGER,
    bib_do_id   INTEGER,
    bib_fi_id   INTEGER,
    bib_sc_id   INTEGER,
    bib_wo_id   INTEGER,
    bib_pl_id   INTEGER,
    bib_mi_id   INTEGER,
    bib_st_id   INTEGER,

    PRIMARY KEY (bib_id)
  );

  COMMENT ON TABLE  bib_bibliography            IS 'Bibliography entries. Each row linked to one major entity via its nullable FK.';
  COMMENT ON COLUMN bib_bibliography.bib_bet_id IS 'Entry type. FK to list_bibliography_entry_type.';
  COMMENT ON COLUMN bib_bibliography.bib_text   IS 'The bibliography text, URL, or narrative content.';
  COMMENT ON COLUMN bib_bibliography.bib_ag_id  IS 'FK to ag_age. Added post-creation via sp_add_bib_fk_constraints().';
  COMMENT ON COLUMN bib_bibliography.bib_ep_id  IS 'FK to ep_epoch.';
  COMMENT ON COLUMN bib_bibliography.bib_pe_id  IS 'FK to pe_period.';
  COMMENT ON COLUMN bib_bibliography.bib_tr_id  IS 'FK to tr_tradition.';
  COMMENT ON COLUMN bib_bibliography.bib_do_id  IS 'FK to do_domain.';
  COMMENT ON COLUMN bib_bibliography.bib_fi_id  IS 'FK to fi_figure.';
  COMMENT ON COLUMN bib_bibliography.bib_sc_id  IS 'FK to sc_score.';
  COMMENT ON COLUMN bib_bibliography.bib_wo_id  IS 'FK to wo_work.';
  COMMENT ON COLUMN bib_bibliography.bib_pl_id  IS 'FK to pl_place.';
  COMMENT ON COLUMN bib_bibliography.bib_mi_id  IS 'FK to mi_meta_invention.';
  COMMENT ON COLUMN bib_bibliography.bib_st_id  IS 'FK to st_stream.';

  SELECT reltuples::bigint INTO flag
  FROM   pg_class
  WHERE  oid = 'ingenium.bib_bibliography'::regclass;

  RETURN flag;

END;
$$ LANGUAGE plpgsql;


-- ----------------------------------------------------------------
-- Add FK constraints after all tables exist.
-- Call this from populate_ingenium() after all create_ calls.
-- ----------------------------------------------------------------
CREATE OR REPLACE FUNCTION ingenium.sp_add_bib_fk_constraints() RETURNS void AS $$
BEGIN

  ALTER TABLE ingenium.bib_bibliography
    ADD CONSTRAINT bib_ag_id_fk  FOREIGN KEY (bib_ag_id)  REFERENCES ingenium.ag_age(ag_id),
    ADD CONSTRAINT bib_ep_id_fk  FOREIGN KEY (bib_ep_id)  REFERENCES ingenium.ep_epoch(ep_id),
    ADD CONSTRAINT bib_pe_id_fk  FOREIGN KEY (bib_pe_id)  REFERENCES ingenium.pe_period(pe_id),
    ADD CONSTRAINT bib_tr_id_fk  FOREIGN KEY (bib_tr_id)  REFERENCES ingenium.tr_tradition(tr_id),
    ADD CONSTRAINT bib_do_id_fk  FOREIGN KEY (bib_do_id)  REFERENCES ingenium.do_domain(do_id),
    ADD CONSTRAINT bib_fi_id_fk  FOREIGN KEY (bib_fi_id)  REFERENCES ingenium.fi_figure(fi_id),
    ADD CONSTRAINT bib_sc_id_fk  FOREIGN KEY (bib_sc_id)  REFERENCES ingenium.sc_score(sc_id),
    ADD CONSTRAINT bib_wo_id_fk  FOREIGN KEY (bib_wo_id)  REFERENCES ingenium.wo_work(wo_id),
    ADD CONSTRAINT bib_pl_id_fk  FOREIGN KEY (bib_pl_id)  REFERENCES ingenium.pl_place(pl_id),
    ADD CONSTRAINT bib_mi_id_fk  FOREIGN KEY (bib_mi_id)  REFERENCES ingenium.mi_meta_invention(mi_id),
    ADD CONSTRAINT bib_st_id_fk  FOREIGN KEY (bib_st_id)  REFERENCES ingenium.st_stream(st_id);

END;
$$ LANGUAGE plpgsql;
