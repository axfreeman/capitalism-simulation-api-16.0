--
-- PostgreSQL database dump
--

\restrict gkShanjE1hGgAc5uW5TODuHLJJQQIyG4nVOOP5yMbz22ZcUrI3M2kv21teEEJ5C

-- Dumped from database version 19.0
-- Dumped by pg_dump version 19.0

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
-- Name: buyers; Type: TABLE; Schema: public; Owner: admin
--

CREATE TABLE public.buyers (
    id integer NOT NULL,
    owner_type character varying,
    simulation_id integer,
    purchase_stock_id integer,
    money_stock_id integer,
    commodity_id integer
);


ALTER TABLE public.buyers OWNER TO admin;

--
-- Name: buyers_id_seq; Type: SEQUENCE; Schema: public; Owner: admin
--

CREATE SEQUENCE public.buyers_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.buyers_id_seq OWNER TO admin;

--
-- Name: buyers_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: admin
--

ALTER SEQUENCE public.buyers_id_seq OWNED BY public.buyers.id;


--
-- Name: class_stocks; Type: TABLE; Schema: public; Owner: admin
--

CREATE TABLE public.class_stocks (
    id integer NOT NULL,
    class_id integer NOT NULL,
    simulation_id integer NOT NULL,
    commodity_id integer NOT NULL,
    name character varying,
    usage_type character varying,
    size double precision,
    value double precision,
    price double precision,
    requirement double precision,
    demand double precision
);


ALTER TABLE public.class_stocks OWNER TO admin;

--
-- Name: class_stocks_id_seq; Type: SEQUENCE; Schema: public; Owner: admin
--

CREATE SEQUENCE public.class_stocks_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.class_stocks_id_seq OWNER TO admin;

--
-- Name: class_stocks_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: admin
--

ALTER SEQUENCE public.class_stocks_id_seq OWNED BY public.class_stocks.id;


--
-- Name: commodities; Type: TABLE; Schema: public; Owner: admin
--

CREATE TABLE public.commodities (
    id integer NOT NULL,
    simulation_id integer NOT NULL,
    name character varying,
    short_name character varying,
    image_name character varying,
    origin character varying,
    usage character varying,
    size double precision,
    total_value double precision,
    total_price double precision,
    unit_value double precision,
    unit_price double precision,
    turnover_time double precision,
    demand double precision,
    supply double precision,
    allocation_ratio double precision,
    display_order integer,
    tooltip character varying,
    monetarily_effective_demand double precision,
    investment_proportion double precision,
    successor_id integer
);


ALTER TABLE public.commodities OWNER TO admin;

--
-- Name: commodities_id_seq; Type: SEQUENCE; Schema: public; Owner: admin
--

CREATE SEQUENCE public.commodities_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.commodities_id_seq OWNER TO admin;

--
-- Name: commodities_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: admin
--

ALTER SEQUENCE public.commodities_id_seq OWNED BY public.commodities.id;


--
-- Name: industries; Type: TABLE; Schema: public; Owner: admin
--

CREATE TABLE public.industries (
    id integer NOT NULL,
    simulation_id integer NOT NULL,
    name character varying,
    short_name character varying,
    image_name character varying,
    output_scale double precision,
    output_growth_rate double precision,
    initial_capital double precision,
    work_in_progress double precision,
    current_capital double precision,
    profit double precision,
    profit_rate double precision,
    successor_id integer,
    output character varying(100)
);


ALTER TABLE public.industries OWNER TO admin;

--
-- Name: industries_id_seq; Type: SEQUENCE; Schema: public; Owner: admin
--

CREATE SEQUENCE public.industries_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.industries_id_seq OWNER TO admin;

--
-- Name: industries_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: admin
--

ALTER SEQUENCE public.industries_id_seq OWNED BY public.industries.id;


--
-- Name: industry_stocks; Type: TABLE; Schema: public; Owner: admin
--

CREATE TABLE public.industry_stocks (
    id integer NOT NULL,
    industry_id integer NOT NULL,
    simulation_id integer NOT NULL,
    commodity_id integer NOT NULL,
    name character varying,
    usage_type character varying,
    origin character varying,
    size double precision,
    value double precision,
    price double precision,
    requirement double precision,
    demand double precision
);


ALTER TABLE public.industry_stocks OWNER TO admin;

--
-- Name: industry_stocks_id_seq; Type: SEQUENCE; Schema: public; Owner: admin
--

CREATE SEQUENCE public.industry_stocks_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.industry_stocks_id_seq OWNER TO admin;

--
-- Name: industry_stocks_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: admin
--

ALTER SEQUENCE public.industry_stocks_id_seq OWNED BY public.industry_stocks.id;


--
-- Name: sellers; Type: TABLE; Schema: public; Owner: admin
--

CREATE TABLE public.sellers (
    id integer NOT NULL,
    owner_type character varying,
    simulation_id integer,
    sales_stock_id integer,
    money_stock_id integer,
    commodity_id integer
);


ALTER TABLE public.sellers OWNER TO admin;

--
-- Name: sellers_id_seq; Type: SEQUENCE; Schema: public; Owner: admin
--

CREATE SEQUENCE public.sellers_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.sellers_id_seq OWNER TO admin;

--
-- Name: sellers_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: admin
--

ALTER SEQUENCE public.sellers_id_seq OWNED BY public.sellers.id;


--
-- Name: simulations; Type: TABLE; Schema: public; Owner: admin
--

CREATE TABLE public.simulations (
    id integer NOT NULL,
    name character varying NOT NULL,
    time_stamp integer,
    username character varying,
    state character varying,
    periods_per_year double precision,
    population_growth_rate double precision,
    investment_ratio double precision,
    labour_supply_response character varying,
    price_response_type character varying,
    melt_response_type character varying,
    "setPriceMode" character varying,
    total_value double precision,
    total_price double precision,
    melt double precision,
    currency_symbol character varying,
    quantity_symbol character varying,
    investment_algorithm character varying
);


ALTER TABLE public.simulations OWNER TO admin;

--
-- Name: simulations_id_seq; Type: SEQUENCE; Schema: public; Owner: admin
--

CREATE SEQUENCE public.simulations_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.simulations_id_seq OWNER TO admin;

--
-- Name: simulations_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: admin
--

ALTER SEQUENCE public.simulations_id_seq OWNED BY public.simulations.id;


--
-- Name: social_classes; Type: TABLE; Schema: public; Owner: admin
--

CREATE TABLE public.social_classes (
    id integer NOT NULL,
    simulation_id integer NOT NULL,
    name character varying,
    image_name character varying,
    population double precision,
    consumption_ratio double precision,
    revenue double precision,
    assets double precision,
    successor_id integer,
    output character varying(100)
);


ALTER TABLE public.social_classes OWNER TO admin;

--
-- Name: social_classes_id_seq; Type: SEQUENCE; Schema: public; Owner: admin
--

CREATE SEQUENCE public.social_classes_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.social_classes_id_seq OWNER TO admin;

--
-- Name: social_classes_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: admin
--

ALTER SEQUENCE public.social_classes_id_seq OWNED BY public.social_classes.id;


--
-- Name: trace; Type: TABLE; Schema: public; Owner: admin
--

CREATE TABLE public.trace (
    id integer NOT NULL,
    simulation_id integer,
    time_stamp integer,
    username character varying(50),
    level integer,
    message character varying(200)
);


ALTER TABLE public.trace OWNER TO admin;

--
-- Name: trace_id_seq; Type: SEQUENCE; Schema: public; Owner: admin
--

CREATE SEQUENCE public.trace_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.trace_id_seq OWNER TO admin;

--
-- Name: trace_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: admin
--

ALTER SEQUENCE public.trace_id_seq OWNED BY public.trace.id;


--
-- Name: users; Type: TABLE; Schema: public; Owner: admin
--

CREATE TABLE public.users (
    username character varying NOT NULL,
    password character varying,
    current_simulation_id integer NOT NULL,
    api_key character varying,
    is_locked boolean,
    role character varying
);


ALTER TABLE public.users OWNER TO admin;

--
-- Name: buyers id; Type: DEFAULT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.buyers ALTER COLUMN id SET DEFAULT nextval('public.buyers_id_seq'::regclass);


--
-- Name: class_stocks id; Type: DEFAULT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.class_stocks ALTER COLUMN id SET DEFAULT nextval('public.class_stocks_id_seq'::regclass);


--
-- Name: commodities id; Type: DEFAULT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.commodities ALTER COLUMN id SET DEFAULT nextval('public.commodities_id_seq'::regclass);


--
-- Name: industries id; Type: DEFAULT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.industries ALTER COLUMN id SET DEFAULT nextval('public.industries_id_seq'::regclass);


--
-- Name: industry_stocks id; Type: DEFAULT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.industry_stocks ALTER COLUMN id SET DEFAULT nextval('public.industry_stocks_id_seq'::regclass);


--
-- Name: sellers id; Type: DEFAULT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.sellers ALTER COLUMN id SET DEFAULT nextval('public.sellers_id_seq'::regclass);


--
-- Name: simulations id; Type: DEFAULT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.simulations ALTER COLUMN id SET DEFAULT nextval('public.simulations_id_seq'::regclass);


--
-- Name: social_classes id; Type: DEFAULT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.social_classes ALTER COLUMN id SET DEFAULT nextval('public.social_classes_id_seq'::regclass);


--
-- Name: trace id; Type: DEFAULT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.trace ALTER COLUMN id SET DEFAULT nextval('public.trace_id_seq'::regclass);


--
-- Data for Name: buyers; Type: TABLE DATA; Schema: public; Owner: admin
--

COPY public.buyers (id, owner_type, simulation_id, purchase_stock_id, money_stock_id, commodity_id) FROM stdin;
19	Industry	11	136	140	60
20	Industry	11	137	140	59
21	Industry	11	141	139	59
22	Industry	11	142	139	60
23	Class	11	133	134	63
24	Class	11	135	136	63
\.


--
-- Data for Name: class_stocks; Type: TABLE DATA; Schema: public; Owner: admin
--

COPY public.class_stocks (id, class_id, simulation_id, commodity_id, name, usage_type, size, value, price, requirement, demand) FROM stdin;
2	20	1	1	Capitalists.Consumption.Consumption.(id_2)(sim_1)	Consumption	0	0	0	1	0
3	20	1	4	Capitalists.Money.Money.(id_3)(sim_1)	Money	1500	1500	1500	0	0
11	21	1	1	Workers.Consumption.Consumption.(id_11)(sim_1)	Consumption	0	0	0	0.5	0
12	21	1	4	Workers.Money.Money.(id_12)(sim_1)	Money	1500	1500	1500	0	0
13	21	1	2	Workers.Sales.Labour Power.(id_13)(sim_1)	Sales	3000	1500	1500	0	0
14	20	1	37	Capitalists.Sales.Capital Services.(id_14)(sim_1)	Sales	0	0	0	0	0
15	22	2	5	Capitalists.Consumption.Consumption.(id_15)(sim_2)	Consumption	0	0	0	1	0
16	22	2	8	Capitalists.Money.Money.(id_16)(sim_2)	Money	1500	1500	1500	0	0
25	23	2	5	Workers.Consumption.Consumption.(id_25)(sim_2)	Consumption	0	0	0	0.5	0
26	23	2	8	Workers.Money.Money.(id_26)(sim_2)	Money	1500	1500	1500	0	0
27	23	2	6	Workers.Sales.Labour Power.(id_27)(sim_2)	Sales	3000	1500	1500	0	0
28	22	2	38	Capitalists.Sales.Capital Services.(id_28)(sim_2)	Sales	0	0	0	0	0
43	26	3	14	Capitalists.Consumption.Luxuries.(id_43)(sim_4)	Consumption	0	0	0	0.5	0
44	26	3	16	Capitalists.Money.Money.(id_44)(sim_4)	Money	3000	3000	3000	0	0
45	26	3	17	Capitalists.Consumption.Necessities.(id_45)(sim_4)	Consumption	0	0	0	0.5	0
58	27	3	16	Workers.Money.Money.(id_58)(sim_4)	Money	1500	1500	1500	0	0
59	27	3	13	Workers.Sales.Labour Power.(id_59)(sim_4)	Sales	3500	1750	1750	0	0
60	27	3	14	Workers.Consumption.Luxuries.(id_60)(sim_4)	Consumption	0	0	0	0	0
61	27	3	17	Workers.Consumption.Necessities.(id_61)(sim_4)	Consumption	0	0	0	0.5	0
62	26	3	40	Capitalists.Sales.Capital Services.(id_62)(sim_4)	Sales	0	0	0	0	0
63	28	4	18	Capitalists.Consumption.Consumption.(id_63)(sim_5)	Consumption	0	0	0	1	0
64	28	4	21	Capitalists.Money.Money.(id_64)(sim_5)	Money	1750	1750	1750	0	0
73	29	4	18	Workers.Consumption.Consumption.(id_73)(sim_5)	Consumption	0	0	0	0.5	0
74	29	4	19	Workers.Sales.Labour Power.(id_74)(sim_5)	Sales	3500	1750	1750	0	0
75	29	4	21	Workers.Money.Money.(id_75)(sim_5)	Money	3500	3500	3500	0	0
76	28	4	41	Capitalists.Sales.Capital Services.(id_76)(sim_5)	Sales	0	0	0	0	0
77	30	5	22	Capitalists.Consumption.Consumption.(id_77)(sim_6)	Consumption	0	0	0	1	0
78	30	5	25	Capitalists.Money.Money.(id_78)(sim_6)	Money	6000	6000	6000	0	0
87	31	5	22	Workers.Consumption.Consumption.(id_87)(sim_6)	Consumption	0	0	0	0.5	0
88	31	5	25	Workers.Money.Money.(id_88)(sim_6)	Money	12000	12000	12000	0	0
89	31	5	23	Workers.Sales.Labour Power.(id_89)(sim_6)	Sales	12000	6000	6000	0	0
90	30	5	42	Capitalists.Sales.Capital Services.(id_90)(sim_6)	Sales	0	0	0	0	0
91	33	6	27	Capitalists.Consumption.Consumption.(id_91)(sim_6)	Consumption	0	0	0	0	0
92	33	6	30	Capitalists.Money.Money.(id_92)(sim_6)	Money	3000	3000	3000	0	0
108	34	6	27	Workers.Consumption.Consumption.(id_108)(sim_6)	Consumption	0	0	0	0	0
112	34	6	30	Workers.Money.Money.(id_112)(sim_6)	Money	3000	3000	3000	0	0
113	34	6	29	Workers.Sales.Labour Power.(id_113)(sim_6)	Sales	300	150	150	0	0
114	33	6	43	Capitalists.Sales.Capital Services.(id_114)(sim_6)	Sales	0	0	0	0	0
115	35	7	44	Capitalists.Consumption.Consumption.7	Consumption	0	0	0	1	0
116	35	7	47	Capitalists.Money.Money.7	Money	1500	1500	1500	0	0
117	36	7	44	Workers.Consumption.Consumption.7	Consumption	0	0	0	0.5	0
118	36	7	47	Workers.Money.Money.7	Money	1500	1500	1500	0	0
119	36	7	45	Workers.Labour Power.Sales.7	Sales	3000	1500	1500	0	0
120	35	7	48	Capitalists.Capital Services.Sales.7	Sales	0	0	0	0	0
122	37	9	52	Capitalists.Money.Money.9	Money	1500	1500	1500	0	0
124	38	9	52	Workers.Money.Money.9	Money	1500	1500	1500	0	0
125	38	9	50	Workers.Labour Power.Sales.9	Sales	3000	1500	1500	0	0
126	37	9	53	Capitalists.Capital Services.Sales.9	Sales	0	0	0	0	0
121	37	9	49	Capitalists.Consumption.Consumption.9	Consumption	0	0	0	1	1500
123	38	9	49	Workers.Consumption.Consumption.9	Consumption	0	0	0	0.5	1500
131	40	10	55	Workers.Labour Power.Sales.10	Sales	3000	1500	1500	0	0
132	39	10	58	Capitalists.Capital Services.Sales.10	Sales	1500	1500	1500	0	0
130	40	10	57	Workers.Money.Money.10	Money	1500	1500	1500	0	0
127	39	10	54	Capitalists.Consumption.Consumption.10	Consumption	0	0	0	1	0
129	40	10	54	Workers.Consumption.Consumption.10	Consumption	0	0	0	0.5	0
128	39	10	57	Capitalists.Money.Money.10	Money	0	0	0	0	0
133	41	11	63	Capitalists.Consumption.Consumption.11	Consumption	0	0	0	1	0
134	41	11	61	Capitalists.Money.Money.11	Money	1500	1500	1500	0	0
135	42	11	63	Workers.Consumption.Consumption.11	Consumption	0	0	0	0.5	0
136	42	11	61	Workers.Money.Money.11	Money	1500	1500	1500	0	0
137	42	11	59	Workers.Labour Power.Sales.11	Sales	3000	1500	1500	0	0
138	41	11	62	Capitalists.Capital Services.Sales.11	Sales	0	0	0	0	0
\.


