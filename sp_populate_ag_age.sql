CREATE OR REPLACE FUNCTION ingenium.populate_ag_age(debug boolean DEFAULT false) RETURNS integer AS $$
---
--- Populate the four historical ages covering Murray's scope: 800 BC - 1950 AD.
---
DECLARE
  flag INTEGER;
BEGIN

  INSERT INTO ingenium.ag_age(ag_name, ag_start_year, ag_start_moe, ag_end_year, ag_end_moe) VALUES
    ('Ancient',      -800, 50,  500, 25),
    ('Medieval',      500, 25, 1400, 10),
    ('Early Modern', 1400,  0, 1700,  0),
    ('Modern',       1700,  0, 1950,  0);

  GET DIAGNOSTICS flag = ROW_COUNT;
  RETURN flag;
END;
$$ LANGUAGE plpgsql;
