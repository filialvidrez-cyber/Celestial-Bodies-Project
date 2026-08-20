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
    name character varying(100) NOT NULL,
    distance_from_earth integer,
    age_in_millions_of_years numeric,
    has_life boolean,
    description text NOT NULL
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
    moon_id integer NOT NULL,
    name character varying(100) NOT NULL,
    distance_from_earth integer,
    age_in_millions_of_years numeric,
    has_life boolean,
    description text NOT NULL,
    planet_id integer NOT NULL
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
    name character varying(100) NOT NULL,
    distance_from_earth integer,
    age_in_millions_of_years numeric,
    has_life boolean,
    description text NOT NULL,
    star_id integer NOT NULL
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
    name character varying(100) NOT NULL,
    distance_from_earth integer,
    age_in_millions_of_years numeric,
    has_life boolean,
    description text NOT NULL,
    galaxy_id integer NOT NULL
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
-- Name: supernovas; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.supernovas (
    supernovas_id integer NOT NULL,
    name character varying(100) NOT NULL,
    distance_from_earth integer,
    age_in_millions_of_years numeric,
    has_life boolean,
    description text NOT NULL
);


ALTER TABLE public.supernovas OWNER TO freecodecamp;

--
-- Name: supernovas_supernovas_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.supernovas_supernovas_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.supernovas_supernovas_id_seq OWNER TO freecodecamp;

