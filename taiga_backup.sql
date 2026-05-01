--
-- PostgreSQL database dump
--

\restrict u8TaxccASr7Vy1U9zGkNat9Pc9FM3bvxYd7sBzNJ3823JT7UJHKo4Lga9Dqh8ZE

-- Dumped from database version 18.3
-- Dumped by pg_dump version 18.3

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
-- Name: AspNetRoleClaims; Type: TABLE; Schema: public; Owner: taiga
--

CREATE TABLE public."AspNetRoleClaims" (
    "Id" integer NOT NULL,
    "RoleId" text NOT NULL,
    "ClaimType" text,
    "ClaimValue" text
);


ALTER TABLE public."AspNetRoleClaims" OWNER TO taiga;

--
-- Name: AspNetRoleClaims_Id_seq; Type: SEQUENCE; Schema: public; Owner: taiga
--

CREATE SEQUENCE public."AspNetRoleClaims_Id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."AspNetRoleClaims_Id_seq" OWNER TO taiga;

--
-- Name: AspNetRoleClaims_Id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: taiga
--

ALTER SEQUENCE public."AspNetRoleClaims_Id_seq" OWNED BY public."AspNetRoleClaims"."Id";


--
-- Name: AspNetRoles; Type: TABLE; Schema: public; Owner: taiga
--

CREATE TABLE public."AspNetRoles" (
    "Id" text NOT NULL,
    "Name" character varying(256),
    "NormalizedName" character varying(256),
    "ConcurrencyStamp" text
);


ALTER TABLE public."AspNetRoles" OWNER TO taiga;

--
-- Name: AspNetUserClaims; Type: TABLE; Schema: public; Owner: taiga
--

CREATE TABLE public."AspNetUserClaims" (
    "Id" integer NOT NULL,
    "UserId" text NOT NULL,
    "ClaimType" text,
    "ClaimValue" text
);


ALTER TABLE public."AspNetUserClaims" OWNER TO taiga;

--
-- Name: AspNetUserClaims_Id_seq; Type: SEQUENCE; Schema: public; Owner: taiga
--

CREATE SEQUENCE public."AspNetUserClaims_Id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."AspNetUserClaims_Id_seq" OWNER TO taiga;

--
-- Name: AspNetUserClaims_Id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: taiga
--

ALTER SEQUENCE public."AspNetUserClaims_Id_seq" OWNED BY public."AspNetUserClaims"."Id";


--
-- Name: AspNetUserLogins; Type: TABLE; Schema: public; Owner: taiga
--

CREATE TABLE public."AspNetUserLogins" (
    "LoginProvider" text NOT NULL,
    "ProviderKey" text NOT NULL,
    "ProviderDisplayName" text,
    "UserId" text NOT NULL
);


ALTER TABLE public."AspNetUserLogins" OWNER TO taiga;

--
-- Name: AspNetUserRoles; Type: TABLE; Schema: public; Owner: taiga
--

CREATE TABLE public."AspNetUserRoles" (
    "UserId" text NOT NULL,
    "RoleId" text NOT NULL
);


ALTER TABLE public."AspNetUserRoles" OWNER TO taiga;

--
-- Name: AspNetUserTokens; Type: TABLE; Schema: public; Owner: taiga
--

CREATE TABLE public."AspNetUserTokens" (
    "UserId" text NOT NULL,
    "LoginProvider" text NOT NULL,
    "Name" text NOT NULL,
    "Value" text
);


ALTER TABLE public."AspNetUserTokens" OWNER TO taiga;

--
-- Name: AspNetUsers; Type: TABLE; Schema: public; Owner: taiga
--

CREATE TABLE public."AspNetUsers" (
    "Id" text NOT NULL,
    "FirstName" text DEFAULT ''::text NOT NULL,
    "LastName" text DEFAULT ''::text NOT NULL,
    "IsBlocked" boolean DEFAULT false NOT NULL,
    "CreatedAt" timestamp with time zone DEFAULT now() NOT NULL,
    "UserName" character varying(256),
    "NormalizedUserName" character varying(256),
    "Email" character varying(256),
    "NormalizedEmail" character varying(256),
    "EmailConfirmed" boolean DEFAULT false NOT NULL,
    "PasswordHash" text,
    "SecurityStamp" text,
    "ConcurrencyStamp" text,
    "PhoneNumber" text,
    "PhoneNumberConfirmed" boolean DEFAULT false NOT NULL,
    "TwoFactorEnabled" boolean DEFAULT false NOT NULL,
    "LockoutEnd" timestamp with time zone,
    "LockoutEnabled" boolean DEFAULT false NOT NULL,
    "AccessFailedCount" integer DEFAULT 0 NOT NULL
);


ALTER TABLE public."AspNetUsers" OWNER TO taiga;

--
-- Name: CartItems; Type: TABLE; Schema: public; Owner: taiga
--

CREATE TABLE public."CartItems" (
    "Id" integer NOT NULL,
    "CartId" integer NOT NULL,
    "ProductId" integer NOT NULL,
    "Quantity" integer DEFAULT 1 NOT NULL
);


ALTER TABLE public."CartItems" OWNER TO taiga;

--
-- Name: CartItems_Id_seq; Type: SEQUENCE; Schema: public; Owner: taiga
--

CREATE SEQUENCE public."CartItems_Id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."CartItems_Id_seq" OWNER TO taiga;

--
-- Name: CartItems_Id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: taiga
--

ALTER SEQUENCE public."CartItems_Id_seq" OWNED BY public."CartItems"."Id";


--
-- Name: Carts; Type: TABLE; Schema: public; Owner: taiga
--

CREATE TABLE public."Carts" (
    "Id" integer NOT NULL,
    "UserId" text NOT NULL
);


ALTER TABLE public."Carts" OWNER TO taiga;

--
-- Name: Carts_Id_seq; Type: SEQUENCE; Schema: public; Owner: taiga
--

CREATE SEQUENCE public."Carts_Id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."Carts_Id_seq" OWNER TO taiga;

--
-- Name: Carts_Id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: taiga
--

ALTER SEQUENCE public."Carts_Id_seq" OWNED BY public."Carts"."Id";


--
-- Name: Categories; Type: TABLE; Schema: public; Owner: taiga
--

CREATE TABLE public."Categories" (
    "Id" integer NOT NULL,
    "Name" character varying(100) NOT NULL,
    "Slug" character varying(100) NOT NULL,
    "IconEmoji" text,
    "ParentId" integer
);


ALTER TABLE public."Categories" OWNER TO taiga;

--
-- Name: Categories_Id_seq; Type: SEQUENCE; Schema: public; Owner: taiga
--