--
-- Data for Name: commodities; Type: TABLE DATA; Schema: public; Owner: admin
--

COPY public.commodities (id, simulation_id, name, short_name, image_name, origin, usage, size, total_value, total_price, unit_value, unit_price, turnover_time, demand, supply, allocation_ratio, display_order, tooltip, monetarily_effective_demand, investment_proportion, successor_id) FROM stdin;
5	2	Consumption	Cn	necessities.png	INDUSTRIAL	CONSUMPTION	0	0	0	1	1	1	0	0	0	3	Necessities	0	0	\N
6	2	Labour Power	V	labourPower.png	SOCIAL	PRODUCTIVE	0	0	0	0.5	0.5	1	0	0	0	2	Waged labour	0	0	\N
7	2	Means of Production	C	Means of Production.png	INDUSTRIAL	PRODUCTIVE	0	0	0	1	1	1	0	0	0	1	Anything used during production	0	0	\N
8	2	Money	M		MONEY	MONEY	0	0	0	1	1	0	0	0	0	4	Money	0	0	\N
13	3	Labour Power	V	labourPower.png	SOCIAL	PRODUCTIVE	0	0	0	0.5	0.5	1	0	0	0	1	Waged labour	0	0	\N
14	3	Luxuries	Cn	luxuries.png	INDUSTRIAL	CONSUMPTION	0	0	0	1	1	1	0	0	0	4	Luxuries	0	0	\N
15	3	Means of Production	C	Means of Production.png	INDUSTRIAL	PRODUCTIVE	0	0	0	1	1	1	0	0	0	2	Anything used during production	0	0	\N
16	3	Money	M	money.png	MONEY	MONEY	0	0	0	1	1	0	0	0	0	5	Money	0	0	\N
17	3	Necessities	Cn	necessities.png	INDUSTRIAL	CONSUMPTION	0	0	0	1	1	1	0	0	0	3	Necessities	0	0	\N
18	4	Necessities	Cn	necessities.png	INDUSTRIAL	CONSUMPTION	0	0	0	1	1	1	0	0	0	3	Necessities	0	0	\N
19	4	Labour Power	V	labourPower.png	SOCIAL	PRODUCTIVE	0	0	0	0.5	0.5	1	0	0	0	2	Waged labour	0	0	\N
20	4	Means of Production	C		INDUSTRIAL	PRODUCTIVE	0	0	0	1	1	1	0	0	0	1	Anything used during production	0	0	\N
21	4	Money	M	money.png	MONEY	MONEY	0	0	0	1	1	0	0	0	0	4	Money	0	0	\N
22	5	Consumption	Cn	necessities.png	INDUSTRIAL	CONSUMPTION	0	0	0	1	1	1	0	0	0	3	Necessities	0	0	\N
23	5	Labour Power	V	labourPower.png	SOCIAL	PRODUCTIVE	0	0	0	0.5	0.5	1	0	0	0	2	Waged labour	0	0	\N
24	5	Means of Production	C	Means of Production.png	INDUSTRIAL	PRODUCTIVE	0	0	0	1	1	1	0	0	0	1	Anything used during production	0	0	\N
25	5	Money	M		MONEY	MONEY	0	0	0	1	1	0	0	0	0	4	Money	0	0	\N
26	6	Circulating	Cc		INDUSTRIAL	PRODUCTIVE	0	0	0	1	1	60	0	0	0	1	Raw Materials	0	0	\N
27	6	Consumption	Cn	necessities.png	INDUSTRIAL	CONSUMPTION	0	0	0	0.5	0.5	1	0	0	0	3	Necessities	0	0	\N
28	6	Fixed	Cf		INDUSTRIAL	PRODUCTIVE	0	0	0	1	1	360	0	0	0	1	Machinery	0	0	\N
29	6	Labour Power	V	labourPower.png	SOCIAL	PRODUCTIVE	0	0	0	0.5	0.5	1	0	0	0	2	Waged labour	0	0	\N
30	6	Money	M		MONEY	MONEY	0	0	0	1	1	0	0	0	0	4	Money	0	0	\N
38	2	Capital Services	K		SOCIAL	Useless	0	0	0	1	1	360	0	0	0	1	UNDEFINED	0	0	\N
40	3	Capital Services	K	useless.png	SOCIAL	Useless	0	0	0	1	1	360	0	0	0	1	UNDEFINED	0	0	\N
41	4	Capital Services	K	useless.png	SOCIAL	Useless	0	0	0	1	1	360	0	0	0	1	UNDEFINED	0	0	\N
42	5	Capital Services	K	useless.png	SOCIAL	Useless	0	0	0	1	1	360	0	0	0	1	UNDEFINED	0	0	\N
43	6	Capital Services	K		SOCIAL	Useless	0	0	0	1	1	360	0	0	0	1	UNDEFINED	0	0	\N
44	7	Consumption	N	necessities.png	INDUSTRIAL	CONSUMPTION	3000	3000	3000	1	1	1	0	3000	1	3	Necessities	0	0	\N
45	7	Labour Power	Ðœ	labourPower.png	SOCIAL	PRODUCTIVE	3000	1500	1500	0.5	0.5	1	0	3000	0	2	Waged labour	0	0	\N
46	7	Means of Production	Ð¡	Means of Production.png	INDUSTRIAL	PRODUCTIVE	6000	6000	6000	1	1	1	0	6000	1	1	Anything used during production	0	0	\N
47	7	Money	M	money.mpg	MONEY	MONEY	15000	15000	15000	1	1	0	0	0	0	4	Money	0	0	\N
48	7	Capital Services	K	capital services.png	SOCIAL	Useless	0	0	0	1	1	360	0	0	0	1	UNDEFINED	0	0	\N
3	1	Means of Production	Ð¡	Means of Production.png	INDUSTRIAL	PRODUCTIVE	6000	6000	6000	1	1	1	0	6000	1	1	Anything used during production	0	0	60
49	9	Consumption	N	necessities.png	INDUSTRIAL	CONSUMPTION	3000	3000	3000	1	1	1	3000	3000	1	3	Necessities	0	0	44
4	1	Money	M	money.mpg	MONEY	MONEY	12000	12000	12000	1	1	0	0	0	0	4	Money	0	0	61
37	1	Capital Services	K	capital services.png	SOCIAL	Useless	0	0	0	1	1	360	0	0	0	1	UNDEFINED	0	0	62
1	1	Consumption	N	necessities.png	INDUSTRIAL	CONSUMPTION	3000	3000	3000	1	1	1	0	3000	1	3	Necessities	0	0	63
2	1	Labour Power	Ðœ	labourPower.png	SOCIAL	PRODUCTIVE	3000	1500	1500	0.5	0.5	1	0	3000	0	2	Waged labour	0	0	59
55	10	Labour Power	Ðœ	labourPower.png	SOCIAL	PRODUCTIVE	3000	1500	1500	0.5	0.5	1	3000	3000	1	2	Waged labour	0	0	50
57	10	Money	M	money.mpg	MONEY	MONEY	15000	15000	15000	1	1	0	0	0	0	4	Money	0	0	52
52	9	Money	M	money.mpg	MONEY	MONEY	15000	15000	15000	1	1	0	0	0	0	4	Money	0	0	47
53	9	Capital Services	K	capital services.png	SOCIAL	Useless	0	0	0	1	1	360	0	0	0	1	UNDEFINED	0	0	48
58	10	Capital Services	K	capital services.png	SOCIAL	Useless	0	0	0	1	1	360	0	0	0	1	UNDEFINED	0	0	53
59	11	Labour Power	Ðœ	labourPower.png	SOCIAL	PRODUCTIVE	3000	1500	1500	0.5	0.5	1	0	3000	0	2	Waged labour	0	0	55
60	11	Means of Production	Ð¡	Means of Production.png	INDUSTRIAL	PRODUCTIVE	6000	6000	6000	1	1	1	0	6000	1	1	Anything used during production	0	0	56
51	9	Means of Production	Ð¡	Means of Production.png	INDUSTRIAL	PRODUCTIVE	6000	6000	6000	1	1	1	6000	6000	1	1	Anything used during production	0	0	46
50	9	Labour Power	Ðœ	labourPower.png	SOCIAL	PRODUCTIVE	3000	1500	1500	0.5	0.5	1	3000	3000	0	2	Waged labour	0	0	45
61	11	Money	M	money.mpg	MONEY	MONEY	15000	15000	15000	1	1	0	0	0	0	4	Money	0	0	57
62	11	Capital Services	K	capital services.png	SOCIAL	Useless	0	0	0	1	1	360	0	0	0	1	UNDEFINED	0	0	58
63	11	Consumption	N	necessities.png	INDUSTRIAL	CONSUMPTION	3000	3000	3000	1	1	1	0	3000	1	3	Necessities	0	0	54
56	10	Means of Production	Ð¡	Means of Production.png	INDUSTRIAL	PRODUCTIVE	6000	6000	6000	1	1	1	6000	6000	1	1	Anything used during production	0	0	51
54	10	Consumption	N	necessities.png	INDUSTRIAL	CONSUMPTION	3000	3000	3000	1	1	1	3000	3000	1	3	Necessities	0	0	49
\.


--
-- Data for Name: industries; Type: TABLE DATA; Schema: public; Owner: admin
--

COPY public.industries (id, simulation_id, name, short_name, image_name, output_scale, output_growth_rate, initial_capital, work_in_progress, current_capital, profit, profit_rate, successor_id, output) FROM stdin;
3	2	Department II	DII		3000	0	0	0	0	0	0	\N	\N
4	2	Department I	DI		6000	0	0	0	0	0	0	\N	\N
7	3	Department I	DI		6000	0	0	0	0	0	0	\N	\N
8	3	Department IIa	DIIa		2250	0	0	0	0	0	0	\N	\N
9	3	Department IIb	DIIb		750	0	0	0	0	0	0	\N	\N
10	4	Department II	DII		3000	0	0	0	0	0	0	\N	\N
11	4	Department I	DI		6000	0.1	0	0	0	0	0	\N	\N
12	5	Department I	DI		12000	0	0	0	0	0	0	\N	\N
13	5	Department II	DII		12000	0	0	0	0	0	0	\N	\N
14	6	Consumption Goods	DII		200	0	0	0	0	0	0	\N	\N
15	6	Raw Materials	DIa		500	0	0	0	0	0	0	\N	\N
16	6	Fixed Capital	DIb		500	0	0	0	0	0	0	\N	\N
17	7	Department I	DI		6000	0	14000	0	14000	0	0	\N	\N
18	7	Department II	DII		3000	0	7000	0	7000	0	0	\N	\N
19	9	Department I	DI		6000	0	14000	0	14000	0	0	17	\N
20	9	Department II	DII		3000	0	7000	0	7000	0	0	18	\N
21	10	Department I	DI		6000	0	14000	0	15000	1000	0.07142857142857142	19	\N
22	10	Department II	DII		3000	0	7000	0	7500	500	0.07142857142857142	20	\N
1	1	Department I	DI		6000	0	0	0	0	0	0	23	\N
2	1	Department II	DII		3000	0	0	0	0	0	0	24	\N
23	11	Department I	DI		6000	0	14000	0	14000	0	0	21	\N
24	11	Department II	DII		3000	0	7000	0	7000	0	0	22	\N
\.


--
-- Data for Name: industry_stocks; Type: TABLE DATA; Schema: public; Owner: admin
--

COPY public.industry_stocks (id, industry_id, simulation_id, commodity_id, name, usage_type, origin, size, value, price, requirement, demand) FROM stdin;
1	2	1	3	Department II.Production.Means of Production.(id_1)(sim_1)	Production	INDUSTRIAL	0	0	0	0.666666667	0
4	2	1	2	Department II.Production.Labour Power.(id_4)(sim_1)	Production	SOCIAL	0	0	0	0.333333333	0
5	1	1	3	Department I.Sales.Means of Production.(id_5)(sim_1)	Sales	INDUSTRIAL	6000	6000	6000	0	0
6	1	1	4	Department I.Money.Money.(id_6)(sim_1)	Money	MONEY	8000	8000	8000	0	0
7	2	1	4	Department II.Money.Money.(id_7)(sim_1)	Money	MONEY	4000	4000	4000	0	0
8	1	1	2	Department I.Production.Labour Power.(id_8)(sim_1)	Production	SOCIAL	0	0	0	0.333333333	0
9	1	1	3	Department I.Production.Means of Production.(id_9)(sim_1)	Production	INDUSTRIAL	0	0	0	0.666666667	0
10	2	1	1	Department II.Sales.Consumption	Sales	INDUSTRIAL	3000	3000	3000	0	0
17	4	2	6	Department I.Production.Labour Power	Production	SOCIAL	0	0	0	0.333333333	0
18	3	2	6	Department II.Production.Labour Power	Production	SOCIAL	0	0	0	0.333333333	0
19	4	2	7	Department I.Sales.Means of Production	Sales	INDUSTRIAL	6000	6000	6000	0	0
20	4	2	7	Department I.Production.Means of Production	Production	INDUSTRIAL	0	0	0	0.666666667	0
21	3	2	8	Department II.Money.Money	Money	MONEY	3000	3000	3000	0	0
22	4	2	8	Department I.Money.Money	Money	MONEY	6000	6000	6000	0	0
23	3	2	7	Department II.Production.Means of Production	Production	INDUSTRIAL	0	0	0	0.666666667	0
24	3	2	5	Department II.Sales.Consumption	Sales	INDUSTRIAL	3000	3000	3000	0	0
46	8	3	13	Department IIa.Production.Labour Power	Production	SOCIAL	0	0	0	0.333333333	0
47	9	3	14	Department IIb.Sales.Luxuries	Sales	INDUSTRIAL	750	750	750	0	0
48	9	3	15	Department IIb.Production.Means of Production	Production	INDUSTRIAL	0	0	0	0.666666667	0
49	8	3	15	Department IIa.Production.Means of Production	Production	INDUSTRIAL	0	0	0	0.666666667	0
50	7	3	15	Department I.Sales.Means of Production	Sales	INDUSTRIAL	6000	6000	6000	0	0
51	7	3	13	Department I.Production.Labour Power	Production	SOCIAL	0	0	0	0.333333333	0
52	7	3	15	Department I.Production.Means of Production	Production	INDUSTRIAL	0	0	0	0.666666667	0
53	7	3	16	Department I.Money.Money	Money	MONEY	6000	6000	6000	0	0
54	8	3	16	Department IIa.Money.Money	Money	MONEY	3000	3000	3000	0	0
55	8	3	17	Department IIa.Sales.Necessities	Sales	INDUSTRIAL	2250	2250	2250	0	0
56	9	3	13	Department IIb.Production.Labour Power	Production	SOCIAL	0	0	0	0.333333333	0
57	9	3	16	Department IIb.Money.Money	Money	MONEY	3000	3000	3000	0	0
65	11	4	20	Department I.Sales.Means of Production	Sales	INDUSTRIAL	5500	5500	5500	0	0
66	11	4	20	Department I.Production.Means of Production	Production	INDUSTRIAL	0	0	0	0.666666667	0
67	11	4	21	Department I.Money.Money	Money	MONEY	9000	9000	9000	0	0
68	10	4	20	Department II.Production.Means of Production	Production	INDUSTRIAL	0	0	0	0.5	0
69	10	4	19	Department II.Production.Labour Power	Production	SOCIAL	0	0	0	0.5	0
70	11	4	19	Department I.Production.Labour Power	Production	SOCIAL	0	0	0	0.333333333	0
71	10	4	21	Department II.Money.Money	Money	MONEY	3000	3000	3000	0	0
72	10	4	18	Department II.Sales.Consumption	Sales	INDUSTRIAL	3250	3250	3250	0	0
79	12	5	24	Department I.Sales.Means of Production	Sales	INDUSTRIAL	12000	12000	12000	0	0
80	13	5	25	Department II.Money.Money	Money	MONEY	16000	16000	16000	0	0
81	12	5	23	Department I.Production.Labour Power	Production	SOCIAL	0	0	0	0.66666667	0
82	13	5	23	Department II.Production.Labour Power	Production	SOCIAL	0	0	0	0.33333333	0
83	12	5	25	Department I.Money.Money	Money	MONEY	16000	16000	16000	0	0
84	12	5	24	Department I.Production.Means of Production	Production	INDUSTRIAL	0	0	0	0.33333333	0
85	13	5	24	Department II.Production.Means of Production	Production	INDUSTRIAL	0	0	0	0.66666667	0
86	13	5	22	Department II.Sales.Consumption	Sales	INDUSTRIAL	12000	12000	12000	0	0
94	16	6	30	Fixed.Money.Money	Money	MONEY	10000	10000	10000	0	0
96	14	6	30	Consumption.Money.Money	Money	MONEY	9000	9000	9000	0	0
97	15	6	26	Circulating.Production.Circulating	Production	INDUSTRIAL	0	0	0	0.01	0
98	15	6	29	Circulating.Production.Labour Power	Production	SOCIAL	0	0	0	0.01	0
100	15	6	26	Circulating.Sales.Circulating.(id_100)(sim_6)	Sales	INDUSTRIAL	600	600	600	0	0
101	15	6	28	Circulating.Production.Fixed.(id_101)(sim_6)	Production	INDUSTRIAL	0	0	0	0.01	0
102	14	6	26	Consumption.Production.Circulating.(id_102)(sim_6)	Production	INDUSTRIAL	0	0	0	0.005	0
103	15	6	30	Circulating.Money.Money.(id_103)(sim_6)	Money	MONEY	8000	8000	8000	0	0
104	14	6	28	Consumption.Production.Fixed.(id_104)(sim_6)	Production	INDUSTRIAL	0	0	0	0.01	0
105	14	6	29	Consumption.Production.Labour Power.(id_105)(sim_6)	Production	SOCIAL	0	0	0	0.01	0
106	16	6	26	Fixed.Production.Circulating.(id_106)(sim_6)	Production	INDUSTRIAL	0	0	0	0.01	0
107	16	6	28	Fixed.Production.Fixed.(id_107)(sim_6)	Production	INDUSTRIAL	0	0	0	0.01	0
109	16	6	29	Fixed.Production.Labour Power.(id_109)(sim_6)	Production	SOCIAL	0	0	0	0.01	0
110	16	6	28	Fixed.Sales.Fixed.(id_110)(sim_6)	Sales	INDUSTRIAL	10000	10000	10000	0	0
111	14	6	27	Consumption.Sales.Consumption.(id_111)(sim_6)	Sales	INDUSTRIAL	300	150	150	0	0
112	18	7	46	Department II.Means of Production.Production.7	Production	INDUSTRIAL	0	0	0	0.666666667	0
113	18	7	45	Department II.Labour Power.Production.7	Production	SOCIAL	0	0	0	0.333333333	0
114	17	7	46	Department I.Means of Production.Sales.7	Sales	INDUSTRIAL	6000	6000	6000	0	0
115	17	7	47	Department I.Money.Money.7	Money	MONEY	8000	8000	8000	0	0
116	18	7	47	Department II.Money.Money.7	Money	MONEY	4000	4000	4000	0	0
117	17	7	45	Department I.Labour Power.Production.7	Production	SOCIAL	0	0	0	0.333333333	0
118	17	7	46	Department I.Means of Production.Production.7	Production	INDUSTRIAL	0	0	0	0.666666667	0
119	18	7	44	Department II.Consumption.Sales.7	Sales	INDUSTRIAL	3000	3000	3000	0	0
122	19	9	51	Department I.Means of Production.Sales.9	Sales	INDUSTRIAL	6000	6000	6000	0	0
123	19	9	52	Department I.Money.Money.9	Money	MONEY	8000	8000	8000	0	0
124	20	9	52	Department II.Money.Money.9	Money	MONEY	4000	4000	4000	0	0
135	22	10	54	Department II.Consumption.Sales.10	Sales	INDUSTRIAL	3000	3000	3000	0	0
127	20	9	49	Department II.Consumption.Sales.9	Sales	INDUSTRIAL	3000	3000	3000	0	0
125	19	9	50	Department I.Labour Power.Production.9	Production	SOCIAL	0	0	0	0.333333333	2000
126	19	9	51	Department I.Means of Production.Production.9	Production	INDUSTRIAL	0	0	0	0.666666667	4000
120	20	9	51	Department II.Means of Production.Production.9	Production	INDUSTRIAL	0	0	0	0.666666667	2000
121	20	9	50	Department II.Labour Power.Production.9	Production	SOCIAL	0	0	0	0.333333333	1000
136	24	11	60	Department II.Means of Production.Production.11	Production	INDUSTRIAL	0	0	0	0.666666667	0
137	24	11	59	Department II.Labour Power.Production.11	Production	SOCIAL	0	0	0	0.333333333	0
138	23	11	60	Department I.Means of Production.Sales.11	Sales	INDUSTRIAL	6000	6000	6000	0	0
139	23	11	61	Department I.Money.Money.11	Money	MONEY	8000	8000	8000	0	0
140	24	11	61	Department II.Money.Money.11	Money	MONEY	4000	4000	4000	0	0
141	23	11	59	Department I.Labour Power.Production.11	Production	SOCIAL	0	0	0	0.333333333	0
142	23	11	60	Department I.Means of Production.Production.11	Production	INDUSTRIAL	0	0	0	0.666666667	0
143	24	11	63	Department II.Consumption.Sales.11	Sales	INDUSTRIAL	3000	3000	3000	0	0
132	22	10	57	Department II.Money.Money.10	Money	MONEY	4500	4500	4500	0	0
131	21	10	57	Department I.Money.Money.10	Money	MONEY	9000	9000	9000	0	0
134	21	10	56	Department I.Means of Production.Production.10	Production	INDUSTRIAL	0	0	0	0.666666667	0
133	21	10	55	Department I.Labour Power.Production.10	Production	SOCIAL	0	0	0	0.333333333	0
130	21	10	56	Department I.Means of Production.Sales.10	Sales	INDUSTRIAL	6000	6000	6000	0	0
128	22	10	56	Department II.Means of Production.Production.10	Production	INDUSTRIAL	0	0	0	0.666666667	0
129	22	10	55	Department II.Labour Power.Production.10	Production	SOCIAL	0	0	0	0.333333333	0
\.


