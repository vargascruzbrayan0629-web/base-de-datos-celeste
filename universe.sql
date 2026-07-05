
camper@codespaces-360ac7:/workspace/project$ psql --username=freecodecamp --dbname=postgres
Border style is 2.
Pager usage is off.
psql (12.22 (Ubuntu 12.22-0ubuntu0.20.04.4))
Type "help" for help.

postgres=> CREATE DATABASE universe;
CREATE DATABASE
postgres=> \c universe;
You are now connected to database "universe" as user "freecodecamp".
universe=> -- 1. Tabla Galaxy (Tabla principal)
universe=> CREATE TABLE galaxy (
universe(>     galaxy_id SERIAL PRIMARY KEY,
universe(>     name VARCHAR(100) UNIQUE NOT NULL,
universe(>     description TEXT,                  -- Cumple el requisito de usar TEXT
universe(>     has_life BOOLEAN NOT NULL,         -- Cumple el primer requisito de BOOLEAN
universe(>     age_in_millions_of_years INT       -- Cumple el primer requisito de INT
universe(> );
CREATE TABLE
universe=> 
universe=> -- 2. Tabla Star (Referencia a galaxy)
universe=> CREATE TABLE star (
universe(>     star_id SERIAL PRIMARY KEY,
universe(>     name VARCHAR(100) UNIQUE NOT NULL,
universe(>     galaxy_id INT REFERENCES galaxy(galaxy_id),
universe(>     is_spherical BOOLEAN NOT NULL,     -- Cumple el segundo requisito de BOOLEAN
universe(>     distance_from_earth NUMERIC        -- Cumple el requisito de NUMERIC
universe(> );
CREATE TABLE
universe=> 
universe=> -- 3. Tabla Planet (Referencia a star)
universe=> CREATE TABLE planet (
universe(>     planet_id SERIAL PRIMARY KEY,
universe(>     name VARCHAR(100) UNIQUE NOT NULL,
universe(>     star_id INT REFERENCES star(star_id),
universe(>     planet_types VARCHAR(50),
universe(>     has_water BOOLEAN NOT NULL
universe(> );
CREATE TABLE
universe=> 
universe=> -- 4. Tabla Moon (Referencia a planet)
universe=> CREATE TABLE moon (
universe(>     moon_id SERIAL PRIMARY KEY,
universe(>     name VARCHAR(100) UNIQUE NOT NULL,
universe(>     planet_id INT REFERENCES planet(planet_id),
universe(>     radius INT,                        -- Cumple el segundo requisito de INT
universe(>     is_active BOOLEAN
universe(> );
CREATE TABLE
universe=> 
universe=> -- 5. Tabla Constellation (Quinta tabla extra requerida, min. 3 columnas)
universe=> CREATE TABLE constellation (
universe(>     constellation_id SERIAL PRIMARY KEY,
universe(>     name VARCHAR(100) UNIQUE NOT NULL,
universe(>     hemisphere VARCHAR(50) NOT NULL
universe(> );
CREATE TABLE
universe=> -- Insertar 6 Galaxias
universe=> INSERT INTO galaxy (name, description, has_life, age_in_millions_of_years) VALUES 
universe-> ('Milky Way', 'Our home galaxy', TRUE, 13600),
universe-> ('Andromeda', 'Nearest major galaxy', FALSE, 10000),
universe-> ('Triangulum', 'Third largest in local group', FALSE, 14000),
universe-> ('Sombrero', 'Has a prominent bulge', FALSE, 9000),
universe-> ('Pinwheel', 'Face-on spiral galaxy', FALSE, 12000),
universe-> ('Cartwheel', 'Lenticular and ring galaxy', FALSE, 11000);
INSERT 0 6
universe=> 
universe=> -- Insertar 6 Estrellas (Asignadas a la Vía Láctea, galaxy_id = 1)
universe=> INSERT INTO star (name, galaxy_id, is_spherical, distance_from_earth) VALUES 
universe-> ('Sun', 1, TRUE, 0.00001581),
universe-> ('Sirius', 1, TRUE, 8.6),
universe-> ('Betelgeuse', 1, TRUE, 642.5),
universe-> ('Rigel', 1, TRUE, 860.0),
universe-> ('Vega', 1, TRUE, 25.0),
universe-> ('Altair', 1, TRUE, 16.7);
INSERT 0 6
universe=> 
universe=> -- Insertar 12 Planetas 
universe=> -- (Los primeros 8 pertenecen al Sol, star_id = 1, los demás a otras estrellas)
universe=> INSERT INTO planet (name, star_id, planet_types, has_water) VALUES 
universe-> ('Mercury', 1, 'Terrestrial', FALSE),
universe-> ('Venus', 1, 'Terrestrial', FALSE),
universe-> ('Earth', 1, 'Terrestrial', TRUE),
universe-> ('Mars', 1, 'Terrestrial', FALSE),
universe-> ('Jupiter', 1, 'Gas Giant', FALSE),
universe-> ('Saturn', 1, 'Gas Giant', FALSE),
universe-> ('Uranus', 1, 'Ice Giant', TRUE),
universe-> ('Neptune', 1, 'Ice Giant', TRUE),
universe-> ('Kepler-22b', 2, 'Super-Earth', TRUE),
universe-> ('Kepler-186f', 3, 'Terrestrial', FALSE),
universe-> ('Proxima Centauri b', 4, 'Terrestrial', FALSE),
universe-> ('TRAPPIST-1e', 5, 'Terrestrial', TRUE);
INSERT 0 12
universe=> 
universe=> -- Insertar 20 Lunas (Asignadas a los planetas correctos según su ID anterior)
universe=> INSERT INTO moon (name, planet_id, radius, is_active) VALUES 
universe-> ('Moon', 3, 1737, FALSE),               -- Earth
universe-> ('Phobos', 4, 11, FALSE),               -- Mars
universe-> ('Deimos', 4, 6, FALSE),                -- Mars
universe-> ('Io', 5, 1821, TRUE),                  -- Jupiter
universe-> ('Europa', 5, 1560, TRUE),              -- Jupiter
universe-> ('Ganymede', 5, 2634, FALSE),           -- Jupiter
universe-> ('Callisto', 5, 2410, FALSE),           -- Jupiter
universe-> ('Titan', 6, 2574, TRUE),               -- Saturn
universe-> ('Enceladus', 6, 252, TRUE),            -- Saturn
universe-> ('Mimas', 6, 198, FALSE),               -- Saturn
universe-> ('Tethys', 6, 531, FALSE),              -- Saturn
universe-> ('Dione', 6, 561, FALSE),               -- Saturn
universe-> ('Rhea', 6, 763, FALSE),                -- Saturn
universe-> ('Iapetus', 6, 734, FALSE),             -- Saturn
universe-> ('Titania', 7, 788, FALSE),             -- Uranus
universe-> ('Oberon', 7, 761, FALSE),              -- Uranus
universe-> ('Umbriel', 7, 584, FALSE),             -- Uranus
universe-> ('Ariel', 7, 578, FALSE),               -- Uranus
universe-> ('Miranda', 7, 235, FALSE),             -- Uranus
universe-> ('Triton', 8, 1353, TRUE);              -- Neptune
INSERT 0 20
universe=> 
universe=> -- Insertar 3 Constelaciones (Mínimo de filas para la tabla extra)
universe=> INSERT INTO constellation (name, hemisphere) VALUES 
universe-> ('Orion', 'Equatorial'),
universe-> ('Ursa Major', 'Northern'),
universe-> ('Cassiopeia', 'Northern');\q
INSERT 0 3
camper@codespaces-360ac7:/workspace/project$ ls
camper@codespaces-360ac7:/workspace/project$ 