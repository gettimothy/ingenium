CREATE OR REPLACE FUNCTION ingenium.populate_ep_epoch(debug boolean DEFAULT false) RETURNS integer AS $$
---
--- Populate epochs. FKs resolved by name lookup -- no hardcoded IDs.
---
DECLARE
  flag INTEGER;
  v_ancient      INTEGER;
  v_medieval     INTEGER;
  v_early_modern INTEGER;
  v_modern       INTEGER;
BEGIN

  SELECT ag_id INTO v_ancient      FROM ingenium.ag_age WHERE ag_name = 'Ancient';
  SELECT ag_id INTO v_medieval     FROM ingenium.ag_age WHERE ag_name = 'Medieval';
  SELECT ag_id INTO v_early_modern FROM ingenium.ag_age WHERE ag_name = 'Early Modern';
  SELECT ag_id INTO v_modern       FROM ingenium.ag_age WHERE ag_name = 'Modern';

  INSERT INTO ingenium.ep_epoch(ep_ag_id, ep_name, ep_start_year, ep_start_moe, ep_end_year, ep_end_moe) VALUES

    -- Ancient
    (v_ancient,      'Classical Antiquity',     -800, 50,  -31,  0),
    (v_ancient,      'Roman Imperial',           -31,  0,  476,  0),
    (v_ancient,      'Late Antiquity',           300, 25,  600, 25),

    -- Medieval
    (v_medieval,     'Early Medieval',           600,  0, 1000,  0),
    (v_medieval,     'Islamic Golden Age',       750, 25, 1258, 10),
    (v_medieval,     'Tang Dynasty',             618,  0,  907,  0),
    (v_medieval,     'High Medieval',           1000,  0, 1300,  0),
    (v_medieval,     'Late Medieval',           1300,  0, 1400,  0),

    -- Early Modern
    (v_early_modern, 'Renaissance',             1400,  0, 1600,  0),
    (v_early_modern, 'Baroque',                 1600,  0, 1700,  0),

    -- Modern
    (v_modern,       'Enlightenment',           1650, 25, 1800,  0),
    (v_modern,       'Classical and Romantic',  1750,  0, 1850,  0),
    (v_modern,       'Victorian',               1837,  0, 1901,  0),
    (v_modern,       'Modernist',               1890,  0, 1950,  0);

  GET DIAGNOSTICS flag = ROW_COUNT;
  RETURN flag;
END;
$$ LANGUAGE plpgsql;
