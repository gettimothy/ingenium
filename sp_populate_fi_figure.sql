CREATE OR REPLACE FUNCTION ingenium.populate_fi_figure(debug boolean DEFAULT false) RETURNS integer AS $$
---
--- Significant figures from Murray's inventory.
--- Scores are in sc_score; this table is biographical data only.
--- fi_active_year used where birth/death are uncertain (ancient figures).
--- All years INTEGER; negative = BC.
---
DECLARE
  flag INTEGER;
BEGIN

  INSERT INTO ingenium.fi_figure
    (fi_last_name, fi_first_name, fi_birth_year, fi_birth_moe, fi_death_year, fi_death_moe, fi_active_year, fi_active_moe)
  VALUES

  -- -------------------------------------------------------------------------
  -- WESTERN ART
  -- -------------------------------------------------------------------------
  ('Michelangelo', 'Buonarroti',   1475, 0, 1564, 0, NULL, 0),
  ('Raphael',      'Sanzio',       1483, 0, 1520, 0, NULL, 0),
  ('da Vinci',     'Leonardo',     1452, 0, 1519, 0, NULL, 0),
  ('van Rijn',     'Rembrandt',    1606, 0, 1669, 0, NULL, 0),
  ('Vecellio',     'Tiziano',      1488,10, 1576, 0, NULL, 0),  -- Titian; birth uncertain
  ('Rubens',       'Peter Paul',   1577, 0, 1640, 0, NULL, 0),
  ('Velázquez',    'Diego',        1599, 0, 1660, 0, NULL, 0),
  ('Dürer',        'Albrecht',     1471, 0, 1528, 0, NULL, 0),
  ('Poussin',      'Nicolas',      1594, 0, 1665, 0, NULL, 0),
  ('Bernini',      'Gian Lorenzo', 1598, 0, 1680, 0, NULL, 0),

  -- -------------------------------------------------------------------------
  -- WESTERN MUSIC
  -- -------------------------------------------------------------------------
  ('van Beethoven','Ludwig',       1770, 0, 1827, 0, NULL, 0),
  ('Mozart',       'Wolfgang Amadeus', 1756, 0, 1791, 0, NULL, 0),
  ('Bach',         'Johann Sebastian', 1685, 0, 1750, 0, NULL, 0),
  ('Wagner',       'Richard',      1813, 0, 1883, 0, NULL, 0),
  ('Haydn',        'Joseph',       1732, 0, 1809, 0, NULL, 0),
  ('Brahms',       'Johannes',     1833, 0, 1897, 0, NULL, 0),
  ('Handel',       'George Frideric',  1685, 0, 1759, 0, NULL, 0),
  ('Schubert',     'Franz',        1797, 0, 1828, 0, NULL, 0),
  ('Schumann',     'Robert',       1810, 0, 1856, 0, NULL, 0),
  ('Monteverdi',   'Claudio',      1567, 0, 1643, 0, NULL, 0),
  ('Vivaldi',      'Antonio',      1678, 0, 1741, 0, NULL, 0),
  ('Chopin',       'Frédéric',     1810, 0, 1849, 0, NULL, 0),
  ('Liszt',        'Franz',        1811, 0, 1886, 0, NULL, 0),

  -- -------------------------------------------------------------------------
  -- WESTERN LITERATURE
  -- -------------------------------------------------------------------------
  ('Shakespeare',  'William',      1564, 0, 1616, 0, NULL, 0),
  ('von Goethe',   'Johann Wolfgang', 1749, 0, 1832, 0, NULL, 0),
  ('Alighieri',    'Dante',        1265, 0, 1321, 0, NULL, 0),
  ('Homer',        NULL,           NULL, 0, NULL, 0, -800, 50),  -- floruit only
  ('Virgil',       NULL,             -70, 0,  -19, 0, NULL, 0),
  ('de Cervantes', 'Miguel',       1547, 0, 1616, 0, NULL, 0),
  ('Milton',       'John',         1608, 0, 1674, 0, NULL, 0),
  ('Voltaire',     NULL,           1694, 0, 1778, 0, NULL, 0),   -- pen name only
  ('Dostoevsky',   'Fyodor',       1821, 0, 1881, 0, NULL, 0),
  ('Tolstoy',      'Leo',          1828, 0, 1910, 0, NULL, 0),
  ('Sophocles',    NULL,           -497,10, -406, 5, NULL, 0),
  ('Chaucer',      'Geoffrey',     1343,10, 1400, 0, NULL, 0),

  -- -------------------------------------------------------------------------
  -- WESTERN PHILOSOPHY
  -- -------------------------------------------------------------------------
  ('Aristotle',    NULL,            -384, 0, -322, 0, NULL, 0),
  ('Plato',        NULL,            -428, 5, -348, 5, NULL, 0),
  ('Kant',         'Immanuel',      1724, 0, 1804, 0, NULL, 0),
  ('Descartes',    'René',          1596, 0, 1650, 0, NULL, 0),
  ('Leibniz',      'Gottfried Wilhelm', 1646, 0, 1716, 0, NULL, 0),
  ('Locke',        'John',          1632, 0, 1704, 0, NULL, 0),
  ('Hegel',        'Georg Wilhelm Friedrich', 1770, 0, 1831, 0, NULL, 0),
  ('Hume',         'David',         1711, 0, 1776, 0, NULL, 0),
  ('Aquinas',      'Thomas',        1225, 5, 1274, 0, NULL, 0),
  ('Spinoza',      'Baruch',        1632, 0, 1677, 0, NULL, 0),

  -- -------------------------------------------------------------------------
  -- MATHEMATICS
  -- -------------------------------------------------------------------------
  ('Euler',        'Leonhard',      1707, 0, 1783, 0, NULL, 0),
  ('Gauss',        'Carl Friedrich',1777, 0, 1855, 0, NULL, 0),
  ('Newton',       'Isaac',         1643, 0, 1727, 0, NULL, 0),  -- also Physics
  ('Cauchy',       'Augustin-Louis',1789, 0, 1857, 0, NULL, 0),
  ('Laplace',      'Pierre-Simon',  1749, 0, 1827, 0, NULL, 0),
  ('Riemann',      'Bernhard',      1826, 0, 1866, 0, NULL, 0),
  ('Fermat',       'Pierre de',     1607, 0, 1665, 0, NULL, 0),
  ('Lagrange',     'Joseph-Louis',  1736, 0, 1813, 0, NULL, 0),
  ('Euclid',       NULL,            NULL, 0, NULL, 0, -300, 25), -- floruit only
  ('Archimedes',   NULL,            -287,10, -212,10, NULL, 0),

  -- -------------------------------------------------------------------------
  -- PHYSICS
  -- -------------------------------------------------------------------------
  ('Einstein',     'Albert',        1879, 0, 1955, 0, NULL, 0),
  ('Faraday',      'Michael',       1791, 0, 1867, 0, NULL, 0),
  ('Maxwell',      'James Clerk',   1831, 0, 1879, 0, NULL, 0),
  ('Galilei',      'Galileo',       1564, 0, 1642, 0, NULL, 0),  -- also Astronomy
  ('Rutherford',   'Ernest',        1871, 0, 1937, 0, NULL, 0),

  -- -------------------------------------------------------------------------
  -- ASTRONOMY
  -- -------------------------------------------------------------------------
  ('Kepler',       'Johannes',      1571, 0, 1630, 0, NULL, 0),
  ('Copernicus',   'Nicolaus',      1473, 0, 1543, 0, NULL, 0),
  ('Brahe',        'Tycho',         1546, 0, 1601, 0, NULL, 0),
  ('Herschel',     'William',       1738, 0, 1822, 0, NULL, 0),
  ('Ptolemy',      'Claudius',      NULL, 0, NULL, 0,  127,10), -- floruit ~100-170 AD

  -- -------------------------------------------------------------------------
  -- BIOLOGY
  -- -------------------------------------------------------------------------
  ('Darwin',       'Charles',       1809, 0, 1882, 0, NULL, 0),
  ('Linnaeus',     'Carl',          1707, 0, 1778, 0, NULL, 0),
  ('Harvey',       'William',       1578, 0, 1657, 0, NULL, 0),
  ('Pasteur',      'Louis',         1822, 0, 1895, 0, NULL, 0),
  ('Mendel',       'Gregor',        1822, 0, 1884, 0, NULL, 0),

  -- -------------------------------------------------------------------------
  -- CHEMISTRY
  -- -------------------------------------------------------------------------
  ('Lavoisier',    'Antoine',       1743, 0, 1794, 0, NULL, 0),
  ('Dalton',       'John',          1766, 0, 1844, 0, NULL, 0),
  ('Boyle',        'Robert',        1627, 0, 1691, 0, NULL, 0),
  ('Mendeleev',    'Dmitri',        1834, 0, 1907, 0, NULL, 0),

  -- -------------------------------------------------------------------------
  -- CHINESE ART & LITERATURE
  -- -------------------------------------------------------------------------
  ('Wang',         'Wei',            699, 0,  759, 0, NULL, 0),  -- poet & painter
  ('Du',           'Fu',             712, 0,  770, 0, NULL, 0),
  ('Li',           'Bai',            701, 0,  762, 0, NULL, 0),
  ('Su',           'Shi',           1037, 0, 1101, 0, NULL, 0),  -- Su Dongpo; art & literature
  ('Cao',          'Xueqin',        1715,10, 1763,10, NULL, 0),  -- Dream of the Red Chamber

  -- -------------------------------------------------------------------------
  -- JAPANESE ART
  -- -------------------------------------------------------------------------
  ('Hokusai',      'Katsushika',    1760, 0, 1849, 0, NULL, 0),
  ('Hiroshige',    'Utagawa',       1797, 0, 1858, 0, NULL, 0),
  ('Sesshū',       'Tōyō',          1420, 0, 1506, 0, NULL, 0),

  -- -------------------------------------------------------------------------
  -- ARABIC LITERATURE & PHILOSOPHY
  -- -------------------------------------------------------------------------
  ('al-Mutanabbi', NULL,             915, 0,  965, 0, NULL, 0),
  ('Khayyam',      'Omar',          1048, 5, 1131, 5, NULL, 0),
  ('Ibn Rushd',    NULL,            1126, 0, 1198, 0, NULL, 0),  -- Averroes

  -- -------------------------------------------------------------------------
  -- INDIAN LITERATURE
  -- -------------------------------------------------------------------------
  ('Kalidasa',     NULL,            NULL, 0, NULL, 0,  400, 50), -- floruit ~4th-5th c.
  ('Tagore',       'Rabindranath',  1861, 0, 1941, 0, NULL, 0);

  GET DIAGNOSTICS flag = ROW_COUNT;
  RETURN flag;
END;
$$ LANGUAGE plpgsql;
