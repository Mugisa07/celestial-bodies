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
-- Name: asteroid; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.asteroid (
    asteroid_id integer NOT NULL,
    name character varying(30) NOT NULL,
    description text NOT NULL,
    estimated_diameter_meters integer,
    albedo_percentage integer,
    absolute_magnitude numeric,
    is_hazardous boolean,
    has_satellite boolean
);


ALTER TABLE public.asteroid OWNER TO freecodecamp;

--
-- Name: asteroid_asteroid_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.asteroid_asteroid_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.asteroid_asteroid_id_seq OWNER TO freecodecamp;

--
-- Name: asteroid_asteroid_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.asteroid_asteroid_id_seq OWNED BY public.asteroid.asteroid_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(30) NOT NULL,
    description text NOT NULL,
    age_in_millions_of_years integer,
    distance_from_earth numeric,
    is_spiral boolean,
    has_active_core boolean
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: galaxy_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxy_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_id_seq OWNER TO freecodecamp;

--
-- Name: galaxy_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.galaxy_id_seq OWNED BY public.galaxy.galaxy_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(30) NOT NULL,
    description text NOT NULL,
    radius_in_km integer,
    orbit_duration_in_days integer,
    surface_gravity numeric,
    is_tidally_locked boolean,
    has_water_ice boolean,
    planet_id integer
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.moon_moon_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.moon_moon_id_seq OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.moon_moon_id_seq OWNED BY public.moon.moon_id;


--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(30) NOT NULL,
    description text NOT NULL,
    orbital_period_in_days integer,
    number_of_moons integer,
    mass_relative_to_earth numeric,
    has_rings boolean,
    has_atmosphere boolean,
    star_id integer
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planet_planet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planet_planet_id_seq OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planet_planet_id_seq OWNED BY public.planet.planet_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(30) NOT NULL,
    description text NOT NULL,
    age_in_billions_of_years numeric,
    number_of_planets integer,
    distance_from_galaxy_center_ly integer,
    is_luminous boolean,
    galaxy_id integer
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.star_star_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.star_star_id_seq OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.star_star_id_seq OWNED BY public.star.star_id;


