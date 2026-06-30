--
-- PostgreSQL database dump
--

\restrict hU9QDzfWLWMnTGbmT5QIZsqcngzroEtwuZeNF1tn0VarhzW2MdeJW1NIqKOY0k1

-- Dumped from database version 16.14 (Ubuntu 16.14-0ubuntu0.24.04.1)
-- Dumped by pg_dump version 16.14 (Ubuntu 16.14-0ubuntu0.24.04.1)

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

ALTER TABLE IF EXISTS ONLY public.users DROP CONSTRAINT IF EXISTS users_role_id_fkey;
ALTER TABLE IF EXISTS ONLY public.stock DROP CONSTRAINT IF EXISTS stock_warehouse_id_fkey;
ALTER TABLE IF EXISTS ONLY public.stock DROP CONSTRAINT IF EXISTS stock_variant_id_fkey;
ALTER TABLE IF EXISTS ONLY public.products DROP CONSTRAINT IF EXISTS products_category_id_fkey;
ALTER TABLE IF EXISTS ONLY public.products DROP CONSTRAINT IF EXISTS products_brand_id_fkey;
ALTER TABLE IF EXISTS ONLY public.product_variants DROP CONSTRAINT IF EXISTS product_variants_product_id_fkey;
ALTER TABLE IF EXISTS ONLY public.orders DROP CONSTRAINT IF EXISTS orders_status_id_fkey;
ALTER TABLE IF EXISTS ONLY public.orders DROP CONSTRAINT IF EXISTS orders_customer_id_fkey;
ALTER TABLE IF EXISTS ONLY public.order_items DROP CONSTRAINT IF EXISTS order_items_variant_id_fkey;
ALTER TABLE IF EXISTS ONLY public.order_items DROP CONSTRAINT IF EXISTS order_items_order_id_fkey;
DROP INDEX IF EXISTS public.idx_variants_product;
DROP INDEX IF EXISTS public.idx_users_role;
DROP INDEX IF EXISTS public.idx_stock_warehouse;
DROP INDEX IF EXISTS public.idx_stock_variant;
DROP INDEX IF EXISTS public.idx_products_category;
DROP INDEX IF EXISTS public.idx_products_brand;
DROP INDEX IF EXISTS public.idx_orders_status;
DROP INDEX IF EXISTS public.idx_orders_customer;
DROP INDEX IF EXISTS public.idx_order_items_variant;
DROP INDEX IF EXISTS public.idx_order_items_order;
ALTER TABLE IF EXISTS ONLY public.warehouses DROP CONSTRAINT IF EXISTS warehouses_pkey;
ALTER TABLE IF EXISTS ONLY public.users DROP CONSTRAINT IF EXISTS users_pkey;
ALTER TABLE IF EXISTS ONLY public.users DROP CONSTRAINT IF EXISTS users_login_key;
ALTER TABLE IF EXISTS ONLY public.product_variants DROP CONSTRAINT IF EXISTS uq_variant;
ALTER TABLE IF EXISTS ONLY public.stock DROP CONSTRAINT IF EXISTS uq_stock;
ALTER TABLE IF EXISTS ONLY public.order_items DROP CONSTRAINT IF EXISTS uq_order_item;
ALTER TABLE IF EXISTS ONLY public.stock DROP CONSTRAINT IF EXISTS stock_pkey;
ALTER TABLE IF EXISTS ONLY public.roles DROP CONSTRAINT IF EXISTS roles_pkey;
ALTER TABLE IF EXISTS ONLY public.roles DROP CONSTRAINT IF EXISTS roles_code_key;
ALTER TABLE IF EXISTS ONLY public.products DROP CONSTRAINT IF EXISTS products_pkey;
ALTER TABLE IF EXISTS ONLY public.products DROP CONSTRAINT IF EXISTS products_article_key;
ALTER TABLE IF EXISTS ONLY public.product_variants DROP CONSTRAINT IF EXISTS product_variants_pkey;
ALTER TABLE IF EXISTS ONLY public.product_variants DROP CONSTRAINT IF EXISTS product_variants_barcode_key;
ALTER TABLE IF EXISTS ONLY public.orders DROP CONSTRAINT IF EXISTS orders_pkey;
ALTER TABLE IF EXISTS ONLY public.order_statuses DROP CONSTRAINT IF EXISTS order_statuses_pkey;
ALTER TABLE IF EXISTS ONLY public.order_statuses DROP CONSTRAINT IF EXISTS order_statuses_code_key;
ALTER TABLE IF EXISTS ONLY public.order_items DROP CONSTRAINT IF EXISTS order_items_pkey;
ALTER TABLE IF EXISTS ONLY public.customers DROP CONSTRAINT IF EXISTS customers_pkey;
ALTER TABLE IF EXISTS ONLY public.categories DROP CONSTRAINT IF EXISTS categories_pkey;
ALTER TABLE IF EXISTS ONLY public.categories DROP CONSTRAINT IF EXISTS categories_name_key;
ALTER TABLE IF EXISTS ONLY public.brands DROP CONSTRAINT IF EXISTS brands_pkey;
ALTER TABLE IF EXISTS ONLY public.brands DROP CONSTRAINT IF EXISTS brands_name_key;
ALTER TABLE IF EXISTS public.warehouses ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.users ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.stock ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.roles ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.products ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.product_variants ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.orders ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.order_statuses ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.order_items ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.customers ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.categories ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.brands ALTER COLUMN id DROP DEFAULT;
DROP SEQUENCE IF EXISTS public.warehouses_id_seq;
DROP TABLE IF EXISTS public.warehouses;
DROP SEQUENCE IF EXISTS public.users_id_seq;
DROP TABLE IF EXISTS public.users;
DROP SEQUENCE IF EXISTS public.stock_id_seq;
DROP TABLE IF EXISTS public.stock;
DROP SEQUENCE IF EXISTS public.roles_id_seq;
DROP TABLE IF EXISTS public.roles;
DROP SEQUENCE IF EXISTS public.products_id_seq;
DROP TABLE IF EXISTS public.products;
DROP SEQUENCE IF EXISTS public.product_variants_id_seq;
DROP TABLE IF EXISTS public.product_variants;
DROP SEQUENCE IF EXISTS public.orders_id_seq;
DROP TABLE IF EXISTS public.orders;
DROP SEQUENCE IF EXISTS public.order_statuses_id_seq;
DROP TABLE IF EXISTS public.order_statuses;
DROP SEQUENCE IF EXISTS public.order_items_id_seq;
DROP TABLE IF EXISTS public.order_items;
DROP SEQUENCE IF EXISTS public.customers_id_seq;
DROP TABLE IF EXISTS public.customers;
DROP SEQUENCE IF EXISTS public.categories_id_seq;
DROP TABLE IF EXISTS public.categories;
DROP SEQUENCE IF EXISTS public.brands_id_seq;
DROP TABLE IF EXISTS public.brands;
SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: brands; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.brands (
    id integer NOT NULL,
    name character varying(120) NOT NULL
);