CREATE SEQUENCE public."Categories_Id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."Categories_Id_seq" OWNER TO taiga;

--
-- Name: Categories_Id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: taiga
--

ALTER SEQUENCE public."Categories_Id_seq" OWNED BY public."Categories"."Id";


--
-- Name: LicenseRequests; Type: TABLE; Schema: public; Owner: taiga
--

CREATE TABLE public."LicenseRequests" (
    "Id" integer NOT NULL,
    "UserId" text NOT NULL,
    "ProductId" integer NOT NULL,
    "FullName" character varying(200) NOT NULL,
    "PassportSeries" character varying(10) NOT NULL,
    "PassportNumber" character varying(20) NOT NULL,
    "Address" character varying(500) NOT NULL,
    "DocumentPath" text,
    "Status" integer DEFAULT 0 NOT NULL,
    "AdminComment" text,
    "CreatedAt" timestamp with time zone DEFAULT now() NOT NULL,
    "ReviewedAt" timestamp with time zone
);


ALTER TABLE public."LicenseRequests" OWNER TO taiga;

--
-- Name: LicenseRequests_Id_seq; Type: SEQUENCE; Schema: public; Owner: taiga
--

CREATE SEQUENCE public."LicenseRequests_Id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."LicenseRequests_Id_seq" OWNER TO taiga;

--
-- Name: LicenseRequests_Id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: taiga
--

ALTER SEQUENCE public."LicenseRequests_Id_seq" OWNED BY public."LicenseRequests"."Id";


--
-- Name: OrderItems; Type: TABLE; Schema: public; Owner: taiga
--

CREATE TABLE public."OrderItems" (
    "Id" integer NOT NULL,
    "OrderId" integer NOT NULL,
    "ProductId" integer NOT NULL,
    "Quantity" integer NOT NULL,
    "UnitPrice" numeric(18,2) NOT NULL
);


ALTER TABLE public."OrderItems" OWNER TO taiga;

--
-- Name: OrderItems_Id_seq; Type: SEQUENCE; Schema: public; Owner: taiga
--

CREATE SEQUENCE public."OrderItems_Id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."OrderItems_Id_seq" OWNER TO taiga;

--
-- Name: OrderItems_Id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: taiga
--

ALTER SEQUENCE public."OrderItems_Id_seq" OWNED BY public."OrderItems"."Id";


--
-- Name: Orders; Type: TABLE; Schema: public; Owner: taiga
--

CREATE TABLE public."Orders" (
    "Id" integer NOT NULL,
    "UserId" text NOT NULL,
    "Status" integer DEFAULT 0 NOT NULL,
    "Address" character varying(500) NOT NULL,
    "Phone" character varying(30) DEFAULT ''::character varying NOT NULL,
    "Comment" text,
    "TotalAmount" numeric(18,2) NOT NULL,
    "CreatedAt" timestamp with time zone DEFAULT now() NOT NULL
);


ALTER TABLE public."Orders" OWNER TO taiga;

--
-- Name: Orders_Id_seq; Type: SEQUENCE; Schema: public; Owner: taiga
--

CREATE SEQUENCE public."Orders_Id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."Orders_Id_seq" OWNER TO taiga;

--
-- Name: Orders_Id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: taiga
--

ALTER SEQUENCE public."Orders_Id_seq" OWNED BY public."Orders"."Id";


--
-- Name: ProductCharacteristics; Type: TABLE; Schema: public; Owner: taiga
--

CREATE TABLE public."ProductCharacteristics" (
    "Id" integer NOT NULL,
    "Key" text NOT NULL,
    "Value" text NOT NULL,
    "ProductId" integer NOT NULL
);


ALTER TABLE public."ProductCharacteristics" OWNER TO taiga;

--
-- Name: ProductCharacteristics_Id_seq; Type: SEQUENCE; Schema: public; Owner: taiga
--

CREATE SEQUENCE public."ProductCharacteristics_Id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."ProductCharacteristics_Id_seq" OWNER TO taiga;

--
-- Name: ProductCharacteristics_Id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: taiga
--

ALTER SEQUENCE public."ProductCharacteristics_Id_seq" OWNED BY public."ProductCharacteristics"."Id";


--
-- Name: Products; Type: TABLE; Schema: public; Owner: taiga
--

CREATE TABLE public."Products" (
    "Id" integer NOT NULL,
    "Name" character varying(200) NOT NULL,
    "Brand" character varying(100) NOT NULL,
    "Description" text DEFAULT ''::text NOT NULL,
    "Price" numeric(18,2) NOT NULL,
    "OldPrice" numeric(18,2),
    "Stock" integer DEFAULT 0 NOT NULL,
    "ImageUrl" text,
    "ImageEmoji" text DEFAULT '📦'::text,
    "RequiresLicense" boolean DEFAULT false NOT NULL,
    "IsActive" boolean DEFAULT true NOT NULL,
    "Caliber" text,
    "BarrelLength" text,
    "Country" text,
    "CreatedAt" timestamp with time zone DEFAULT now() NOT NULL,
    "CategoryId" integer NOT NULL
);


ALTER TABLE public."Products" OWNER TO taiga;

--
-- Name: Products_Id_seq; Type: SEQUENCE; Schema: public; Owner: taiga
--

CREATE SEQUENCE public."Products_Id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."Products_Id_seq" OWNER TO taiga;

--
-- Name: Products_Id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: taiga
--

ALTER SEQUENCE public."Products_Id_seq" OWNED BY public."Products"."Id";


--
-- Name: SupportMessages; Type: TABLE; Schema: public; Owner: taiga
--

CREATE TABLE public."SupportMessages" (
    "Id" integer NOT NULL,
    "TicketId" integer NOT NULL,
    "AuthorId" text NOT NULL,
    "AuthorName" character varying(200) NOT NULL,
    "Body" character varying(4000) NOT NULL,
    "IsStaff" boolean DEFAULT false NOT NULL,
    "CreatedAt" timestamp with time zone DEFAULT now() NOT NULL
);


ALTER TABLE public."SupportMessages" OWNER TO taiga;

--
-- Name: SupportMessages_Id_seq; Type: SEQUENCE; Schema: public; Owner: taiga
--

CREATE SEQUENCE public."SupportMessages_Id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."SupportMessages_Id_seq" OWNER TO taiga;

--
-- Name: SupportMessages_Id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: taiga
--

ALTER SEQUENCE public."SupportMessages_Id_seq" OWNED BY public."SupportMessages"."Id";


--
-- Name: SupportTickets; Type: TABLE; Schema: public; Owner: taiga
--