--
-- Data for Name: sellers; Type: TABLE DATA; Schema: public; Owner: admin
--

COPY public.sellers (id, owner_type, simulation_id, sales_stock_id, money_stock_id, commodity_id) FROM stdin;
13	Industry	11	138	139	60
14	Industry	11	143	140	63
15	Class	11	137	136	59
16	Class	11	138	134	62
\.


--
-- Data for Name: simulations; Type: TABLE DATA; Schema: public; Owner: admin
--

COPY public.simulations (id, name, time_stamp, username, state, periods_per_year, population_growth_rate, investment_ratio, labour_supply_response, price_response_type, melt_response_type, "setPriceMode", total_value, total_price, melt, currency_symbol, quantity_symbol, investment_algorithm) FROM stdin;
1	Simple Reproduction (SR)	0	admin	TEMPLATE	1	1	1	UNDEFINED	UNDEFINED	\N	Locked	0	0	1	$	#	Standard
2	SR with two periods per year	0	admin	TEMPLATE	2	1	1	UNDEFINED	UNDEFINED	\N	Locked	0	0	1	$	#	Standard
3	SR two consumption goods	0	admin	TEMPLATE	1	1	1	UNDEFINED	UNDEFINED	\N	Locked	0	0	1	$	#	Standard
4	Expanded Reproduction	0	admin	TEMPLATE	1	1	1	UNDEFINED	UNDEFINED	\N	Locked	0	0	1	$	#	Expanded
5	SR with money prices	0	admin	TEMPLATE	1	1	1	UNDEFINED	UNDEFINED	\N	User	0	0	1	$	#	Standard
6	Three-sector Dynamic	0	admin	TEMPLATE	1	1	1	UNDEFINED	UNDEFINED	\N	Dynamic	0	0	1	$	#	Standard
7	Simple Reproduction (SR)	0	guest	DEMAND	1	1	1	UNDEFINED	UNDEFINED	\N	Locked	0	0	1	$	#	Standard
8	SR with two periods per year	0	admin	TEMPLATE	2	1	1	UNDEFINED	UNDEFINED	\N	Locked	0	0	1	$	#	Standard
9	Simple Reproduction (SR)	0	alan	TRADE	1	1	1	UNDEFINED	UNDEFINED	\N	Locked	0	0	1	$	#	Standard
10	Simple Reproduction (SR)	0	mao	CONSUME	1	1	1	UNDEFINED	UNDEFINED	\N	Locked	0	0	1	$	#	Standard
11	Simple Reproduction (SR)	0	alan	DEMAND	1	1	1	UNDEFINED	UNDEFINED	\N	Locked	0	0	1	$	#	Standard
\.


--
-- Data for Name: social_classes; Type: TABLE DATA; Schema: public; Owner: admin
--

COPY public.social_classes (id, simulation_id, name, image_name, population, consumption_ratio, revenue, assets, successor_id, output) FROM stdin;
22	2	Capitalists		1500	1	1500	0	\N	\N
23	2	Workers		3000	0.5	0	0	\N	\N
26	3	Capitalists		1500	1	1500	0	\N	\N
27	3	Workers		3000	0.5	0	0	\N	\N
28	4	Capitalists		1500	1	1250	0	\N	\N
29	4	Workers		3500	0.5	0	0	\N	\N
30	5	Capitalists		6000	1	6000	0	\N	\N
31	5	Workers		12000	0.5	0	0	\N	\N
33	6	Capitalists		10	1	10	0	\N	\N
34	6	Workers		300	0.5	0	0	\N	\N
35	7	Capitalists		1500	1	1500	0	\N	\N
36	7	Workers		3000	0.5	0	0	\N	\N
37	9	Capitalists		1500	1	1500	0	35	\N
38	9	Workers		3000	0.5	0	0	36	\N
39	10	Capitalists		1500	1	1500	0	37	\N
40	10	Workers		3000	0.5	0	0	38	\N
20	1	Capitalists		1500	1	1500	0	41	\N
41	11	Capitalists		1500	1	1500	0	39	\N
21	1	Workers		3000	0.5	0	0	42	\N
42	11	Workers		3000	0.5	0	0	40	\N
\.


--
-- Data for Name: trace; Type: TABLE DATA; Schema: public; Owner: admin
--