--
-- Name: brands_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.brands_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: brands_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.brands_id_seq OWNED BY public.brands.id;


--
-- Name: categories; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.categories (
    id integer NOT NULL,
    name character varying(120) NOT NULL
);


--
-- Name: categories_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.categories_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: categories_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.categories_id_seq OWNED BY public.categories.id;


--
-- Name: customers; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.customers (
    id integer NOT NULL,
    full_name character varying(255) NOT NULL,
    phone character varying(32),
    email character varying(255)
);


--
-- Name: customers_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.customers_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: customers_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.customers_id_seq OWNED BY public.customers.id;


--
-- Name: order_items; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.order_items (
    id integer NOT NULL,
    order_id integer NOT NULL,
    variant_id integer NOT NULL,
    quantity integer NOT NULL,
    unit_price numeric(12,2) NOT NULL,
    CONSTRAINT order_items_quantity_check CHECK ((quantity > 0)),
    CONSTRAINT order_items_unit_price_check CHECK ((unit_price >= (0)::numeric))
);


--
-- Name: order_items_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.order_items_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: order_items_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.order_items_id_seq OWNED BY public.order_items.id;


--
-- Name: order_statuses; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.order_statuses (
    id integer NOT NULL,
    code character varying(30) NOT NULL,
    name character varying(100) NOT NULL
);


--
-- Name: order_statuses_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.order_statuses_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: order_statuses_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.order_statuses_id_seq OWNED BY public.order_statuses.id;