CREATE TABLE public."SupportTickets" (
    "Id" integer NOT NULL,
    "UserId" text NOT NULL,
    "Subject" character varying(300) NOT NULL,
    "Status" integer DEFAULT 0 NOT NULL,
    "CreatedAt" timestamp with time zone DEFAULT now() NOT NULL
);


ALTER TABLE public."SupportTickets" OWNER TO taiga;

--
-- Name: SupportTickets_Id_seq; Type: SEQUENCE; Schema: public; Owner: taiga
--

CREATE SEQUENCE public."SupportTickets_Id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."SupportTickets_Id_seq" OWNER TO taiga;

--
-- Name: SupportTickets_Id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: taiga
--

ALTER SEQUENCE public."SupportTickets_Id_seq" OWNED BY public."SupportTickets"."Id";


--
-- Name: __EFMigrationsHistory; Type: TABLE; Schema: public; Owner: taiga
--

CREATE TABLE public."__EFMigrationsHistory" (
    "MigrationId" character varying(150) NOT NULL,
    "ProductVersion" character varying(32) NOT NULL
);


ALTER TABLE public."__EFMigrationsHistory" OWNER TO taiga;

--
-- Name: AspNetRoleClaims Id; Type: DEFAULT; Schema: public; Owner: taiga
--

ALTER TABLE ONLY public."AspNetRoleClaims" ALTER COLUMN "Id" SET DEFAULT nextval('public."AspNetRoleClaims_Id_seq"'::regclass);


--
-- Name: AspNetUserClaims Id; Type: DEFAULT; Schema: public; Owner: taiga
--

ALTER TABLE ONLY public."AspNetUserClaims" ALTER COLUMN "Id" SET DEFAULT nextval('public."AspNetUserClaims_Id_seq"'::regclass);


--
-- Name: CartItems Id; Type: DEFAULT; Schema: public; Owner: taiga
--

ALTER TABLE ONLY public."CartItems" ALTER COLUMN "Id" SET DEFAULT nextval('public."CartItems_Id_seq"'::regclass);


--
-- Name: Carts Id; Type: DEFAULT; Schema: public; Owner: taiga
--

ALTER TABLE ONLY public."Carts" ALTER COLUMN "Id" SET DEFAULT nextval('public."Carts_Id_seq"'::regclass);


--
-- Name: Categories Id; Type: DEFAULT; Schema: public; Owner: taiga
--

ALTER TABLE ONLY public."Categories" ALTER COLUMN "Id" SET DEFAULT nextval('public."Categories_Id_seq"'::regclass);


--
-- Name: LicenseRequests Id; Type: DEFAULT; Schema: public; Owner: taiga
--

ALTER TABLE ONLY public."LicenseRequests" ALTER COLUMN "Id" SET DEFAULT nextval('public."LicenseRequests_Id_seq"'::regclass);


--
-- Name: OrderItems Id; Type: DEFAULT; Schema: public; Owner: taiga
--

ALTER TABLE ONLY public."OrderItems" ALTER COLUMN "Id" SET DEFAULT nextval('public."OrderItems_Id_seq"'::regclass);


--
-- Name: Orders Id; Type: DEFAULT; Schema: public; Owner: taiga
--

ALTER TABLE ONLY public."Orders" ALTER COLUMN "Id" SET DEFAULT nextval('public."Orders_Id_seq"'::regclass);


--
-- Name: ProductCharacteristics Id; Type: DEFAULT; Schema: public; Owner: taiga
--

ALTER TABLE ONLY public."ProductCharacteristics" ALTER COLUMN "Id" SET DEFAULT nextval('public."ProductCharacteristics_Id_seq"'::regclass);


--
-- Name: Products Id; Type: DEFAULT; Schema: public; Owner: taiga
--

ALTER TABLE ONLY public."Products" ALTER COLUMN "Id" SET DEFAULT nextval('public."Products_Id_seq"'::regclass);


--
-- Name: SupportMessages Id; Type: DEFAULT; Schema: public; Owner: taiga
--

ALTER TABLE ONLY public."SupportMessages" ALTER COLUMN "Id" SET DEFAULT nextval('public."SupportMessages_Id_seq"'::regclass);


--
-- Name: SupportTickets Id; Type: DEFAULT; Schema: public; Owner: taiga
--

ALTER TABLE ONLY public."SupportTickets" ALTER COLUMN "Id" SET DEFAULT nextval('public."SupportTickets_Id_seq"'::regclass);


--
-- Data for Name: AspNetRoleClaims; Type: TABLE DATA; Schema: public; Owner: taiga
--

COPY public."AspNetRoleClaims" ("Id", "RoleId", "ClaimType", "ClaimValue") FROM stdin;
\.


--
-- Data for Name: AspNetRoles; Type: TABLE DATA; Schema: public; Owner: taiga
--

COPY public."AspNetRoles" ("Id", "Name", "NormalizedName", "ConcurrencyStamp") FROM stdin;
9662ea7d-e7eb-473b-9cf4-aa37128c91c7	Admin	ADMIN	\N
53231697-a590-43ea-aee0-7923156901c3	Consultant	CONSULTANT	\N
ceb6cfd4-e07b-4733-aeff-69253b63dccb	Support	SUPPORT	\N
c8fe29e1-7943-4b76-83bd-98d6582bc566	User	USER	\N
\.


--
-- Data for Name: AspNetUserClaims; Type: TABLE DATA; Schema: public; Owner: taiga
--

COPY public."AspNetUserClaims" ("Id", "UserId", "ClaimType", "ClaimValue") FROM stdin;
\.


--
-- Data for Name: AspNetUserLogins; Type: TABLE DATA; Schema: public; Owner: taiga
--

COPY public."AspNetUserLogins" ("LoginProvider", "ProviderKey", "ProviderDisplayName", "UserId") FROM stdin;
\.


--
-- Data for Name: AspNetUserRoles; Type: TABLE DATA; Schema: public; Owner: taiga
--

COPY public."AspNetUserRoles" ("UserId", "RoleId") FROM stdin;
338921e4-3aec-4d5a-b9bb-8f22296c9f65	9662ea7d-e7eb-473b-9cf4-aa37128c91c7
193c3f9a-b18e-49d2-9cca-1e9ba7918210	53231697-a590-43ea-aee0-7923156901c3
f20a2c8a-11fe-46fc-8b29-0324341374fc	ceb6cfd4-e07b-4733-aeff-69253b63dccb
b0a072e9-7954-4300-9473-d21d6059734a	c8fe29e1-7943-4b76-83bd-98d6582bc566
9f30e938-71b1-40d5-b718-bf09a203a9df	c8fe29e1-7943-4b76-83bd-98d6582bc566
5243419d-839d-4779-bb2e-3db447b6ffc6	c8fe29e1-7943-4b76-83bd-98d6582bc566
\.


