CREATE OR REPLACE FUNCTION ingenium.create_and_populate_list_bibliography_entry_type() RETURNS integer AS $$
---
--- Lookup table for bibliography entry types.
--- bet_id is a natural key (short mnemonic string).
---
DECLARE
  flag BIGINT;

BEGIN

  DROP TABLE IF EXISTS ingenium.list_bibliography_entry_type;

  CREATE TABLE ingenium.list_bibliography_entry_type
  (
    bet_id          TEXT  NOT NULL,
    bet_description TEXT  NOT NULL,
    PRIMARY KEY (bet_id)
  );

  COMMENT ON TABLE  list_bibliography_entry_type                IS 'Lookup: types of bibliography entries attached to any major entity.';
  COMMENT ON COLUMN list_bibliography_entry_type.bet_id         IS 'Short mnemonic key (e.g. HYPERLINK, ETYMOLOGY, SYNOPSIS).';
  COMMENT ON COLUMN list_bibliography_entry_type.bet_description IS 'Human-readable description of the entry type.';

  INSERT INTO ingenium.list_bibliography_entry_type(bet_id, bet_description) VALUES
    ('HYPERLINK',  'A URL linking to an external resource'),
    ('ETYMOLOGY',  'Origin and meaning of the name'),
    ('SYNOPSIS',   'Brief summary or overview'),
    ('CITATION',   'Formal bibliographic citation (book, article, paper)'),
    ('NOTE',       'General free-text note'),
    ('IMAGE',      'URL of an illustrative image');


  SELECT reltuples::bigint INTO flag
  FROM   pg_class
  WHERE  oid = 'ingenium.list_bibliography_entry_type'::regclass;

  RETURN flag;

END;
$$ LANGUAGE plpgsql;
