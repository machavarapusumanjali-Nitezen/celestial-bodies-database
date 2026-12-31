
--table:galaxy

INSERT INTO galaxy (galaxy_id, name, description)
VALUES
(1, 'milky way', 'our home galaxy'),
(2, 'andromeda', 'neighboring galaxy'),
(3, 'triangulum', 'triangulum galaxy'),
(4, 'whirlpool', 'whirlpool galaxy'),
(5, 'sombrero', 'sombrero galaxy');




--table stars


INSERT INTO stars (name, star_id, galaxy_id)
VALUES
('sun', 1, 1),
('sirius', 2, 1),
('proxima centauri', 3, 1),
('vega', 4, 1),
('Betelgeuse', 5, 1),
('Andromeda Star A', 6, 2),
('Andromeda Star B', 7, 2),
('Triangulum Star A', 8, 3),
('Whirlpool Star A', 9, 4),
('Sombrero Star A', 10, 5);



--table planet


INSERT INTO planet (planet_id, name, star_id)
VALUES
(1, 'mercury', 1),
(2, 'venus', 1),
(3, 'earth', 1),
(4, 'mars', 1),
(5, 'jupiter', 1),
(6, 'saturn', 1),
(7, 'uranus', 1),
(8, 'neptune', 1),
(9, 'proxima b', 3),
(10, 'proxima d', 3);



--table: moon


INSERT INTO moon (moon_id, name, planet_id)
VALUES
(1, 'Moon', 3),
(2, 'Phobos', 4),
(3, 'Deimos', 4),
(4, 'Io', 5),
(5, 'Europa', 5),
(6, 'Ganymede', 5),
(7, 'Callisto', 5),
(8, 'Amalthea', 5),
(9, 'Mimas', 6),
(10, 'Enceladus', 6),
(11, 'Tethys', 6),
(12, 'Dione', 6),
(13, 'Rhea', 6),
(14, 'Titan', 6),
(15, 'Iapetus', 6),
(16, 'Miranda', 7),
(17, 'Ariel', 7),
(18, 'Umbriel', 7),
(19, 'Titania', 7),
(20, 'Oberon', 7);