COPY public.trace (id, simulation_id, time_stamp, username, level, message) FROM stdin;
1	1	1	\N	2	  Clearing table <class 'models.models.Simulation'>
2	1	1	\N	2	  Clearing table <class 'models.models.SocialClass'>
3	1	1	\N	2	  Clearing table <class 'models.models.Commodity'>
4	1	1	\N	2	  Clearing table <class 'models.models.Industry'>
5	1	1	\N	2	  Clearing table <class 'models.models.Industry_stock'>
6	1	1	\N	2	  Clearing table <class 'models.models.Class_stock'>
7	1	1	\N	2	  Clearing table <class 'models.models.User'>
8	1	1	\N	2	  Initialising table static/1/simulations.json
9	1	1	\N	2	  Initialising table static/1/classes.json
10	1	1	\N	2	  Initialising table static/1/commodities.json
11	1	1	\N	2	  Initialising table static/1/industries.json
12	1	1	\N	2	  Initialising table static/1/class_stocks.json
13	1	1	\N	2	  Initialising table static/1/industry_stocks.json
14	1	1	\N	2	  Initialising table static/2/simulations.json
15	1	1	\N	2	  Initialising table static/2/classes.json
16	1	1	\N	2	  Initialising table static/2/commodities.json
17	1	1	\N	2	  Initialising table static/2/industries.json
18	1	1	\N	2	  Initialising table static/2/class_stocks.json
19	1	1	\N	2	  Initialising table static/2/industry_stocks.json
20	1	1	\N	2	  Initialising table static/3/simulations.json
21	1	1	\N	2	  Initialising table static/3/classes.json
22	1	1	\N	2	  Initialising table static/3/commodities.json
23	1	1	\N	2	  Initialising table static/3/industries.json
24	1	1	\N	2	  Initialising table static/3/class_stocks.json
25	1	1	\N	2	  Initialising table static/3/industry_stocks.json
26	1	1	\N	2	  Initialising table static/4/simulations.json
27	1	1	\N	2	  Initialising table static/4/classes.json
28	1	1	\N	2	  Initialising table static/4/commodities.json
29	1	1	\N	2	  Initialising table static/4/industries.json
30	1	1	\N	2	  Initialising table static/4/class_stocks.json
31	1	1	\N	2	  Initialising table static/4/industry_stocks.json
32	1	1	\N	2	  Initialising table static/5/simulations.json
33	1	1	\N	2	  Initialising table static/5/classes.json
34	1	1	\N	2	  Initialising table static/5/commodities.json
35	1	1	\N	2	  Initialising table static/5/industries.json
36	1	1	\N	2	  Initialising table static/5/class_stocks.json
37	1	1	\N	2	  Initialising table static/5/industry_stocks.json
38	1	1	\N	2	  Initialising table static/6/simulations.json
39	1	1	\N	2	  Initialising table static/6/classes.json
40	1	1	\N	2	  Initialising table static/6/commodities.json
41	1	1	\N	2	  Initialising table static/6/industries.json
42	1	1	\N	2	  Initialising table static/6/class_stocks.json
43	1	1	\N	2	  Initialising table static/6/industry_stocks.json
44	1	1	\N	2	  Initialising table static/users.json
45	7	1	\N	0	CLONE SIMULATION FOR USER guest FROM TEMPLATE Simple Reproduction (SR) WITH ID 7
46	7	1	\N	1	 Cloning Commodities
47	7	1	\N	2	  Cloning commodity Consumption
48	7	1	\N	2	  Cloning commodity Labour Power
49	7	1	\N	2	  Cloning commodity Means of Production
50	7	1	\N	2	  Cloning commodity Money
51	7	1	\N	2	  Cloning commodity Capital Services
52	7	1	\N	1	 Cloning Industries
53	7	1	\N	2	  Cloning industry Department I
54	7	1	\N	2	  Cloning industry Department II
55	7	1	\N	1	 Cloning Classes
56	7	1	\N	2	  Cloning class Capitalists
57	7	1	\N	2	  Cloning class Workers
58	7	1	\N	1	 Cloning Industry Stocks
59	7	1	\N	2	  Cloning industry stock [Department II.Production.Means of Production.(id_1)(sim_1)] with id 1, industry id 2 , and commodity  Means of Production [id 3]
60	7	1	\N	2	  Cloning industry stock [Department II.Production.Labour Power.(id_4)(sim_1)] with id 4, industry id 2 , and commodity  Labour Power [id 2]
61	7	1	\N	2	  Cloning industry stock [Department I.Sales.Means of Production.(id_5)(sim_1)] with id 5, industry id 1 , and commodity  Means of Production [id 3]
62	7	1	\N	2	  Cloning industry stock [Department I.Money.Money.(id_6)(sim_1)] with id 6, industry id 1 , and commodity  Money [id 4]
63	7	1	\N	2	  Cloning industry stock [Department II.Money.Money.(id_7)(sim_1)] with id 7, industry id 2 , and commodity  Money [id 4]
64	7	1	\N	2	  Cloning industry stock [Department I.Production.Labour Power.(id_8)(sim_1)] with id 8, industry id 1 , and commodity  Labour Power [id 2]
65	7	1	\N	2	  Cloning industry stock [Department I.Production.Means of Production.(id_9)(sim_1)] with id 9, industry id 1 , and commodity  Means of Production [id 3]
66	7	1	\N	2	  Cloning industry stock [Department II.Sales.Consumption] with id 10, industry id 2 , and commodity  Consumption [id 1]
67	7	1	\N	1	 Cloning Class Stocks
68	7	1	\N	2	  Cloning class stock [Capitalists.Consumption.Consumption.(id_2)(sim_1)] with id 2, class id 20 , and commodity  Consumption [id 1]
69	7	1	\N	2	  Cloning class stock [Capitalists.Money.Money.(id_3)(sim_1)] with id 3, class id 20 , and commodity  Money [id 4]
70	7	1	\N	2	  Cloning class stock [Workers.Consumption.Consumption.(id_11)(sim_1)] with id 11, class id 21 , and commodity  Consumption [id 1]
71	7	1	\N	2	  Cloning class stock [Workers.Money.Money.(id_12)(sim_1)] with id 12, class id 21 , and commodity  Money [id 4]
72	7	1	\N	2	  Cloning class stock [Workers.Sales.Labour Power.(id_13)(sim_1)] with id 13, class id 21 , and commodity  Labour Power [id 2]
73	7	1	\N	2	  Cloning class stock [Capitalists.Sales.Capital Services.(id_14)(sim_1)] with id 14, class id 20 , and commodity  Capital Services [id 37]
74	7	1	\N	1	 Creating a list of sellers for simulation 7
75	7	1	\N	2	  Adding seller Department I selling [Department I.Means of Production.Sales.7] (Means of Production) for money 115
76	7	1	\N	2	  Adding seller Department II selling [Department II.Consumption.Sales.7] (Consumption) for money 116
77	7	1	\N	2	  Adding seller Workers selling [Workers.Labour Power.Sales.7] (Labour Power)for money 118
78	7	1	\N	2	  Adding seller Capitalists selling [Capitalists.Capital Services.Sales.7] (Capital Services)for money 116
79	7	1	\N	1	 Creating a list of buyers for simulation 7
80	7	1	\N	2	  Adding buyer Department II buying [Department II.Means of Production.Production.7] (Means of Production) using money 116
81	7	1	\N	2	  Adding buyer Department II buying [Department II.Labour Power.Production.7] (Labour Power) using money 116
82	7	1	\N	2	  Adding buyer Department I buying [Department I.Labour Power.Production.7] (Labour Power) using money 115
83	7	1	\N	2	  Adding buyer Department I buying [Department I.Means of Production.Production.7] (Means of Production) using money 115
84	7	1	\N	2	  Adding buyer Capitalists buying [Capitalists.Consumption.Consumption.7] (Consumption) using money 116
85	7	1	\N	2	  Adding buyer Workers buying [Workers.Consumption.Consumption.7] (Consumption) using money 118
86	7	1	\N	1	 Calculate the size, value and price of all commodities
87	7	1	\N	2	  Processing industrial stock of Consumption called [Department II.Consumption.Sales.7]
88	7	1	\N	3	   Adding 3000.0 to the size of Consumption
89	7	1	\N	3	   Adding 3000.0 to the value of Consumption
90	7	1	\N	3	   Adding 3000.0 to the price of Consumption
91	7	1	\N	2	  Processing class stock of Consumption called [Capitalists.Consumption.Consumption.7]
92	7	1	\N	3	   Adding 0.0 to the size of Consumption
93	7	1	\N	3	   Adding 0.0 to the value of Consumption
94	7	1	\N	3	   Adding 0.0 to the price of Consumption
95	7	1	\N	2	  Processing class stock of Consumption called [Workers.Consumption.Consumption.7]
96	7	1	\N	3	   Adding 0.0 to the size of Consumption
97	7	1	\N	3	   Adding 0.0 to the value of Consumption
98	7	1	\N	3	   Adding 0.0 to the price of Consumption
99	7	1	\N	2	  Processing industrial stock of Labour Power called [Department II.Labour Power.Production.7]
100	7	1	\N	3	   Adding 0.0 to the size of Labour Power
101	7	1	\N	3	   Adding 0.0 to the value of Labour Power
102	7	1	\N	3	   Adding 0.0 to the price of Labour Power
103	7	1	\N	2	  Processing industrial stock of Labour Power called [Department I.Labour Power.Production.7]
104	7	1	\N	3	   Adding 0.0 to the size of Labour Power
105	7	1	\N	3	   Adding 0.0 to the value of Labour Power
106	7	1	\N	3	   Adding 0.0 to the price of Labour Power
107	7	1	\N	2	  Processing class stock of Labour Power called [Workers.Labour Power.Sales.7]
108	7	1	\N	3	   Adding 3000.0 to the size of Labour Power
109	7	1	\N	3	   Adding 1500.0 to the value of Labour Power
110	7	1	\N	3	   Adding 1500.0 to the price of Labour Power
111	7	1	\N	2	  Processing industrial stock of Means of Production called [Department II.Means of Production.Production.7]
112	7	1	\N	3	   Adding 0.0 to the size of Means of Production
113	7	1	\N	3	   Adding 0.0 to the value of Means of Production
114	7	1	\N	3	   Adding 0.0 to the price of Means of Production
115	7	1	\N	2	  Processing industrial stock of Means of Production called [Department I.Means of Production.Sales.7]
116	7	1	\N	3	   Adding 6000.0 to the size of Means of Production
117	7	1	\N	3	   Adding 6000.0 to the value of Means of Production
118	7	1	\N	3	   Adding 6000.0 to the price of Means of Production
119	7	1	\N	2	  Processing industrial stock of Means of Production called [Department I.Means of Production.Production.7]
120	7	1	\N	3	   Adding 0.0 to the size of Means of Production
121	7	1	\N	3	   Adding 0.0 to the value of Means of Production
122	7	1	\N	3	   Adding 0.0 to the price of Means of Production
123	7	1	\N	2	  Processing industrial stock of Money called [Department I.Money.Money.7]
124	7	1	\N	3	   Adding 8000.0 to the size of Money
125	7	1	\N	3	   Adding 8000.0 to the value of Money
126	7	1	\N	3	   Adding 8000.0 to the price of Money
127	7	1	\N	2	  Processing industrial stock of Money called [Department II.Money.Money.7]
128	7	1	\N	3	   Adding 4000.0 to the size of Money
129	7	1	\N	3	   Adding 4000.0 to the value of Money
130	7	1	\N	3	   Adding 4000.0 to the price of Money
131	7	1	\N	2	  Processing class stock of Money called [Capitalists.Money.Money.7]
132	7	1	\N	3	   Adding 1500.0 to the size of Money
133	7	1	\N	3	   Adding 1500.0 to the value of Money
134	7	1	\N	3	   Adding 1500.0 to the price of Money
135	7	1	\N	2	  Processing class stock of Money called [Workers.Money.Money.7]
136	7	1	\N	3	   Adding 1500.0 to the size of Money
137	7	1	\N	3	   Adding 1500.0 to the value of Money
138	7	1	\N	3	   Adding 1500.0 to the price of Money
139	7	1	\N	2	  Processing class stock of Capital Services called [Capitalists.Capital Services.Sales.7]
140	7	1	\N	3	   Adding 0.0 to the size of Capital Services
141	7	1	\N	3	   Adding 0.0 to the value of Capital Services
142	7	1	\N	3	   Adding 0.0 to the price of Capital Services
143	7	1	\N	2	  Resetting unit value and price of commodity Consumption with size 3000.0, value 3000.0, price 3000.0
144	7	1	\N	3	   Commodity Consumption has size 3000.0, total value 3000.0 and total price 3000.0
145	7	1	\N	3	   Setting unit value of Consumption to 1.0 and its unit price to 1.0
146	7	1	\N	2	  Finished resetting unit value and price of commodity Consumption
147	7	1	\N	2	  Resetting unit value and price of commodity Labour Power with size 3000.0, value 1500.0, price 1500.0
148	7	1	\N	3	   Commodity Labour Power has size 3000.0, total value 1500.0 and total price 1500.0
149	7	1	\N	3	   Setting unit value of Labour Power to 0.5 and its unit price to 0.5
150	7	1	\N	2	  Finished resetting unit value and price of commodity Labour Power
151	7	1	\N	2	  Resetting unit value and price of commodity Means of Production with size 6000.0, value 6000.0, price 6000.0
152	7	1	\N	3	   Commodity Means of Production has size 6000.0, total value 6000.0 and total price 6000.0
153	7	1	\N	3	   Setting unit value of Means of Production to 1.0 and its unit price to 1.0
154	7	1	\N	2	  Finished resetting unit value and price of commodity Means of Production
155	7	1	\N	2	  Resetting unit value and price of commodity Money with size 15000.0, value 15000.0, price 15000.0
156	7	1	\N	3	   Commodity Money has size 15000.0, total value 15000.0 and total price 15000.0
157	7	1	\N	3	   Setting unit value of Money to 1.0 and its unit price to 1.0
158	7	1	\N	2	  Finished resetting unit value and price of commodity Money
159	7	1	\N	2	  Resetting unit value and price of commodity Capital Services with size 0.0, value 0.0, price 0.0
160	7	1	\N	3	   Commodity Capital Services has zero size; no action taken
161	7	1	\N	2	  Finished resetting unit value and price of commodity Capital Services
162	7	1	\N	1	 Finished calculating both total and unit value and price of all commodities
163	7	1	\N	1	 Reset stock values and prices from the unit values and prices of their commodities
164	7	1	\N	2	  Resetting industry stocks
165	7	1	\N	3	   Setting value 0.0 and price 0.0 for stock [Department II.Means of Production.Production.7]
166	7	1	\N	3	   Setting value 0.0 and price 0.0 for stock [Department II.Labour Power.Production.7]
167	7	1	\N	3	   Setting value 6000.0 and price 6000.0 for stock [Department I.Means of Production.Sales.7]
168	7	1	\N	3	   Setting value 8000.0 and price 8000.0 for stock [Department I.Money.Money.7]
169	7	1	\N	3	   Setting value 4000.0 and price 4000.0 for stock [Department II.Money.Money.7]
170	7	1	\N	3	   Setting value 0.0 and price 0.0 for stock [Department I.Labour Power.Production.7]
171	7	1	\N	3	   Setting value 0.0 and price 0.0 for stock [Department I.Means of Production.Production.7]
172	7	1	\N	3	   Setting value 3000.0 and price 3000.0 for stock [Department II.Consumption.Sales.7]
173	7	1	\N	2	  Finished resetting industry stocks
174	7	1	\N	2	  Resetting class stocks
175	7	1	\N	3	   Setting value to 0.0 and price to 0.0 for stock called Capitalists.Consumption.Consumption.7 
176	7	1	\N	3	   Setting value to 1500.0 and price to 1500.0 for stock called Capitalists.Money.Money.7 
177	7	1	\N	3	   Setting value to 0.0 and price to 0.0 for stock called Workers.Consumption.Consumption.7 
178	7	1	\N	3	   Setting value to 1500.0 and price to 1500.0 for stock called Workers.Money.Money.7 
179	7	1	\N	3	   Setting value to 1500.0 and price to 1500.0 for stock called Workers.Labour Power.Sales.7 
180	7	1	\N	3	   Setting value to 0.0 and price to 0.0 for stock called Capitalists.Capital Services.Sales.7 
181	7	1	\N	2	  Finished resetting class stocks
182	7	1	\N	1	 Calculate initial capital for simulation 7
183	7	1	\N	2	  Calculating the initial capital of Department I
184	7	1	\N	3	   Adding 6000.0 to capital of Department I for Industry stock [Department I.Means of Production.Sales.7]
185	7	1	\N	3	   Adding 8000.0 to capital of Department I for Industry stock [Department I.Money.Money.7]
186	7	1	\N	3	   Adding 0.0 to capital of Department I for Industry stock [Department I.Labour Power.Production.7]
187	7	1	\N	3	   Adding 0.0 to capital of Department I for Industry stock [Department I.Means of Production.Production.7]
188	7	1	\N	2	  Initial capital of Department I is 14000.0
189	7	1	\N	2	  Calculating the initial capital of Department II
190	7	1	\N	3	   Adding 0.0 to capital of Department II for Industry stock [Department II.Means of Production.Production.7]
191	7	1	\N	3	   Adding 0.0 to capital of Department II for Industry stock [Department II.Labour Power.Production.7]
192	7	1	\N	3	   Adding 4000.0 to capital of Department II for Industry stock [Department II.Money.Money.7]
193	7	1	\N	3	   Adding 3000.0 to capital of Department II for Industry stock [Department II.Consumption.Sales.7]
194	7	1	\N	2	  Initial capital of Department II is 7000.0
195	7	1	\N	1	 Calculating current capital for simulation 7
196	7	1	\N	2	  Calculating the current capital of Department I
197	7	1	\N	3	   Adding 6000.0 to capital of Department I for Industry stock [Department I.Means of Production.Sales.7]
198	7	1	\N	3	   Adding 8000.0 to capital of Department I for Industry stock [Department I.Money.Money.7]
199	7	1	\N	3	   Adding 0.0 to capital of Department I for Industry stock [Department I.Labour Power.Production.7]
200	7	1	\N	3	   Adding 0.0 to capital of Department I for Industry stock [Department I.Means of Production.Production.7]
201	7	1	\N	2	  Current capital of Department I is 14000.0, profit is 0.0 and profit rate is 0.0
202	7	1	\N	2	  Calculating the current capital of Department II
203	7	1	\N	3	   Adding 0.0 to capital of Department II for Industry stock [Department II.Means of Production.Production.7]
204	7	1	\N	3	   Adding 0.0 to capital of Department II for Industry stock [Department II.Labour Power.Production.7]
205	7	1	\N	3	   Adding 4000.0 to capital of Department II for Industry stock [Department II.Money.Money.7]
206	7	1	\N	3	   Adding 3000.0 to capital of Department II for Industry stock [Department II.Consumption.Sales.7]
207	7	1	\N	2	  Current capital of Department II is 7000.0, profit is 0.0 and profit rate is 0.0
208	7	1	\N	1	 Cloned Template with id 1 into simulation with id 7
209	0	1	\N	1	 The user admin wants to register a new user
210	0	1	\N	1	 The new user is called string
211	0	1	\N	1	 The user admin wants to register a new user
212	0	1	\N	1	 The new user is called albert
213	0	1	\N	1	 The user admin wants to register a new user
214	0	1	\N	1	 The new user is called david
215	0	1	\N	1	 The user admin wants to register a new user
216	0	1	\N	1	 The new user is called hilbert
217	9	1	\N	0	CLONE SIMULATION FOR USER alan FROM TEMPLATE Simple Reproduction (SR) WITH ID 9
218	9	1	\N	1	 Cloning Commodities
219	9	1	\N	2	  Cloning commodity Consumption
220	9	1	\N	2	  Cloning commodity Labour Power
221	9	1	\N	2	  Cloning commodity Means of Production
222	9	1	\N	2	  Cloning commodity Money
223	9	1	\N	2	  Cloning commodity Capital Services
224	9	1	\N	1	 Cloning Industries
225	9	1	\N	2	  Cloning industry Department I
226	9	1	\N	2	  Cloning industry Department II
227	9	1	\N	1	 Cloning Classes
228	9	1	\N	2	  Cloning class Capitalists
229	9	1	\N	2	  Cloning class Workers
230	9	1	\N	1	 Cloning Industry Stocks
231	9	1	\N	2	  Cloning industry stock [Department II.Production.Means of Production.(id_1)(sim_1)] with id 1, industry id 2 , and commodity  Means of Production [id 3]
232	9	1	\N	2	  Cloning industry stock [Department II.Production.Labour Power.(id_4)(sim_1)] with id 4, industry id 2 , and commodity  Labour Power [id 2]
233	9	1	\N	2	  Cloning industry stock [Department I.Sales.Means of Production.(id_5)(sim_1)] with id 5, industry id 1 , and commodity  Means of Production [id 3]
234	9	1	\N	2	  Cloning industry stock [Department I.Money.Money.(id_6)(sim_1)] with id 6, industry id 1 , and commodity  Money [id 4]
235	9	1	\N	2	  Cloning industry stock [Department II.Money.Money.(id_7)(sim_1)] with id 7, industry id 2 , and commodity  Money [id 4]
236	9	1	\N	2	  Cloning industry stock [Department I.Production.Labour Power.(id_8)(sim_1)] with id 8, industry id 1 , and commodity  Labour Power [id 2]
237	9	1	\N	2	  Cloning industry stock [Department I.Production.Means of Production.(id_9)(sim_1)] with id 9, industry id 1 , and commodity  Means of Production [id 3]
238	9	1	\N	2	  Cloning industry stock [Department II.Sales.Consumption] with id 10, industry id 2 , and commodity  Consumption [id 1]
239	9	1	\N	1	 Cloning Class Stocks
240	9	1	\N	2	  Cloning class stock [Capitalists.Consumption.Consumption.(id_2)(sim_1)] with id 2, class id 20 , and commodity  Consumption [id 1]
241	9	1	\N	2	  Cloning class stock [Capitalists.Money.Money.(id_3)(sim_1)] with id 3, class id 20 , and commodity  Money [id 4]
242	9	1	\N	2	  Cloning class stock [Workers.Consumption.Consumption.(id_11)(sim_1)] with id 11, class id 21 , and commodity  Consumption [id 1]
243	9	1	\N	2	  Cloning class stock [Workers.Money.Money.(id_12)(sim_1)] with id 12, class id 21 , and commodity  Money [id 4]
244	9	1	\N	2	  Cloning class stock [Workers.Sales.Labour Power.(id_13)(sim_1)] with id 13, class id 21 , and commodity  Labour Power [id 2]
245	9	1	\N	2	  Cloning class stock [Capitalists.Sales.Capital Services.(id_14)(sim_1)] with id 14, class id 20 , and commodity  Capital Services [id 37]
246	9	1	\N	1	 Creating a list of sellers for simulation 9
247	9	1	\N	2	  Adding seller Department I selling [Department I.Means of Production.Sales.9] (Means of Production) for money 123
248	9	1	\N	2	  Adding seller Department II selling [Department II.Consumption.Sales.9] (Consumption) for money 124
249	9	1	\N	2	  Adding seller Workers selling [Workers.Labour Power.Sales.9] (Labour Power)for money 124
250	9	1	\N	2	  Adding seller Capitalists selling [Capitalists.Capital Services.Sales.9] (Capital Services)for money 122
251	9	1	\N	1	 Creating a list of buyers for simulation 9
252	9	1	\N	2	  Adding buyer Department II buying [Department II.Means of Production.Production.9] (Means of Production) using money 124
253	9	1	\N	2	  Adding buyer Department II buying [Department II.Labour Power.Production.9] (Labour Power) using money 124
254	9	1	\N	2	  Adding buyer Department I buying [Department I.Labour Power.Production.9] (Labour Power) using money 123
255	9	1	\N	2	  Adding buyer Department I buying [Department I.Means of Production.Production.9] (Means of Production) using money 123
256	9	1	\N	2	  Adding buyer Capitalists buying [Capitalists.Consumption.Consumption.9] (Consumption) using money 122
257	9	1	\N	2	  Adding buyer Workers buying [Workers.Consumption.Consumption.9] (Consumption) using money 124
258	9	1	\N	1	 Calculate the size, value and price of all commodities
259	9	1	\N	2	  Processing industrial stock of Consumption called [Department II.Consumption.Sales.9]
260	9	1	\N	3	   Adding 3000.0 to the size of Consumption
261	9	1	\N	3	   Adding 3000.0 to the value of Consumption
262	9	1	\N	3	   Adding 3000.0 to the price of Consumption
263	9	1	\N	2	  Processing class stock of Consumption called [Capitalists.Consumption.Consumption.9]
264	9	1	\N	3	   Adding 0.0 to the size of Consumption
265	9	1	\N	3	   Adding 0.0 to the value of Consumption
266	9	1	\N	3	   Adding 0.0 to the price of Consumption
267	9	1	\N	2	  Processing class stock of Consumption called [Workers.Consumption.Consumption.9]
268	9	1	\N	3	   Adding 0.0 to the size of Consumption
269	9	1	\N	3	   Adding 0.0 to the value of Consumption
270	9	1	\N	3	   Adding 0.0 to the price of Consumption
271	9	1	\N	2	  Processing industrial stock of Labour Power called [Department II.Labour Power.Production.9]
272	9	1	\N	3	   Adding 0.0 to the size of Labour Power
273	9	1	\N	3	   Adding 0.0 to the value of Labour Power
274	9	1	\N	3	   Adding 0.0 to the price of Labour Power
275	9	1	\N	2	  Processing industrial stock of Labour Power called [Department I.Labour Power.Production.9]
276	9	1	\N	3	   Adding 0.0 to the size of Labour Power
277	9	1	\N	3	   Adding 0.0 to the value of Labour Power
278	9	1	\N	3	   Adding 0.0 to the price of Labour Power
279	9	1	\N	2	  Processing class stock of Labour Power called [Workers.Labour Power.Sales.9]
280	9	1	\N	3	   Adding 3000.0 to the size of Labour Power
281	9	1	\N	3	   Adding 1500.0 to the value of Labour Power
282	9	1	\N	3	   Adding 1500.0 to the price of Labour Power
283	9	1	\N	2	  Processing industrial stock of Means of Production called [Department II.Means of Production.Production.9]
284	9	1	\N	3	   Adding 0.0 to the size of Means of Production
285	9	1	\N	3	   Adding 0.0 to the value of Means of Production
286	9	1	\N	3	   Adding 0.0 to the price of Means of Production
287	9	1	\N	2	  Processing industrial stock of Means of Production called [Department I.Means of Production.Sales.9]
288	9	1	\N	3	   Adding 6000.0 to the size of Means of Production
289	9	1	\N	3	   Adding 6000.0 to the value of Means of Production
290	9	1	\N	3	   Adding 6000.0 to the price of Means of Production
291	9	1	\N	2	  Processing industrial stock of Means of Production called [Department I.Means of Production.Production.9]
292	9	1	\N	3	   Adding 0.0 to the size of Means of Production
293	9	1	\N	3	   Adding 0.0 to the value of Means of Production
294	9	1	\N	3	   Adding 0.0 to the price of Means of Production
295	9	1	\N	2	  Processing industrial stock of Money called [Department I.Money.Money.9]
296	9	1	\N	3	   Adding 8000.0 to the size of Money
297	9	1	\N	3	   Adding 8000.0 to the value of Money
298	9	1	\N	3	   Adding 8000.0 to the price of Money
299	9	1	\N	2	  Processing industrial stock of Money called [Department II.Money.Money.9]
300	9	1	\N	3	   Adding 4000.0 to the size of Money
301	9	1	\N	3	   Adding 4000.0 to the value of Money
302	9	1	\N	3	   Adding 4000.0 to the price of Money
303	9	1	\N	2	  Processing class stock of Money called [Capitalists.Money.Money.9]
304	9	1	\N	3	   Adding 1500.0 to the size of Money
305	9	1	\N	3	   Adding 1500.0 to the value of Money
306	9	1	\N	3	   Adding 1500.0 to the price of Money
307	9	1	\N	2	  Processing class stock of Money called [Workers.Money.Money.9]
308	9	1	\N	3	   Adding 1500.0 to the size of Money
309	9	1	\N	3	   Adding 1500.0 to the value of Money
310	9	1	\N	3	   Adding 1500.0 to the price of Money
311	9	1	\N	2	  Processing class stock of Capital Services called [Capitalists.Capital Services.Sales.9]
312	9	1	\N	3	   Adding 0.0 to the size of Capital Services
313	9	1	\N	3	   Adding 0.0 to the value of Capital Services
314	9	1	\N	3	   Adding 0.0 to the price of Capital Services
315	9	1	\N	2	  Resetting unit value and price of commodity Consumption with size 3000.0, value 3000.0, price 3000.0
316	9	1	\N	3	   Commodity Consumption has size 3000.0, total value 3000.0 and total price 3000.0
317	9	1	\N	3	   Setting unit value of Consumption to 1.0 and its unit price to 1.0
318	9	1	\N	2	  Finished resetting unit value and price of commodity Consumption
319	9	1	\N	2	  Resetting unit value and price of commodity Labour Power with size 3000.0, value 1500.0, price 1500.0
320	9	1	\N	3	   Commodity Labour Power has size 3000.0, total value 1500.0 and total price 1500.0
321	9	1	\N	3	   Setting unit value of Labour Power to 0.5 and its unit price to 0.5
322	9	1	\N	2	  Finished resetting unit value and price of commodity Labour Power
323	9	1	\N	2	  Resetting unit value and price of commodity Means of Production with size 6000.0, value 6000.0, price 6000.0
324	9	1	\N	3	   Commodity Means of Production has size 6000.0, total value 6000.0 and total price 6000.0
325	9	1	\N	3	   Setting unit value of Means of Production to 1.0 and its unit price to 1.0
326	9	1	\N	2	  Finished resetting unit value and price of commodity Means of Production
327	9	1	\N	2	  Resetting unit value and price of commodity Money with size 15000.0, value 15000.0, price 15000.0
328	9	1	\N	3	   Commodity Money has size 15000.0, total value 15000.0 and total price 15000.0
329	9	1	\N	3	   Setting unit value of Money to 1.0 and its unit price to 1.0
330	9	1	\N	2	  Finished resetting unit value and price of commodity Money
331	9	1	\N	2	  Resetting unit value and price of commodity Capital Services with size 0.0, value 0.0, price 0.0
332	9	1	\N	3	   Commodity Capital Services has zero size; no action taken
333	9	1	\N	2	  Finished resetting unit value and price of commodity Capital Services
334	9	1	\N	1	 Finished calculating both total and unit value and price of all commodities
335	9	1	\N	1	 Reset stock values and prices from the unit values and prices of their commodities
336	9	1	\N	2	  Resetting industry stocks
337	9	1	\N	3	   Setting value 0.0 and price 0.0 for stock [Department II.Means of Production.Production.9]
338	9	1	\N	3	   Setting value 0.0 and price 0.0 for stock [Department II.Labour Power.Production.9]
339	9	1	\N	3	   Setting value 6000.0 and price 6000.0 for stock [Department I.Means of Production.Sales.9]
340	9	1	\N	3	   Setting value 8000.0 and price 8000.0 for stock [Department I.Money.Money.9]
341	9	1	\N	3	   Setting value 4000.0 and price 4000.0 for stock [Department II.Money.Money.9]
342	9	1	\N	3	   Setting value 0.0 and price 0.0 for stock [Department I.Labour Power.Production.9]
343	9	1	\N	3	   Setting value 0.0 and price 0.0 for stock [Department I.Means of Production.Production.9]
344	9	1	\N	3	   Setting value 3000.0 and price 3000.0 for stock [Department II.Consumption.Sales.9]
345	9	1	\N	2	  Finished resetting industry stocks
346	9	1	\N	2	  Resetting class stocks
347	9	1	\N	3	   Setting value to 0.0 and price to 0.0 for stock called Capitalists.Consumption.Consumption.9 
348	9	1	\N	3	   Setting value to 1500.0 and price to 1500.0 for stock called Capitalists.Money.Money.9 
349	9	1	\N	3	   Setting value to 0.0 and price to 0.0 for stock called Workers.Consumption.Consumption.9 
350	9	1	\N	3	   Setting value to 1500.0 and price to 1500.0 for stock called Workers.Money.Money.9 
351	9	1	\N	3	   Setting value to 1500.0 and price to 1500.0 for stock called Workers.Labour Power.Sales.9 
352	9	1	\N	3	   Setting value to 0.0 and price to 0.0 for stock called Capitalists.Capital Services.Sales.9 
353	9	1	\N	2	  Finished resetting class stocks
354	9	1	\N	1	 Calculate initial capital for simulation 9
355	9	1	\N	2	  Calculating the initial capital of Department I
356	9	1	\N	3	   Adding 6000.0 to capital of Department I for Industry stock [Department I.Means of Production.Sales.9]
357	9	1	\N	3	   Adding 8000.0 to capital of Department I for Industry stock [Department I.Money.Money.9]
358	9	1	\N	3	   Adding 0.0 to capital of Department I for Industry stock [Department I.Labour Power.Production.9]
359	9	1	\N	3	   Adding 0.0 to capital of Department I for Industry stock [Department I.Means of Production.Production.9]
360	9	1	\N	2	  Initial capital of Department I is 14000.0
361	9	1	\N	2	  Calculating the initial capital of Department II
362	9	1	\N	3	   Adding 0.0 to capital of Department II for Industry stock [Department II.Means of Production.Production.9]
363	9	1	\N	3	   Adding 0.0 to capital of Department II for Industry stock [Department II.Labour Power.Production.9]
364	9	1	\N	3	   Adding 4000.0 to capital of Department II for Industry stock [Department II.Money.Money.9]
365	9	1	\N	3	   Adding 3000.0 to capital of Department II for Industry stock [Department II.Consumption.Sales.9]
366	9	1	\N	2	  Initial capital of Department II is 7000.0
367	9	1	\N	1	 Calculating current capital for simulation 9
368	9	1	\N	2	  Calculating the current capital of Department I
369	9	1	\N	3	   Adding 6000.0 to capital of Department I for Industry stock [Department I.Means of Production.Sales.9]
370	9	1	\N	3	   Adding 8000.0 to capital of Department I for Industry stock [Department I.Money.Money.9]
371	9	1	\N	3	   Adding 0.0 to capital of Department I for Industry stock [Department I.Labour Power.Production.9]
372	9	1	\N	3	   Adding 0.0 to capital of Department I for Industry stock [Department I.Means of Production.Production.9]
373	9	1	\N	2	  Current capital of Department I is 14000.0, profit is 0.0 and profit rate is 0.0
374	9	1	\N	2	  Calculating the current capital of Department II
375	9	1	\N	3	   Adding 0.0 to capital of Department II for Industry stock [Department II.Means of Production.Production.9]
376	9	1	\N	3	   Adding 0.0 to capital of Department II for Industry stock [Department II.Labour Power.Production.9]
377	9	1	\N	3	   Adding 4000.0 to capital of Department II for Industry stock [Department II.Money.Money.9]
378	9	1	\N	3	   Adding 3000.0 to capital of Department II for Industry stock [Department II.Consumption.Sales.9]
379	9	1	\N	2	  Current capital of Department II is 7000.0, profit is 0.0 and profit rate is 0.0
380	9	1	\N	1	 Cloned Template with id 1 into simulation with id 9
381	9	1	\N	0	CALCULATE DEMAND
382	9	1	\N	1	 Initialising demand for commodities and stocks
383	9	1	\N	1	 Calculating demand from industries
384	9	1	\N	2	  Industry Department I will set demand for all its productive stocks
385	9	1	\N	3	   Demand for Labour Power has grown by 2000.0 to 2000.0, from [Department I.Labour Power.Production.9]
386	9	1	\N	3	   Demand for Means of Production has grown by 4000.0 to 4000.0, from [Department I.Means of Production.Production.9]
387	9	1	\N	2	  Industry Department I has 8000.0 to finance costs of 5000.0
388	9	1	\N	2	  Industry Department II will set demand for all its productive stocks
389	9	1	\N	3	   Demand for Means of Production has grown by 2000.0 to 2000.0, from [Department II.Means of Production.Production.9]
390	9	1	\N	3	   Demand for Labour Power has grown by 1000.0 to 1000.0, from [Department II.Labour Power.Production.9]
391	9	1	\N	2	  Industry Department II has 4000.0 to finance costs of 2500.0
392	9	1	\N	1	 Calculating demand from social classes
393	9	1	\N	2	  Asking class Capitalists to set demand for all its consumption stocks
394	9	1	\N	3	   Demand for Consumption has grown by 1500.0 to 1500.0, from [Capitalists.Consumption.Consumption.9]
395	9	1	\N	2	  Class Capitalists has finished setting demand
396	9	1	\N	2	  Asking class Workers to set demand for all its consumption stocks
397	9	1	\N	3	   Demand for Consumption has grown by 1500.0 to 1500.0, from [Workers.Consumption.Consumption.9]
398	9	1	\N	2	  Class Workers has finished setting demand
399	9	1	\N	1	 Adding up demand for commodities
400	9	1	\N	2	  Total demand from industries for Consumption is 0.0
401	9	1	\N	3	   Demand for Consumption  with owner (Capitalists) is 1500.0 from [Capitalists.Consumption.Consumption.9]
402	9	1	\N	3	   Demand for Consumption  with owner (Workers) is 1500.0 from [Workers.Consumption.Consumption.9]
403	9	1	\N	2	  Total demand from classes for Consumption is now 3000.0
404	9	1	\N	3	   Demand for Labour Power with owner (Department I) is 2000.0, from [Department I.Labour Power.Production.9] 
405	9	1	\N	3	   Demand for Labour Power with owner (Department II) is 1000.0, from [Department II.Labour Power.Production.9] 
406	9	1	\N	2	  Total demand from industries for Labour Power is 3000.0
407	9	1	\N	3	   Demand for Labour Power  with owner (Workers) is 0.0 from [Workers.Labour Power.Sales.9]
408	9	1	\N	2	  Total demand from classes for Labour Power is now 3000.0
409	9	1	\N	3	   Demand for Means of Production with owner (Department I) is 4000.0, from [Department I.Means of Production.Production.9] 
410	9	1	\N	3	   Demand for Means of Production with owner (Department II) is 2000.0, from [Department II.Means of Production.Production.9] 
411	9	1	\N	2	  Total demand from industries for Means of Production is 6000.0
412	9	1	\N	2	  Total demand from classes for Means of Production is now 6000.0
413	9	1	\N	2	  Total demand from industries for Money is 0.0
414	9	1	\N	3	   Demand for Money  with owner (Capitalists) is 0.0 from [Capitalists.Money.Money.9]
415	9	1	\N	3	   Demand for Money  with owner (Workers) is 0.0 from [Workers.Money.Money.9]
416	9	1	\N	2	  Total demand from classes for Money is now 0.0
417	9	1	\N	2	  Total demand from industries for Capital Services is 0.0
418	9	1	\N	3	   Demand for Capital Services  with owner (Capitalists) is 0.0 from [Capitalists.Capital Services.Sales.9]
419	9	1	\N	2	  Total demand from classes for Capital Services is now 0.0
420	9	1	\N	1	 Finished calculating demand for Capital Services is now 0.0
421	9	1	\N	1	 Finished DEMAND
422	9	1	\N	0	CALCULATE SUPPLY
423	9	1	\N	1	 Calculating supply from industries
424	9	1	\N	2	  Department I adds 6000 to the supply of Means of Production, which was previously 0
425	9	1	\N	2	  Department II adds 3000 to the supply of Consumption, which was previously 0
426	9	1	\N	1	 Calculating supply from social classes
427	9	1	\N	2	  Capitalists adds 0 to the supply of Capital Services, which was previously 0
428	9	1	\N	2	  Workers adds 3000 to the supply of Labour Power, which was previously 0
429	9	1	\N	1	 Finished SUPPLY
430	10	1	\N	0	CLONE SIMULATION FOR USER mao FROM TEMPLATE Simple Reproduction (SR) WITH ID 10
431	10	1	\N	1	 Cloning Commodities
432	10	1	\N	2	  Cloning commodity Consumption
433	10	1	\N	2	  Cloning commodity Labour Power
434	10	1	\N	2	  Cloning commodity Means of Production
435	10	1	\N	2	  Cloning commodity Money
436	10	1	\N	2	  Cloning commodity Capital Services
437	10	1	\N	1	 Cloning Industries
438	10	1	\N	2	  Cloning industry Department I
439	10	1	\N	2	  Cloning industry Department II
440	10	1	\N	1	 Cloning Classes
441	10	1	\N	2	  Cloning class Capitalists
442	10	1	\N	2	  Cloning class Workers
443	10	1	\N	1	 Cloning Industry Stocks
444	10	1	\N	2	  Cloning industry stock [Department II.Production.Means of Production.(id_1)(sim_1)] with id 1, industry id 2 , and commodity  Means of Production [id 3]
445	10	1	\N	2	  Cloning industry stock [Department II.Production.Labour Power.(id_4)(sim_1)] with id 4, industry id 2 , and commodity  Labour Power [id 2]
446	10	1	\N	2	  Cloning industry stock [Department I.Sales.Means of Production.(id_5)(sim_1)] with id 5, industry id 1 , and commodity  Means of Production [id 3]
447	10	1	\N	2	  Cloning industry stock [Department I.Money.Money.(id_6)(sim_1)] with id 6, industry id 1 , and commodity  Money [id 4]
448	10	1	\N	2	  Cloning industry stock [Department II.Money.Money.(id_7)(sim_1)] with id 7, industry id 2 , and commodity  Money [id 4]
449	10	1	\N	2	  Cloning industry stock [Department I.Production.Labour Power.(id_8)(sim_1)] with id 8, industry id 1 , and commodity  Labour Power [id 2]
450	10	1	\N	2	  Cloning industry stock [Department I.Production.Means of Production.(id_9)(sim_1)] with id 9, industry id 1 , and commodity  Means of Production [id 3]
451	10	1	\N	2	  Cloning industry stock [Department II.Sales.Consumption] with id 10, industry id 2 , and commodity  Consumption [id 1]
452	10	1	\N	1	 Cloning Class Stocks
453	10	1	\N	2	  Cloning class stock [Capitalists.Consumption.Consumption.(id_2)(sim_1)] with id 2, class id 20 , and commodity  Consumption [id 1]
454	10	1	\N	2	  Cloning class stock [Capitalists.Money.Money.(id_3)(sim_1)] with id 3, class id 20 , and commodity  Money [id 4]
455	10	1	\N	2	  Cloning class stock [Workers.Consumption.Consumption.(id_11)(sim_1)] with id 11, class id 21 , and commodity  Consumption [id 1]
456	10	1	\N	2	  Cloning class stock [Workers.Money.Money.(id_12)(sim_1)] with id 12, class id 21 , and commodity  Money [id 4]
457	10	1	\N	2	  Cloning class stock [Workers.Sales.Labour Power.(id_13)(sim_1)] with id 13, class id 21 , and commodity  Labour Power [id 2]
458	10	1	\N	2	  Cloning class stock [Capitalists.Sales.Capital Services.(id_14)(sim_1)] with id 14, class id 20 , and commodity  Capital Services [id 37]
459	10	1	\N	1	 Creating a list of sellers for simulation 10
460	10	1	\N	2	  Adding seller Department I selling [Department I.Means of Production.Sales.10] (Means of Production) for money 131
461	10	1	\N	2	  Adding seller Department II selling [Department II.Consumption.Sales.10] (Consumption) for money 132
462	10	1	\N	2	  Adding seller Workers selling [Workers.Labour Power.Sales.10] (Labour Power)for money 130
463	10	1	\N	2	  Adding seller Capitalists selling [Capitalists.Capital Services.Sales.10] (Capital Services)for money 128
464	10	1	\N	1	 Creating a list of buyers for simulation 10
465	10	1	\N	2	  Adding buyer Department II buying [Department II.Means of Production.Production.10] (Means of Production) using money 132
466	10	1	\N	2	  Adding buyer Department II buying [Department II.Labour Power.Production.10] (Labour Power) using money 132
467	10	1	\N	2	  Adding buyer Department I buying [Department I.Labour Power.Production.10] (Labour Power) using money 131
468	10	1	\N	2	  Adding buyer Department I buying [Department I.Means of Production.Production.10] (Means of Production) using money 131
469	10	1	\N	2	  Adding buyer Capitalists buying [Capitalists.Consumption.Consumption.10] (Consumption) using money 128
470	10	1	\N	2	  Adding buyer Workers buying [Workers.Consumption.Consumption.10] (Consumption) using money 130
471	10	1	\N	1	 Calculate the size, value and price of all commodities
472	10	1	\N	2	  Processing industrial stock of Consumption called [Department II.Consumption.Sales.10]
473	10	1	\N	3	   Adding 3000.0 to the size of Consumption
474	10	1	\N	3	   Adding 3000.0 to the value of Consumption
475	10	1	\N	3	   Adding 3000.0 to the price of Consumption
476	10	1	\N	2	  Processing class stock of Consumption called [Capitalists.Consumption.Consumption.10]
477	10	1	\N	3	   Adding 0.0 to the size of Consumption
478	10	1	\N	3	   Adding 0.0 to the value of Consumption
479	10	1	\N	3	   Adding 0.0 to the price of Consumption
480	10	1	\N	2	  Processing class stock of Consumption called [Workers.Consumption.Consumption.10]
481	10	1	\N	3	   Adding 0.0 to the size of Consumption
482	10	1	\N	3	   Adding 0.0 to the value of Consumption
483	10	1	\N	3	   Adding 0.0 to the price of Consumption
484	10	1	\N	2	  Processing industrial stock of Labour Power called [Department II.Labour Power.Production.10]
485	10	1	\N	3	   Adding 0.0 to the size of Labour Power
486	10	1	\N	3	   Adding 0.0 to the value of Labour Power
487	10	1	\N	3	   Adding 0.0 to the price of Labour Power
488	10	1	\N	2	  Processing industrial stock of Labour Power called [Department I.Labour Power.Production.10]
489	10	1	\N	3	   Adding 0.0 to the size of Labour Power
490	10	1	\N	3	   Adding 0.0 to the value of Labour Power
491	10	1	\N	3	   Adding 0.0 to the price of Labour Power
492	10	1	\N	2	  Processing class stock of Labour Power called [Workers.Labour Power.Sales.10]
493	10	1	\N	3	   Adding 3000.0 to the size of Labour Power
494	10	1	\N	3	   Adding 1500.0 to the value of Labour Power
495	10	1	\N	3	   Adding 1500.0 to the price of Labour Power
496	10	1	\N	2	  Processing industrial stock of Means of Production called [Department II.Means of Production.Production.10]
497	10	1	\N	3	   Adding 0.0 to the size of Means of Production
498	10	1	\N	3	   Adding 0.0 to the value of Means of Production
499	10	1	\N	3	   Adding 0.0 to the price of Means of Production
500	10	1	\N	2	  Processing industrial stock of Means of Production called [Department I.Means of Production.Sales.10]
501	10	1	\N	3	   Adding 6000.0 to the size of Means of Production
502	10	1	\N	3	   Adding 6000.0 to the value of Means of Production
503	10	1	\N	3	   Adding 6000.0 to the price of Means of Production
504	10	1	\N	2	  Processing industrial stock of Means of Production called [Department I.Means of Production.Production.10]
505	10	1	\N	3	   Adding 0.0 to the size of Means of Production
506	10	1	\N	3	   Adding 0.0 to the value of Means of Production
507	10	1	\N	3	   Adding 0.0 to the price of Means of Production
508	10	1	\N	2	  Processing industrial stock of Money called [Department I.Money.Money.10]
509	10	1	\N	3	   Adding 8000.0 to the size of Money
510	10	1	\N	3	   Adding 8000.0 to the value of Money
511	10	1	\N	3	   Adding 8000.0 to the price of Money
512	10	1	\N	2	  Processing industrial stock of Money called [Department II.Money.Money.10]
513	10	1	\N	3	   Adding 4000.0 to the size of Money
514	10	1	\N	3	   Adding 4000.0 to the value of Money
515	10	1	\N	3	   Adding 4000.0 to the price of Money
516	10	1	\N	2	  Processing class stock of Money called [Capitalists.Money.Money.10]
517	10	1	\N	3	   Adding 1500.0 to the size of Money
518	10	1	\N	3	   Adding 1500.0 to the value of Money
519	10	1	\N	3	   Adding 1500.0 to the price of Money
520	10	1	\N	2	  Processing class stock of Money called [Workers.Money.Money.10]
521	10	1	\N	3	   Adding 1500.0 to the size of Money
522	10	1	\N	3	   Adding 1500.0 to the value of Money
523	10	1	\N	3	   Adding 1500.0 to the price of Money
524	10	1	\N	2	  Processing class stock of Capital Services called [Capitalists.Capital Services.Sales.10]
525	10	1	\N	3	   Adding 0.0 to the size of Capital Services
526	10	1	\N	3	   Adding 0.0 to the value of Capital Services
527	10	1	\N	3	   Adding 0.0 to the price of Capital Services
528	10	1	\N	2	  Resetting unit value and price of commodity Consumption with size 3000.0, value 3000.0, price 3000.0
529	10	1	\N	3	   Commodity Consumption has size 3000.0, total value 3000.0 and total price 3000.0
530	10	1	\N	3	   Setting unit value of Consumption to 1.0 and its unit price to 1.0
531	10	1	\N	2	  Finished resetting unit value and price of commodity Consumption
532	10	1	\N	2	  Resetting unit value and price of commodity Labour Power with size 3000.0, value 1500.0, price 1500.0
533	10	1	\N	3	   Commodity Labour Power has size 3000.0, total value 1500.0 and total price 1500.0
534	10	1	\N	3	   Setting unit value of Labour Power to 0.5 and its unit price to 0.5
535	10	1	\N	2	  Finished resetting unit value and price of commodity Labour Power
536	10	1	\N	2	  Resetting unit value and price of commodity Means of Production with size 6000.0, value 6000.0, price 6000.0
537	10	1	\N	3	   Commodity Means of Production has size 6000.0, total value 6000.0 and total price 6000.0
538	10	1	\N	3	   Setting unit value of Means of Production to 1.0 and its unit price to 1.0
539	10	1	\N	2	  Finished resetting unit value and price of commodity Means of Production
540	10	1	\N	2	  Resetting unit value and price of commodity Money with size 15000.0, value 15000.0, price 15000.0
541	10	1	\N	3	   Commodity Money has size 15000.0, total value 15000.0 and total price 15000.0
542	10	1	\N	3	   Setting unit value of Money to 1.0 and its unit price to 1.0
543	10	1	\N	2	  Finished resetting unit value and price of commodity Money
544	10	1	\N	2	  Resetting unit value and price of commodity Capital Services with size 0.0, value 0.0, price 0.0
545	10	1	\N	3	   Commodity Capital Services has zero size; no action taken
546	10	1	\N	2	  Finished resetting unit value and price of commodity Capital Services
547	10	1	\N	1	 Finished calculating both total and unit value and price of all commodities
548	10	1	\N	1	 Reset stock values and prices from the unit values and prices of their commodities
549	10	1	\N	2	  Resetting industry stocks
550	10	1	\N	3	   Setting value 0.0 and price 0.0 for stock [Department II.Means of Production.Production.10]
551	10	1	\N	3	   Setting value 0.0 and price 0.0 for stock [Department II.Labour Power.Production.10]
552	10	1	\N	3	   Setting value 6000.0 and price 6000.0 for stock [Department I.Means of Production.Sales.10]
553	10	1	\N	3	   Setting value 8000.0 and price 8000.0 for stock [Department I.Money.Money.10]
554	10	1	\N	3	   Setting value 4000.0 and price 4000.0 for stock [Department II.Money.Money.10]
555	10	1	\N	3	   Setting value 0.0 and price 0.0 for stock [Department I.Labour Power.Production.10]
556	10	1	\N	3	   Setting value 0.0 and price 0.0 for stock [Department I.Means of Production.Production.10]
557	10	1	\N	3	   Setting value 3000.0 and price 3000.0 for stock [Department II.Consumption.Sales.10]
558	10	1	\N	2	  Finished resetting industry stocks
559	10	1	\N	2	  Resetting class stocks
560	10	1	\N	3	   Setting value to 0.0 and price to 0.0 for stock called Capitalists.Consumption.Consumption.10 
561	10	1	\N	3	   Setting value to 1500.0 and price to 1500.0 for stock called Capitalists.Money.Money.10 
562	10	1	\N	3	   Setting value to 0.0 and price to 0.0 for stock called Workers.Consumption.Consumption.10 
563	10	1	\N	3	   Setting value to 1500.0 and price to 1500.0 for stock called Workers.Money.Money.10 
564	10	1	\N	3	   Setting value to 1500.0 and price to 1500.0 for stock called Workers.Labour Power.Sales.10 
565	10	1	\N	3	   Setting value to 0.0 and price to 0.0 for stock called Capitalists.Capital Services.Sales.10 
566	10	1	\N	2	  Finished resetting class stocks
567	10	1	\N	1	 Calculate initial capital for simulation 10
568	10	1	\N	2	  Calculating the initial capital of Department I
569	10	1	\N	3	   Adding 6000.0 to capital of Department I for Industry stock [Department I.Means of Production.Sales.10]
570	10	1	\N	3	   Adding 8000.0 to capital of Department I for Industry stock [Department I.Money.Money.10]
571	10	1	\N	3	   Adding 0.0 to capital of Department I for Industry stock [Department I.Labour Power.Production.10]
572	10	1	\N	3	   Adding 0.0 to capital of Department I for Industry stock [Department I.Means of Production.Production.10]
573	10	1	\N	2	  Initial capital of Department I is 14000.0
574	10	1	\N	2	  Calculating the initial capital of Department II
575	10	1	\N	3	   Adding 0.0 to capital of Department II for Industry stock [Department II.Means of Production.Production.10]
576	10	1	\N	3	   Adding 0.0 to capital of Department II for Industry stock [Department II.Labour Power.Production.10]
577	10	1	\N	3	   Adding 4000.0 to capital of Department II for Industry stock [Department II.Money.Money.10]
578	10	1	\N	3	   Adding 3000.0 to capital of Department II for Industry stock [Department II.Consumption.Sales.10]
579	10	1	\N	2	  Initial capital of Department II is 7000.0
580	10	1	\N	1	 Calculating current capital for simulation 10
581	10	1	\N	2	  Calculating the current capital of Department I
582	10	1	\N	3	   Adding 6000.0 to capital of Department I for Industry stock [Department I.Means of Production.Sales.10]
583	10	1	\N	3	   Adding 8000.0 to capital of Department I for Industry stock [Department I.Money.Money.10]
584	10	1	\N	3	   Adding 0.0 to capital of Department I for Industry stock [Department I.Labour Power.Production.10]
585	10	1	\N	3	   Adding 0.0 to capital of Department I for Industry stock [Department I.Means of Production.Production.10]
586	10	1	\N	2	  Current capital of Department I is 14000.0, profit is 0.0 and profit rate is 0.0
587	10	1	\N	2	  Calculating the current capital of Department II
588	10	1	\N	3	   Adding 0.0 to capital of Department II for Industry stock [Department II.Means of Production.Production.10]
589	10	1	\N	3	   Adding 0.0 to capital of Department II for Industry stock [Department II.Labour Power.Production.10]
590	10	1	\N	3	   Adding 4000.0 to capital of Department II for Industry stock [Department II.Money.Money.10]
591	10	1	\N	3	   Adding 3000.0 to capital of Department II for Industry stock [Department II.Consumption.Sales.10]
592	10	1	\N	2	  Current capital of Department II is 7000.0, profit is 0.0 and profit rate is 0.0
593	10	1	\N	1	 Cloned Template with id 1 into simulation with id 10
594	10	1	\N	0	CALCULATE DEMAND
595	10	1	\N	1	 Initialising demand for commodities and stocks
596	10	1	\N	1	 Calculating demand from industries
597	10	1	\N	2	  Industry Department I will set demand for all its productive stocks
598	10	1	\N	3	   Demand for Labour Power has grown by 2000.0 to 2000.0, from [Department I.Labour Power.Production.10]
599	10	1	\N	3	   Demand for Means of Production has grown by 4000.0 to 4000.0, from [Department I.Means of Production.Production.10]
600	10	1	\N	2	  Industry Department I has 8000.0 to finance costs of 5000.0
601	10	1	\N	2	  Industry Department II will set demand for all its productive stocks
602	10	1	\N	3	   Demand for Means of Production has grown by 2000.0 to 2000.0, from [Department II.Means of Production.Production.10]
603	10	1	\N	3	   Demand for Labour Power has grown by 1000.0 to 1000.0, from [Department II.Labour Power.Production.10]
604	10	1	\N	2	  Industry Department II has 4000.0 to finance costs of 2500.0
605	10	1	\N	1	 Calculating demand from social classes
606	10	1	\N	2	  Asking class Capitalists to set demand for all its consumption stocks
607	10	1	\N	3	   Demand for Consumption has grown by 1500.0 to 1500.0, from [Capitalists.Consumption.Consumption.10]
608	10	1	\N	2	  Class Capitalists has finished setting demand
609	10	1	\N	2	  Asking class Workers to set demand for all its consumption stocks
610	10	1	\N	3	   Demand for Consumption has grown by 1500.0 to 1500.0, from [Workers.Consumption.Consumption.10]
611	10	1	\N	2	  Class Workers has finished setting demand
612	10	1	\N	1	 Adding up demand for commodities
613	10	1	\N	2	  Total demand from industries for Consumption is 0.0
614	10	1	\N	3	   Demand for Consumption  with owner (Workers) is 1500.0 from [Workers.Consumption.Consumption.10]
615	10	1	\N	3	   Demand for Consumption  with owner (Capitalists) is 1500.0 from [Capitalists.Consumption.Consumption.10]
616	10	1	\N	2	  Total demand from classes for Consumption is now 3000.0
617	10	1	\N	3	   Demand for Labour Power with owner (Department II) is 1000.0, from [Department II.Labour Power.Production.10] 
618	10	1	\N	3	   Demand for Labour Power with owner (Department I) is 2000.0, from [Department I.Labour Power.Production.10] 
619	10	1	\N	2	  Total demand from industries for Labour Power is 3000.0
703	10	1	\N	3	   Sales value is 6000.0 after inputs from [Department I.Labour Power.Production.10]
620	10	1	\N	3	   Demand for Labour Power  with owner (Workers) is 0.0 from [Workers.Labour Power.Sales.10]
621	10	1	\N	2	  Total demand from classes for Labour Power is now 3000.0
622	10	1	\N	3	   Demand for Means of Production with owner (Department I) is 4000.0, from [Department I.Means of Production.Production.10] 
623	10	1	\N	3	   Demand for Means of Production with owner (Department II) is 2000.0, from [Department II.Means of Production.Production.10] 
624	10	1	\N	2	  Total demand from industries for Means of Production is 6000.0
625	10	1	\N	2	  Total demand from classes for Means of Production is now 6000.0
626	10	1	\N	2	  Total demand from industries for Money is 0.0
627	10	1	\N	3	   Demand for Money  with owner (Capitalists) is 0.0 from [Capitalists.Money.Money.10]
628	10	1	\N	3	   Demand for Money  with owner (Workers) is 0.0 from [Workers.Money.Money.10]
629	10	1	\N	2	  Total demand from classes for Money is now 0.0
630	10	1	\N	2	  Total demand from industries for Capital Services is 0.0
631	10	1	\N	3	   Demand for Capital Services  with owner (Capitalists) is 0.0 from [Capitalists.Capital Services.Sales.10]
632	10	1	\N	2	  Total demand from classes for Capital Services is now 0.0
633	10	1	\N	1	 Finished calculating demand for Capital Services is now 0.0
634	10	1	\N	1	 Finished DEMAND
635	10	1	\N	0	CALCULATE SUPPLY
636	10	1	\N	1	 Calculating supply from industries
637	10	1	\N	2	  Department I adds 6000 to the supply of Means of Production, which was previously 0
638	10	1	\N	2	  Department II adds 3000 to the supply of Consumption, which was previously 0
639	10	1	\N	1	 Calculating supply from social classes
640	10	1	\N	2	  Capitalists adds 0 to the supply of Capital Services, which was previously 0
641	10	1	\N	2	  Workers adds 3000 to the supply of Labour Power, which was previously 0
642	10	1	\N	1	 Finished SUPPLY
643	10	1	\N	0	CONDUCT TRADE
644	10	1	\N	1	 Constraining demand to supply
645	10	1	\N	2	  Demand for Means of Production is 6000.0 and supply is 6000.0
646	10	1	\N	3	   Supply exceeds or equals demand; no constraint applied
647	10	1	\N	2	  Finished constraining demand
648	10	1	\N	2	  Demand for Consumption is 3000.0 and supply is 3000.0
649	10	1	\N	3	   Supply exceeds or equals demand; no constraint applied
650	10	1	\N	2	  Finished constraining demand
651	10	1	\N	2	  Demand for Labour Power is 3000.0 and supply is 3000.0
652	10	1	\N	3	   Supply exceeds or equals demand; no constraint applied
653	10	1	\N	2	  Finished constraining demand
654	10	1	\N	2	  seller Department I can sell 6000.0 and is looking for buyers Department I.Means of Production.Sales.10
655	10	1	\N	3	   buyer Department II will buy 2000.0
656	10	1	\N	3	   buyer Department II is buying 2000.0
657	10	1	\N	3	   Department II is buying 2000.0 at price 1.0 and value 1.0
658	10	1	\N	3	   Paying
659	10	1	\N	3	   Finished Paying
660	10	1	\N	3	   buyer Department I will buy 4000.0
661	10	1	\N	3	   buyer Department I is buying 4000.0
662	10	1	\N	3	   Department I is buying 4000.0 at price 1.0 and value 1.0
663	10	1	\N	3	   Paying
664	10	1	\N	4	    Internal transfer: no net payment effected
665	10	1	\N	3	   Finished Paying
666	10	1	\N	2	  Finished selling
667	10	1	\N	2	  seller Department II can sell 3000.0 and is looking for buyers Department II.Consumption.Sales.10
668	10	1	\N	3	   buyer Capitalists will buy 1500.0
669	10	1	\N	3	   buyer Capitalists is buying 1500.0
670	10	1	\N	3	   Capitalists is buying 1500.0 at price 1.0 and value 1.0
671	10	1	\N	3	   Paying
672	10	1	\N	3	   Finished Paying
673	10	1	\N	3	   buyer Workers will buy 1500.0
674	10	1	\N	3	   buyer Workers is buying 1500.0
675	10	1	\N	3	   Workers is buying 1500.0 at price 1.0 and value 1.0
676	10	1	\N	3	   Paying
677	10	1	\N	3	   Finished Paying
678	10	1	\N	2	  Finished selling
679	10	1	\N	2	  seller Workers can sell 3000.0 and is looking for buyers Workers.Labour Power.Sales.10
680	10	1	\N	3	   buyer Department II will buy 1000.0
681	10	1	\N	3	   buyer Department II is buying 1000.0
682	10	1	\N	3	   Department II is buying 1000.0 at price 0.5 and value 0.5
683	10	1	\N	3	   Paying
684	10	1	\N	3	   Finished Paying
685	10	1	\N	3	   buyer Department I will buy 2000.0
686	10	1	\N	3	   buyer Department I is buying 2000.0
687	10	1	\N	3	   Department I is buying 2000.0 at price 0.5 and value 0.5
688	10	1	\N	3	   Paying
689	10	1	\N	3	   Finished Paying
690	10	1	\N	2	  Finished selling
691	10	1	\N	2	  seller Capitalists can sell 0.0 and is looking for buyers Capitalists.Capital Services.Sales.10
692	10	1	\N	2	  Finished selling
693	10	1	\N	1	 Finished TRADE
694	10	1	\N	0	PRODUCE
695	10	1	\N	1	 Tell all industries to produce
696	10	1	\N	2	  Department I is producing
697	10	1	\N	3	   Department I.Means of Production.Sales.10 of Means of Production before production is 0.0 with value 0.0
698	10	1	\N	4	    Processing productive input 'Department I.Means of Production.Production.10' with size 4000.0 and value 4000.0
699	10	1	\N	4	    Department I.Means of Production.Production.10 transfers value 4000.0 at unit value 1.0 
700	10	1	\N	3	   Sales value is 4000.0 after inputs from [Department I.Means of Production.Production.10]
701	10	1	\N	4	    Processing productive input 'Department I.Labour Power.Production.10' with size 2000.0 and value 1000.0
702	10	1	\N	4	    Department I.Labour Power.Production.10 creates value 2000.0
704	10	1	\N	3	   Sales value after production is 6000.0 and size 6000.0
705	10	1	\N	3	   Sales price after production is 6000.0
706	10	1	\N	2	  Industry Department I has finished producing
707	10	1	\N	2	  Department II is producing
708	10	1	\N	3	   Department II.Consumption.Sales.10 of Consumption before production is 0.0 with value 0.0
709	10	1	\N	4	    Processing productive input 'Department II.Means of Production.Production.10' with size 2000.0 and value 2000.0
710	10	1	\N	4	    Department II.Means of Production.Production.10 transfers value 2000.0 at unit value 1.0 
711	10	1	\N	3	   Sales value is 2000.0 after inputs from [Department II.Means of Production.Production.10]
712	10	1	\N	4	    Processing productive input 'Department II.Labour Power.Production.10' with size 1000.0 and value 500.0
713	10	1	\N	4	    Department II.Labour Power.Production.10 creates value 1000.0
714	10	1	\N	3	   Sales value is 3000.0 after inputs from [Department II.Labour Power.Production.10]
715	10	1	\N	3	   Sales value after production is 3000.0 and size 3000.0
716	10	1	\N	3	   Sales price after production is 3000.0
717	10	1	\N	2	  Industry Department II has finished producing
718	10	1	\N	1	 Calculating current capital for simulation 10
719	10	1	\N	2	  Calculating the current capital of Department I
720	10	1	\N	3	   Adding 9000.0 to capital of Department I for Industry stock [Department I.Money.Money.10]
721	10	1	\N	3	   Adding 0.0 to capital of Department I for Industry stock [Department I.Means of Production.Production.10]
722	10	1	\N	3	   Adding 0.0 to capital of Department I for Industry stock [Department I.Labour Power.Production.10]
723	10	1	\N	3	   Adding 6000.0 to capital of Department I for Industry stock [Department I.Means of Production.Sales.10]
724	10	1	\N	2	  Current capital of Department I is 15000.0, profit is 1000.0 and profit rate is 0.07142857142857142
725	10	1	\N	2	  Calculating the current capital of Department II
726	10	1	\N	3	   Adding 3000.0 to capital of Department II for Industry stock [Department II.Consumption.Sales.10]
727	10	1	\N	3	   Adding 4500.0 to capital of Department II for Industry stock [Department II.Money.Money.10]
728	10	1	\N	3	   Adding 0.0 to capital of Department II for Industry stock [Department II.Means of Production.Production.10]
729	10	1	\N	3	   Adding 0.0 to capital of Department II for Industry stock [Department II.Labour Power.Production.10]
730	10	1	\N	2	  Current capital of Department II is 7500.0, profit is 500.0 and profit rate is 0.07142857142857142
731	10	1	\N	1	 Finished PRODUCE
732	10	1	\N	0	REPRODUCE
733	10	1	\N	1	 Social Class Capitalists is reproducing
734	10	1	\N	2	  Sales stock size before consumption is 0.0 with value 0.0
735	10	1	\N	2	  Consuming size  1500.0 and value 1500.0 by stock [Capitalists.Consumption.Consumption.10]
736	10	1	\N	2	  Consumption stock size 0.0, value 0.0 and price 0.0 for [Capitalists.Consumption.Consumption.10] 
737	10	1	\N	2	  Replenishing the sales stock Capitalists.Capital Services.Sales.10 of Capitalists whose population is 1500.0
738	10	1	\N	2	  Its size before replenishment is 0.0 with value 0.0 and price 0.0
739	10	1	\N	2	  Its size is now 1500.0, value 1500.0 and price 1500.0
740	10	1	\N	1	 Social Class Capitalists has finished reproducing
741	10	1	\N	1	 Social Class Workers is reproducing
742	10	1	\N	2	  Sales stock size before consumption is 0.0 with value 0.0
743	10	1	\N	2	  Consuming size  1500.0 and value 1500.0 by stock [Workers.Consumption.Consumption.10]
744	10	1	\N	2	  Consumption stock size 0.0, value 0.0 and price 0.0 for [Workers.Consumption.Consumption.10] 
745	10	1	\N	2	  Replenishing the sales stock Workers.Labour Power.Sales.10 of Workers whose population is 3000.0
746	10	1	\N	2	  Its size before replenishment is 0.0 with value 0.0 and price 0.0
747	10	1	\N	2	  Its size is now 3000.0, value 1500.0 and price 1500.0
748	10	1	\N	1	 Social Class Workers has finished reproducing
749	10	1	\N	1	 Production and reproduction complete. Now revalue all commodities
750	10	1	\N	2	  Revaluing the commodity Labour Power
751	10	1	\N	1	 Recalculating the size of the commodity Labour Power which is currently 3000.0
752	11	1	\N	0	CLONE SIMULATION FOR USER alan FROM TEMPLATE Simple Reproduction (SR) WITH ID 11
753	11	1	\N	1	 Cloning Commodities
754	11	1	\N	2	  Cloning commodity Labour Power
755	11	1	\N	2	  Cloning commodity Means of Production
756	11	1	\N	2	  Cloning commodity Money
757	11	1	\N	2	  Cloning commodity Capital Services
758	11	1	\N	2	  Cloning commodity Consumption
759	11	1	\N	1	 Cloning Industries
760	11	1	\N	2	  Cloning industry Department I
761	11	1	\N	2	  Cloning industry Department II
762	11	1	\N	1	 Cloning Classes
763	11	1	\N	2	  Cloning class Capitalists
764	11	1	\N	2	  Cloning class Workers
765	11	1	\N	1	 Cloning Industry Stocks
766	11	1	\N	2	  Cloning industry stock [Department II.Production.Means of Production.(id_1)(sim_1)] with id 1, industry id 2 , and commodity  Means of Production [id 3]
767	11	1	\N	2	  Cloning industry stock [Department II.Production.Labour Power.(id_4)(sim_1)] with id 4, industry id 2 , and commodity  Labour Power [id 2]
768	11	1	\N	2	  Cloning industry stock [Department I.Sales.Means of Production.(id_5)(sim_1)] with id 5, industry id 1 , and commodity  Means of Production [id 3]
769	11	1	\N	2	  Cloning industry stock [Department I.Money.Money.(id_6)(sim_1)] with id 6, industry id 1 , and commodity  Money [id 4]
770	11	1	\N	2	  Cloning industry stock [Department II.Money.Money.(id_7)(sim_1)] with id 7, industry id 2 , and commodity  Money [id 4]
771	11	1	\N	2	  Cloning industry stock [Department I.Production.Labour Power.(id_8)(sim_1)] with id 8, industry id 1 , and commodity  Labour Power [id 2]
841	11	1	\N	3	   Adding 3000.0 to the price of Consumption
772	11	1	\N	2	  Cloning industry stock [Department I.Production.Means of Production.(id_9)(sim_1)] with id 9, industry id 1 , and commodity  Means of Production [id 3]
773	11	1	\N	2	  Cloning industry stock [Department II.Sales.Consumption] with id 10, industry id 2 , and commodity  Consumption [id 1]
774	11	1	\N	1	 Cloning Class Stocks
775	11	1	\N	2	  Cloning class stock [Capitalists.Consumption.Consumption.(id_2)(sim_1)] with id 2, class id 20 , and commodity  Consumption [id 1]
776	11	1	\N	2	  Cloning class stock [Capitalists.Money.Money.(id_3)(sim_1)] with id 3, class id 20 , and commodity  Money [id 4]
777	11	1	\N	2	  Cloning class stock [Workers.Consumption.Consumption.(id_11)(sim_1)] with id 11, class id 21 , and commodity  Consumption [id 1]
778	11	1	\N	2	  Cloning class stock [Workers.Money.Money.(id_12)(sim_1)] with id 12, class id 21 , and commodity  Money [id 4]
779	11	1	\N	2	  Cloning class stock [Workers.Sales.Labour Power.(id_13)(sim_1)] with id 13, class id 21 , and commodity  Labour Power [id 2]
780	11	1	\N	2	  Cloning class stock [Capitalists.Sales.Capital Services.(id_14)(sim_1)] with id 14, class id 20 , and commodity  Capital Services [id 37]
781	11	1	\N	1	 Creating a list of sellers for simulation 11
782	11	1	\N	2	  Adding seller Department I selling [Department I.Means of Production.Sales.11] (Means of Production) for money 139
783	11	1	\N	2	  Adding seller Department II selling [Department II.Consumption.Sales.11] (Consumption) for money 140
784	11	1	\N	2	  Adding seller Workers selling [Workers.Labour Power.Sales.11] (Labour Power)for money 136
785	11	1	\N	2	  Adding seller Capitalists selling [Capitalists.Capital Services.Sales.11] (Capital Services)for money 134
786	11	1	\N	1	 Creating a list of buyers for simulation 11
787	11	1	\N	2	  Adding buyer Department II buying [Department II.Means of Production.Production.11] (Means of Production) using money 140
788	11	1	\N	2	  Adding buyer Department II buying [Department II.Labour Power.Production.11] (Labour Power) using money 140
789	11	1	\N	2	  Adding buyer Department I buying [Department I.Labour Power.Production.11] (Labour Power) using money 139
790	11	1	\N	2	  Adding buyer Department I buying [Department I.Means of Production.Production.11] (Means of Production) using money 139
791	11	1	\N	2	  Adding buyer Capitalists buying [Capitalists.Consumption.Consumption.11] (Consumption) using money 134
792	11	1	\N	2	  Adding buyer Workers buying [Workers.Consumption.Consumption.11] (Consumption) using money 136
793	11	1	\N	1	 Calculate the size, value and price of all commodities
794	11	1	\N	2	  Processing industrial stock of Labour Power called [Department II.Labour Power.Production.11]
795	11	1	\N	3	   Adding 0.0 to the size of Labour Power
796	11	1	\N	3	   Adding 0.0 to the value of Labour Power
797	11	1	\N	3	   Adding 0.0 to the price of Labour Power
798	11	1	\N	2	  Processing industrial stock of Labour Power called [Department I.Labour Power.Production.11]
799	11	1	\N	3	   Adding 0.0 to the size of Labour Power
800	11	1	\N	3	   Adding 0.0 to the value of Labour Power
801	11	1	\N	3	   Adding 0.0 to the price of Labour Power
802	11	1	\N	2	  Processing class stock of Labour Power called [Workers.Labour Power.Sales.11]
803	11	1	\N	3	   Adding 3000.0 to the size of Labour Power
804	11	1	\N	3	   Adding 1500.0 to the value of Labour Power
805	11	1	\N	3	   Adding 1500.0 to the price of Labour Power
806	11	1	\N	2	  Processing industrial stock of Means of Production called [Department II.Means of Production.Production.11]
807	11	1	\N	3	   Adding 0.0 to the size of Means of Production
808	11	1	\N	3	   Adding 0.0 to the value of Means of Production
809	11	1	\N	3	   Adding 0.0 to the price of Means of Production
810	11	1	\N	2	  Processing industrial stock of Means of Production called [Department I.Means of Production.Sales.11]
811	11	1	\N	3	   Adding 6000.0 to the size of Means of Production
812	11	1	\N	3	   Adding 6000.0 to the value of Means of Production
813	11	1	\N	3	   Adding 6000.0 to the price of Means of Production
814	11	1	\N	2	  Processing industrial stock of Means of Production called [Department I.Means of Production.Production.11]
815	11	1	\N	3	   Adding 0.0 to the size of Means of Production
816	11	1	\N	3	   Adding 0.0 to the value of Means of Production
817	11	1	\N	3	   Adding 0.0 to the price of Means of Production
818	11	1	\N	2	  Processing industrial stock of Money called [Department I.Money.Money.11]
819	11	1	\N	3	   Adding 8000.0 to the size of Money
820	11	1	\N	3	   Adding 8000.0 to the value of Money
821	11	1	\N	3	   Adding 8000.0 to the price of Money
822	11	1	\N	2	  Processing industrial stock of Money called [Department II.Money.Money.11]
823	11	1	\N	3	   Adding 4000.0 to the size of Money
824	11	1	\N	3	   Adding 4000.0 to the value of Money
825	11	1	\N	3	   Adding 4000.0 to the price of Money
826	11	1	\N	2	  Processing class stock of Money called [Capitalists.Money.Money.11]
827	11	1	\N	3	   Adding 1500.0 to the size of Money
828	11	1	\N	3	   Adding 1500.0 to the value of Money
829	11	1	\N	3	   Adding 1500.0 to the price of Money
830	11	1	\N	2	  Processing class stock of Money called [Workers.Money.Money.11]
831	11	1	\N	3	   Adding 1500.0 to the size of Money
832	11	1	\N	3	   Adding 1500.0 to the value of Money
833	11	1	\N	3	   Adding 1500.0 to the price of Money
834	11	1	\N	2	  Processing class stock of Capital Services called [Capitalists.Capital Services.Sales.11]
835	11	1	\N	3	   Adding 0.0 to the size of Capital Services
836	11	1	\N	3	   Adding 0.0 to the value of Capital Services
837	11	1	\N	3	   Adding 0.0 to the price of Capital Services
838	11	1	\N	2	  Processing industrial stock of Consumption called [Department II.Consumption.Sales.11]
839	11	1	\N	3	   Adding 3000.0 to the size of Consumption
840	11	1	\N	3	   Adding 3000.0 to the value of Consumption
842	11	1	\N	2	  Processing class stock of Consumption called [Capitalists.Consumption.Consumption.11]
843	11	1	\N	3	   Adding 0.0 to the size of Consumption
844	11	1	\N	3	   Adding 0.0 to the value of Consumption
845	11	1	\N	3	   Adding 0.0 to the price of Consumption
846	11	1	\N	2	  Processing class stock of Consumption called [Workers.Consumption.Consumption.11]
847	11	1	\N	3	   Adding 0.0 to the size of Consumption
848	11	1	\N	3	   Adding 0.0 to the value of Consumption
849	11	1	\N	3	   Adding 0.0 to the price of Consumption
850	11	1	\N	2	  Resetting unit value and price of commodity Labour Power with size 3000.0, value 1500.0, price 1500.0
851	11	1	\N	3	   Commodity Labour Power has size 3000.0, total value 1500.0 and total price 1500.0
852	11	1	\N	3	   Setting unit value of Labour Power to 0.5 and its unit price to 0.5
853	11	1	\N	2	  Finished resetting unit value and price of commodity Labour Power
854	11	1	\N	2	  Resetting unit value and price of commodity Means of Production with size 6000.0, value 6000.0, price 6000.0
855	11	1	\N	3	   Commodity Means of Production has size 6000.0, total value 6000.0 and total price 6000.0
856	11	1	\N	3	   Setting unit value of Means of Production to 1.0 and its unit price to 1.0
857	11	1	\N	2	  Finished resetting unit value and price of commodity Means of Production
858	11	1	\N	2	  Resetting unit value and price of commodity Money with size 15000.0, value 15000.0, price 15000.0
859	11	1	\N	3	   Commodity Money has size 15000.0, total value 15000.0 and total price 15000.0
860	11	1	\N	3	   Setting unit value of Money to 1.0 and its unit price to 1.0
861	11	1	\N	2	  Finished resetting unit value and price of commodity Money
862	11	1	\N	2	  Resetting unit value and price of commodity Capital Services with size 0.0, value 0.0, price 0.0
863	11	1	\N	3	   Commodity Capital Services has zero size; no action taken
864	11	1	\N	2	  Finished resetting unit value and price of commodity Capital Services
865	11	1	\N	2	  Resetting unit value and price of commodity Consumption with size 3000.0, value 3000.0, price 3000.0
866	11	1	\N	3	   Commodity Consumption has size 3000.0, total value 3000.0 and total price 3000.0
867	11	1	\N	3	   Setting unit value of Consumption to 1.0 and its unit price to 1.0
868	11	1	\N	2	  Finished resetting unit value and price of commodity Consumption
869	11	1	\N	1	 Finished calculating both total and unit value and price of all commodities
870	11	1	\N	1	 Reset stock values and prices from the unit values and prices of their commodities
871	11	1	\N	2	  Resetting industry stocks
872	11	1	\N	3	   Setting value 0.0 and price 0.0 for stock [Department II.Means of Production.Production.11]
873	11	1	\N	3	   Setting value 0.0 and price 0.0 for stock [Department II.Labour Power.Production.11]
874	11	1	\N	3	   Setting value 6000.0 and price 6000.0 for stock [Department I.Means of Production.Sales.11]
875	11	1	\N	3	   Setting value 8000.0 and price 8000.0 for stock [Department I.Money.Money.11]
876	11	1	\N	3	   Setting value 4000.0 and price 4000.0 for stock [Department II.Money.Money.11]
877	11	1	\N	3	   Setting value 0.0 and price 0.0 for stock [Department I.Labour Power.Production.11]
878	11	1	\N	3	   Setting value 0.0 and price 0.0 for stock [Department I.Means of Production.Production.11]
879	11	1	\N	3	   Setting value 3000.0 and price 3000.0 for stock [Department II.Consumption.Sales.11]
880	11	1	\N	2	  Finished resetting industry stocks
881	11	1	\N	2	  Resetting class stocks
882	11	1	\N	3	   Setting value to 0.0 and price to 0.0 for stock called Capitalists.Consumption.Consumption.11 
883	11	1	\N	3	   Setting value to 1500.0 and price to 1500.0 for stock called Capitalists.Money.Money.11 
884	11	1	\N	3	   Setting value to 0.0 and price to 0.0 for stock called Workers.Consumption.Consumption.11 
885	11	1	\N	3	   Setting value to 1500.0 and price to 1500.0 for stock called Workers.Money.Money.11 
886	11	1	\N	3	   Setting value to 1500.0 and price to 1500.0 for stock called Workers.Labour Power.Sales.11 
887	11	1	\N	3	   Setting value to 0.0 and price to 0.0 for stock called Capitalists.Capital Services.Sales.11 
888	11	1	\N	2	  Finished resetting class stocks
889	11	1	\N	1	 Calculate initial capital for simulation 11
890	11	1	\N	2	  Calculating the initial capital of Department I
891	11	1	\N	3	   Adding 6000.0 to capital of Department I for Industry stock [Department I.Means of Production.Sales.11]
892	11	1	\N	3	   Adding 8000.0 to capital of Department I for Industry stock [Department I.Money.Money.11]
893	11	1	\N	3	   Adding 0.0 to capital of Department I for Industry stock [Department I.Labour Power.Production.11]
894	11	1	\N	3	   Adding 0.0 to capital of Department I for Industry stock [Department I.Means of Production.Production.11]
895	11	1	\N	2	  Initial capital of Department I is 14000.0
896	11	1	\N	2	  Calculating the initial capital of Department II
897	11	1	\N	3	   Adding 0.0 to capital of Department II for Industry stock [Department II.Means of Production.Production.11]
898	11	1	\N	3	   Adding 0.0 to capital of Department II for Industry stock [Department II.Labour Power.Production.11]
899	11	1	\N	3	   Adding 4000.0 to capital of Department II for Industry stock [Department II.Money.Money.11]
900	11	1	\N	3	   Adding 3000.0 to capital of Department II for Industry stock [Department II.Consumption.Sales.11]
901	11	1	\N	2	  Initial capital of Department II is 7000.0
902	11	1	\N	1	 Calculating current capital for simulation 11
903	11	1	\N	2	  Calculating the current capital of Department I
904	11	1	\N	3	   Adding 6000.0 to capital of Department I for Industry stock [Department I.Means of Production.Sales.11]
905	11	1	\N	3	   Adding 8000.0 to capital of Department I for Industry stock [Department I.Money.Money.11]
906	11	1	\N	3	   Adding 0.0 to capital of Department I for Industry stock [Department I.Labour Power.Production.11]
907	11	1	\N	3	   Adding 0.0 to capital of Department I for Industry stock [Department I.Means of Production.Production.11]
908	11	1	\N	2	  Current capital of Department I is 14000.0, profit is 0.0 and profit rate is 0.0
909	11	1	\N	2	  Calculating the current capital of Department II
910	11	1	\N	3	   Adding 0.0 to capital of Department II for Industry stock [Department II.Means of Production.Production.11]
911	11	1	\N	3	   Adding 0.0 to capital of Department II for Industry stock [Department II.Labour Power.Production.11]
912	11	1	\N	3	   Adding 4000.0 to capital of Department II for Industry stock [Department II.Money.Money.11]
913	11	1	\N	3	   Adding 3000.0 to capital of Department II for Industry stock [Department II.Consumption.Sales.11]
914	11	1	\N	2	  Current capital of Department II is 7000.0, profit is 0.0 and profit rate is 0.0
915	11	1	\N	1	 Cloned Template with id 1 into simulation with id 11
\.


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: admin
--

