-- sp_populate_linking_tables.sql
-- Populates fi__do, fi__ep, fi__pl, and mi__do.
-- All FKs resolved by name lookup.


-- ============================================================
CREATE OR REPLACE FUNCTION ingenium.populate_fi__do(debug boolean DEFAULT false) RETURNS integer AS $$
---
--- Links each figure to their domain(s).
--- Derived from sc_score: if a figure has a score in a domain, they belong to it.
---
DECLARE flag INTEGER;
BEGIN

  INSERT INTO ingenium.fi__do(fi_id, do_id)
  SELECT DISTINCT sc_fi_id, sc_do_id
  FROM   ingenium.sc_score
  ON CONFLICT DO NOTHING;

  GET DIAGNOSTICS flag = ROW_COUNT;
  RETURN flag;
END;
$$ LANGUAGE plpgsql;


-- ============================================================
CREATE OR REPLACE FUNCTION ingenium.populate_fi__ep(debug boolean DEFAULT false) RETURNS integer AS $$
---
--- Links each figure to the epoch(s) in which they were active.
--- A figure's peak active year determines their primary epoch.
--- fi_active_year is used when birth/death are unknown.
---
DECLARE flag INTEGER;
BEGIN

  INSERT INTO ingenium.fi__ep(fi_id, ep_id)
  SELECT DISTINCT
      f.fi_id,
      e.ep_id
  FROM ingenium.fi_figure f
  JOIN ingenium.ep_epoch  e
    ON COALESCE(f.fi_birth_year, f.fi_active_year)
         BETWEEN e.ep_start_year AND COALESCE(e.ep_end_year, 9999)
  ON CONFLICT DO NOTHING;

  GET DIAGNOSTICS flag = ROW_COUNT;
  RETURN flag;
END;
$$ LANGUAGE plpgsql;


-- ============================================================
CREATE OR REPLACE FUNCTION ingenium.populate_fi__pl(debug boolean DEFAULT false) RETURNS integer AS $$
---
--- Links key figures to their primary associated city.
--- A minimal set; expand as data improves.
---
DECLARE flag INTEGER;
BEGIN

  INSERT INTO ingenium.fi__pl(fi_id, pl_id)
  SELECT f.fi_id, p.pl_id
  FROM (VALUES
    -- Western Art
    ('Michelangelo', 'Buonarroti',   'Florence'),
    ('Michelangelo', 'Buonarroti',   'Rome'),
    ('Raphael',      'Sanzio',       'Rome'),
    ('da Vinci',     'Leonardo',     'Florence'),
    ('da Vinci',     'Leonardo',     'Milan'),
    ('van Rijn',     'Rembrandt',    'Amsterdam'),
    ('Rubens',       'Peter Paul',   'Antwerp'),
    ('Velázquez',    'Diego',        'Madrid'),
    ('Dürer',        'Albrecht',     'Nuremberg'),
    ('Bernini',      'Gian Lorenzo', 'Rome'),
    -- Western Music
    ('van Beethoven','Ludwig',       'Vienna'),
    ('van Beethoven','Ludwig',       'Bonn'),
    ('Mozart',       'Wolfgang Amadeus', 'Vienna'),
    ('Mozart',       'Wolfgang Amadeus', 'Salzburg'),
    ('Bach',         'Johann Sebastian','Leipzig'),
    ('Bach',         'Johann Sebastian','Eisenach'),
    ('Handel',       'George Frideric', 'London'),
    ('Haydn',        'Joseph',       'Vienna'),
    ('Brahms',       'Johannes',     'Vienna'),
    -- Western Literature
    ('Shakespeare',  'William',      'London'),
    ('Shakespeare',  'William',      'Stratford-upon-Avon'),
    ('Alighieri',    'Dante',        'Florence'),
    ('Voltaire',     NULL,           'Paris'),
    ('Dostoevsky',   'Fyodor',       'Paris'),
    -- Philosophy
    ('Aristotle',    NULL,           'Athens'),
    ('Plato',        NULL,           'Athens'),
    ('Kant',         'Immanuel',     'Königsberg'),
    ('Descartes',    'René',         'Paris'),
    ('Leibniz',      'Gottfried Wilhelm', 'Berlin'),
    ('Locke',        'John',         'Oxford'),
    ('Hume',         'David',        'Edinburgh'),
    ('Spinoza',      'Baruch',       'Amsterdam'),
    -- Mathematics & Science
    ('Euler',        'Leonhard',     'Berlin'),
    ('Newton',       'Isaac',        'Cambridge'),
    ('Newton',       'Isaac',        'Woolsthorpe'),
    ('Galilei',      'Galileo',      'Pisa'),
    ('Galilei',      'Galileo',      'Padua'),
    ('Kepler',       'Johannes',     'Vienna'),
    ('Lavoisier',    'Antoine',      'Paris'),
    ('Darwin',       'Charles',      'London'),
    ('Pasteur',      'Louis',        'Paris'),
    -- Chinese
    ('Du',           'Fu',           'Chang''an'),
    ('Li',           'Bai',          'Chang''an'),
    ('Su',           'Shi',          'Hangzhou'),
    ('Wang',         'Wei',          'Chang''an'),
    -- Japanese
    ('Hokusai',      'Katsushika',   'Edo'),
    ('Hiroshige',    'Utagawa',      'Edo'),
    -- Arabic
    ('Ibn Rushd',    NULL,           'Córdoba'),
    ('Khayyam',      'Omar',         'Nishapur'),
    -- Indian
    ('Kalidasa',     NULL,           'Ujjain'),
    ('Tagore',       'Rabindranath', 'Hangzhou')   -- placeholder; Tagore/Kolkata not in pl_ yet
  ) AS v(last_name, first_name, city)
  JOIN ingenium.fi_figure f ON f.fi_last_name = v.last_name
                           AND (f.fi_first_name = v.first_name OR (f.fi_first_name IS NULL AND v.first_name IS NULL))
  JOIN ingenium.pl_place  p ON p.pl_name = v.city
  ON CONFLICT DO NOTHING;

  GET DIAGNOSTICS flag = ROW_COUNT;
  RETURN flag;
