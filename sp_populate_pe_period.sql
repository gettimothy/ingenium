CREATE OR REPLACE FUNCTION ingenium.populate_pe_period(debug boolean DEFAULT false) RETURNS integer AS $$
---
--- Populate periods. FKs resolved by epoch name lookup -- no hardcoded IDs.
---
DECLARE
  flag INTEGER;
BEGIN

  INSERT INTO ingenium.pe_period(pe_ep_id, pe_name, pe_start_year, pe_start_moe, pe_end_year, pe_end_moe)

    -- Classical Antiquity
    SELECT ep_id, 'Golden Age of Athens',     -480, 10, -404,  0 FROM ingenium.ep_epoch WHERE ep_name = 'Classical Antiquity'
    UNION ALL
    SELECT ep_id, 'Hellenistic',              -323,  0,  -31,  0 FROM ingenium.ep_epoch WHERE ep_name = 'Classical Antiquity'
    UNION ALL
    SELECT ep_id, 'Roman Republic',           -509,  0,  -27,  0 FROM ingenium.ep_epoch WHERE ep_name = 'Classical Antiquity'

    -- Roman Imperial
    UNION ALL
    SELECT ep_id, 'Pax Romana',               -27,  0,  180,  0 FROM ingenium.ep_epoch WHERE ep_name = 'Roman Imperial'
    UNION ALL
    SELECT ep_id, 'Late Roman',               180,  0,  476,  0 FROM ingenium.ep_epoch WHERE ep_name = 'Roman Imperial'

    -- Islamic Golden Age
    UNION ALL
    SELECT ep_id, 'Abbasid Caliphate',        750,  0, 1258,  0 FROM ingenium.ep_epoch WHERE ep_name = 'Islamic Golden Age'

    -- Tang Dynasty
    UNION ALL
    SELECT ep_id, 'High Tang',                712,  0,  756,  0 FROM ingenium.ep_epoch WHERE ep_name = 'Tang Dynasty'

    -- High Medieval
    UNION ALL
    SELECT ep_id, 'Scholastic',              1100, 25, 1350, 25 FROM ingenium.ep_epoch WHERE ep_name = 'High Medieval'
    UNION ALL
    SELECT ep_id, 'Gothic',                  1140,  0, 1400,  0 FROM ingenium.ep_epoch WHERE ep_name = 'High Medieval'

    -- Renaissance
    UNION ALL
    SELECT ep_id, 'Florentine Renaissance',  1400,  0, 1500,  0 FROM ingenium.ep_epoch WHERE ep_name = 'Renaissance'
    UNION ALL
    SELECT ep_id, 'High Renaissance',        1490,  0, 1527,  0 FROM ingenium.ep_epoch WHERE ep_name = 'Renaissance'
    UNION ALL
    SELECT ep_id, 'Northern Renaissance',    1450,  0, 1600,  0 FROM ingenium.ep_epoch WHERE ep_name = 'Renaissance'

    -- Baroque
    UNION ALL
    SELECT ep_id, 'Italian Baroque',         1600,  0, 1700,  0 FROM ingenium.ep_epoch WHERE ep_name = 'Baroque'
    UNION ALL
    SELECT ep_id, 'Dutch Golden Age',        1588,  0, 1672,  0 FROM ingenium.ep_epoch WHERE ep_name = 'Baroque'

    -- Enlightenment
    UNION ALL
    SELECT ep_id, 'Scientific Revolution',   1543,  0, 1687,  0 FROM ingenium.ep_epoch WHERE ep_name = 'Enlightenment'
    UNION ALL
    SELECT ep_id, 'French Enlightenment',    1715,  0, 1789,  0 FROM ingenium.ep_epoch WHERE ep_name = 'Enlightenment'

    -- Classical and Romantic
    UNION ALL
    SELECT ep_id, 'Viennese Classical',      1750,  0, 1827,  0 FROM ingenium.ep_epoch WHERE ep_name = 'Classical and Romantic'
    UNION ALL
    SELECT ep_id, 'Romantic',                1815,  0, 1900,  0 FROM ingenium.ep_epoch WHERE ep_name = 'Classical and Romantic'

    -- Modernist
    UNION ALL
    SELECT ep_id, 'Belle Époque',            1871,  0, 1914,  0 FROM ingenium.ep_epoch WHERE ep_name = 'Modernist'
    UNION ALL
    SELECT ep_id, 'Interwar',                1918,  0, 1939,  0 FROM ingenium.ep_epoch WHERE ep_name = 'Modernist';

  GET DIAGNOSTICS flag = ROW_COUNT;
  RETURN flag;
END;
$$ LANGUAGE plpgsql;
