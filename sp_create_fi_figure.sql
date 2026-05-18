CREATE OR REPLACE FUNCTION ingenium.create_fi_figure(debug boolean DEFAULT false) RETURNS integer AS $$
---
--- A significant figure in Murray's inventory.
--- Birth/death years use the INTEGER year convention (negative = BC).
--- fi_active_year covers figures whose birth/death are unknown but
--- whose floruit (period of activity) is documented.
---
DECLARE
  flag BIGINT;

BEGIN

  DROP TABLE IF EXISTS ingenium.fi_figure;

  CREATE TABLE ingenium.fi_figure
  (
    fi_id             INTEGER NOT NULL GENERATED ALWAYS AS IDENTITY,
    fi_last_name      TEXT    NOT NULL,
    fi_first_name     TEXT,
    fi_birth_year     INTEGER,
    fi_birth_moe      INTEGER NOT NULL DEFAULT 0,
    fi_death_year     INTEGER,
    fi_death_moe      INTEGER NOT NULL DEFAULT 0,
    fi_active_year    INTEGER,                    -- floruit year, if birth/death unknown
    fi_active_moe     INTEGER NOT NULL DEFAULT 0,
    fi_notes          TEXT,
    PRIMARY KEY (fi_id)
  );

  COMMENT ON TABLE  fi_figure                IS 'A significant figure (person) in Murray''s inventory of human accomplishment.';
  COMMENT ON COLUMN fi_figure.fi_birth_year  IS 'Year of birth. Negative = BC. NULL if unknown.';
  COMMENT ON COLUMN fi_figure.fi_birth_moe   IS 'Margin of error on fi_birth_year, plus or minus years.';
  COMMENT ON COLUMN fi_figure.fi_death_year  IS 'Year of death. Negative = BC. NULL if unknown.';
  COMMENT ON COLUMN fi_figure.fi_death_moe   IS 'Margin of error on fi_death_year, plus or minus years.';
  COMMENT ON COLUMN fi_figure.fi_active_year IS 'Floruit (peak activity) year. Used when birth and death years are unknown.';
  COMMENT ON COLUMN fi_figure.fi_active_moe  IS 'Margin of error on fi_active_year, plus or minus years.';
  COMMENT ON COLUMN fi_figure.fi_notes       IS 'Free-text notes. Candidate for migration to bib_bibliography or n_narrative.';


  SELECT reltuples::bigint INTO flag
  FROM   pg_class
  WHERE  oid = 'ingenium.fi_figure'::regclass;

  RETURN flag;

END;
$$ LANGUAGE plpgsql;