COPY public.users (username, password, current_simulation_id, api_key, is_locked, role) FROM stdin;
admin	\N	0	adminkey	t	admin
mao	$2b$12$.UBxygSW7Yp9.p3atCCdJOuAQLwEmgDeAkRS3uCao6r7ocFFDVtOW	10	784450b2bee39706c15cfff792ad0dba409d075bc713ade988748bd27e1f9d26	f	user
alan	$2b$12$kSW3xlYZaCd7o7eNxvDjw.UXywbBW.abqZzOA9eb2AAQZAzB/k/Ua	11	96d199b909a0f14b4b436b9fb86d7887259a48e70241af8cd336a926a420fc5f	f	user
\.


--
-- Name: buyers_id_seq; Type: SEQUENCE SET; Schema: public; Owner: admin
--

SELECT pg_catalog.setval('public.buyers_id_seq', 24, true);


--
-- Name: class_stocks_id_seq; Type: SEQUENCE SET; Schema: public; Owner: admin
--

SELECT pg_catalog.setval('public.class_stocks_id_seq', 138, true);


--
-- Name: commodities_id_seq; Type: SEQUENCE SET; Schema: public; Owner: admin
--

SELECT pg_catalog.setval('public.commodities_id_seq', 63, true);


--
-- Name: industries_id_seq; Type: SEQUENCE SET; Schema: public; Owner: admin
--