--
-- Name: asteroid asteroid_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid ALTER COLUMN asteroid_id SET DEFAULT nextval('public.asteroid_asteroid_id_seq'::regclass);


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_id_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_moon_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_planet_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Data for Name: asteroid; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.asteroid VALUES (1, 'Ceres', 'The largest object in the asteroid belt and the only dwarf planet inner solar system.', 939000, 9, 3.34, false, false);
INSERT INTO public.asteroid VALUES (2, 'Vesta', 'A massive, rocky asteroid with a differentiated interior and a giant southern crater.', 525000, 42, 3.20, false, false);
INSERT INTO public.asteroid VALUES (3, 'Apophis', 'A notorious near-Earth asteroid that gained notoriety due to brief impact fears.', 370, 23, 19.70, true, false);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'The barred spiral galaxy that contains our own Solar System.', 13600, 0.0, true, false);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 'The closest large galaxy to the Milky Way and our future collision partner.', 10000, 2.53, true, false);
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 'A small spiral galaxy in the Local Group, sometimes called M33.', 12000, 2.73, true, false);
INSERT INTO public.galaxy VALUES (4, 'Messier 87', 'A massive elliptical galaxy in the Virgo cluster with a famous supermassive black hole.', 13000, 53.5, false, true);
INSERT INTO public.galaxy VALUES (5, 'Whirlpool', 'A classic, grand-design spiral galaxy interacting with a smaller companion.', 400, 23.5, true, true);
INSERT INTO public.galaxy VALUES (6, 'Sombrero', 'An unbarred spiral galaxy in the constellation Virgo with a prominent dust lane.', 13200, 28.0, true, true);
INSERT INTO public.galaxy VALUES (7, 'Large Magellanic Cloud', 'A satellite dwarf galaxy orbiting the Milky Way with an irregular shape.', 13000, 0.163, false, false);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'The Moon', 'Earth’s only natural satellite, causing ocean tides.', 1737, 27, 1.62, true, true, 3);
INSERT INTO public.moon VALUES (2, 'Phobos', 'The larger and closer of the two Martian moons.', 11, 0, 0.0057, true, false, 4);
INSERT INTO public.moon VALUES (3, 'Deimos', 'The smaller, outer moon of Mars with a smooth appearance.', 6, 1, 0.003, true, false, 4);
INSERT INTO public.moon VALUES (4, 'Io', 'The most volcanically active world in the solar system.', 1821, 1, 1.79, true, false, 5);
INSERT INTO public.moon VALUES (5, 'Europa', 'An icy moon hiding a vast subsurface liquid water ocean.', 1560, 3, 1.31, true, true, 5);
INSERT INTO public.moon VALUES (6, 'Ganymede', 'The largest moon in the solar system, bigger than Mercury.', 2634, 7, 1.42, true, true, 5);
INSERT INTO public.moon VALUES (7, 'Callisto', 'A heavily cratered, ancient world with an icy crust.', 2410, 16, 1.23, true, true, 5);
INSERT INTO public.moon VALUES (8, 'Mimas', 'An icy moon of Saturn with a massive crater named Herschel.', 198, 0, 0.06, true, true, 6);
INSERT INTO public.moon VALUES (9, 'Enceladus', 'An active moon spraying plumes of water ice into space.', 252, 1, 0.11, true, true, 6);
INSERT INTO public.moon VALUES (10, 'Tethys', 'A mid-sized icy moon of Saturn with a giant canyon system.', 531, 1, 0.14, true, true, 6);
INSERT INTO public.moon VALUES (11, 'Dione', 'A moon with heavily cratered terrains and bright ice cliffs.', 561, 2, 0.23, true, true, 6);
INSERT INTO public.moon VALUES (12, 'Rhea', 'Saturn’s second-largest moon, highly cratered and icy.', 763, 4, 0.26, true, true, 6);
INSERT INTO public.moon VALUES (13, 'Titan', 'A massive moon with a dense atmosphere and liquid methane lakes.', 2574, 15, 1.35, true, false, 6);
INSERT INTO public.moon VALUES (14, 'Iapetus', 'A two-toned moon with a massive equatorial mountain ridge.', 734, 79, 0.22, true, true, 6);
INSERT INTO public.moon VALUES (15, 'Sirius-Alpha-1', 'A rocky, barren moon orbiting the scorched Sirius-Prime.', 450, 5, 0.55, false, false, 7);
INSERT INTO public.moon VALUES (16, 'Proxima-b-Moon', 'A small, captured asteroid-like moon in a highly tilted orbit.', 45, 12, 0.02, false, false, 8);
INSERT INTO public.moon VALUES (17, 'Almach-Major-1', 'A giant moon with dense cloud layers and active volcanism.', 2100, 8, 1.51, true, true, 10);
INSERT INTO public.moon VALUES (18, 'Almach-Major-2', 'A freezing, distant moon locked in a stable resonance pattern.', 980, 22, 0.88, true, true, 10);
INSERT INTO public.moon VALUES (19, 'Whirlpool-Beta-1a', 'A young moon still clearing out debris from its local orbit.', 320, 14, 0.15, false, false, 11);
INSERT INTO public.moon VALUES (20, 'LMC-Red-Alpha-1', 'A dark, soot-covered moon orbiting the red giant system planet.', 150, 45, 0.08, true, false, 12);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 'The smallest and closest planet to the Sun.', 88, 0, 0.055, false, false, 1);
INSERT INTO public.planet VALUES (2, 'Venus', 'A planet with a thick, toxic atmosphere trapping immense heat.', 225, 0, 0.815, false, true, 1);
INSERT INTO public.planet VALUES (3, 'Earth', 'Our home planet and the only known world to harbor life.', 365, 1, 1.000, false, true, 1);
INSERT INTO public.planet VALUES (4, 'Mars', 'A dusty, cold desert world with a very thin atmosphere.', 687, 2, 0.107, false, true, 1);
INSERT INTO public.planet VALUES (5, 'Jupiter', 'The largest planet in our solar system, a massive gas giant.', 4333, 95, 317.8, true, true, 1);
INSERT INTO public.planet VALUES (6, 'Saturn', 'Adorned with a dazzling, complex system of icy rings.', 10759, 146, 95.2, true, true, 1);
INSERT INTO public.planet VALUES (7, 'Sirius-Prime', 'A scorching hot planet orbiting close to the bright star Sirius.', 3, 0, 4.200, false, true, 2);
INSERT INTO public.planet VALUES (8, 'Proxima b', 'A rocky planet orbiting within the habitable zone of its star.', 11, 0, 1.070, false, false, 3);
INSERT INTO public.planet VALUES (9, 'Proxima c', 'A cold super-Earth or mini-Neptune orbiting further out.', 1928, 0, 7.000, true, true, 3);
INSERT INTO public.planet VALUES (10, 'Almach-Major', 'A massive gas giant planet with an extensive ring system.', 500, 4, 450.0, true, true, 4);
INSERT INTO public.planet VALUES (11, 'Whirlpool-Beta-1', 'A newly formed planet collecting dust in a massive star system.', 2500, 12, 15.4, false, true, 6);
INSERT INTO public.planet VALUES (12, 'LMC-Red-Alpha', 'A lonely planet orbiting an aging red giant star.', 450, 1, 0.850, false, false, 7);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 'Our home star, a yellow dwarf located in the Orion Arm.', 4.6, 8, 26000, true, 1);
INSERT INTO public.star VALUES (2, 'Sirius A', 'The brightest star in the night sky, located in the Canis Major constellation.', 0.24, 0, 26100, true, 1);
INSERT INTO public.star VALUES (3, 'Proxima Centauri', 'A small, low-mass red dwarf star, the closest known star to the Sun.', 4.8, 2, 26900, true, 1);
INSERT INTO public.star VALUES (4, 'Almach', 'A beautiful multiple star system found within the Andromeda galaxy bounds.', 6.5, 4, 30000, true, 2);
INSERT INTO public.star VALUES (5, 'M87-Star1', 'A supermassive giant star residing deep inside the Messier 87 elliptical core.', 10.2, 0, 500, true, 4);
INSERT INTO public.star VALUES (6, 'Whirlpool-Alpha', 'A massive, hot blue supergiant star located in a spiral arm of M51.', 0.02, 5, 15000, true, 5);
INSERT INTO public.star VALUES (7, 'LMC-RedGiant', 'An aging, expanded red giant star located inside the Large Magellanic Cloud.', 8.1, 1, 8000, true, 7);


--
-- Name: asteroid_asteroid_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.asteroid_asteroid_id_seq', 3, true);


--
-- Name: galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_id_seq', 7, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 20, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 12, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 7, true);


--
-- Name: asteroid asteroid_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid
    ADD CONSTRAINT asteroid_name_key UNIQUE (name);


--
-- Name: asteroid asteroid_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid
    ADD CONSTRAINT asteroid_pkey PRIMARY KEY (asteroid_id);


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