--
-- Data for Name: AspNetUserTokens; Type: TABLE DATA; Schema: public; Owner: taiga
--

COPY public."AspNetUserTokens" ("UserId", "LoginProvider", "Name", "Value") FROM stdin;
\.


--
-- Data for Name: AspNetUsers; Type: TABLE DATA; Schema: public; Owner: taiga
--

COPY public."AspNetUsers" ("Id", "FirstName", "LastName", "IsBlocked", "CreatedAt", "UserName", "NormalizedUserName", "Email", "NormalizedEmail", "EmailConfirmed", "PasswordHash", "SecurityStamp", "ConcurrencyStamp", "PhoneNumber", "PhoneNumberConfirmed", "TwoFactorEnabled", "LockoutEnd", "LockoutEnabled", "AccessFailedCount") FROM stdin;
338921e4-3aec-4d5a-b9bb-8f22296c9f65	Главный	Администратор	f	2026-03-30 22:24:59.623623+03	admin@taiga.ru	ADMIN@TAIGA.RU	admin@taiga.ru	ADMIN@TAIGA.RU	t	AQAAAAIAAYagAAAAENb8h3goYbEmbsUirqyTAoCQ+ywqmP4j8ub688xs4vwb9Nkd/h+u9kStSHgikwMiqQ==	GUU3WB6NEAZCXLU23CT4XVQKWGJR3BIC	906451dc-0855-4a5c-89e2-fb4eea7467d5	\N	f	f	\N	t	0
193c3f9a-b18e-49d2-9cca-1e9ba7918210	Александр	Консультант	f	2026-03-30 22:24:59.741965+03	consultant@taiga.ru	CONSULTANT@TAIGA.RU	consultant@taiga.ru	CONSULTANT@TAIGA.RU	t	AQAAAAIAAYagAAAAEIySc5d4d+aPRrJ0CfAGJ9gKxKEKSU37sRgzQinfaIdPYk+xpYwN9dD5jtayTpadlA==	L4MQNG2RJXZW7NQVSS5LK7DIBSBBDJHC	19c6f46c-049c-47f5-96e2-b7337e15d27a	\N	f	f	\N	t	0
f20a2c8a-11fe-46fc-8b29-0324341374fc	Служба	Поддержки	f	2026-03-30 22:24:59.788979+03	support@taiga.ru	SUPPORT@TAIGA.RU	support@taiga.ru	SUPPORT@TAIGA.RU	t	AQAAAAIAAYagAAAAEDjlW+8GnIz8U/IDwvZp/zz2aGZUNT45SLWrormOkw6Riu+WR17gKoQaf6/8NuYyzQ==	7EIE3SSTVF5VBNNPGBGKORZU43E422X4	8eb44506-c578-4d17-935a-b0356984b2ef	\N	f	f	\N	t	0
b0a072e9-7954-4300-9473-d21d6059734a	Иван	Охотников	f	2026-03-30 22:24:59.834213+03	user@taiga.ru	USER@TAIGA.RU	user@taiga.ru	USER@TAIGA.RU	t	AQAAAAIAAYagAAAAEF2zJl7AbCQNAHdnBlOx3F+Wjf7ZKulYOuIFWK1g0HT23HukyeZPfrHVUnk49uzNUw==	R6DM3RXWLYA7HY67FU2ZTVP7C546N6IL	bc9ee38c-0510-469b-9a3b-8917ce9ff6e2	\N	f	f	\N	t	0
9f30e938-71b1-40d5-b718-bf09a203a9df	Руслан	Коршиков	f	2026-03-30 22:40:49.581926+03	test@example.com	TEST@EXAMPLE.COM	test@example.com	TEST@EXAMPLE.COM	t	AQAAAAIAAYagAAAAEOzzhmBvAUADm6jxVFg3GjIOZ/tWZNcQMwsTu6IOmswr1pnX82ADFInIVRMfFo+RkA==	GH4CFZNMNKCGD56GIVFQ4474ELENOX3E	5d283c64-01ad-48de-bef8-01817cc1fb11	\N	f	f	\N	t	0
5243419d-839d-4779-bb2e-3db447b6ffc6	Руслан	Коршиков	f	2026-03-30 22:53:54.002089+03	test@mail.ru	TEST@MAIL.RU	test@mail.ru	TEST@MAIL.RU	t	AQAAAAIAAYagAAAAENwez7JQLzKAnxvR5LwW0yE/3FuJvB0WfVthf65KfwHRJym2rjrE9MKvVMmWYcEBYQ==	4XNCCHBTUGP2SH5ZE7HVFPGTWPGYGWT2	147c48d5-bbd6-4725-9334-7fdd460720b4	\N	f	f	\N	t	0
\.


--
-- Data for Name: CartItems; Type: TABLE DATA; Schema: public; Owner: taiga
--

COPY public."CartItems" ("Id", "CartId", "ProductId", "Quantity") FROM stdin;
3	2	21	1
\.


--
-- Data for Name: Carts; Type: TABLE DATA; Schema: public; Owner: taiga
--

COPY public."Carts" ("Id", "UserId") FROM stdin;
1	338921e4-3aec-4d5a-b9bb-8f22296c9f65
2	193c3f9a-b18e-49d2-9cca-1e9ba7918210
3	b0a072e9-7954-4300-9473-d21d6059734a
\.


--
-- Data for Name: Categories; Type: TABLE DATA; Schema: public; Owner: taiga
--

COPY public."Categories" ("Id", "Name", "Slug", "IconEmoji", "ParentId") FROM stdin;
1	Гладкоствольное оружие	glatkostvol	🔫	\N
2	Нарезное оружие	nareznoye	🎯	\N
3	Патроны	patrony	💥	\N
4	Оптика и прицелы	optika	🔭	\N
5	Снаряжение	snaryazhenie	🎒	\N
6	Расходники и уход	raskhodniki	🧴	\N
7	Мишени и стенды	misheni	🎯	\N
\.


--
-- Data for Name: LicenseRequests; Type: TABLE DATA; Schema: public; Owner: taiga
--

COPY public."LicenseRequests" ("Id", "UserId", "ProductId", "FullName", "PassportSeries", "PassportNumber", "Address", "DocumentPath", "Status", "AdminComment", "CreatedAt", "ReviewedAt") FROM stdin;
\.


--
-- Data for Name: OrderItems; Type: TABLE DATA; Schema: public; Owner: taiga
--