SELECT pg_catalog.setval('public.industries_id_seq', 24, true);


--
-- Name: industry_stocks_id_seq; Type: SEQUENCE SET; Schema: public; Owner: admin
--

SELECT pg_catalog.setval('public.industry_stocks_id_seq', 143, true);


--
-- Name: sellers_id_seq; Type: SEQUENCE SET; Schema: public; Owner: admin
--

SELECT pg_catalog.setval('public.sellers_id_seq', 16, true);


--
-- Name: simulations_id_seq; Type: SEQUENCE SET; Schema: public; Owner: admin
--

SELECT pg_catalog.setval('public.simulations_id_seq', 11, true);


--
-- Name: social_classes_id_seq; Type: SEQUENCE SET; Schema: public; Owner: admin
--

SELECT pg_catalog.setval('public.social_classes_id_seq', 42, true);


--
-- Name: trace_id_seq; Type: SEQUENCE SET; Schema: public; Owner: admin
--

SELECT pg_catalog.setval('public.trace_id_seq', 915, true);


--
-- Name: class_stocks class_stocks_pkey; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.class_stocks
    ADD CONSTRAINT class_stocks_pkey PRIMARY KEY (id);


--
-- Name: commodities commodities_pkey; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.commodities
    ADD CONSTRAINT commodities_pkey PRIMARY KEY (id);


