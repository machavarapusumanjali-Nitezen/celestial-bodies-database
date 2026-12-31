
-- =====================================================
-- CELESTIAL BODIES DATABASE
-- 35 SQL QUERIES
-- Database: PostgreSQL
-- =====================================================


-- SECTION 1: BASIC SELECT QUERIES


-- Q1. Display all galaxies.
SELECT * FROM galaxy;


-- Q2. Display all stars.
SELECT * FROM stars;


-- Q3. Display all planets.
SELECT * FROM planet;


-- Q4. Display all moons.
SELECT * FROM moon;


-- Q5. Display all planets belonging to the Sun.
SELECT * FROM planet
WHERE star_id = 1;


-- SECTION 2: FILTERING AND JOINS


-- Q6. Display all stars along with their galaxy names.
SELECT stars.name, galaxy.name
FROM stars
JOIN galaxy
ON stars.galaxy_id = galaxy.galaxy_id;


-- Q7. Display planet names along with their star names.
SELECT planet.name, stars.name
FROM planet
JOIN stars
ON planet.star_id = stars.star_id;


-- Q8. Display moon names along with their planet names.
SELECT moon.name, planet.name
FROM moon
JOIN planet
ON moon.planet_id = planet.planet_id;


-- Q9. Display all planets and their moons,
-- including planets without moons.
SELECT planet.name, moon.name
FROM planet
LEFT JOIN moon
ON planet.planet_id = moon.planet_id;


-- Q10. Display stars belonging to the Milky Way.
SELECT stars.name, galaxy.name
FROM stars
JOIN galaxy
ON stars.galaxy_id = galaxy.galaxy_id
WHERE galaxy.name = 'milky way';


-- SECTION 3: AGGREGATE FUNCTIONS


-- Q11. Find the total number of galaxies.
SELECT COUNT(*) FROM galaxy;


-- Q12. Find the total number of stars.
SELECT COUNT(*) FROM stars;


-- Q13. Find the total number of planets.
SELECT COUNT(*) FROM planet;


-- Q14. Find the total number of moons.
SELECT COUNT(*) FROM moon;


-- Q15. Count the number of stars in each galaxy.
SELECT galaxy.name, COUNT(stars.star_id)
FROM galaxy
LEFT JOIN stars
ON galaxy.galaxy_id = stars.galaxy_id
GROUP BY galaxy.galaxy_id, galaxy.name;


-- Q16. Count the number of planets belonging to each star.
SELECT stars.name, COUNT(planet.planet_id)
FROM stars
LEFT JOIN planet
ON stars.star_id = planet.star_id
GROUP BY stars.star_id, stars.name;


-- Q17. Count the number of moons belonging to each planet.
SELECT planet.name, COUNT(moon.moon_id)
FROM planet
LEFT JOIN moon
ON planet.planet_id = moon.planet_id
GROUP BY planet.planet_id, planet.name;


-- SECTION 4: GROUP BY AND HAVING


-- Q18. Display galaxies having more than one star.
SELECT galaxy.name, COUNT(stars.star_id)
FROM galaxy
JOIN stars
ON galaxy.galaxy_id = stars.galaxy_id
GROUP BY galaxy.galaxy_id, galaxy.name
HAVING COUNT(stars.star_id) > 1;


-- Q19. Display planets that have at least one moon.
SELECT planet.name, COUNT(moon.moon_id)
FROM planet
JOIN moon
ON planet.planet_id = moon.planet_id
GROUP BY planet.planet_id, planet.name;


-- Q20. Display planets that do not have any moons.
SELECT planet.name
FROM planet
LEFT JOIN moon
ON planet.planet_id = moon.planet_id
WHERE moon.moon_id IS NULL;


-- Q21. Display stars that do not have any planets.
SELECT stars.name
FROM stars
LEFT JOIN planet
ON stars.star_id = planet.star_id
WHERE planet.planet_id IS NULL;


-- SECTION 5: SUBQUERIES


-- Q22. Display stars belonging to galaxies
-- that contain more than one star.
SELECT name
FROM stars
WHERE galaxy_id IN (
    SELECT galaxy_id
    FROM stars
    GROUP BY galaxy_id
    HAVING COUNT(*) > 1
);


-- Q23. Display stars having more planets
-- than the average number of planets per star.
SELECT stars.name
FROM stars
WHERE (
    SELECT COUNT(*)
    FROM planet
    WHERE planet.star_id = stars.star_id
) > (
    SELECT AVG(planet_count)
    FROM (
        SELECT COUNT(planet.planet_id) AS planet_count
        FROM stars
        LEFT JOIN planet
        ON stars.star_id = planet.star_id
        GROUP BY stars.star_id
    ) AS star_planet_counts
);


-- Q24. Display the planet or planets having
-- the maximum number of moons.
SELECT planet.name, COUNT(moon.moon_id)
FROM planet
LEFT JOIN moon
ON planet.planet_id = moon.planet_id
GROUP BY planet.planet_id, planet.name
HAVING COUNT(moon.moon_id) = (
    SELECT MAX(moon_count)
    FROM (
        SELECT COUNT(moon_id) AS moon_count
        FROM moon
        GROUP BY planet_id
    ) AS moon_counts
);


