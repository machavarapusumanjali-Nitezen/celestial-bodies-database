-- TABLE 1: GALAXY

CREATE TABLE galaxy (
    galaxy_id INTEGER PRIMARY KEY,
    name VARCHAR(20) NOT NULL,
    description TEXT
);





-- TABLE 2: STARS

CREATE TABLE stars (
    name VARCHAR(20) NOT NULL,
    star_id INTEGER PRIMARY KEY,
    galaxy_id INTEGER REFERENCES galaxy(galaxy_id)
);






-- TABLE 3: PLANET

CREATE TABLE planet (
    planet_id INTEGER PRIMARY KEY,
    name VARCHAR(20),
    star_id INTEGER REFERENCES stars(star_id)
);





-- TABLE 4: MOON

CREATE TABLE moon (
    moon_id INTEGER PRIMARY KEY,
    name VARCHAR(30) NOT NULL,
    planet_id INTEGER REFERENCES planet(planet_id)
);