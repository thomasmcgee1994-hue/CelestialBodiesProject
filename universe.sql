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
-- Name: blackhole; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.blackhole (
    name character varying(40) NOT NULL,
    size integer NOT NULL,
    temp integer,
    blackhole_id integer NOT NULL,
    distance_from_earth numeric(30,2),
    description text,
    terrestrial boolean
);


ALTER TABLE public.blackhole OWNER TO freecodecamp;

--
-- Name: blackhole_galaxy_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.blackhole_galaxy_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.blackhole_galaxy_id_seq OWNER TO freecodecamp;

--
-- Name: blackhole_galaxy_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.blackhole_galaxy_id_seq OWNED BY public.blackhole.blackhole_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    name character varying(40) NOT NULL,
    size integer NOT NULL,
    temp integer,
    galaxy_id integer NOT NULL,
    distance_from_earth numeric(30,2),
    description text,
    terrestrial boolean
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxy_galaxy_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_galaxy_id_seq OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.galaxy_galaxy_id_seq OWNED BY public.galaxy.galaxy_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    name character varying(40) NOT NULL,
    size integer NOT NULL,
    temp integer,
    moon_id integer NOT NULL,
    distance_from_earth numeric(30,2),
    description text,
    terrestrial boolean,
    planet_id integer
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: moon_galaxy_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.moon_galaxy_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.moon_galaxy_id_seq OWNER TO freecodecamp;

--
-- Name: moon_galaxy_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.moon_galaxy_id_seq OWNED BY public.moon.moon_id;


--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    name character varying(40) NOT NULL,
    size integer NOT NULL,
    temp integer,
    planet_id integer NOT NULL,
    distance_from_earth numeric(30,2),
    description text,
    terrestrial boolean,
    star_id integer
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: planet_galaxy_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planet_galaxy_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planet_galaxy_id_seq OWNER TO freecodecamp;

--
-- Name: planet_galaxy_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planet_galaxy_id_seq OWNED BY public.planet.planet_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    name character varying(40) NOT NULL,
    size integer NOT NULL,
    temp integer,
    star_id integer NOT NULL,
    distance_from_earth numeric(30,2),
    description text,
    terrestrial boolean,
    galaxy_id integer
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: star_galaxy_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.star_galaxy_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.star_galaxy_id_seq OWNER TO freecodecamp;

--
-- Name: star_galaxy_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.star_galaxy_id_seq OWNED BY public.star.star_id;


--
-- Name: blackhole blackhole_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.blackhole ALTER COLUMN blackhole_id SET DEFAULT nextval('public.blackhole_galaxy_id_seq'::regclass);


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_galaxy_id_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_galaxy_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_galaxy_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_galaxy_id_seq'::regclass);


