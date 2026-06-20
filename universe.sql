--
-- PostgreSQL database dump
--

-- Dumped from database version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)
-- Dumped by pg_dump version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

DROP DATABASE universe;
--
-- Name: universe; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE universe WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE universe OWNER TO freecodecamp;

\connect universe

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    distance_from_earth integer,
    age_in_millions_of_years numeric(4,1),
    has_life boolean,
    description text,
    name character varying(30) NOT NULL
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    distance_to_planet integer,
    age_in_millions_of_years numeric(4,1),
    has_life boolean,
    description text,
    name character varying(30) NOT NULL,
    planet_id integer
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    distance_from_earth integer,
    age_in_millions_of_years numeric(4,1),
    has_life boolean,
    description text,
    name character varying(30) NOT NULL,
    star_id integer
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: planet_types; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet_types (
    type text,
    planet_types_id integer NOT NULL,
    name character varying(30) NOT NULL
);


ALTER TABLE public.planet_types OWNER TO freecodecamp;

--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    distance_from_earth integer,
    age_in_millions_of_years numeric(4,1),
    has_life boolean,
    description text,
    name character varying(30) NOT NULL,
    galaxy_id integer
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 0, 13.6, true, 'Its where we live.', 'Milky Way');
INSERT INTO public.galaxy VALUES (2, 32600, 11.0, false, 'Dwarf Satellite Galaxy', 'Ursa Major III');
INSERT INTO public.galaxy VALUES (3, 70100, 13.5, false, 'Dwarf Satellite Galaxy discovered in 2015', 'Draco II');
INSERT INTO public.galaxy VALUES (4, 2500000, 7.5, false, 'Barred Spiral Galaxy', 'Andromeda');
INSERT INTO public.galaxy VALUES (5, 30, 400.0, false, 'aka Messier 51a or NGC 5194', 'Whirlpool');
INSERT INTO public.galaxy VALUES (6, 326000000, 13.8, false, 'aka NGC 2936 or Penguin', 'Porpoise');


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 238855, 4.5, false, 'It controls the tides', 'The Moon', 3);
INSERT INTO public.moon VALUES (2, 3721, 4.5, false, 'The larger moon of Mars', 'Phobos', 4);
INSERT INTO public.moon VALUES (3, 14580, 4.5, false, 'Slowly escaping Mars', 'Deimos', 4);
INSERT INTO public.moon VALUES (4, 262000, 4.5, false, 'A moon of Jupiter', 'Io', 5);
INSERT INTO public.moon VALUES (5, 417000, 4.2, false, 'A moon of Jupiter', 'Europa', 5);
INSERT INTO public.moon VALUES (6, 665100, 4.0, false, 'A moon of Jupiter', 'Ganymede', 5);
INSERT INTO public.moon VALUES (7, 1170000, 4.5, false, 'A Moon of Jupiter', 'Callisto', 5);
INSERT INTO public.moon VALUES (8, 759000, 4.3, false, 'A moon of Saturn', 'Titan', 6);
INSERT INTO public.moon VALUES (9, 184000, 4.5, false, 'A moon of Saturn', 'Enceladus', 6);
INSERT INTO public.moon VALUES (10, 115280, 4.3, false, 'A moon of Saturn', 'Mimas', 6);
INSERT INTO public.moon VALUES (11, 234500, 4.4, false, 'A Moon of Saturn', 'Dione', 6);
INSERT INTO public.moon VALUES (12, 183000, 4.4, false, 'A moon of Saturn', 'Thethys', 6);
INSERT INTO public.moon VALUES (13, 80000, 4.5, false, 'A moon of Uranus', 'Miranda', 7);
INSERT INTO public.moon VALUES (14, 118620, 4.5, false, 'A moon of Uranus', 'Ariel', 7);
INSERT INTO public.moon VALUES (15, 165000, 4.4, false, 'A moon of Uranus', 'Umbriel', 7);
INSERT INTO public.moon VALUES (16, 270820, 4.5, false, 'A Moon of Uranus', 'Titania', 7);
INSERT INTO public.moon VALUES (17, 362570, 3.5, false, 'A moon of Uranus', 'Oberon', 7);
INSERT INTO public.moon VALUES (18, 220500, 4.5, false, 'A moon of Neptune', 'Triton', 8);
INSERT INTO public.moon VALUES (19, 31115, 4.0, false, 'A moon of Neptune', 'Thalassa', 8);
INSERT INTO public.moon VALUES (20, 65420, 4.0, false, 'A moon of Neptune', 'Hippocamp', 8);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 97, 4.5, false, 'The 1st Planet in our system', 'Mercury', 1);
INSERT INTO public.planet VALUES (2, 25, 4.6, false, 'The 2nd Planet in our system', 'Venus', 1);
INSERT INTO public.planet VALUES (3, 0, 4.5, true, 'We live here', 'Earth', 1);
INSERT INTO public.planet VALUES (4, 140, 4.5, false, 'The 4th Planet in our system', 'Mars', 1);
INSERT INTO public.planet VALUES (5, 484, 4.6, false, 'The 5th Planet in our system', 'Jupiter', 1);
INSERT INTO public.planet VALUES (6, 746, 4.5, false, 'The 6th Planet in our system', 'Saturn', 1);
INSERT INTO public.planet VALUES (7, 1700, 4.6, false, 'The 7th Planet in our system', 'Uranus', 1);
INSERT INTO public.planet VALUES (8, 2700, 4.6, false, 'The 8th Planet in our system', 'Neptune', 1);
INSERT INTO public.planet VALUES (10, 608000000, 11.9, false, 'Discovered in 2011 by the Kepler team', 'Kepler 10c', 4);
INSERT INTO public.planet VALUES (9, 435000000, 7.1, false, 'Large Gas Planet in Ursa Major', 'Taphao Thong', 6);
INSERT INTO public.planet VALUES (11, 2660, 4.6, false, 'It will always be a planet to me', 'Pluto', 1);
INSERT INTO public.planet VALUES (12, 257, 4.5, false, 'Dwarf planet in the main asteroid belt', 'Ceres', 1);