COPY public."OrderItems" ("Id", "OrderId", "ProductId", "Quantity", "UnitPrice") FROM stdin;
1	1	20	1	650.00
2	1	17	1	12800.00
3	2	20	3	650.00
4	2	17	3	12800.00
5	2	16	1	2200.00
\.


--
-- Data for Name: Orders; Type: TABLE DATA; Schema: public; Owner: taiga
--

COPY public."Orders" ("Id", "UserId", "Status", "Address", "Phone", "Comment", "TotalAmount", "CreatedAt") FROM stdin;
2	b0a072e9-7954-4300-9473-d21d6059734a	1	Улица пушкина, дом Колотушкина	+79256782457	хочу с документацией	42550.00	2026-04-04 01:21:03.736076+03
1	b0a072e9-7954-4300-9473-d21d6059734a	4	Москва, Красная площадь, д. 7	+79256782457		13450.00	2026-04-03 03:33:48.384923+03
\.


--
-- Data for Name: ProductCharacteristics; Type: TABLE DATA; Schema: public; Owner: taiga
--

COPY public."ProductCharacteristics" ("Id", "Key", "Value", "ProductId") FROM stdin;
\.


--
-- Data for Name: Products; Type: TABLE DATA; Schema: public; Owner: taiga
--

COPY public."Products" ("Id", "Name", "Brand", "Description", "Price", "OldPrice", "Stock", "ImageUrl", "ImageEmoji", "RequiresLicense", "IsActive", "Caliber", "BarrelLength", "Country", "CreatedAt", "CategoryId") FROM stdin;
1	МЦ 21-12 Полуавтомат	МЦ / Тула	МЦ 21-12 Полуавтомат — качественный товар для охоты.	54900.00	\N	5	\N	🔫	t	t	12×76	710 мм	Россия	2026-03-30 22:24:59.907835+03	1
2	Сайга-20С исп.01	Концерн Калашников	Сайга-20С исп.01 — качественный товар для охоты.	42500.00	\N	8	\N	🔫	t	t	20×76	570 мм	Россия	2026-03-30 22:24:59.907956+03	1
3	ТОЗ-34 двустволка	ТОЗ	ТОЗ-34 двустволка — качественный товар для охоты.	38700.00	\N	3	\N	🔫	t	t	12×70	660 мм	Россия	2026-03-30 22:24:59.907957+03	1
4	Beretta A400 Xtreme Plus	Beretta	Beretta A400 Xtreme Plus — качественный товар для охоты.	198000.00	\N	2	\N	🔫	t	t	12×76	710 мм	Италия	2026-03-30 22:24:59.907957+03	1
5	Browning Bar MK3	Browning	Browning Bar MK3 — качественный товар для охоты.	189000.00	\N	2	\N	🎯	t	t	.308 Win	530 мм	Бельгия	2026-03-30 22:24:59.907957+03	2
6	Tikka T3x Hunter	Tikka	Tikka T3x Hunter — качественный товар для охоты.	124000.00	\N	4	\N	🎯	t	t	7×64	570 мм	Финляндия	2026-03-30 22:24:59.907958+03	2
7	Сайга-308 исп.61	Концерн Калашников	Сайга-308 исп.61 — качественный товар для охоты.	67500.00	\N	6	\N	🎯	t	t	.308 Win	520 мм	Россия	2026-03-30 22:24:59.907958+03	2
8	Патроны 12/70 Дробь №3 · 25 шт	Феттер	Патроны 12/70 Дробь №3 · 25 шт — качественный товар для охоты.	890.00	1050.00	200	\N	💥	f	t	12×70	\N	Германия	2026-03-30 22:24:59.907974+03	3
9	Патроны 12/76 Картечь · 10 шт	Феттер	Патроны 12/76 Картечь · 10 шт — качественный товар для охоты.	620.00	\N	150	\N	💥	f	t	12×76	\N	Германия	2026-03-30 22:24:59.907975+03	3
10	7.62×39 FMJ 8г · 20 шт	Главпатрон	7.62×39 FMJ 8г · 20 шт — качественный товар для охоты.	1240.00	\N	120	\N	💥	f	t	7.62×39	\N	Россия	2026-03-30 22:24:59.907977+03	3
11	.308 Win SP 11.7г · 20 шт	Norma	.308 Win SP 11.7г · 20 шт — качественный товар для охоты.	3200.00	\N	80	\N	💥	f	t	.308 Win	\N	Швеция	2026-03-30 22:24:59.907977+03	3
12	Прицел Dedal-314 4×32	Дедал	Прицел Dedal-314 4×32 — качественный товар для охоты.	18400.00	\N	12	\N	🔭	f	t	\N	\N	Россия	2026-03-30 22:24:59.907978+03	4
13	Leupold VX-3HD 3-9×40	Leupold	Leupold VX-3HD 3-9×40 — качественный товар для охоты.	52000.00	58000.00	6	\N	🔭	f	t	\N	\N	США	2026-03-30 22:24:59.907981+03	4
14	Коллиматор Aimpoint Micro H-2	Aimpoint	Коллиматор Aimpoint Micro H-2 — качественный товар для охоты.	48000.00	\N	8	\N	🔭	f	t	\N	\N	Швеция	2026-03-30 22:24:59.907981+03	4
15	Чехол для ружья 130 см	Remington	Чехол для ружья 130 см — качественный товар для охоты.	4800.00	\N	20	\N	🎒	f	t	\N	\N	США	2026-03-30 22:24:59.907981+03	5
16	Патронташ кожаный 12 мест	Тайга	Патронташ кожаный 12 мест — качественный товар для охоты.	2200.00	\N	30	\N	🎒	f	t	\N	\N	Россия	2026-03-30 22:24:59.907982+03	5
17	Рюкзак охотничий 40 л	Tasmanian Tiger	Рюкзак охотничий 40 л — качественный товар для охоты.	12800.00	\N	15	\N	🎒	f	t	\N	\N	Германия	2026-03-30 22:24:59.907982+03	5
18	Масло оружейное Ballistol 500 мл	Ballistol	Масло оружейное Ballistol 500 мл — качественный товар для охоты.	980.00	\N	50	\N	🧴	f	t	\N	\N	Германия	2026-03-30 22:24:59.907982+03	6
19	Набор для чистки 12 кал.	Stil Crin	Набор для чистки 12 кал. — качественный товар для охоты.	1450.00	\N	35	\N	🧴	f	t	\N	\N	Италия	2026-03-30 22:24:59.907982+03	6
21	Стальная тарелка-гонг 20 см	Targ	Стальная тарелка-гонг 20 см — качественный товар для охоты.	3800.00	\N	25	\N	🎯	f	t	\N	\N	Россия	2026-03-30 22:24:59.907982+03	7
22	Baikal МР-27	Mechanical Plant	При выборе калибра стоит учитывать тип охоты, физические возможности и опыт. Для новичков и ходовой охоты подойдут более лёгкие калибры (16-й или 20-й), для крупной дичи — 12-й. Также важно обратить внимание на длину стволов и тип дульных сужений.\nПриобретите данное оружие и не о чём не пожалеете на охоте!	48000.00	\N	5	/uploads/products/face5213-80b8-4427-914b-82e20145c0c8.jpeg	🔫	t	t	12x76	18,4	\N	2026-04-03 02:37:48.547818+03	1
20	Мишень силуэт кабана A1 · 10 шт	Targ	Мишень силуэт кабана A1 · 10 шт — качественный товар для охоты.	650.00	\N	200	\N	🎯	f	t	\N	\N	Россия	2026-03-30 22:24:59.907982+03	7
\.