--
-- Data for Name: blackhole; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.blackhole VALUES ('Sagittarius A', 24000000, 0, 1, 26700.00, 'The supermassive black hole at the center of our galaxy, revealed by the orbits of nearby stars', false);
INSERT INTO public.blackhole VALUES ('Cygnus X-1', 60, 0, 2, 6070.00, 'One of the first black hole candidates discovered, in a binary system feeding on a blue supergiant star', false);
INSERT INTO public.blackhole VALUES ('M87', 380000000, 0, 3, 53000000.00, 'The first black hole ever imaged (in 2019), sitting at the center of the giant elliptical galaxy M87', false);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES ('Milky Way', 100000, 0, 1, 0.00, 'The galaxy that earth resides in', false);
INSERT INTO public.galaxy VALUES ('Andromeda', 220000, 0, 2, 2500000.00, 'Andromeda is the closest big galaxy to the Milky Way and is expected to collide with the Milky Way around 4.5 billion years from now', false);
INSERT INTO public.galaxy VALUES ('Pinwheel Galaxy', 170000, 0, 3, 20870000.00, 'Also known as Messier 101 or M101', false);
INSERT INTO public.galaxy VALUES ('Sombrero Galaxy', 50000, 0, 4, 29350000.00, 'Also known as Messier Object 104 or M104', false);
INSERT INTO public.galaxy VALUES ('Whirlpool Galaxy', 60000, 0, 5, 30000000.00, 'From the whirlpool appearance this gravitationally disturbed galaxy exhibits', false);
INSERT INTO public.galaxy VALUES ('Tadepole Galaxy', 280000, 0, 6, 420000000.00, 'This shape resulted from tidal interaction that drew out a long tidal tail.', false);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES ('Moon Luna', 3747, 20, 1, 0.00, 'Earth’s only natural satellite', true, 1);
INSERT INTO public.moon VALUES ('Phobos', 22, 40, 2, 0.00, 'Small, irregularly shaped, slowly spiraling inward', true, 2);
INSERT INTO public.moon VALUES ('Deimos', 12, 40, 3, 0.00, 'Smaller than Phobos, irregular, farther out', true, 2);
INSERT INTO public.moon VALUES ('IO', 3643, 143, 4, 0.00, 'Volcanically active world', true, 5);
INSERT INTO public.moon VALUES ('Europa', 3122, 160, 5, 0.00, 'Icy crust with possible subsurface ocean', true, 5);
INSERT INTO public.moon VALUES ('Ganymede', 5268, 163, 6, 0.00, 'Largest moon in the Solar System, bigger than Mercury', true, 5);
INSERT INTO public.moon VALUES ('Callisto', 4821, 139, 7, 0.00, 'Heavily cratered, ancient surface', true, 5);
INSERT INTO public.moon VALUES ('Amalthea', 167, 150, 8, 0.00, 'Irregular, reddish moon close to Jupiter', true, 5);
INSERT INTO public.moon VALUES ('Titan', 5150, 179, 9, 0.00, 'Second largest moon in Solar System, has thick atmosphere', true, 6);
INSERT INTO public.moon VALUES ('Enceladus', 504, 200, 10, 0.00, 'Icy moon with water plumes, possible subsurface ocean', true, 6);
INSERT INTO public.moon VALUES ('Rhea', 1527, 174, 11, 0.00, 'Large, heavily cratered moon', true, 6);
INSERT INTO public.moon VALUES ('lapetus', 1471, 143, 12, 0.00, 'Two-toned surface, strange equatorial ridge', true, 6);
INSERT INTO public.moon VALUES ('Mimas', 396, 200, 13, 0.00, 'Looks like the “Death Star” because of a giant crater', true, 6);
INSERT INTO public.moon VALUES ('Titania', 1578, 203, 14, 0.00, 'Largest Uranian moon', true, 7);
INSERT INTO public.moon VALUES ('Oberon', 1523, 203, 15, 0.00, 'Second largest, dark ice surface', true, 7);
INSERT INTO public.moon VALUES ('Miranda', 472, 187, 16, 0.00, 'Odd terrain with cliggs and ridges', true, 7);
INSERT INTO public.moon VALUES ('Triton', 2710, 235, 17, 0.00, 'Largest Neptune moon, retrograde orbit, likely a captured Kuiper Belt object', true, 8);
INSERT INTO public.moon VALUES ('Proteus', 420, 200, 18, 0.00, 'Large, irregular shape, second largest Neptune moon', true, 8);
INSERT INTO public.moon VALUES ('Nereid', 340, 200, 19, 0.00, 'Very eccentric orbit, irregular', true, 8);
INSERT INTO public.moon VALUES ('Larissa', 194, 200, 20, 0.00, 'Small inner moon', true, 8);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES ('Earth', 12742, 15, 1, 0.00, 'Our home planet, only known world with life and liquid water on the surface  ', true, 7);
INSERT INTO public.planet VALUES ('Mars', 6779, 63, 2, 0.00, 'The red planet, with the tallest volcano and evidence of past water  ', true, 7);
INSERT INTO public.planet VALUES ('Mecury', 4880, 167, 3, 0.00, 'Smallest planet, closest to the Sun, rocky with extreme temperature changes  ', true, 7);
INSERT INTO public.planet VALUES ('Venus', 12104, 464, 4, 0.00, 'hottest planet, thick toxic atmosphere  ', true, 7);
INSERT INTO public.planet VALUES ('Jupiter', 139820, 108, 5, 0.00, 'Largest planet, gas giant with a massive storm called the Great Red Spot  ', false, 7);
INSERT INTO public.planet VALUES ('Saturn', 116460, 138, 6, 0.00, 'Gas giant with spectacular ring system made of ice and rock  ', false, 7);
INSERT INTO public.planet VALUES ('Uranus', 50724, 195, 7, 0.00, 'Ice giant tilted on its side, giving it unique seasons  ', false, 7);
INSERT INTO public.planet VALUES ('Neptune', 49244, 200, 8, 0.00, 'Farthest planet from the Sun, deep blue color, strong winds  ', false, 7);
INSERT INTO public.planet VALUES ('Kepler-22b', 30000, 22, 9, 620.00, 'A super-Earth in the habitable zone, first found by Kepler mission', true, 7);
INSERT INTO public.planet VALUES ('Kepler-452b', 20000, 265, 10, 1400.00, 'Earth’s cousin,” in the habitable zone of a Sun-like star', true, 7);
INSERT INTO public.planet VALUES ('Proxima Centauri b', 15000, 40, 11, 4.20, 'Closest known exoplanet, in the habitable zone of Proxima Centauri', true, 7);
INSERT INTO public.planet VALUES ('HD 209458 b Osiris', 160000, 1000, 12, 150.00, 'A famous “hot Jupiter” that was the first planet seen transiting its star', false, 7);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES ('Sirius A', 2370000, 9940, 1, 8.60, 'A bright, white-main-sequence star, part of a binary system (with Sirius B) and the brightest star in our night sky', false, 1);
INSERT INTO public.star VALUES ('Betelgeuse', 700000000, 3700, 2, 724.00, 'A red supergiant in Orion, very large, cool surface, variable brightness, nearing end of life', false, 1);
INSERT INTO public.star VALUES ('Vega', 3500000, 10000, 3, 25.00, 'A bright blue-white A-type main‐sequence star, relatively young and quite luminous, one of the nearer bright stars to us', false, 1);
INSERT INTO public.star VALUES ('Polaris', 100000000, 6200, 4, 448.00, 'The North Star: a variable Cepheid supergiant, multiple star system, used for navigation because it sits nearly above Earth’s north pole', false, 1);
INSERT INTO public.star VALUES ('Arcturus', 34800000, 4500, 5, 36.70, 'A large, aging red giant in Boötes, very bright in our sky, cooler color (orange) and expanded far beyond its original size    ', false, 1);
INSERT INTO public.star VALUES ('Canopus', 45000000, 8500, 6, 310.00, 'Second brightest star in the night sky after Sirius, a yellow-white supergiant in Carina, very luminous and large  ', false, 1);
INSERT INTO public.star VALUES ('sun', 1392700, 5778, 7, 8.00, 'The Sun is a middle-aged, yellow main-sequence star that provides the energy and light necessary for life on Earth  ', false, 1);


--
-- Name: blackhole_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.blackhole_galaxy_id_seq', 3, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: moon_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_galaxy_id_seq', 20, true);


--
-- Name: planet_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_galaxy_id_seq', 12, true);


--
-- Name: star_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_galaxy_id_seq', 7, true);


--
-- Name: blackhole blackhole_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.blackhole
    ADD CONSTRAINT blackhole_name_key UNIQUE (name);


--
-- Name: blackhole blackhole_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.blackhole
    ADD CONSTRAINT blackhole_pkey PRIMARY KEY (blackhole_id);


--
-- Name: galaxy galaxy_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_name_key UNIQUE (name);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_name_key UNIQUE (name);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: planet planet_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_name_key UNIQUE (name);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: star star_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_name_key UNIQUE (name);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: moon moon_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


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