--
-- Data for Name: planet_types; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet_types VALUES ('Ice', 1, 'Ice Planet');
INSERT INTO public.planet_types VALUES ('Gaseuos', 2, 'Gas Giant');
INSERT INTO public.planet_types VALUES ('Ocean', 3, 'Oceanic Planet');


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 93, 4.6, true, 'Pretty hot and keeps us alive.', 'The Sun', 1);
INSERT INTO public.star VALUES (2, 123, 280.0, false, 'A Star in the Ursa Major galaxy', 'Dubhe', 2);
INSERT INTO public.star VALUES (3, 326000000, 13.8, false, 'Brightest Star in Porpoise Galaxy', 'USNOA2 0900-06460021', 6);
INSERT INTO public.star VALUES (5, 437, 225.0, false, 'aka HD 9531 a Variable Star', 'KK Andromedae', 4);
INSERT INTO public.star VALUES (4, 303, 280.0, false, 'North Pole Star', 'Thuban', 3);
INSERT INTO public.star VALUES (6, 814000, 414.0, false, 'aka Delta Ursae Majoris', 'Mergez', 2);


--
-- Name: galaxy galaxy_id_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_id_key UNIQUE (galaxy_id);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_id_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_id_key UNIQUE (moon_id);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: planet planet_id_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_id_key UNIQUE (planet_id);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: planet_types planet_types_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet_types
    ADD CONSTRAINT planet_types_pkey PRIMARY KEY (planet_types_id);


--
-- Name: planet_types planet_types_planet_types_id_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet_types
    ADD CONSTRAINT planet_types_planet_types_id_key UNIQUE (planet_types_id);


--
-- Name: star star_id_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_id_key UNIQUE (star_id);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: moon moon_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_star_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet planet_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: star star_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--

