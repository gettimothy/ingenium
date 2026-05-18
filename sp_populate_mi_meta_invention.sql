CREATE OR REPLACE FUNCTION ingenium.populate_mi_meta_invention(debug boolean DEFAULT false) RETURNS integer AS $$
---
--- Murray's meta-inventions: enabling discoveries that unlocked cascades
--- of further accomplishment. Dates are approximate.
---
DECLARE
  flag INTEGER;
BEGIN

  INSERT INTO ingenium.mi_meta_invention(mi_name, mi_year, mi_year_moe, mi_description) VALUES

    ('Writing',
     -3000, 500,
     'The invention of written language. Enabled the accumulation and transmission of knowledge across generations.'),

    ('Mathematical Notation',
     -2500, 500,
     'Positional number systems and symbolic notation. Enabled abstract mathematical reasoning beyond counting.'),

    ('Arabic Numerals and Algebra',
      820, 30,
     'Positional decimal notation and algebraic methods, systematized by al-Khwarizmi. Enabled practical computation at scale.'),

    ('Linear Perspective',
      1420, 10,
     'Geometric system for representing three-dimensional space on a flat surface. Developed by Brunelleschi; transformed Western visual art.'),

    ('Polyphony',
      900, 50,
     'The simultaneous combination of independent melodic lines. Foundation of all subsequent Western composed music.'),

    ('The Printing Press',
      1450, 5,
     'Gutenberg''s movable-type press. Enabled mass reproduction of texts and dramatically accelerated the diffusion of knowledge.'),

    ('The Scientific Method',
      1620, 30,
     'Systematic empirical investigation: hypothesis, experiment, observation, replication. Codified by Bacon and Galileo.'),

    ('The Telescope',
      1608, 2,
     'Optical instrument for observing distant objects. Transformed astronomy and the human sense of cosmic scale.'),

    ('Calculus',
      1670, 5,
     'Independently developed by Newton and Leibniz. Provided the mathematical language for physics and all quantitative science.'),

    ('Equal Temperament',
      1722, 10,
     'Tuning system dividing the octave into 12 equal semitones. Demonstrated by Bach''s Well-Tempered Clavier; enabled modulation across all keys.'),

    ('The Steam Engine',
      1769, 5,
     'Watt''s efficient steam engine. Meta-invention for technology and industry; indirectly shaped the conditions for modern science.'),

    ('Germ Theory',
      1860, 10,
     'Pasteur and Koch''s demonstration that infectious diseases are caused by microorganisms. Transformed medicine.');

  GET DIAGNOSTICS flag = ROW_COUNT;
  RETURN flag;
END;
$$ LANGUAGE plpgsql;