--
-- Data for Name: SupportMessages; Type: TABLE DATA; Schema: public; Owner: taiga
--

COPY public."SupportMessages" ("Id", "TicketId", "AuthorId", "AuthorName", "Body", "IsStaff", "CreatedAt") FROM stdin;
1	1	b0a072e9-7954-4300-9473-d21d6059734a	user	Здравствуйте, доработайте сайт! Иконки выглядят не очень.	f	2026-04-03 02:44:36.917482+03
2	1	f20a2c8a-11fe-46fc-8b29-0324341374fc	support	Спасибо за ваш отзыв, постараемся сделать наш сайт лучше!	t	2026-04-03 02:46:27.556333+03
3	1	f20a2c8a-11fe-46fc-8b29-0324341374fc	support	На данный момент заявка некорректна, поэтому мы закрываем тикет.	t	2026-04-03 02:46:48.288453+03
4	1	b0a072e9-7954-4300-9473-d21d6059734a	user	Хорошо, спасибо!	f	2026-04-03 02:47:15.343918+03
5	2	b0a072e9-7954-4300-9473-d21d6059734a	user	Подавал заявку на лицензию, можете проверить что с ней?	f	2026-04-04 01:23:25.00003+03
6	2	f20a2c8a-11fe-46fc-8b29-0324341374fc	support	Здравствуйте, на данный момент вашей лицензии нет в базе данных, создайте заявку заново, чтобы мы могли ее рассмотреть, всего доброго!	t	2026-04-04 01:24:24.768033+03
\.


--
-- Data for Name: SupportTickets; Type: TABLE DATA; Schema: public; Owner: taiga
--

COPY public."SupportTickets" ("Id", "UserId", "Subject", "Status", "CreatedAt") FROM stdin;
1	b0a072e9-7954-4300-9473-d21d6059734a	Другое	1	2026-04-03 02:44:36.897158+03
2	b0a072e9-7954-4300-9473-d21d6059734a	Помощь с лицензией	2	2026-04-04 01:23:24.995149+03
\.


--
-- Data for Name: __EFMigrationsHistory; Type: TABLE DATA; Schema: public; Owner: taiga
--

COPY public."__EFMigrationsHistory" ("MigrationId", "ProductVersion") FROM stdin;
\.


--
-- Name: AspNetRoleClaims_Id_seq; Type: SEQUENCE SET; Schema: public; Owner: taiga
--

SELECT pg_catalog.setval('public."AspNetRoleClaims_Id_seq"', 1, false);


--
-- Name: AspNetUserClaims_Id_seq; Type: SEQUENCE SET; Schema: public; Owner: taiga
--

SELECT pg_catalog.setval('public."AspNetUserClaims_Id_seq"', 1, false);


--
-- Name: CartItems_Id_seq; Type: SEQUENCE SET; Schema: public; Owner: taiga
--

SELECT pg_catalog.setval('public."CartItems_Id_seq"', 8, true);


--
-- Name: Carts_Id_seq; Type: SEQUENCE SET; Schema: public; Owner: taiga
--

SELECT pg_catalog.setval('public."Carts_Id_seq"', 3, true);


--
-- Name: Categories_Id_seq; Type: SEQUENCE SET; Schema: public; Owner: taiga
--

SELECT pg_catalog.setval('public."Categories_Id_seq"', 7, true);


--
-- Name: LicenseRequests_Id_seq; Type: SEQUENCE SET; Schema: public; Owner: taiga
--

SELECT pg_catalog.setval('public."LicenseRequests_Id_seq"', 1, false);


--
-- Name: OrderItems_Id_seq; Type: SEQUENCE SET; Schema: public; Owner: taiga
--

SELECT pg_catalog.setval('public."OrderItems_Id_seq"', 5, true);


--
-- Name: Orders_Id_seq; Type: SEQUENCE SET; Schema: public; Owner: taiga
--

SELECT pg_catalog.setval('public."Orders_Id_seq"', 2, true);


--
-- Name: ProductCharacteristics_Id_seq; Type: SEQUENCE SET; Schema: public; Owner: taiga
--

SELECT pg_catalog.setval('public."ProductCharacteristics_Id_seq"', 1, false);


--
-- Name: Products_Id_seq; Type: SEQUENCE SET; Schema: public; Owner: taiga
--

SELECT pg_catalog.setval('public."Products_Id_seq"', 22, true);


--
-- Name: SupportMessages_Id_seq; Type: SEQUENCE SET; Schema: public; Owner: taiga
--

SELECT pg_catalog.setval('public."SupportMessages_Id_seq"', 6, true);


--
-- Name: SupportTickets_Id_seq; Type: SEQUENCE SET; Schema: public; Owner: taiga
--

SELECT pg_catalog.setval('public."SupportTickets_Id_seq"', 2, true);


--
-- Name: AspNetRoleClaims AspNetRoleClaims_pkey; Type: CONSTRAINT; Schema: public; Owner: taiga
--

ALTER TABLE ONLY public."AspNetRoleClaims"
    ADD CONSTRAINT "AspNetRoleClaims_pkey" PRIMARY KEY ("Id");


--
-- Name: AspNetRoles AspNetRoles_pkey; Type: CONSTRAINT; Schema: public; Owner: taiga
--

ALTER TABLE ONLY public."AspNetRoles"
    ADD CONSTRAINT "AspNetRoles_pkey" PRIMARY KEY ("Id");


--
-- Name: AspNetUserClaims AspNetUserClaims_pkey; Type: CONSTRAINT; Schema: public; Owner: taiga
--

ALTER TABLE ONLY public."AspNetUserClaims"
    ADD CONSTRAINT "AspNetUserClaims_pkey" PRIMARY KEY ("Id");