--
-- Name: supernovas_supernovas_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.supernovas_supernovas_id_seq OWNED BY public.supernovas.supernovas_id;


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_galaxy_id_seq'::regclass);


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
-- Name: supernovas supernovas_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.supernovas ALTER COLUMN supernovas_id SET DEFAULT nextval('public.supernovas_supernovas_id_seq'::regclass);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (3, 'Milky Way', 1000000000, 1000000000.0, true, 'Milky Way is Milky.');
INSERT INTO public.galaxy VALUES (4, 'Galaxy 2', 1000000001, 1000000001.0, false, 'Galaxy 2.');
INSERT INTO public.galaxy VALUES (5, 'Galaxy 3', 1000000002, 1000000002.0, false, 'Galaxy 3.');
INSERT INTO public.galaxy VALUES (6, 'Galaxy 4', 1000000003, 1000000003.0, false, 'Galaxy 4.');
INSERT INTO public.galaxy VALUES (7, 'Galaxy 5', 1000000004, 1000000004.0, false, 'Galaxy 5.');
INSERT INTO public.galaxy VALUES (8, 'Galaxy 6', 1000000005, 1000000005.0, false, 'Galaxy 6.');


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon 1.', 1000000, 1000000.0, false, 'Unknown moon.', 1);
INSERT INTO public.moon VALUES (2, 'Moon 2.', 1000001, 1000001.0, false, 'Unknown moon 2.', 2);
INSERT INTO public.moon VALUES (3, 'Moon 3.', 1000002, 1000002.0, false, 'Unknown moon 3.', 3);
INSERT INTO public.moon VALUES (4, 'Moon 4.', 1000003, 1000003.0, false, 'Unknown moon 4.', 4);
INSERT INTO public.moon VALUES (5, 'Moon 5.', 1000004, 1000004.0, false, 'Unknown moon 5.', 5);
INSERT INTO public.moon VALUES (6, 'Moon 6.', 1000005, 1000005.0, false, 'Unknown moon 6.', 6);
INSERT INTO public.moon VALUES (7, 'Moon 7.', 107, 107, false, 'Unknown Moon 7.', 7);
INSERT INTO public.moon VALUES (8, 'Moon 8.', 108, 108, false, 'Unknown Moon 8.', 8);
INSERT INTO public.moon VALUES (9, 'Moon 9.', 109, 109, false, 'Unknown Moon 9.', 9);
INSERT INTO public.moon VALUES (10, 'Moon 10.', 110, 110, false, 'Unknown Moon 10.', 10);
INSERT INTO public.moon VALUES (11, 'Moon 11.', 111, 111, false, 'Unknown Moon 11.', 11);
INSERT INTO public.moon VALUES (12, 'Moon 12.', 112, 112, false, 'Unknown Moon 12.', 12);
INSERT INTO public.moon VALUES (13, 'Moon 13.', 113, 113, false, 'Unknown Moon 13.', 13);
INSERT INTO public.moon VALUES (14, 'Moon 14.', 114, 114, false, 'Unknown Moon 14.', 14);
INSERT INTO public.moon VALUES (15, 'Moon 15.', 115, 115, false, 'Unknown Moon 15.', 15);
INSERT INTO public.moon VALUES (16, 'Moon 16.', 116, 116, false, 'Unknown Moon 16.', 16);
INSERT INTO public.moon VALUES (17, 'Moon 17.', 117, 117, false, 'Unknown Moon 17.', 17);
INSERT INTO public.moon VALUES (18, 'Moon 18.', 118, 118, false, 'Unknown Moon 18.', 18);
INSERT INTO public.moon VALUES (19, 'Moon 19.', 119, 119, false, 'Unknown Moon 19.', 19);
INSERT INTO public.moon VALUES (20, 'Moon 20.', 120, 120, false, 'Unknown Moon 20.', 20);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Planet 1', 1000000012, 1000000012.0, true, 'Planet 1.', 3);
INSERT INTO public.planet VALUES (2, 'Planet 2', 1000000013, 1000000013.0, false, 'Planet 2.', 4);
INSERT INTO public.planet VALUES (3, 'Planet 3', 1000000014, 1000000014.0, false, 'Planet 3.', 5);
INSERT INTO public.planet VALUES (4, 'Planet 4', 1000000015, 1000000015.0, false, 'Planet 4.', 6);
INSERT INTO public.planet VALUES (5, 'Planet 5', 1000000016, 1000000016.0, false, 'Planet 5.', 7);
INSERT INTO public.planet VALUES (6, 'Planet 6', 1000000017, 1000000017.0, false, 'Planet 6.', 8);
INSERT INTO public.planet VALUES (7, 'Planet 7.', 1000000018, 1000000018.0, false, 'Unknown Planet 7.', 8);
INSERT INTO public.planet VALUES (8, 'Planet 8.', 1000000019, 1000000019.0, false, 'Unknown Planet 8.', 8);
INSERT INTO public.planet VALUES (9, 'Planet 9.', 1000000020, 1000000020.0, false, 'Unknown Planet 9.', 8);
INSERT INTO public.planet VALUES (10, 'Planet 10.', 1000000021, 1000000021.0, false, 'Unknown Planet 10.', 8);
INSERT INTO public.planet VALUES (11, 'Planet 11.', 1000000022, 1000000022.0, false, 'Unknown Planet 11.', 8);
INSERT INTO public.planet VALUES (12, 'Planet 12.', 1000000023, 1000000023.0, false, 'Unknown Planet 12.', 8);
INSERT INTO public.planet VALUES (13, 'Planet 13.', 1000000024, 1000000024.0, false, 'Unknown Planet 13.', 8);
INSERT INTO public.planet VALUES (14, 'Planet 14.', 1000000025, 1000000025.0, false, 'Unknown Planet 14.', 8);
INSERT INTO public.planet VALUES (15, 'Planet 15.', 1000000026, 1000000026.0, false, 'Unknown Planet 15.', 8);
INSERT INTO public.planet VALUES (16, 'Planet 16.', 1000000027, 1000000027.0, false, 'Unknown Planet 16.', 8);
INSERT INTO public.planet VALUES (17, 'Planet 17.', 1000000028, 1000000028.0, false, 'Unknown Planet 17.', 8);
INSERT INTO public.planet VALUES (18, 'Planet 18.', 1000000029, 1000000029.0, false, 'Unknown Planet 18.', 8);
INSERT INTO public.planet VALUES (19, 'Planet 19.', 1000000030, 1000000030.0, false, 'Unknown Planet 19.', 8);
INSERT INTO public.planet VALUES (20, 'Planet 20.', 1000000031, 1000000031.0, false, 'Unknown Planet 20.', 8);
INSERT INTO public.planet VALUES (21, 'Planet 21.', 1000000032, 1000000032.0, false, 'Unknown Planet 21.', 8);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (3, 'Star 1', 1000000006, 1000000006.0, false, 'Star 1.', 3);
INSERT INTO public.star VALUES (4, 'Star 2', 1000000007, 1000000007.0, false, 'Star 2.', 4);
INSERT INTO public.star VALUES (5, 'Star 3', 1000000008, 1000000008.0, false, 'Star 3.', 5);
INSERT INTO public.star VALUES (6, 'Star 4', 1000000009, 1000000009.0, false, 'Star 4.', 6);
INSERT INTO public.star VALUES (7, 'Star 5', 1000000010, 1000000010.0, false, 'Star 5.', 7);
INSERT INTO public.star VALUES (8, 'Star 6', 1000000011, 1000000011.0, false, 'Star 6.', 8);


--
-- Data for Name: supernovas; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.supernovas VALUES (1, 'Supernova 1.', 1000, 1000.0, false, 'Unknown Supernova 1.');
INSERT INTO public.supernovas VALUES (2, 'Supernova 2.', 1001, 1001.0, false, 'Unknown Supernova 2.');
INSERT INTO public.supernovas VALUES (3, 'Supernova 3.', 1002, 1002.0, false, 'Unknown Supernova 3.');


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 8, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 1, false);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 39, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 8, true);


--
-- Name: supernovas_supernovas_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.supernovas_supernovas_id_seq', 1, false);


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
-- Name: supernovas supernovas_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.supernovas
    ADD CONSTRAINT supernovas_name_key UNIQUE (name);


--
-- Name: supernovas supernovas_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.supernovas
    ADD CONSTRAINT supernovas_pkey PRIMARY KEY (supernovas_id);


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