END;
$$ LANGUAGE plpgsql;


-- ============================================================
CREATE OR REPLACE FUNCTION ingenium.populate_mi__do(debug boolean DEFAULT false) RETURNS integer AS $$
---
--- Links meta-inventions to the domains they most directly enabled.
---
DECLARE flag INTEGER;
BEGIN

  INSERT INTO ingenium.mi__do(mi_id, do_id)
  SELECT m.mi_id, d.do_id
  FROM (VALUES
    ('Writing',                  'Western Literature'),
    ('Writing',                  'Chinese Literature'),
    ('Writing',                  'Arabic Literature'),
    ('Writing',                  'Indian Literature'),
    ('Writing',                  'Western Philosophy'),
    ('Mathematical Notation',    'Mathematics'),
    ('Mathematical Notation',    'Astronomy'),
    ('Arabic Numerals and Algebra', 'Mathematics'),
    ('Arabic Numerals and Algebra', 'Physics'),
    ('Linear Perspective',       'Western Art'),
    ('Polyphony',                'Western Music'),
    ('Equal Temperament',        'Western Music'),
    ('The Printing Press',       'Western Literature'),
    ('The Printing Press',       'Western Philosophy'),
    ('The Printing Press',       'Mathematics'),
    ('The Scientific Method',    'Physics'),
    ('The Scientific Method',    'Astronomy'),
    ('The Scientific Method',    'Biology'),
    ('The Scientific Method',    'Chemistry'),
    ('The Telescope',            'Astronomy'),
    ('The Telescope',            'Physics'),
    ('Calculus',                 'Mathematics'),
    ('Calculus',                 'Physics'),
    ('Calculus',                 'Astronomy'),
    ('Germ Theory',              'Medicine'),
    ('Germ Theory',              'Biology'),
    ('The Steam Engine',         'Technology'),
    ('The Steam Engine',         'Physics')
  ) AS v(invention, domain)
  JOIN ingenium.mi_meta_invention m ON m.mi_name = v.invention
  JOIN ingenium.do_domain         d ON d.do_name  = v.domain
  ON CONFLICT DO NOTHING;

  GET DIAGNOSTICS flag = ROW_COUNT;
  RETURN flag;
END;
$$ LANGUAGE plpgsql;