--
-- Name: AspNetUserLogins AspNetUserLogins_pkey; Type: CONSTRAINT; Schema: public; Owner: taiga
--

ALTER TABLE ONLY public."AspNetUserLogins"
    ADD CONSTRAINT "AspNetUserLogins_pkey" PRIMARY KEY ("LoginProvider", "ProviderKey");


--
-- Name: AspNetUserRoles AspNetUserRoles_pkey; Type: CONSTRAINT; Schema: public; Owner: taiga
--

ALTER TABLE ONLY public."AspNetUserRoles"
    ADD CONSTRAINT "AspNetUserRoles_pkey" PRIMARY KEY ("UserId", "RoleId");


--
-- Name: AspNetUserTokens AspNetUserTokens_pkey; Type: CONSTRAINT; Schema: public; Owner: taiga
--

ALTER TABLE ONLY public."AspNetUserTokens"
    ADD CONSTRAINT "AspNetUserTokens_pkey" PRIMARY KEY ("UserId", "LoginProvider", "Name");


--
-- Name: AspNetUsers AspNetUsers_pkey; Type: CONSTRAINT; Schema: public; Owner: taiga
--

ALTER TABLE ONLY public."AspNetUsers"
    ADD CONSTRAINT "AspNetUsers_pkey" PRIMARY KEY ("Id");


--
-- Name: CartItems CartItems_pkey; Type: CONSTRAINT; Schema: public; Owner: taiga
--

ALTER TABLE ONLY public."CartItems"
    ADD CONSTRAINT "CartItems_pkey" PRIMARY KEY ("Id");


--
-- Name: Carts Carts_pkey; Type: CONSTRAINT; Schema: public; Owner: taiga
--

ALTER TABLE ONLY public."Carts"
    ADD CONSTRAINT "Carts_pkey" PRIMARY KEY ("Id");


--
-- Name: Categories Categories_pkey; Type: CONSTRAINT; Schema: public; Owner: taiga
--

ALTER TABLE ONLY public."Categories"
    ADD CONSTRAINT "Categories_pkey" PRIMARY KEY ("Id");


--
-- Name: LicenseRequests LicenseRequests_pkey; Type: CONSTRAINT; Schema: public; Owner: taiga
--

ALTER TABLE ONLY public."LicenseRequests"
    ADD CONSTRAINT "LicenseRequests_pkey" PRIMARY KEY ("Id");


--
-- Name: OrderItems OrderItems_pkey; Type: CONSTRAINT; Schema: public; Owner: taiga
--

ALTER TABLE ONLY public."OrderItems"
    ADD CONSTRAINT "OrderItems_pkey" PRIMARY KEY ("Id");


--
-- Name: Orders Orders_pkey; Type: CONSTRAINT; Schema: public; Owner: taiga
--

ALTER TABLE ONLY public."Orders"
    ADD CONSTRAINT "Orders_pkey" PRIMARY KEY ("Id");


--
-- Name: __EFMigrationsHistory PK___EFMigrationsHistory; Type: CONSTRAINT; Schema: public; Owner: taiga
--

ALTER TABLE ONLY public."__EFMigrationsHistory"
    ADD CONSTRAINT "PK___EFMigrationsHistory" PRIMARY KEY ("MigrationId");


--
-- Name: ProductCharacteristics ProductCharacteristics_pkey; Type: CONSTRAINT; Schema: public; Owner: taiga
--

ALTER TABLE ONLY public."ProductCharacteristics"
    ADD CONSTRAINT "ProductCharacteristics_pkey" PRIMARY KEY ("Id");


--
-- Name: Products Products_pkey; Type: CONSTRAINT; Schema: public; Owner: taiga
--

ALTER TABLE ONLY public."Products"
    ADD CONSTRAINT "Products_pkey" PRIMARY KEY ("Id");


--
-- Name: SupportMessages SupportMessages_pkey; Type: CONSTRAINT; Schema: public; Owner: taiga
--

ALTER TABLE ONLY public."SupportMessages"
    ADD CONSTRAINT "SupportMessages_pkey" PRIMARY KEY ("Id");


--
-- Name: SupportTickets SupportTickets_pkey; Type: CONSTRAINT; Schema: public; Owner: taiga
--

ALTER TABLE ONLY public."SupportTickets"
    ADD CONSTRAINT "SupportTickets_pkey" PRIMARY KEY ("Id");


--
-- Name: EmailIndex; Type: INDEX; Schema: public; Owner: taiga
--

CREATE INDEX "EmailIndex" ON public."AspNetUsers" USING btree ("NormalizedEmail");


--
-- Name: IX_Carts_UserId; Type: INDEX; Schema: public; Owner: taiga
--

CREATE UNIQUE INDEX "IX_Carts_UserId" ON public."Carts" USING btree ("UserId");


--
-- Name: IX_Categories_Slug; Type: INDEX; Schema: public; Owner: taiga
--

CREATE UNIQUE INDEX "IX_Categories_Slug" ON public."Categories" USING btree ("Slug");


--
-- Name: IX_LicenseRequests_Status; Type: INDEX; Schema: public; Owner: taiga
--

CREATE INDEX "IX_LicenseRequests_Status" ON public."LicenseRequests" USING btree ("Status");


--
-- Name: IX_LicenseRequests_UserId; Type: INDEX; Schema: public; Owner: taiga
--

CREATE INDEX "IX_LicenseRequests_UserId" ON public."LicenseRequests" USING btree ("UserId");


--
-- Name: IX_Orders_Status; Type: INDEX; Schema: public; Owner: taiga
--

CREATE INDEX "IX_Orders_Status" ON public."Orders" USING btree ("Status");


--
-- Name: IX_Orders_UserId; Type: INDEX; Schema: public; Owner: taiga
--

CREATE INDEX "IX_Orders_UserId" ON public."Orders" USING btree ("UserId");


--
-- Name: IX_Products_CategoryId; Type: INDEX; Schema: public; Owner: taiga
--

CREATE INDEX "IX_Products_CategoryId" ON public."Products" USING btree ("CategoryId");


--
-- Name: IX_Products_IsActive; Type: INDEX; Schema: public; Owner: taiga
--

CREATE INDEX "IX_Products_IsActive" ON public."Products" USING btree ("IsActive");


--
-- Name: IX_SupportTickets_Status; Type: INDEX; Schema: public; Owner: taiga
--

CREATE INDEX "IX_SupportTickets_Status" ON public."SupportTickets" USING btree ("Status");


--
-- Name: RoleNameIndex; Type: INDEX; Schema: public; Owner: taiga
--

CREATE UNIQUE INDEX "RoleNameIndex" ON public."AspNetRoles" USING btree ("NormalizedName");