--
-- Name: industries industries_pkey; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.industries
    ADD CONSTRAINT industries_pkey PRIMARY KEY (id);


--
-- Name: industry_stocks industry_stocks_pkey; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.industry_stocks
    ADD CONSTRAINT industry_stocks_pkey PRIMARY KEY (id);


--
-- Name: sellers sellers_pkey; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.sellers
    ADD CONSTRAINT sellers_pkey PRIMARY KEY (id);


--
-- Name: simulations simulations_pkey; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.simulations
    ADD CONSTRAINT simulations_pkey PRIMARY KEY (id);


--
-- Name: social_classes social_classes_pkey; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.social_classes
    ADD CONSTRAINT social_classes_pkey PRIMARY KEY (id);


--
-- Name: trace trace_pkey; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.trace
    ADD CONSTRAINT trace_pkey PRIMARY KEY (id);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (username);


--
-- Name: ix_users_api_key; Type: INDEX; Schema: public; Owner: admin
--

CREATE UNIQUE INDEX ix_users_api_key ON public.users USING btree (api_key);


--
-- Name: class_stocks class_stocks_class_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.class_stocks
    ADD CONSTRAINT class_stocks_class_id_fkey FOREIGN KEY (class_id) REFERENCES public.social_classes(id);


--
-- Name: class_stocks class_stocks_commodity_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.class_stocks
    ADD CONSTRAINT class_stocks_commodity_id_fkey FOREIGN KEY (commodity_id) REFERENCES public.commodities(id) ON DELETE CASCADE;


