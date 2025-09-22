--
-- PostgreSQL database dump
--

\restrict 9ozz4GTq8Rka0pxlzgkYMZ26VV5DOG5OhPikSVXhSHVlk0OaW1VQk0MWnBIObtj

-- Dumped from database version 17.6
-- Dumped by pg_dump version 17.6

-- Started on 2025-09-22 17:53:38

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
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
-- TOC entry 218 (class 1259 OID 16466)
-- Name: Account; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Account" (
    account_id integer NOT NULL,
    balance integer NOT NULL,
    currency_type character varying NOT NULL,
    account_type character varying NOT NULL,
    owner_id integer NOT NULL
);


ALTER TABLE public."Account" OWNER TO postgres;

--
-- TOC entry 4897 (class 0 OID 16466)
-- Dependencies: 218
-- Data for Name: Account; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Account" (account_id, balance, currency_type, account_type, owner_id) FROM stdin;
2	0	dollar	personal	1
1	0	euro	personal	3
\.


--
-- TOC entry 4750 (class 2606 OID 16472)
-- Name: Account account_pk; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Account"
    ADD CONSTRAINT account_pk PRIMARY KEY (account_id);


--
-- TOC entry 4751 (class 2606 OID 16483)
-- Name: Account owner_pk; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Account"
    ADD CONSTRAINT owner_pk FOREIGN KEY (owner_id) REFERENCES public.client(client_id) NOT VALID;


-- Completed on 2025-09-22 17:53:38

--
-- PostgreSQL database dump complete
--

\unrestrict 9ozz4GTq8Rka0pxlzgkYMZ26VV5DOG5OhPikSVXhSHVlk0OaW1VQk0MWnBIObtj