--
-- Name: UserNameIndex; Type: INDEX; Schema: public; Owner: taiga
--

CREATE UNIQUE INDEX "UserNameIndex" ON public."AspNetUsers" USING btree ("NormalizedUserName");


--
-- Name: AspNetRoleClaims AspNetRoleClaims_RoleId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: taiga
--

ALTER TABLE ONLY public."AspNetRoleClaims"
    ADD CONSTRAINT "AspNetRoleClaims_RoleId_fkey" FOREIGN KEY ("RoleId") REFERENCES public."AspNetRoles"("Id") ON DELETE CASCADE;


--
-- Name: AspNetUserClaims AspNetUserClaims_UserId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: taiga
--

ALTER TABLE ONLY public."AspNetUserClaims"
    ADD CONSTRAINT "AspNetUserClaims_UserId_fkey" FOREIGN KEY ("UserId") REFERENCES public."AspNetUsers"("Id") ON DELETE CASCADE;


--
-- Name: AspNetUserLogins AspNetUserLogins_UserId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: taiga
--

ALTER TABLE ONLY public."AspNetUserLogins"
    ADD CONSTRAINT "AspNetUserLogins_UserId_fkey" FOREIGN KEY ("UserId") REFERENCES public."AspNetUsers"("Id") ON DELETE CASCADE;


--
-- Name: AspNetUserRoles AspNetUserRoles_RoleId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: taiga
--

ALTER TABLE ONLY public."AspNetUserRoles"
    ADD CONSTRAINT "AspNetUserRoles_RoleId_fkey" FOREIGN KEY ("RoleId") REFERENCES public."AspNetRoles"("Id") ON DELETE CASCADE;


--
-- Name: AspNetUserRoles AspNetUserRoles_UserId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: taiga
--

ALTER TABLE ONLY public."AspNetUserRoles"
    ADD CONSTRAINT "AspNetUserRoles_UserId_fkey" FOREIGN KEY ("UserId") REFERENCES public."AspNetUsers"("Id") ON DELETE CASCADE;


--
-- Name: AspNetUserTokens AspNetUserTokens_UserId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: taiga
--

ALTER TABLE ONLY public."AspNetUserTokens"
    ADD CONSTRAINT "AspNetUserTokens_UserId_fkey" FOREIGN KEY ("UserId") REFERENCES public."AspNetUsers"("Id") ON DELETE CASCADE;


--
-- Name: CartItems CartItems_CartId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: taiga
--

ALTER TABLE ONLY public."CartItems"
    ADD CONSTRAINT "CartItems_CartId_fkey" FOREIGN KEY ("CartId") REFERENCES public."Carts"("Id") ON DELETE CASCADE;


--
-- Name: CartItems CartItems_ProductId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: taiga
--

ALTER TABLE ONLY public."CartItems"
    ADD CONSTRAINT "CartItems_ProductId_fkey" FOREIGN KEY ("ProductId") REFERENCES public."Products"("Id") ON DELETE RESTRICT;


--
-- Name: Carts Carts_UserId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: taiga
--

ALTER TABLE ONLY public."Carts"
    ADD CONSTRAINT "Carts_UserId_fkey" FOREIGN KEY ("UserId") REFERENCES public."AspNetUsers"("Id") ON DELETE CASCADE;


--
-- Name: Categories Categories_ParentId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: taiga
--

ALTER TABLE ONLY public."Categories"
    ADD CONSTRAINT "Categories_ParentId_fkey" FOREIGN KEY ("ParentId") REFERENCES public."Categories"("Id") ON DELETE RESTRICT;


--
-- Name: LicenseRequests LicenseRequests_ProductId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: taiga
--

ALTER TABLE ONLY public."LicenseRequests"
    ADD CONSTRAINT "LicenseRequests_ProductId_fkey" FOREIGN KEY ("ProductId") REFERENCES public."Products"("Id") ON DELETE RESTRICT;


--
-- Name: LicenseRequests LicenseRequests_UserId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: taiga
--

ALTER TABLE ONLY public."LicenseRequests"
    ADD CONSTRAINT "LicenseRequests_UserId_fkey" FOREIGN KEY ("UserId") REFERENCES public."AspNetUsers"("Id") ON DELETE CASCADE;


--
-- Name: OrderItems OrderItems_OrderId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: taiga
--

ALTER TABLE ONLY public."OrderItems"
    ADD CONSTRAINT "OrderItems_OrderId_fkey" FOREIGN KEY ("OrderId") REFERENCES public."Orders"("Id") ON DELETE CASCADE;


--
-- Name: OrderItems OrderItems_ProductId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: taiga
--

ALTER TABLE ONLY public."OrderItems"
    ADD CONSTRAINT "OrderItems_ProductId_fkey" FOREIGN KEY ("ProductId") REFERENCES public."Products"("Id") ON DELETE RESTRICT;


--
-- Name: Orders Orders_UserId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: taiga
--

ALTER TABLE ONLY public."Orders"
    ADD CONSTRAINT "Orders_UserId_fkey" FOREIGN KEY ("UserId") REFERENCES public."AspNetUsers"("Id") ON DELETE RESTRICT;


--
-- Name: ProductCharacteristics ProductCharacteristics_ProductId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: taiga
--

ALTER TABLE ONLY public."ProductCharacteristics"
    ADD CONSTRAINT "ProductCharacteristics_ProductId_fkey" FOREIGN KEY ("ProductId") REFERENCES public."Products"("Id") ON DELETE CASCADE;


--
-- Name: Products Products_CategoryId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: taiga
--

ALTER TABLE ONLY public."Products"
    ADD CONSTRAINT "Products_CategoryId_fkey" FOREIGN KEY ("CategoryId") REFERENCES public."Categories"("Id") ON DELETE RESTRICT;


--
-- Name: SupportMessages SupportMessages_TicketId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: taiga
--

ALTER TABLE ONLY public."SupportMessages"
    ADD CONSTRAINT "SupportMessages_TicketId_fkey" FOREIGN KEY ("TicketId") REFERENCES public."SupportTickets"("Id") ON DELETE CASCADE;


--
-- Name: SupportTickets SupportTickets_UserId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: taiga
--

ALTER TABLE ONLY public."SupportTickets"
    ADD CONSTRAINT "SupportTickets_UserId_fkey" FOREIGN KEY ("UserId") REFERENCES public."AspNetUsers"("Id") ON DELETE CASCADE;


--
-- PostgreSQL database dump complete
--

\unrestrict u8TaxccASr7Vy1U9zGkNat9Pc9FM3bvxYd7sBzNJ3823JT7UJHKo4Lga9Dqh8ZE

