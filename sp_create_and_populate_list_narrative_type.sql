CREATE OR REPLACE FUNCTION ingenium.create_and_populate_list_narrative_type() RETURNS integer AS $$
---
--- Lookup table for narrative entry types.
--- nt_id is a natural key (short mnemonic string).
---
DECLARE
  flag BIGINT;

BEGIN

  DROP TABLE IF EXISTS ingenium.list_narrative_type;

  CREATE TABLE ingenium.list_narrative_type
  (
    nt_id           TEXT  NOT NULL,
    nt_description  TEXT  NOT NULL,
    PRIMARY KEY (nt_id)
  );

  COMMENT ON TABLE  list_narrative_type               IS 'Lookup: types of narrative entries attached to any major entity.';
  COMMENT ON COLUMN list_narrative_type.nt_id         IS 'Short mnemonic key (e.g. BIOGRAPHY, CONTEXT, SIGNIFICANCE).';
  COMMENT ON COLUMN list_narrative_type.nt_description IS 'Human-readable description of the narrative type.';

  INSERT INTO ingenium.list_narrative_type(nt_id, nt_description) VALUES
    ('BIOGRAPHY',    'Biographical narrative about a figure'),
    ('CONTEXT',      'Historical or cultural context for an entity'),
    ('SIGNIFICANCE', 'Explanation of why this entity matters'),
    ('METHODOLOGY',  'Description of Murray''s scoring or analytical method as applied here'),
    ('SYNOPSIS',     'Brief descriptive summary');


  SELECT reltuples::bigint INTO flag
  FROM   pg_class
  WHERE  oid = 'ingenium.list_narrative_type'::regclass;

  RETURN flag;

END;
$$ LANGUAGE plpgsql;