-- Q25. Display galaxies that do not contain any stars.
SELECT galaxy.name
FROM galaxy
LEFT JOIN stars
ON galaxy.galaxy_id = stars.galaxy_id
WHERE stars.star_id IS NULL;


-- SECTION 6: ADVANCED SQL QUERIES


-- Q26. Find the galaxy having the highest number of planets.
SELECT galaxy.name, COUNT(planet.planet_id)
FROM galaxy
JOIN stars
ON galaxy.galaxy_id = stars.galaxy_id
JOIN planet
ON stars.star_id = planet.star_id
GROUP BY galaxy.galaxy_id, galaxy.name
HAVING COUNT(planet.planet_id) = (
    SELECT MAX(planet_count)
    FROM (
        SELECT COUNT(planet.planet_id) AS planet_count
        FROM galaxy
        LEFT JOIN stars
        ON galaxy.galaxy_id = stars.galaxy_id
        LEFT JOIN planet
        ON stars.star_id = planet.star_id
        GROUP BY galaxy.galaxy_id
    ) AS galaxy_planet_counts
);


-- Q27. Display stars having exactly one planet.
SELECT stars.name, planet.name
FROM stars
JOIN planet
ON stars.star_id = planet.star_id
WHERE stars.star_id IN (
    SELECT star_id
    FROM planet
    GROUP BY star_id
    HAVING COUNT(*) = 1
);


-- Q28. Display planets having more than three moons.
SELECT planet.name, COUNT(moon.moon_id)
FROM planet
JOIN moon
ON planet.planet_id = moon.planet_id
GROUP BY planet.planet_id, planet.name
HAVING COUNT(moon.moon_id) > 3;


-- Q29. Find the average number of planets per star
-- in each galaxy.
SELECT g.name,
       COUNT(p.planet_id) / COUNT(DISTINCT s.star_id)
FROM galaxy g
LEFT JOIN stars s
ON g.galaxy_id = s.galaxy_id
LEFT JOIN planet p
ON s.star_id = p.star_id
GROUP BY g.name;


-- Q30. Display the star or stars having
-- the maximum number of planets.
SELECT stars.name, COUNT(planet.planet_id)
FROM stars
LEFT JOIN planet
ON stars.star_id = planet.star_id
GROUP BY stars.star_id, stars.name
HAVING COUNT(planet.planet_id) = (
    SELECT MAX(planet_count)
    FROM (
        SELECT COUNT(planet.planet_id) AS planet_count
        FROM stars
        LEFT JOIN planet
        ON stars.star_id = planet.star_id
        GROUP BY stars.star_id
    ) AS star_planet_counts
);


-- Q31. Classify planets based on their number of moons.
SELECT planet.name,
       COUNT(moon.moon_id),
       CASE
           WHEN COUNT(moon.moon_id) = 0 THEN 'No Moons'
           WHEN COUNT(moon.moon_id) <= 2 THEN 'Few'
           WHEN COUNT(moon.moon_id) <= 5 THEN 'Moderate'
           ELSE 'Many'
       END AS moon_classification
FROM planet
LEFT JOIN moon
ON planet.planet_id = moon.planet_id
GROUP BY planet.planet_id, planet.name;


-- Q32. Find duplicate galaxy names.
SELECT name, COUNT(*)
FROM galaxy
GROUP BY name
HAVING COUNT(*) > 1;


-- Q33. Rank all stars based on their number of planets.
SELECT stars.name,
       COUNT(planet.planet_id) AS planet_count,
       DENSE_RANK() OVER (
           ORDER BY COUNT(planet.planet_id) DESC
       ) AS star_rank
FROM stars
LEFT JOIN planet
ON stars.star_id = planet.star_id
GROUP BY stars.star_id, stars.name;


-- Q34. Display planets having more moons
-- than the average number of moons per planet.
SELECT planet.name, COUNT(moon.moon_id)
FROM planet
LEFT JOIN moon
ON planet.planet_id = moon.planet_id
GROUP BY planet.planet_id, planet.name
HAVING COUNT(moon.moon_id) > (
    SELECT AVG(moon_count)
    FROM (
        SELECT COUNT(moon.moon_id) AS moon_count
        FROM planet
        LEFT JOIN moon
        ON planet.planet_id = moon.planet_id
        GROUP BY planet.planet_id
    ) AS planet_moon_counts
);


-- Q35. Display the complete celestial hierarchy:
-- Galaxy -> Star -> Planet -> Moon.
-- Include stars without planets and planets without moons.
SELECT galaxy.name AS galaxy_name,
       stars.name AS star_name,
       planet.name AS planet_name,
       moon.name AS moon_name
FROM galaxy
LEFT JOIN stars
ON galaxy.galaxy_id = stars.galaxy_id
LEFT JOIN planet
ON stars.star_id = planet.star_id
LEFT JOIN moon
ON planet.planet_id = moon.planet_id
ORDER BY galaxy.galaxy_id,
         stars.star_id,
         planet.planet_id,
         moon.moon_id;
