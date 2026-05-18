CREATE OR REPLACE FUNCTION ingenium.create_n_narrative(debug boolean DEFAULT false) RETURNS integer AS $$
---
--- Narrative entries: longer-form text attached to any major entity.
--- FKs to entity tables are added via ALTER TABLE after all tables exist.
--- This decouples n_narrative creation from table creation order.
---
DECLARE
  flag BIGINT;

BEGIN

  DROP TABLE IF EXISTS ingenium.n_narrative;

  CREATE TABLE ingenium.n_narrative
  (
    n_id      INTEGER NOT NULL GENERATED ALWAYS AS IDENTITY,
    n_nt_id   TEXT    NOT NULL REFERENCES ingenium.list_narrative_type(nt_id),
    n_text    TEXT    NOT NULL,

    -- nullable FKs added after all tables exist via sp_add_narrative_fk_constraints()
    n_ag_id   INTEGER,
    n_ep_id   INTEGER,
    n_pe_id   INTEGER,
    n_tr_id   INTEGER,
    n_do_id   INTEGER,
    n_fi_id   INTEGER,
    n_sc_id   INTEGER,
    n_wo_id   INTEGER,
    n_pl_id   INTEGER,
    n_mi_id   INTEGER,
    n_st_id   INTEGER,

    PRIMARY KEY (n_id)
  );

  COMMENT ON TABLE  n_narrative         IS 'Narrative entries. Each row linked to one major entity via its nullable FK.';
  COMMENT ON COLUMN n_narrative.n_nt_id IS 'Narrative type. FK to list_narrative_type.';
  COMMENT ON COLUMN n_narrative.n_text  IS 'The narrative text content.';

  SELECT reltuples::bigint INTO flag
  FROM   pg_class
  WHERE  oid = 'ingenium.n_narrative'::regclass;

  RETURN flag;

END;
$$ LANGUAGE plpgsql;


-- ----------------------------------------------------------------
-- Add FK constraints after all tables exist.
-- ----------------------------------------------------------------
CREATE OR REPLACE FUNCTION ingenium.sp_add_narrative_fk_constraints() RETURNS void AS $$
BEGIN

  ALTER TABLE ingenium.n_narrative
    ADD CONSTRAINT n_ag_id_fk  FOREIGN KEY (n_ag_id)  REFERENCES ingenium.ag_age(ag_id),
    ADD CONSTRAINT n_ep_id_fk  FOREIGN KEY (n_ep_id)  REFERENCES ingenium.ep_epoch(ep_id),
    ADD CONSTRAINT n_pe_id_fk  FOREIGN KEY (n_pe_id)  REFERENCES ingenium.pe_period(pe_id),
    ADD CONSTRAINT n_tr_id_fk  FOREIGN KEY (n_tr_id)  REFERENCES ingenium.tr_tradition(tr_id),
    ADD CONSTRAINT n_do_id_fk  FOREIGN KEY (n_do_id)  REFERENCES ingenium.do_domain(do_id),
    ADD CONSTRAINT n_fi_id_fk  FOREIGN KEY (n_fi_id)  REFERENCES ingenium.fi_figure(fi_id),
    ADD CONSTRAINT n_sc_id_fk  FOREIGN KEY (n_sc_id)  REFERENCES ingenium.sc_score(sc_id),
    ADD CONSTRAINT n_wo_id_fk  FOREIGN KEY (n_wo_id)  REFERENCES ingenium.wo_work(wo_id),
    ADD CONSTRAINT n_pl_id_fk  FOREIGN KEY (n_pl_id)  REFERENCES ingenium.pl_place(pl_id),
    ADD CONSTRAINT n_mi_id_fk  FOREIGN KEY (n_mi_id)  REFERENCES ingenium.mi_meta_invention(mi_id),
    ADD CONSTRAINT n_st_id_fk  FOREIGN KEY (n_st_id)  REFERENCES ingenium.st_stream(st_id);

END;
$$ LANGUAGE plpgsql;
