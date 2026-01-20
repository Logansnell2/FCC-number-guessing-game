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

DROP DATABASE number_guess;
--
-- Name: number_guess; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE number_guess WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE number_guess OWNER TO freecodecamp;

\connect number_guess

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
-- Name: games; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.games (
    game_id integer NOT NULL,
    username_id integer,
    number_of_guesses integer
);


ALTER TABLE public.games OWNER TO freecodecamp;

--
-- Name: games_game_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.games_game_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.games_game_id_seq OWNER TO freecodecamp;

--
-- Name: games_game_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.games_game_id_seq OWNED BY public.games.game_id;


--
-- Name: usernames; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.usernames (
    username_id integer NOT NULL,
    username character varying(22)
);


ALTER TABLE public.usernames OWNER TO freecodecamp;

--
-- Name: usernames_username_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.usernames_username_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.usernames_username_id_seq OWNER TO freecodecamp;

--
-- Name: usernames_username_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.usernames_username_id_seq OWNED BY public.usernames.username_id;


--
-- Name: games game_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games ALTER COLUMN game_id SET DEFAULT nextval('public.games_game_id_seq'::regclass);


--
-- Name: usernames username_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.usernames ALTER COLUMN username_id SET DEFAULT nextval('public.usernames_username_id_seq'::regclass);


--
-- Data for Name: games; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.games VALUES (1, 1, 11);
INSERT INTO public.games VALUES (2, 2, 9);
INSERT INTO public.games VALUES (3, 9, 10);
INSERT INTO public.games VALUES (4, 1, 10);
INSERT INTO public.games VALUES (5, 10, 818);
INSERT INTO public.games VALUES (6, 10, 362);
INSERT INTO public.games VALUES (7, 11, 787);
INSERT INTO public.games VALUES (8, 11, 298);
INSERT INTO public.games VALUES (9, 10, 539);
INSERT INTO public.games VALUES (10, 10, 17);
INSERT INTO public.games VALUES (11, 10, 324);
INSERT INTO public.games VALUES (12, 1, 9);
INSERT INTO public.games VALUES (13, 12, 471);
INSERT INTO public.games VALUES (14, 12, 903);
INSERT INTO public.games VALUES (15, 13, 928);
INSERT INTO public.games VALUES (16, 13, 64);
INSERT INTO public.games VALUES (17, 12, 354);
INSERT INTO public.games VALUES (18, 12, 825);
INSERT INTO public.games VALUES (19, 12, 62);
INSERT INTO public.games VALUES (20, 14, 689);
INSERT INTO public.games VALUES (21, 14, 197);
INSERT INTO public.games VALUES (22, 15, 131);
INSERT INTO public.games VALUES (23, 15, 99);
INSERT INTO public.games VALUES (24, 14, 432);
INSERT INTO public.games VALUES (25, 14, 642);
INSERT INTO public.games VALUES (26, 14, 493);


--
-- Data for Name: usernames; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.usernames VALUES (1, 'Logan');
INSERT INTO public.usernames VALUES (2, 'Julia');
INSERT INTO public.usernames VALUES (3, 'John-Ross');
INSERT INTO public.usernames VALUES (4, 'Hyran');
INSERT INTO public.usernames VALUES (5, 'Eufemia');
INSERT INTO public.usernames VALUES (6, 'Fabian');
INSERT INTO public.usernames VALUES (7, 'jack');
INSERT INTO public.usernames VALUES (8, 'jj');
INSERT INTO public.usernames VALUES (9, 'jason');
INSERT INTO public.usernames VALUES (10, 'user_1768929966540');
INSERT INTO public.usernames VALUES (11, 'user_1768929966539');
INSERT INTO public.usernames VALUES (12, 'user_1768930419889');
INSERT INTO public.usernames VALUES (13, 'user_1768930419888');
INSERT INTO public.usernames VALUES (14, 'user_1768930498756');
INSERT INTO public.usernames VALUES (15, 'user_1768930498755');


--
-- Name: games_game_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.games_game_id_seq', 26, true);


--
-- Name: usernames_username_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.usernames_username_id_seq', 15, true);


--
-- Name: games games_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_pkey PRIMARY KEY (game_id);


--
-- Name: usernames usernames_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.usernames
    ADD CONSTRAINT usernames_pkey PRIMARY KEY (username_id);


--
-- Name: usernames usernames_username_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.usernames
    ADD CONSTRAINT usernames_username_key UNIQUE (username);


--
-- Name: games games_username_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_username_id_fkey FOREIGN KEY (username_id) REFERENCES public.usernames(username_id);


--
-- PostgreSQL database dump complete
--