--
-- Name: orders; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.orders (
    id integer NOT NULL,
    customer_id integer NOT NULL,
    status_id integer NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: orders_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.orders_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: orders_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.orders_id_seq OWNED BY public.orders.id;


--
-- Name: product_variants; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.product_variants (
    id integer NOT NULL,
    product_id integer NOT NULL,
    size numeric(4,1) NOT NULL,
    barcode character varying(32),
    CONSTRAINT product_variants_size_check CHECK ((size > (0)::numeric))
);


--
-- Name: product_variants_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.product_variants_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: product_variants_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.product_variants_id_seq OWNED BY public.product_variants.id;


--
-- Name: products; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.products (
    id integer NOT NULL,
    article character varying(64) NOT NULL,
    name character varying(255) NOT NULL,
    brand_id integer NOT NULL,
    category_id integer NOT NULL,
    color character varying(60),
    gender character(1) DEFAULT 'u'::bpchar NOT NULL,
    price numeric(12,2) NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    CONSTRAINT products_gender_check CHECK ((gender = ANY (ARRAY['m'::bpchar, 'f'::bpchar, 'u'::bpchar]))),
    CONSTRAINT products_price_check CHECK ((price >= (0)::numeric))
);


--
-- Name: products_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.products_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: products_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.products_id_seq OWNED BY public.products.id;


--
-- Name: roles; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.roles (
    id integer NOT NULL,
    code character varying(20) NOT NULL,
    name character varying(100) NOT NULL
);


--
-- Name: roles_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.roles_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: roles_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.roles_id_seq OWNED BY public.roles.id;


--
-- Name: stock; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.stock (
    id integer NOT NULL,
    variant_id integer NOT NULL,
    warehouse_id integer NOT NULL,
    quantity integer DEFAULT 0 NOT NULL,
    CONSTRAINT stock_quantity_check CHECK ((quantity >= 0))
);


--
-- Name: stock_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.stock_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: stock_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.stock_id_seq OWNED BY public.stock.id;


--
-- Name: users; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.users (
    id integer NOT NULL,
    login character varying(100) NOT NULL,
    password_hash character varying(255) NOT NULL,
    role_id integer NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: users_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.users_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: users_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.users_id_seq OWNED BY public.users.id;


--
-- Name: warehouses; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.warehouses (
    id integer NOT NULL,
    name character varying(120) NOT NULL,
    address character varying(255)
);


--
-- Name: warehouses_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.warehouses_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: warehouses_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.warehouses_id_seq OWNED BY public.warehouses.id;


--
-- Name: brands id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.brands ALTER COLUMN id SET DEFAULT nextval('public.brands_id_seq'::regclass);


--
-- Name: categories id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.categories ALTER COLUMN id SET DEFAULT nextval('public.categories_id_seq'::regclass);


--
-- Name: customers id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.customers ALTER COLUMN id SET DEFAULT nextval('public.customers_id_seq'::regclass);


--
-- Name: order_items id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.order_items ALTER COLUMN id SET DEFAULT nextval('public.order_items_id_seq'::regclass);


--
-- Name: order_statuses id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.order_statuses ALTER COLUMN id SET DEFAULT nextval('public.order_statuses_id_seq'::regclass);


--
-- Name: orders id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.orders ALTER COLUMN id SET DEFAULT nextval('public.orders_id_seq'::regclass);


--
-- Name: product_variants id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.product_variants ALTER COLUMN id SET DEFAULT nextval('public.product_variants_id_seq'::regclass);


--
-- Name: products id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.products ALTER COLUMN id SET DEFAULT nextval('public.products_id_seq'::regclass);


--
-- Name: roles id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.roles ALTER COLUMN id SET DEFAULT nextval('public.roles_id_seq'::regclass);


--
-- Name: stock id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.stock ALTER COLUMN id SET DEFAULT nextval('public.stock_id_seq'::regclass);


--
-- Name: users id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users ALTER COLUMN id SET DEFAULT nextval('public.users_id_seq'::regclass);


--
-- Name: warehouses id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.warehouses ALTER COLUMN id SET DEFAULT nextval('public.warehouses_id_seq'::regclass);


--
-- Data for Name: brands; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.brands (id, name) FROM stdin;
1	Nike
2	Adidas
3	ECCO
4	Salomon
5	Geox
6	Rieker
7	New Balance
8	Reebok
9	Timberland
10	Salamander
\.


--
-- Data for Name: categories; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.categories (id, name) FROM stdin;
1	Кроссовки
2	Ботинки
3	Туфли
4	Сапоги
5	Сандалии
6	Кеды
\.


--
-- Data for Name: customers; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.customers (id, full_name, phone, email) FROM stdin;
1	Иванов Иван	+79213907621	client1@example.ru
2	Петрова Анна	+79413061224	client2@example.ru
3	Сидоров Пётр	+79916261972	client3@example.ru
4	Кузнецова Мария	+79518840705	client4@example.ru
5	Смирнов Алексей	+79114518079	client5@example.ru
6	Васильева Ольга	+79254697684	client6@example.ru
7	Попов Дмитрий	+79409486794	client7@example.ru
8	Морозова Елена	+79614097318	client8@example.ru
9	Новиков Сергей	+79385429460	client9@example.ru
10	Фёдорова Ирина	+79617199615	client10@example.ru
11	ООО "ОбувьОпт"	+79317690559	client11@example.ru
12	ИП Захаров	+79750845198	client12@example.ru
\.


--
-- Data for Name: order_items; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.order_items (id, order_id, variant_id, quantity, unit_price) FROM stdin;
1	1	36	3	11569.65
2	1	2	1	5222.61
3	1	73	3	7273.85
4	1	88	3	8781.94
5	2	78	2	10977.70
6	2	103	1	9095.91
7	3	87	3	8781.94
8	3	97	3	9095.91
9	3	93	1	5435.46
10	4	40	2	11569.65
11	5	94	2	5435.46
12	5	17	2	3414.58
13	5	12	3	9740.75
14	6	17	3	3414.58
15	6	101	2	9095.91
16	7	107	2	14521.55
17	7	22	2	8434.01
18	7	33	3	4537.46
19	8	10	3	9740.75
20	8	19	3	6517.05
21	8	97	3	9095.91
22	8	29	2	4537.46
23	9	102	2	9095.91
24	10	59	2	7261.65
25	11	75	3	10977.70
26	11	49	2	10244.56
27	11	106	1	14521.55
28	12	4	3	5222.61
29	12	80	1	11971.89
30	12	72	3	7273.85
31	12	42	1	17157.23
32	13	84	1	11971.89
33	13	53	1	10244.56
34	13	15	1	3414.58
35	14	13	1	9740.75
36	15	59	3	7261.65
37	15	48	3	13570.21
38	15	86	2	11971.89
39	15	96	3	5435.46
40	16	54	1	7261.65
41	16	84	2	11971.89
42	17	5	1	5222.61
43	17	89	2	8781.94
44	17	48	2	13570.21
45	18	88	2	8781.94
\.


--
-- Data for Name: order_statuses; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.order_statuses (id, code, name) FROM stdin;
1	new	Новый
2	paid	Оплачен
3	assembled	Собран
4	shipped	Отгружен
5	delivered	Доставлен
6	canceled	Отменён
\.


--
-- Data for Name: orders; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.orders (id, customer_id, status_id, created_at) FROM stdin;
1	5	1	2026-06-30 08:36:55.785757+00
2	8	3	2026-06-30 08:36:55.785757+00
3	11	2	2026-06-30 08:36:55.785757+00
4	11	1	2026-06-30 08:36:55.785757+00
5	1	5	2026-06-30 08:36:55.785757+00
6	7	2	2026-06-30 08:36:55.785757+00
7	9	5	2026-06-30 08:36:55.785757+00
8	6	1	2026-06-30 08:36:55.785757+00
9	9	3	2026-06-30 08:36:55.785757+00
10	1	3	2026-06-30 08:36:55.785757+00
11	11	6	2026-06-30 08:36:55.785757+00
12	11	2	2026-06-30 08:36:55.785757+00
13	11	4	2026-06-30 08:36:55.785757+00
14	5	4	2026-06-30 08:36:55.785757+00
15	9	2	2026-06-30 08:36:55.785757+00
16	12	6	2026-06-30 08:36:55.785757+00
17	10	4	2026-06-30 08:36:55.785757+00
18	4	3	2026-06-30 08:36:55.785757+00
\.


--
-- Data for Name: product_variants; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.product_variants (id, product_id, size, barcode) FROM stdin;
1	1	38.0	4608385972235
2	1	39.0	4604272602734
3	1	40.0	4607980611182
4	1	41.0	4601854316681
5	1	42.0	4604944899549
6	1	43.0	4607867414708
7	2	38.0	4605067116918
8	2	39.0	4609957813353
9	2	40.0	4604289233844
10	2	42.0	4603361388464
11	2	43.0	4606633778586
12	2	44.0	4608086172302
13	2	45.0	4607517938612
14	3	38.0	4609680276057
15	3	39.0	4603379074819
16	3	40.0	4603527331058
17	3	41.0	4601030884438
18	4	38.0	4609894264595
19	4	40.0	4606317189421
20	4	41.0	4608168204967
21	4	44.0	4603030106617
22	5	38.0	4607060638140
23	5	39.0	4609822598054
24	5	40.0	4603775320897
25	5	41.0	4605555296751
26	5	43.0	4608422620843
27	5	44.0	4601469306919
28	5	45.0	4601822873088
29	6	38.0	4603363629219
30	6	39.0	4609807209816
31	6	40.0	4604590711152
32	6	41.0	4605161807235
33	6	42.0	4604645120421
34	6	44.0	4606009268066
35	6	45.0	4607380780055
36	7	38.0	4609526836552
37	7	39.0	4607249213370
38	7	41.0	4608380507338
39	7	44.0	4601664847319
40	7	45.0	4602274350418
41	8	38.0	4609805294274
42	8	40.0	4603281169403
43	8	43.0	4603181106786
44	8	45.0	4604656488400
45	9	39.0	4603553440342
46	9	41.0	4603660223333
47	9	43.0	4607540301973
48	9	45.0	4609309500117
49	10	39.0	4606583444930
50	10	40.0	4601311570307
51	10	41.0	4605278201677
52	10	43.0	4609904586976
53	10	44.0	4602139027119
54	11	39.0	4608316648259
55	11	40.0	4609623534576
56	11	41.0	4603849232839
57	11	43.0	4605871743247
58	11	44.0	4603376077463
59	11	45.0	4606464693977
60	12	39.0	4601218179599
61	12	40.0	4608019198243
62	12	41.0	4608856990236
63	12	43.0	4601189351213
64	12	45.0	4609503167458
65	13	38.0	4601480494664
66	13	41.0	4603373077218
67	13	42.0	4602845919895
68	13	43.0	4605474620894
69	13	45.0	4602536778950
70	14	39.0	4602770791023
71	14	40.0	4609265609985
72	14	41.0	4606360837474
73	14	42.0	4604011966884
74	14	45.0	4603021598245
75	15	39.0	4609691572571
76	15	40.0	4606124453431
77	15	42.0	4606704841644
78	15	44.0	4604712367625
79	15	45.0	4606493800024
80	16	38.0	4601164313410
81	16	39.0	4607857221324
82	16	40.0	4608672650595
83	16	41.0	4605791662169
84	16	42.0	4606111349421
85	16	43.0	4609780573290
86	16	44.0	4602872852789
87	17	38.0	4609160639027
88	17	40.0	4607473041886
89	17	41.0	4608159250505
90	17	42.0	4606695912196
91	17	43.0	4608289454630
92	18	39.0	4606587537178
93	18	41.0	4605296710795
94	18	43.0	4602232285036
95	18	44.0	4608106906538
96	18	45.0	4607292076361
97	19	38.0	4602333241445
98	19	39.0	4604464161270
99	19	40.0	4601632880459
100	19	41.0	4601198486416
101	19	42.0	4609520940324
102	19	44.0	4604300636585
103	19	45.0	4607250964836
104	20	39.0	4602825989011
105	20	41.0	4607519578899
106	20	42.0	4609805620900
107	20	44.0	4604643576871
108	20	45.0	4602960488639
\.


--
-- Data for Name: products; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.products (id, article, name, brand_id, category_id, color, gender, price, created_at) FROM stdin;
1	SH-1000	Adidas Run Trail	2	1	белый	m	5222.61	2026-06-30 08:36:55.785757+00
2	SH-1001	Adidas Run Active	2	6	чёрный	u	9740.75	2026-06-30 08:36:55.785757+00
3	SH-1002	Nike Urban Urban	1	1	серый	u	3414.58	2026-06-30 08:36:55.785757+00
4	SH-1003	Salomon Walk Run	4	6	серый	f	6517.05	2026-06-30 08:36:55.785757+00
5	SH-1004	Salamander Air Classic	10	3	бежевый	f	8434.01	2026-06-30 08:36:55.785757+00
6	SH-1005	ECCO City Pro	3	2	чёрный	f	4537.46	2026-06-30 08:36:55.785757+00
7	SH-1006	Rieker Trail Air	6	5	бежевый	f	11569.65	2026-06-30 08:36:55.785757+00
8	SH-1007	New Balance Active Trail	7	1	бежевый	u	17157.23	2026-06-30 08:36:55.785757+00
9	SH-1008	Rieker Urban Run	6	5	чёрный	m	13570.21	2026-06-30 08:36:55.785757+00
10	SH-1009	Geox Urban Pro	5	1	синий	f	10244.56	2026-06-30 08:36:55.785757+00
11	SH-1010	Rieker City City	6	2	белый	u	7261.65	2026-06-30 08:36:55.785757+00
12	SH-1011	Adidas Walk Classic	2	5	серый	u	6906.97	2026-06-30 08:36:55.785757+00
13	SH-1012	Reebok Trail Walk	8	4	бежевый	u	6503.84	2026-06-30 08:36:55.785757+00
14	SH-1013	Rieker Urban Air	6	1	коричневый	f	7273.85	2026-06-30 08:36:55.785757+00
15	SH-1014	Salomon Run City	4	5	белый	u	10977.70	2026-06-30 08:36:55.785757+00
16	SH-1015	Reebok Trail Classic	8	2	белый	u	11971.89	2026-06-30 08:36:55.785757+00
17	SH-1016	Geox Street Sport	5	6	серый	f	8781.94	2026-06-30 08:36:55.785757+00
18	SH-1017	ECCO Comfort Pro	3	5	чёрный	m	5435.46	2026-06-30 08:36:55.785757+00
19	SH-1018	ECCO Sport Street	3	6	чёрный	f	9095.91	2026-06-30 08:36:55.785757+00
20	SH-1019	Reebok Trail Active	8	5	чёрный	u	14521.55	2026-06-30 08:36:55.785757+00
\.


--
-- Data for Name: roles; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.roles (id, code, name) FROM stdin;
1	guest	Гость / Авторизованный клиент
2	manager	Менеджер
3	admin	Администратор
\.


--
-- Data for Name: stock; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.stock (id, variant_id, warehouse_id, quantity) FROM stdin;
1	1	2	35
2	1	3	60
3	2	2	52
4	2	3	32
5	3	1	58
6	3	2	57
7	3	3	55
8	4	1	16
9	5	1	49
10	5	2	40
11	5	3	28
12	6	1	18
13	6	2	21
14	6	3	34
15	7	1	9
16	7	2	44
17	7	3	13
18	8	1	26
19	8	2	29
20	8	3	13
21	9	2	49
22	9	3	44
23	10	1	56
24	10	3	0
25	11	2	24
26	12	2	47
27	12	3	51
28	13	1	14
29	13	2	17
30	13	3	1
31	14	1	42
32	14	2	25
33	14	3	53
34	15	1	8
35	15	3	58
36	16	1	36
37	16	2	5
38	16	3	8
39	17	2	16
40	17	3	13
41	18	1	21
42	18	3	48
43	19	2	53
44	19	3	1
45	20	1	3
46	20	3	41
47	21	1	41
48	21	2	1
49	22	1	1
50	22	2	15
51	22	3	42
52	23	1	60
53	23	2	44
54	23	3	23
55	24	1	38
56	24	3	49
57	25	3	1
58	26	2	58
59	27	1	45
60	27	2	37
61	27	3	40
62	28	1	44
63	29	1	7
64	29	3	2
65	30	1	27
66	30	2	4
67	30	3	21
68	31	1	26
69	31	3	23
70	32	1	53
71	32	2	9
72	32	3	46
73	33	1	41
74	33	2	51
75	34	2	52
76	34	3	17
77	35	1	15
78	35	3	56
79	36	1	48
80	36	2	39
81	36	3	21
82	37	1	54
83	37	2	31
84	37	3	51
85	38	1	17
86	38	3	17
87	39	1	33
88	39	3	46
89	40	1	35
90	40	3	41
91	41	1	28
92	41	3	14
93	42	1	15
94	42	2	37
95	42	3	35
96	43	1	27
97	43	3	22
98	44	1	17
99	44	2	14
100	44	3	12
101	45	1	47
102	45	2	48
103	45	3	12
104	46	1	30
105	46	2	37
106	47	1	18
107	48	1	23
108	48	2	0
109	48	3	8
110	49	1	3
111	49	2	44
112	50	1	48
113	50	2	55
114	50	3	18
115	51	1	28
116	51	2	3
117	51	3	55
118	52	1	52
119	52	2	31
120	52	3	40
121	53	1	9
122	53	2	36
123	54	1	15
124	54	2	48
125	54	3	38
126	55	2	33
127	55	3	58
128	56	1	55
129	56	2	27
130	56	3	39
131	57	1	47
132	57	2	48
133	57	3	13
134	58	1	5
135	58	2	11
136	58	3	10
137	59	1	28
138	59	2	30
139	59	3	14
140	60	1	18
141	60	2	29
142	60	3	14
143	61	3	42
144	62	2	7
145	62	3	41
146	63	1	17
147	63	3	10
148	64	2	52
149	64	3	18
150	65	1	29
151	65	2	44
152	65	3	17
153	66	1	31
154	66	2	38
155	66	3	27
156	67	1	38
157	67	2	5
158	67	3	43
159	68	2	60
160	68	3	48
161	69	1	17
162	69	2	48
163	70	1	41
164	70	2	17
165	70	3	37
166	71	1	52
167	71	2	5
168	71	3	26
169	72	1	42
170	72	2	10
171	72	3	44
172	73	1	42
173	74	1	29
174	74	2	16
175	74	3	49
176	75	1	32
177	75	3	55
178	76	1	26
179	76	2	33
180	76	3	48
181	77	1	28
182	77	3	35
183	78	1	18
184	78	2	44
185	78	3	1
186	79	2	15
187	79	3	19
188	80	1	35
189	80	2	14
190	81	2	7
191	81	3	9
192	82	1	45
193	82	2	45
194	82	3	53
195	83	1	30
196	83	2	35
197	83	3	12
198	84	2	56
199	84	3	4
200	85	1	50
201	85	3	50
202	86	1	52
203	86	2	46
204	86	3	37
205	87	1	42
206	87	2	9
207	87	3	30
208	88	1	35
209	88	3	59
210	89	1	12
211	89	3	24
212	90	1	49
213	90	2	20
214	90	3	45
215	91	2	42
216	92	1	9
217	92	2	2
218	92	3	37
219	93	1	6
220	93	3	33
221	94	2	9
222	94	3	41
223	95	2	50
224	96	1	44
225	96	2	5
226	97	3	20
227	98	1	56
228	99	1	4
229	99	2	43
230	100	2	27
231	101	2	6
232	101	3	44
233	102	1	1
234	102	2	50
235	102	3	22
236	103	1	9
237	103	2	26
238	103	3	50
239	104	1	11
240	104	2	55
241	104	3	43
242	105	1	58
243	105	2	14
244	105	3	16
245	106	1	42
246	106	2	51
247	106	3	18
248	107	1	10
249	107	2	60
250	107	3	37
251	108	1	27
252	108	2	29
\.


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.users (id, login, password_hash, role_id, created_at) FROM stdin;
1	client01	b70b51447ef524de13c2b9b13bc2d72e718045c2a4f8b270944ff93a6fe92c93	1	2026-06-30 08:36:55.785757+00
2	client02	1db1134f3a3bc2832dbcaa30214492c512beb23d291c5b0e05180df190edee33	1	2026-06-30 08:36:55.785757+00
3	m.petrov	b5574c61d578ab8a35f23d425f1bfcb5eb22a8502cae6060600562023c79ff5e	2	2026-06-30 08:36:55.785757+00
4	a.smirnova	6c9191a3e59893fa3bc7db317e6c9ce44546a625239ac48485b19d310841e239	2	2026-06-30 08:36:55.785757+00
5	root	1ca01fcc9b745834dea94e60ac296890ec04e5d5cbaedcec4e839cfb6118b73b	3	2026-06-30 08:36:55.785757+00
\.


--
-- Data for Name: warehouses; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.warehouses (id, name, address) FROM stdin;
1	Склад СПб (Парнас)	г. Санкт-Петербург, ул. Заречная, 18
2	Склад Москва (Химки)	г. Химки, Ленинградское ш., 24
3	Склад Казань	г. Казань, ул. Профсоюзная, 7
\.


--
-- Name: brands_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.brands_id_seq', 10, true);


--
-- Name: categories_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.categories_id_seq', 6, true);


--
-- Name: customers_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.customers_id_seq', 12, true);


--
-- Name: order_items_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.order_items_id_seq', 45, true);


--
-- Name: order_statuses_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.order_statuses_id_seq', 6, true);


--
-- Name: orders_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.orders_id_seq', 18, true);


--
-- Name: product_variants_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.product_variants_id_seq', 108, true);


--
-- Name: products_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.products_id_seq', 20, true);


--
-- Name: roles_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.roles_id_seq', 3, true);


--
-- Name: stock_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.stock_id_seq', 252, true);


--
-- Name: users_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.users_id_seq', 5, true);


--
-- Name: warehouses_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.warehouses_id_seq', 3, true);


--
-- Name: brands brands_name_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.brands
    ADD CONSTRAINT brands_name_key UNIQUE (name);


--
-- Name: brands brands_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.brands
    ADD CONSTRAINT brands_pkey PRIMARY KEY (id);


--
-- Name: categories categories_name_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.categories
    ADD CONSTRAINT categories_name_key UNIQUE (name);


--
-- Name: categories categories_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.categories
    ADD CONSTRAINT categories_pkey PRIMARY KEY (id);


--
-- Name: customers customers_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.customers
    ADD CONSTRAINT customers_pkey PRIMARY KEY (id);


--
-- Name: order_items order_items_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.order_items
    ADD CONSTRAINT order_items_pkey PRIMARY KEY (id);


--
-- Name: order_statuses order_statuses_code_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.order_statuses
    ADD CONSTRAINT order_statuses_code_key UNIQUE (code);


--
-- Name: order_statuses order_statuses_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.order_statuses
    ADD CONSTRAINT order_statuses_pkey PRIMARY KEY (id);


--
-- Name: orders orders_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT orders_pkey PRIMARY KEY (id);


--
-- Name: product_variants product_variants_barcode_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.product_variants
    ADD CONSTRAINT product_variants_barcode_key UNIQUE (barcode);


--
-- Name: product_variants product_variants_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.product_variants
    ADD CONSTRAINT product_variants_pkey PRIMARY KEY (id);


--
-- Name: products products_article_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.products
    ADD CONSTRAINT products_article_key UNIQUE (article);


--
-- Name: products products_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.products
    ADD CONSTRAINT products_pkey PRIMARY KEY (id);


--
-- Name: roles roles_code_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.roles
    ADD CONSTRAINT roles_code_key UNIQUE (code);


--
-- Name: roles roles_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.roles
    ADD CONSTRAINT roles_pkey PRIMARY KEY (id);


--
-- Name: stock stock_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.stock
    ADD CONSTRAINT stock_pkey PRIMARY KEY (id);


--
-- Name: order_items uq_order_item; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.order_items
    ADD CONSTRAINT uq_order_item UNIQUE (order_id, variant_id);


--
-- Name: stock uq_stock; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.stock
    ADD CONSTRAINT uq_stock UNIQUE (variant_id, warehouse_id);


--
-- Name: product_variants uq_variant; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.product_variants
    ADD CONSTRAINT uq_variant UNIQUE (product_id, size);


--
-- Name: users users_login_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_login_key UNIQUE (login);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (id);


--
-- Name: warehouses warehouses_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.warehouses
    ADD CONSTRAINT warehouses_pkey PRIMARY KEY (id);


--
-- Name: idx_order_items_order; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_order_items_order ON public.order_items USING btree (order_id);


--
-- Name: idx_order_items_variant; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_order_items_variant ON public.order_items USING btree (variant_id);


--
-- Name: idx_orders_customer; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_orders_customer ON public.orders USING btree (customer_id);


--
-- Name: idx_orders_status; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_orders_status ON public.orders USING btree (status_id);


--
-- Name: idx_products_brand; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_products_brand ON public.products USING btree (brand_id);


--
-- Name: idx_products_category; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_products_category ON public.products USING btree (category_id);


--
-- Name: idx_stock_variant; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_stock_variant ON public.stock USING btree (variant_id);


--
-- Name: idx_stock_warehouse; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_stock_warehouse ON public.stock USING btree (warehouse_id);


--
-- Name: idx_users_role; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_users_role ON public.users USING btree (role_id);


--
-- Name: idx_variants_product; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_variants_product ON public.product_variants USING btree (product_id);


--
-- Name: order_items order_items_order_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.order_items
    ADD CONSTRAINT order_items_order_id_fkey FOREIGN KEY (order_id) REFERENCES public.orders(id) ON DELETE CASCADE;


--
-- Name: order_items order_items_variant_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.order_items
    ADD CONSTRAINT order_items_variant_id_fkey FOREIGN KEY (variant_id) REFERENCES public.product_variants(id);


--
-- Name: orders orders_customer_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT orders_customer_id_fkey FOREIGN KEY (customer_id) REFERENCES public.customers(id);


--
-- Name: orders orders_status_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT orders_status_id_fkey FOREIGN KEY (status_id) REFERENCES public.order_statuses(id);


--
-- Name: product_variants product_variants_product_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.product_variants
    ADD CONSTRAINT product_variants_product_id_fkey FOREIGN KEY (product_id) REFERENCES public.products(id) ON DELETE CASCADE;


--
-- Name: products products_brand_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.products
    ADD CONSTRAINT products_brand_id_fkey FOREIGN KEY (brand_id) REFERENCES public.brands(id);


--
-- Name: products products_category_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.products
    ADD CONSTRAINT products_category_id_fkey FOREIGN KEY (category_id) REFERENCES public.categories(id);


--
-- Name: stock stock_variant_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.stock
    ADD CONSTRAINT stock_variant_id_fkey FOREIGN KEY (variant_id) REFERENCES public.product_variants(id) ON DELETE CASCADE;


--
-- Name: stock stock_warehouse_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.stock
    ADD CONSTRAINT stock_warehouse_id_fkey FOREIGN KEY (warehouse_id) REFERENCES public.warehouses(id) ON DELETE CASCADE;


--
-- Name: users users_role_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_role_id_fkey FOREIGN KEY (role_id) REFERENCES public.roles(id);


--
-- PostgreSQL database dump complete
--

\unrestrict hU9QDzfWLWMnTGbmT5QIZsqcngzroEtwuZeNF1tn0VarhzW2MdeJW1NIqKOY0k1

