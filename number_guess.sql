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
    secret_number integer,
    user_id integer NOT NULL,
    num_of_guesses integer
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
-- Name: users; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.users (
    user_id integer NOT NULL,
    username character varying(22) NOT NULL,
    games_played integer DEFAULT 0
);


ALTER TABLE public.users OWNER TO freecodecamp;

--
-- Name: users_user_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.users_user_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.users_user_id_seq OWNER TO freecodecamp;

--
-- Name: users_user_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.users_user_id_seq OWNED BY public.users.user_id;


--
-- Name: games game_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games ALTER COLUMN game_id SET DEFAULT nextval('public.games_game_id_seq'::regclass);


--
-- Name: users user_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users ALTER COLUMN user_id SET DEFAULT nextval('public.users_user_id_seq'::regclass);


--
-- Data for Name: games; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.games VALUES (1, 56, 5, 3);
INSERT INTO public.games VALUES (2, 597, 5, 1);
INSERT INTO public.games VALUES (3, 626, 1, 3);
INSERT INTO public.games VALUES (4, 261, 5, 1);
INSERT INTO public.games VALUES (5, 98, 5, 1);
INSERT INTO public.games VALUES (6, 151, 5, 1);
INSERT INTO public.games VALUES (7, 757, 5, 1);
INSERT INTO public.games VALUES (8, 599, 5, 1);
INSERT INTO public.games VALUES (9, 322, 1, 2);
INSERT INTO public.games VALUES (10, 599, 19, 600);
INSERT INTO public.games VALUES (11, 983, 20, 984);
INSERT INTO public.games VALUES (12, 740, 19, 743);
INSERT INTO public.games VALUES (13, 309, 19, 310);
INSERT INTO public.games VALUES (14, 84, 19, 85);
INSERT INTO public.games VALUES (15, 804, 23, 1);
INSERT INTO public.games VALUES (16, 224, 24, 225);
INSERT INTO public.games VALUES (17, 743, 25, 744);
INSERT INTO public.games VALUES (18, 754, 24, 757);
INSERT INTO public.games VALUES (19, 72, 24, 73);
INSERT INTO public.games VALUES (20, 904, 24, 905);
INSERT INTO public.games VALUES (21, 683, 23, 2);
INSERT INTO public.games VALUES (22, 830, 26, 831);
INSERT INTO public.games VALUES (23, 813, 27, 814);
INSERT INTO public.games VALUES (24, 731, 26, 734);
INSERT INTO public.games VALUES (25, 80, 26, 81);
INSERT INTO public.games VALUES (26, 665, 26, 666);
INSERT INTO public.games VALUES (27, 632, 28, 633);
INSERT INTO public.games VALUES (28, 553, 29, 554);
INSERT INTO public.games VALUES (29, 887, 28, 890);
INSERT INTO public.games VALUES (30, 362, 28, 363);
INSERT INTO public.games VALUES (31, 193, 28, 194);
INSERT INTO public.games VALUES (32, 690, 30, 691);
INSERT INTO public.games VALUES (33, 128, 31, 129);
INSERT INTO public.games VALUES (34, 103, 30, 106);
INSERT INTO public.games VALUES (35, 689, 30, 690);
INSERT INTO public.games VALUES (36, 113, 30, 114);
INSERT INTO public.games VALUES (37, 963, 32, 964);
INSERT INTO public.games VALUES (38, 798, 33, 799);
INSERT INTO public.games VALUES (39, 68, 32, 71);
INSERT INTO public.games VALUES (40, 22, 32, 23);
INSERT INTO public.games VALUES (41, 204, 32, 205);
INSERT INTO public.games VALUES (42, 655, 34, 656);
INSERT INTO public.games VALUES (43, 339, 35, 340);
INSERT INTO public.games VALUES (44, 410, 34, 413);
INSERT INTO public.games VALUES (45, 248, 34, 249);
INSERT INTO public.games VALUES (46, 266, 34, 267);
INSERT INTO public.games VALUES (47, 930, 36, 931);
INSERT INTO public.games VALUES (48, 266, 37, 267);
INSERT INTO public.games VALUES (49, 43, 36, 46);
INSERT INTO public.games VALUES (50, 228, 36, 229);
INSERT INTO public.games VALUES (51, 629, 36, 630);
INSERT INTO public.games VALUES (52, 13, 38, 14);
INSERT INTO public.games VALUES (53, 269, 39, 270);
INSERT INTO public.games VALUES (54, 907, 38, 910);
INSERT INTO public.games VALUES (55, 324, 38, 325);
INSERT INTO public.games VALUES (56, 705, 38, 706);
INSERT INTO public.games VALUES (57, 438, 40, 12);
INSERT INTO public.games VALUES (58, 885, 41, 886);
INSERT INTO public.games VALUES (59, 454, 41, 455);
INSERT INTO public.games VALUES (60, 219, 42, 220);
INSERT INTO public.games VALUES (61, 949, 42, 950);
INSERT INTO public.games VALUES (62, 585, 41, 588);
INSERT INTO public.games VALUES (63, 88, 41, 89);
INSERT INTO public.games VALUES (64, 809, 41, 810);
INSERT INTO public.games VALUES (65, 347, 43, 348);
INSERT INTO public.games VALUES (66, 670, 43, 671);
INSERT INTO public.games VALUES (67, 292, 44, 293);
INSERT INTO public.games VALUES (68, 730, 44, 731);
INSERT INTO public.games VALUES (69, 51, 43, 54);
INSERT INTO public.games VALUES (70, 387, 43, 388);
INSERT INTO public.games VALUES (71, 195, 43, 196);
INSERT INTO public.games VALUES (72, 269, 45, 12);
INSERT INTO public.games VALUES (73, 76, 5, 3);
INSERT INTO public.games VALUES (74, 921, 46, 922);
INSERT INTO public.games VALUES (75, 950, 46, 951);
INSERT INTO public.games VALUES (76, 533, 47, 534);
INSERT INTO public.games VALUES (77, 665, 47, 666);
INSERT INTO public.games VALUES (78, 929, 46, 932);
INSERT INTO public.games VALUES (79, 848, 46, 849);
INSERT INTO public.games VALUES (80, 740, 46, 741);
INSERT INTO public.games VALUES (81, 327, 48, 328);
INSERT INTO public.games VALUES (82, 131, 48, 132);
INSERT INTO public.games VALUES (83, 133, 49, 134);
INSERT INTO public.games VALUES (84, 57, 49, 58);
INSERT INTO public.games VALUES (85, 222, 48, 225);
INSERT INTO public.games VALUES (86, 777, 48, 778);
INSERT INTO public.games VALUES (87, 596, 48, 597);
INSERT INTO public.games VALUES (88, 516, 50, 517);
INSERT INTO public.games VALUES (89, 234, 50, 235);
INSERT INTO public.games VALUES (90, 217, 51, 218);
INSERT INTO public.games VALUES (91, 429, 51, 430);
INSERT INTO public.games VALUES (92, 201, 50, 204);
INSERT INTO public.games VALUES (93, 992, 50, 993);
INSERT INTO public.games VALUES (94, 888, 50, 889);
INSERT INTO public.games VALUES (95, 138, 52, 139);
INSERT INTO public.games VALUES (96, 900, 52, 901);
INSERT INTO public.games VALUES (97, 997, 53, 998);
INSERT INTO public.games VALUES (98, 889, 53, 890);
INSERT INTO public.games VALUES (99, 780, 52, 783);
INSERT INTO public.games VALUES (100, 843, 52, 844);
INSERT INTO public.games VALUES (101, 732, 52, 733);
INSERT INTO public.games VALUES (102, 854, 54, 855);
INSERT INTO public.games VALUES (103, 348, 54, 349);
INSERT INTO public.games VALUES (104, 750, 55, 751);
INSERT INTO public.games VALUES (105, 688, 55, 689);
INSERT INTO public.games VALUES (106, 663, 54, 666);
INSERT INTO public.games VALUES (107, 958, 54, 959);
INSERT INTO public.games VALUES (108, 500, 54, 501);
INSERT INTO public.games VALUES (109, 80, 56, 81);
INSERT INTO public.games VALUES (110, 413, 56, 414);
INSERT INTO public.games VALUES (111, 818, 57, 819);
INSERT INTO public.games VALUES (112, 375, 57, 376);
INSERT INTO public.games VALUES (113, 129, 56, 132);
INSERT INTO public.games VALUES (114, 328, 56, 329);
INSERT INTO public.games VALUES (115, 418, 56, 419);
INSERT INTO public.games VALUES (116, 172, 59, 173);
INSERT INTO public.games VALUES (117, 888, 59, 889);
INSERT INTO public.games VALUES (118, 773, 60, 774);
INSERT INTO public.games VALUES (119, 266, 60, 267);
INSERT INTO public.games VALUES (120, 592, 59, 595);
INSERT INTO public.games VALUES (121, 538, 59, 539);
INSERT INTO public.games VALUES (122, 920, 59, 921);
INSERT INTO public.games VALUES (123, 611, 61, 612);
INSERT INTO public.games VALUES (124, 685, 61, 686);
INSERT INTO public.games VALUES (125, 821, 62, 822);
INSERT INTO public.games VALUES (126, 696, 62, 697);
INSERT INTO public.games VALUES (127, 32, 61, 35);
INSERT INTO public.games VALUES (128, 102, 61, 103);
INSERT INTO public.games VALUES (129, 629, 61, 630);
INSERT INTO public.games VALUES (130, 583, 63, 16);
INSERT INTO public.games VALUES (131, 106, 66, 107);
INSERT INTO public.games VALUES (132, 622, 66, 623);
INSERT INTO public.games VALUES (133, 467, 67, 468);
INSERT INTO public.games VALUES (134, 50, 67, 51);
INSERT INTO public.games VALUES (135, 528, 66, 531);
INSERT INTO public.games VALUES (136, 153, 66, 154);
INSERT INTO public.games VALUES (137, 496, 66, 497);
INSERT INTO public.games VALUES (138, 806, 69, 807);
INSERT INTO public.games VALUES (139, 757, 69, 758);
INSERT INTO public.games VALUES (140, 662, 70, 663);
INSERT INTO public.games VALUES (141, 627, 70, 628);
INSERT INTO public.games VALUES (142, 56, 69, 59);
INSERT INTO public.games VALUES (143, 171, 69, 172);
INSERT INTO public.games VALUES (144, 167, 69, 168);
INSERT INTO public.games VALUES (145, 579, 71, 580);
INSERT INTO public.games VALUES (146, 339, 71, 340);
INSERT INTO public.games VALUES (147, 87, 72, 88);
INSERT INTO public.games VALUES (148, 354, 72, 355);
INSERT INTO public.games VALUES (149, 887, 71, 890);
INSERT INTO public.games VALUES (150, 335, 71, 336);
INSERT INTO public.games VALUES (151, 970, 71, 971);
INSERT INTO public.games VALUES (152, 631, 73, 632);
INSERT INTO public.games VALUES (153, 860, 73, 861);
INSERT INTO public.games VALUES (154, 37, 74, 38);
INSERT INTO public.games VALUES (155, 330, 74, 331);
INSERT INTO public.games VALUES (156, 529, 73, 532);
INSERT INTO public.games VALUES (157, 996, 73, 997);
INSERT INTO public.games VALUES (158, 791, 73, 792);
INSERT INTO public.games VALUES (159, 296, 23, 1);
INSERT INTO public.games VALUES (160, 32, 2, 1);
INSERT INTO public.games VALUES (161, 938, 75, 939);
INSERT INTO public.games VALUES (162, 690, 75, 691);
INSERT INTO public.games VALUES (163, 601, 76, 602);
INSERT INTO public.games VALUES (164, 533, 76, 534);
INSERT INTO public.games VALUES (165, 759, 75, 762);
INSERT INTO public.games VALUES (166, 174, 75, 175);
INSERT INTO public.games VALUES (167, 171, 75, 172);
INSERT INTO public.games VALUES (168, 86, 77, 87);
INSERT INTO public.games VALUES (169, 955, 77, 956);
INSERT INTO public.games VALUES (170, 529, 78, 530);
INSERT INTO public.games VALUES (171, 184, 78, 185);
INSERT INTO public.games VALUES (172, 2, 77, 5);
INSERT INTO public.games VALUES (173, 218, 77, 219);
INSERT INTO public.games VALUES (174, 868, 77, 869);
INSERT INTO public.games VALUES (175, 114, 79, 115);
INSERT INTO public.games VALUES (176, 497, 79, 498);
INSERT INTO public.games VALUES (177, 901, 80, 902);
INSERT INTO public.games VALUES (178, 287, 80, 288);
INSERT INTO public.games VALUES (179, 536, 79, 539);
INSERT INTO public.games VALUES (180, 836, 79, 837);
INSERT INTO public.games VALUES (181, 601, 79, 602);
INSERT INTO public.games VALUES (182, 355, 81, 356);
INSERT INTO public.games VALUES (183, 230, 81, 231);
INSERT INTO public.games VALUES (184, 709, 82, 710);
INSERT INTO public.games VALUES (185, 496, 82, 497);
INSERT INTO public.games VALUES (186, 727, 81, 730);
INSERT INTO public.games VALUES (187, 987, 81, 988);
INSERT INTO public.games VALUES (188, 476, 81, 477);
INSERT INTO public.games VALUES (189, 86, 83, 87);
INSERT INTO public.games VALUES (190, 999, 83, 1000);
INSERT INTO public.games VALUES (191, 112, 84, 113);
INSERT INTO public.games VALUES (192, 190, 84, 191);
INSERT INTO public.games VALUES (193, 760, 83, 763);
INSERT INTO public.games VALUES (194, 37, 83, 38);
INSERT INTO public.games VALUES (195, 149, 83, 150);


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.users VALUES (23, 'DD', 1);
INSERT INTO public.users VALUES (2, 'BBBB', 1);
INSERT INTO public.users VALUES (1, 'AAAAA', 0);
INSERT INTO public.users VALUES (3, 'user_1771895110267', 0);
INSERT INTO public.users VALUES (4, 'user_1771895110266', 0);
INSERT INTO public.users VALUES (6, 'c', 0);
INSERT INTO public.users VALUES (7, 'user_1771897290737', 0);
INSERT INTO public.users VALUES (8, 'user_1771897290736', 0);
INSERT INTO public.users VALUES (9, 'user_1771897308705', 0);
INSERT INTO public.users VALUES (10, 'user_1771897308704', 0);
INSERT INTO public.users VALUES (11, 'user_1771897430444', 0);
INSERT INTO public.users VALUES (12, 'user_1771897430443', 0);
INSERT INTO public.users VALUES (13, 'user_1771897574651', 0);
INSERT INTO public.users VALUES (14, 'user_1771897574650', 0);
INSERT INTO public.users VALUES (15, 'user_1771897738314', 0);
INSERT INTO public.users VALUES (16, 'user_1771897738313', 0);
INSERT INTO public.users VALUES (17, 'user_1771898260801', 0);
INSERT INTO public.users VALUES (18, 'user_1771898260800', 0);
INSERT INTO public.users VALUES (19, 'user_1771995982748', 0);
INSERT INTO public.users VALUES (20, 'user_1771995982747', 0);
INSERT INTO public.users VALUES (21, 'user_1771996058284', 0);
INSERT INTO public.users VALUES (22, 'user_1771996058283', 0);
INSERT INTO public.users VALUES (24, 'user_1771996229058', 0);
INSERT INTO public.users VALUES (25, 'user_1771996229057', 0);
INSERT INTO public.users VALUES (26, 'user_1771996363193', 0);
INSERT INTO public.users VALUES (27, 'user_1771996363192', 0);
INSERT INTO public.users VALUES (28, 'user_1771996631190', 0);
INSERT INTO public.users VALUES (29, 'user_1771996631189', 0);
INSERT INTO public.users VALUES (30, 'user_1771996763490', 0);
INSERT INTO public.users VALUES (31, 'user_1771996763489', 0);
INSERT INTO public.users VALUES (32, 'user_1771996800679', 0);
INSERT INTO public.users VALUES (33, 'user_1771996800678', 0);
INSERT INTO public.users VALUES (34, 'user_1771996819968', 0);
INSERT INTO public.users VALUES (35, 'user_1771996819967', 0);
INSERT INTO public.users VALUES (36, 'user_1771996827800', 0);
INSERT INTO public.users VALUES (37, 'user_1771996827799', 0);
INSERT INTO public.users VALUES (38, 'user_1771996855295', 0);
INSERT INTO public.users VALUES (39, 'user_1771996855294', 0);
INSERT INTO public.users VALUES (40, 'FFFF', 0);
INSERT INTO public.users VALUES (41, 'user_1771997053395', 0);
INSERT INTO public.users VALUES (42, 'user_1771997053394', 0);
INSERT INTO public.users VALUES (43, 'user_1771997132272', 0);
INSERT INTO public.users VALUES (44, 'user_1771997132271', 0);
INSERT INTO public.users VALUES (45, 'DDDD', 0);
INSERT INTO public.users VALUES (5, 'C', 0);
INSERT INTO public.users VALUES (68, 'dd', 0);
INSERT INTO public.users VALUES (47, 'user_1771998042837', 0);
INSERT INTO public.users VALUES (46, 'user_1771998042838', 0);
INSERT INTO public.users VALUES (70, 'user_1771998805517', 0);
INSERT INTO public.users VALUES (49, 'user_1771998214924', 0);
INSERT INTO public.users VALUES (69, 'user_1771998805518', 0);
INSERT INTO public.users VALUES (48, 'user_1771998214925', 0);
INSERT INTO public.users VALUES (51, 'user_1771998302942', 0);
INSERT INTO public.users VALUES (50, 'user_1771998302943', 0);
INSERT INTO public.users VALUES (72, 'user_1771998986667', 0);
INSERT INTO public.users VALUES (53, 'user_1771998353474', 0);
INSERT INTO public.users VALUES (71, 'user_1771998986668', 0);
INSERT INTO public.users VALUES (52, 'user_1771998353475', 0);
INSERT INTO public.users VALUES (55, 'user_1771998363743', 0);
INSERT INTO public.users VALUES (74, 'user_1771999012821', 0);
INSERT INTO public.users VALUES (54, 'user_1771998363744', 0);
INSERT INTO public.users VALUES (73, 'user_1771999012822', 0);
INSERT INTO public.users VALUES (57, 'user_1771998370173', 0);
INSERT INTO public.users VALUES (56, 'user_1771998370174', 0);
INSERT INTO public.users VALUES (58, 'AAAA', 0);
INSERT INTO public.users VALUES (60, 'user_1771998386569', 0);
INSERT INTO public.users VALUES (59, 'user_1771998386570', 0);
INSERT INTO public.users VALUES (62, 'user_1771998428756', 0);
INSERT INTO public.users VALUES (61, 'user_1771998428757', 0);
INSERT INTO public.users VALUES (63, 'Z', 0);
INSERT INTO public.users VALUES (64, 'user_1771998562914', 0);
INSERT INTO public.users VALUES (65, 'user_1771998562913', 0);
INSERT INTO public.users VALUES (67, 'user_1771998740238', 0);
INSERT INTO public.users VALUES (66, 'user_1771998740239', 0);
INSERT INTO public.users VALUES (76, 'user_1771999314113', 2);
INSERT INTO public.users VALUES (75, 'user_1771999314114', 5);
INSERT INTO public.users VALUES (78, 'user_1771999366334', 2);
INSERT INTO public.users VALUES (77, 'user_1771999366335', 5);
INSERT INTO public.users VALUES (80, 'user_1771999394022', 2);
INSERT INTO public.users VALUES (79, 'user_1771999394023', 5);
INSERT INTO public.users VALUES (82, 'user_1771999419605', 2);
INSERT INTO public.users VALUES (81, 'user_1771999419606', 5);
INSERT INTO public.users VALUES (84, 'user_1771999481241', 2);
INSERT INTO public.users VALUES (83, 'user_1771999481242', 5);


--
-- Name: games_game_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.games_game_id_seq', 195, true);


--
-- Name: users_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.users_user_id_seq', 84, true);


--
-- Name: games games_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_pkey PRIMARY KEY (game_id);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (user_id);


--
-- Name: games games_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(user_id);


--
-- PostgreSQL database dump complete
--

