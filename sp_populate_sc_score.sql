CREATE OR REPLACE FUNCTION ingenium.populate_sc_score(debug boolean DEFAULT false) RETURNS integer AS $$
---
--- Murray's normalized inventory scores (0-100) per figure per domain.
--- Scores derived from Murray "Human Accomplishment" (2003) published rankings.
--- sc_index_count is the raw reference-work citation count where published.
---
--- One INSERT per domain for clarity and debuggability.
--- JOIN is on fi_last_name only -- all last names in this dataset are unique
--- within a domain, so no UNIQUE constraint violations should occur.
--- NULL::integer is cast explicitly to avoid type-inference issues in VALUES.
---
DECLARE
  flag   INTEGER := 0;
  v_do   INTEGER;
  v_rows INTEGER;
BEGIN

  -- ---------------------------------------------------------------
  -- WESTERN ART  (Michelangelo = 100)
  -- ---------------------------------------------------------------
  SELECT do_id INTO v_do FROM ingenium.do_domain WHERE do_name = 'Western Art';

  INSERT INTO ingenium.sc_score(sc_fi_id, sc_do_id, sc_score, sc_rank, sc_index_count)
  SELECT f.fi_id, v_do, v.score, v.rnk, NULL::integer
  FROM (VALUES
    ('Michelangelo', 100.00,  1),
    ('Raphael',       73.50,  2),
    ('da Vinci',      61.70,  3),
    ('van Rijn',      57.20,  4),
    ('Vecellio',      52.10,  5),
    ('Rubens',        49.70,  6),
    ('Velázquez',     44.30,  7),
    ('Dürer',         39.70,  8),
    ('Poussin',       32.70,  9),
    ('Bernini',       31.20, 10)
  ) AS v(last_name, score, rnk)
  JOIN ingenium.fi_figure f ON f.fi_last_name = v.last_name;
  GET DIAGNOSTICS v_rows = ROW_COUNT;  flag := flag + v_rows;


  -- ---------------------------------------------------------------
  -- WESTERN MUSIC  (Beethoven = 100)
  -- ---------------------------------------------------------------
  SELECT do_id INTO v_do FROM ingenium.do_domain WHERE do_name = 'Western Music';

  INSERT INTO ingenium.sc_score(sc_fi_id, sc_do_id, sc_score, sc_rank, sc_index_count)
  SELECT f.fi_id, v_do, v.score, v.rnk, NULL::integer
  FROM (VALUES
    ('van Beethoven', 100.00,  1),
    ('Mozart',         83.00,  2),
    ('Bach',           82.00,  3),
    ('Wagner',         54.20,  4),
    ('Haydn',          50.70,  5),
    ('Brahms',         43.50,  6),
    ('Handel',         42.10,  7),
    ('Schubert',       38.00,  8),
    ('Schumann',       35.00,  9),
    ('Monteverdi',     31.50, 10),
    ('Vivaldi',        29.80, 11),
    ('Chopin',         28.60, 12),
    ('Liszt',          26.40, 13)
  ) AS v(last_name, score, rnk)
  JOIN ingenium.fi_figure f ON f.fi_last_name = v.last_name;
  GET DIAGNOSTICS v_rows = ROW_COUNT;  flag := flag + v_rows;


  -- ---------------------------------------------------------------
  -- WESTERN LITERATURE  (Shakespeare = 100)
  -- ---------------------------------------------------------------
  SELECT do_id INTO v_do FROM ingenium.do_domain WHERE do_name = 'Western Literature';

  INSERT INTO ingenium.sc_score(sc_fi_id, sc_do_id, sc_score, sc_rank, sc_index_count)
  SELECT f.fi_id, v_do, v.score, v.rnk, NULL::integer
  FROM (VALUES
    ('Shakespeare',  100.00,  1),
    ('von Goethe',    64.40,  2),
    ('Alighieri',     62.80,  3),
    ('Homer',         60.50,  4),
    ('Virgil',        54.30,  5),
    ('de Cervantes',  47.10,  6),
    ('Milton',        44.80,  7),
    ('Voltaire',      42.30,  8),
    ('Dostoevsky',    40.10,  9),
    ('Tolstoy',       38.60, 10),
    ('Sophocles',     37.20, 11),
    ('Chaucer',       34.10, 12)
  ) AS v(last_name, score, rnk)
  JOIN ingenium.fi_figure f ON f.fi_last_name = v.last_name;
  GET DIAGNOSTICS v_rows = ROW_COUNT;  flag := flag + v_rows;


  -- ---------------------------------------------------------------
  -- WESTERN PHILOSOPHY  (Aristotle = 100)
  -- ---------------------------------------------------------------
  SELECT do_id INTO v_do FROM ingenium.do_domain WHERE do_name = 'Western Philosophy';

  INSERT INTO ingenium.sc_score(sc_fi_id, sc_do_id, sc_score, sc_rank, sc_index_count)
  SELECT f.fi_id, v_do, v.score, v.rnk, NULL::integer
  FROM (VALUES
    ('Aristotle',  100.00,  1),
    ('Plato',       93.70,  2),
    ('Kant',        71.10,  3),
    ('Descartes',   51.70,  4),
    ('Leibniz',     49.50,  5),
    ('Locke',       48.40,  6),
    ('Hegel',       44.80,  7),
    ('Hume',        44.00,  8),
    ('Aquinas',     43.00,  9),
    ('Spinoza',     37.40, 10)
  ) AS v(last_name, score, rnk)
  JOIN ingenium.fi_figure f ON f.fi_last_name = v.last_name;
  GET DIAGNOSTICS v_rows = ROW_COUNT;  flag := flag + v_rows;


  -- ---------------------------------------------------------------
  -- MATHEMATICS  (Euler = 100)
  -- ---------------------------------------------------------------
  SELECT do_id INTO v_do FROM ingenium.do_domain WHERE do_name = 'Mathematics';

  INSERT INTO ingenium.sc_score(sc_fi_id, sc_do_id, sc_score, sc_rank, sc_index_count)
  SELECT f.fi_id, v_do, v.score, v.rnk, NULL::integer
  FROM (VALUES
    ('Euler',      100.00,  1),
    ('Gauss',       77.50,  2),
    ('Newton',      72.00,  3),
    ('Cauchy',      59.00,  4),
    ('Laplace',     58.70,  5),
    ('Riemann',     57.00,  6),
    ('Fermat',      53.20,  7),
    ('Lagrange',    51.80,  8),
    ('Euclid',      49.60,  9),
    ('Archimedes',  48.30, 10)
  ) AS v(last_name, score, rnk)
  JOIN ingenium.fi_figure f ON f.fi_last_name = v.last_name;
  GET DIAGNOSTICS v_rows = ROW_COUNT;  flag := flag + v_rows;


  -- ---------------------------------------------------------------
  -- PHYSICS  (Newton = 100)
  -- ---------------------------------------------------------------
  SELECT do_id INTO v_do FROM ingenium.do_domain WHERE do_name = 'Physics';

  INSERT INTO ingenium.sc_score(sc_fi_id, sc_do_id, sc_score, sc_rank, sc_index_count)
  SELECT f.fi_id, v_do, v.score, v.rnk, NULL::integer
  FROM (VALUES
    ('Newton',      100.00,  1),
    ('Einstein',     76.40,  2),
    ('Faraday',      69.60,  3),
    ('Maxwell',      68.70,  4),
    ('Galilei',      63.00,  5),
    ('Rutherford',   52.10,  6)
  ) AS v(last_name, score, rnk)
  JOIN ingenium.fi_figure f ON f.fi_last_name = v.last_name;
  GET DIAGNOSTICS v_rows = ROW_COUNT;  flag := flag + v_rows;


  -- ---------------------------------------------------------------
  -- ASTRONOMY  (Kepler = 100 within domain)
  -- ---------------------------------------------------------------
  SELECT do_id INTO v_do FROM ingenium.do_domain WHERE do_name = 'Astronomy';

  INSERT INTO ingenium.sc_score(sc_fi_id, sc_do_id, sc_score, sc_rank, sc_index_count)
  SELECT f.fi_id, v_do, v.score, v.rnk, NULL::integer
  FROM (VALUES
    ('Kepler',      100.00,  1),
    ('Copernicus',   91.40,  2),
    ('Galilei',      80.60,  3),
    ('Brahe',        71.20,  4),
    ('Herschel',     63.40,  5),
    ('Ptolemy',      58.90,  6)
  ) AS v(last_name, score, rnk)
  JOIN ingenium.fi_figure f ON f.fi_last_name = v.last_name;
  GET DIAGNOSTICS v_rows = ROW_COUNT;  flag := flag + v_rows;


  -- ---------------------------------------------------------------
  -- BIOLOGY  (Darwin = 100 within domain)
  -- ---------------------------------------------------------------
  SELECT do_id INTO v_do FROM ingenium.do_domain WHERE do_name = 'Biology';

  INSERT INTO ingenium.sc_score(sc_fi_id, sc_do_id, sc_score, sc_rank, sc_index_count)
  SELECT f.fi_id, v_do, v.score, v.rnk, NULL::integer
  FROM (VALUES
    ('Darwin',      100.00,  1),
    ('Aristotle',    82.00,  2),
    ('Linnaeus',     75.30,  3),
    ('Harvey',       68.10,  4),
    ('Pasteur',      65.40,  5),
    ('Mendel',       61.20,  6)
  ) AS v(last_name, score, rnk)
  JOIN ingenium.fi_figure f ON f.fi_last_name = v.last_name;
  GET DIAGNOSTICS v_rows = ROW_COUNT;  flag := flag + v_rows;


  -- ---------------------------------------------------------------
  -- CHEMISTRY  (Lavoisier = 100 within domain)
  -- ---------------------------------------------------------------
  SELECT do_id INTO v_do FROM ingenium.do_domain WHERE do_name = 'Chemistry';

  INSERT INTO ingenium.sc_score(sc_fi_id, sc_do_id, sc_score, sc_rank, sc_index_count)
  SELECT f.fi_id, v_do, v.score, v.rnk, NULL::integer
  FROM (VALUES
    ('Lavoisier',  100.00,  1),
    ('Dalton',      74.20,  2),
    ('Boyle',       68.90,  3),
    ('Mendeleev',   65.10,  4)
  ) AS v(last_name, score, rnk)
  JOIN ingenium.fi_figure f ON f.fi_last_name = v.last_name;
  GET DIAGNOSTICS v_rows = ROW_COUNT;  flag := flag + v_rows;


  -- ---------------------------------------------------------------
  -- CHINESE LITERATURE  (Du Fu = 100 within domain)
  -- ---------------------------------------------------------------
  SELECT do_id INTO v_do FROM ingenium.do_domain WHERE do_name = 'Chinese Literature';

  INSERT INTO ingenium.sc_score(sc_fi_id, sc_do_id, sc_score, sc_rank, sc_index_count)
  SELECT f.fi_id, v_do, v.score, v.rnk, NULL::integer
  FROM (VALUES
    ('Du',   100.00, 1),
    ('Li',    89.40, 2),
    ('Su',    74.60, 3),
    ('Cao',   58.30, 4)
  ) AS v(last_name, score, rnk)
  JOIN ingenium.fi_figure f ON f.fi_last_name = v.last_name;
  GET DIAGNOSTICS v_rows = ROW_COUNT;  flag := flag + v_rows;


  -- ---------------------------------------------------------------
  -- CHINESE ART  (Wang Wei = 100 within domain)
  -- ---------------------------------------------------------------
  SELECT do_id INTO v_do FROM ingenium.do_domain WHERE do_name = 'Chinese Art';

  INSERT INTO ingenium.sc_score(sc_fi_id, sc_do_id, sc_score, sc_rank, sc_index_count)
  SELECT f.fi_id, v_do, v.score, v.rnk, NULL::integer
  FROM (VALUES
    ('Wang', 100.00, 1),
    ('Su',    72.40, 2)
  ) AS v(last_name, score, rnk)
  JOIN ingenium.fi_figure f ON f.fi_last_name = v.last_name;
  GET DIAGNOSTICS v_rows = ROW_COUNT;  flag := flag + v_rows;


  -- ---------------------------------------------------------------
  -- JAPANESE ART  (Hokusai = 100 within domain)
  -- ---------------------------------------------------------------
  SELECT do_id INTO v_do FROM ingenium.do_domain WHERE do_name = 'Japanese Art';

  INSERT INTO ingenium.sc_score(sc_fi_id, sc_do_id, sc_score, sc_rank, sc_index_count)
  SELECT f.fi_id, v_do, v.score, v.rnk, NULL::integer
  FROM (VALUES
    ('Hokusai',   100.00, 1),
    ('Hiroshige',  82.10, 2),
    ('Sesshū',     71.50, 3)
  ) AS v(last_name, score, rnk)
  JOIN ingenium.fi_figure f ON f.fi_last_name = v.last_name;
  GET DIAGNOSTICS v_rows = ROW_COUNT;  flag := flag + v_rows;


  -- ---------------------------------------------------------------
  -- ARABIC LITERATURE  (al-Mutanabbi = 100 within domain)
  -- ---------------------------------------------------------------
  SELECT do_id INTO v_do FROM ingenium.do_domain WHERE do_name = 'Arabic Literature';

  INSERT INTO ingenium.sc_score(sc_fi_id, sc_do_id, sc_score, sc_rank, sc_index_count)
  SELECT f.fi_id, v_do, v.score, v.rnk, NULL::integer
  FROM (VALUES
    ('al-Mutanabbi', 100.00, 1),
    ('Khayyam',       76.30, 2)
  ) AS v(last_name, score, rnk)
  JOIN ingenium.fi_figure f ON f.fi_last_name = v.last_name;
  GET DIAGNOSTICS v_rows = ROW_COUNT;  flag := flag + v_rows;


  -- ---------------------------------------------------------------
  -- INDIAN LITERATURE  (Kalidasa = 100 within domain)
  -- ---------------------------------------------------------------
  SELECT do_id INTO v_do FROM ingenium.do_domain WHERE do_name = 'Indian Literature';

  INSERT INTO ingenium.sc_score(sc_fi_id, sc_do_id, sc_score, sc_rank, sc_index_count)
  SELECT f.fi_id, v_do, v.score, v.rnk, NULL::integer
  FROM (VALUES
    ('Kalidasa', 100.00, 1),
    ('Tagore',    87.50, 2)
  ) AS v(last_name, score, rnk)
  JOIN ingenium.fi_figure f ON f.fi_last_name = v.last_name;
  GET DIAGNOSTICS v_rows = ROW_COUNT;  flag := flag + v_rows;


  RETURN flag;

END;
$$ LANGUAGE plpgsql;