--
-- Name: class_stocks class_stocks_simulation_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.class_stocks
    ADD CONSTRAINT class_stocks_simulation_id_fkey FOREIGN KEY (simulation_id) REFERENCES public.simulations(id) ON DELETE CASCADE;


--
-- Name: commodities commodities_simulation_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.commodities
    ADD CONSTRAINT commodities_simulation_id_fkey FOREIGN KEY (simulation_id) REFERENCES public.simulations(id) ON DELETE CASCADE;


--
-- Name: industries industries_simulation_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.industries
    ADD CONSTRAINT industries_simulation_id_fkey FOREIGN KEY (simulation_id) REFERENCES public.simulations(id) ON DELETE CASCADE;


--
-- Name: industry_stocks industry_stocks_commodity_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.industry_stocks
    ADD CONSTRAINT industry_stocks_commodity_id_fkey FOREIGN KEY (commodity_id) REFERENCES public.commodities(id) ON DELETE CASCADE;


--
-- Name: industry_stocks industry_stocks_industry_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.industry_stocks
    ADD CONSTRAINT industry_stocks_industry_id_fkey FOREIGN KEY (industry_id) REFERENCES public.industries(id);


--
-- Name: industry_stocks industry_stocks_simulation_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.industry_stocks
    ADD CONSTRAINT industry_stocks_simulation_id_fkey FOREIGN KEY (simulation_id) REFERENCES public.simulations(id) ON DELETE CASCADE;


--
-- Name: social_classes social_classes_simulation_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.social_classes
    ADD CONSTRAINT social_classes_simulation_id_fkey FOREIGN KEY (simulation_id) REFERENCES public.simulations(id) ON DELETE CASCADE;


--
-- PostgreSQL database dump complete
--

\unrestrict gkShanjE1hGgAc5uW5TODuHLJJQQIyG4nVOOP5yMbz22ZcUrI3M2kv21teEEJ5C

