CREATE OR REPLACE FUNCTION ingenium.populate_tr_tradition(debug boolean DEFAULT false) RETURNS integer AS $$
---
--- Murray's five cultural traditions plus a Science tradition.
--- Science is tracked separately because its figures cross cultural boundaries.
---
DECLARE
  flag INTEGER;
BEGIN

  INSERT INTO ingenium.tr_tradition(tr_name, tr_description) VALUES
    ('Western',  'Western European and its successor civilizations. Covers art, music, literature, and philosophy.'),
    ('Science',  'Natural sciences and mathematics. Figures are predominantly Western post-1500 but the tradition is cross-cultural.'),
    ('Chinese',  'Chinese civilization. Covers art and literature.'),
    ('Japanese', 'Japanese civilization. Covers visual art.'),
    ('Arabic',   'Arabic and Islamic civilization. Covers literature and philosophy.'),
    ('Indian',   'Indian civilization. Covers literature.');

  GET DIAGNOSTICS flag = ROW_COUNT;
  RETURN flag;
END;
$$ LANGUAGE plpgsql;


CREATE OR REPLACE FUNCTION ingenium.populate_do_domain(debug boolean DEFAULT false) RETURNS integer AS $$
---
--- Murray's domains within each tradition.
--- FKs resolved by tradition name lookup.
---
DECLARE
  flag        INTEGER;
  v_western   INTEGER;
  v_science   INTEGER;
  v_chinese   INTEGER;
  v_japanese  INTEGER;
  v_arabic    INTEGER;
  v_indian    INTEGER;
BEGIN

  SELECT tr_id INTO v_western  FROM ingenium.tr_tradition WHERE tr_name = 'Western';
  SELECT tr_id INTO v_science  FROM ingenium.tr_tradition WHERE tr_name = 'Science';
  SELECT tr_id INTO v_chinese  FROM ingenium.tr_tradition WHERE tr_name = 'Chinese';
  SELECT tr_id INTO v_japanese FROM ingenium.tr_tradition WHERE tr_name = 'Japanese';
  SELECT tr_id INTO v_arabic   FROM ingenium.tr_tradition WHERE tr_name = 'Arabic';
  SELECT tr_id INTO v_indian   FROM ingenium.tr_tradition WHERE tr_name = 'Indian';

  INSERT INTO ingenium.do_domain(do_tr_id, do_name, do_description) VALUES

    -- Western
    (v_western, 'Western Art',        'Painting, sculpture, and graphic arts of the Western tradition.'),
    (v_western, 'Western Music',      'Composed music of the Western tradition (excludes folk and popular).'),
    (v_western, 'Western Literature', 'Poetry, drama, and prose fiction of the Western tradition.'),
    (v_western, 'Western Philosophy', 'Systematic philosophy of the Western tradition.'),

    -- Science
    (v_science, 'Astronomy',    'Study of celestial objects, space, and the universe.'),
    (v_science, 'Biology',      'Study of living organisms and life processes.'),
    (v_science, 'Chemistry',    'Study of matter, its properties, and transformations.'),
    (v_science, 'Earth Sciences','Geology, meteorology, and the physical sciences of the Earth.'),
    (v_science, 'Mathematics',  'Pure and applied mathematics.'),
    (v_science, 'Medicine',     'The science and practice of medicine.'),
    (v_science, 'Physics',      'Study of matter, energy, and the fundamental forces of nature.'),
    (v_science, 'Technology',   'Invention and engineering; closely related to Murray''s meta-inventions.'),

    -- Non-Western
    (v_chinese,  'Chinese Art',        'Visual arts of the Chinese tradition.'),
    (v_chinese,  'Chinese Literature', 'Poetry and prose of the Chinese tradition.'),
    (v_japanese, 'Japanese Art',       'Visual arts of the Japanese tradition.'),
    (v_arabic,   'Arabic Literature',  'Poetry and prose of the Arabic and Islamic traditions.'),
    (v_indian,   'Indian Literature',  'Poetry and prose of the Indian tradition, primarily in Sanskrit.');

  GET DIAGNOSTICS flag = ROW_COUNT;
  RETURN flag;
END;
$$ LANGUAGE plpgsql;
