CREATE OR REPLACE FUNCTION ingenium.populate_pl_place(debug boolean DEFAULT false) RETURNS integer AS $$
---
--- Key cities associated with significant figures in Murray's inventory.
--- pl_name = historical name as used in the period.
--- pl_modern_name = modern equivalent where different.
---
DECLARE
  flag INTEGER;
BEGIN

  INSERT INTO ingenium.pl_place(pl_name, pl_modern_name, pl_latitude, pl_longitude) VALUES

    -- Greece & Rome
    ('Athens',              NULL,           37.9838,   23.7275),
    ('Alexandria',          NULL,           31.2001,   29.9187),
    ('Rome',                NULL,           41.9028,   12.4964),
    ('Syracuse',            NULL,           37.0755,   15.2866),
    ('Stagira',             NULL,           40.5317,   23.7314),  -- Aristotle's birthplace

    -- Italy
    ('Florence',            NULL,           43.7696,   11.2558),
    ('Venice',              NULL,           45.4408,   12.3155),
    ('Milan',               NULL,           45.4642,    9.1900),
    ('Padua',               NULL,           45.4064,   11.8768),
    ('Pisa',                NULL,           43.7228,   10.4017),
    ('Caprese',             NULL,           43.6370,   11.9820),  -- Michelangelo's birthplace
    ('Vinci',               NULL,           43.7847,   10.9253),  -- Leonardo's birthplace

    -- Germany & Austria
    ('Vienna',              NULL,           48.2082,   16.3738),
    ('Salzburg',            NULL,           47.8095,   13.0550),
    ('Bonn',                NULL,           50.7374,    7.0982),
    ('Leipzig',             NULL,           51.3397,   12.3731),
    ('Eisenach',            NULL,           50.9746,   10.3148),  -- Bach's birthplace
    ('Berlin',              NULL,           52.5200,   13.4050),
    ('Nuremberg',           NULL,           49.4521,   11.0767),
    ('Königsberg',          'Kaliningrad',  54.7104,   20.4522),  -- Kant

    -- England & Scotland
    ('London',              NULL,           51.5074,   -0.1278),
    ('Cambridge',           NULL,           52.2053,    0.1218),
    ('Oxford',              NULL,           51.7520,   -1.2577),
    ('Stratford-upon-Avon', NULL,           52.1917,   -1.7083),  -- Shakespeare
    ('Woolsthorpe',         NULL,           52.7523,   -0.6383),  -- Newton's birthplace
    ('Edinburgh',           NULL,           55.9533,   -3.1883),

    -- France & Netherlands
    ('Paris',               NULL,           48.8566,    2.3522),
    ('Amsterdam',           NULL,           52.3676,    4.9041),
    ('Antwerp',             NULL,           51.2194,    4.4025),
    ('Leiden',              NULL,           52.1601,    4.4970),
    ('The Hague',           NULL,           52.0705,    4.3007),

    -- Spain
    ('Madrid',              NULL,           40.4168,   -3.7038),
    ('Seville',             NULL,           37.3891,   -5.9845),

    -- Islamic world
    ('Baghdad',             NULL,           33.3152,   44.3661),
    ('Constantinople',      'Istanbul',     41.0082,   28.9784),
    ('Córdoba',             NULL,           37.8882,   -4.7794),  -- Averroes
    ('Nishapur',            NULL,           36.2135,   58.7961),  -- Omar Khayyam

    -- China
    ('Chang''an',           'Xi''an',       34.3416,  108.9398),  -- Tang Dynasty capital
    ('Hangzhou',            NULL,           30.2741,  120.1551),  -- Song Dynasty
    ('Beijing',             NULL,           39.9042,  116.4074),

    -- Japan
    ('Kyoto',               NULL,           35.0116,  135.7681),
    ('Edo',                 'Tokyo',        35.6762,  139.6503),

    -- India
    ('Pataliputra',         'Patna',        25.5941,   85.1376),  -- Gupta capital
    ('Ujjain',              NULL,           23.1828,   75.7772);  -- Kalidasa's city

  GET DIAGNOSTICS flag = ROW_COUNT;
  RETURN flag;
END;
$$ LANGUAGE plpgsql;
