--
-- PostgreSQL database dump
--

\restrict a0bJQsVaRsQc9NdZ61GZc2oPmufVsVGniOYljdgPiChKcbu4f56aQlxZunAjkQf

-- Dumped from database version 18.4 (Debian 18.4-1.pgdg13+1)
-- Dumped by pg_dump version 18.4

-- Started on 2026-07-05 14:24:13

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
-- TOC entry 228 (class 1259 OID 16434)
-- Name: categoria; Type: TABLE; Schema: public; Owner: magdalena
--

CREATE TABLE public.categoria (
    id_categoria integer NOT NULL,
    nombre character varying(60) NOT NULL
);


ALTER TABLE public.categoria OWNER TO magdalena;

--
-- TOC entry 227 (class 1259 OID 16433)
-- Name: categoria_id_categoria_seq; Type: SEQUENCE; Schema: public; Owner: magdalena
--

CREATE SEQUENCE public.categoria_id_categoria_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.categoria_id_categoria_seq OWNER TO magdalena;

--
-- TOC entry 3574 (class 0 OID 0)
-- Dependencies: 227
-- Name: categoria_id_categoria_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: magdalena
--

ALTER SEQUENCE public.categoria_id_categoria_seq OWNED BY public.categoria.id_categoria;


--
-- TOC entry 222 (class 1259 OID 16401)
-- Name: ciudad; Type: TABLE; Schema: public; Owner: magdalena
--

CREATE TABLE public.ciudad (
    id_ciudad integer NOT NULL,
    nombre character varying(80) NOT NULL
);


ALTER TABLE public.ciudad OWNER TO magdalena;

--
-- TOC entry 221 (class 1259 OID 16400)
-- Name: ciudad_id_ciudad_seq; Type: SEQUENCE; Schema: public; Owner: magdalena
--

CREATE SEQUENCE public.ciudad_id_ciudad_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.ciudad_id_ciudad_seq OWNER TO magdalena;

--
-- TOC entry 3575 (class 0 OID 0)
-- Dependencies: 221
-- Name: ciudad_id_ciudad_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: magdalena
--

ALTER SEQUENCE public.ciudad_id_ciudad_seq OWNED BY public.ciudad.id_ciudad;


--
-- TOC entry 226 (class 1259 OID 16423)
-- Name: contacto; Type: TABLE; Schema: public; Owner: magdalena
--

CREATE TABLE public.contacto (
    id_contacto integer NOT NULL,
    nombre character varying(120) NOT NULL
);


ALTER TABLE public.contacto OWNER TO magdalena;

--
-- TOC entry 225 (class 1259 OID 16422)
-- Name: contacto_id_contacto_seq; Type: SEQUENCE; Schema: public; Owner: magdalena
--

CREATE SEQUENCE public.contacto_id_contacto_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.contacto_id_contacto_seq OWNER TO magdalena;

--
-- TOC entry 3576 (class 0 OID 0)
-- Dependencies: 225
-- Name: contacto_id_contacto_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: magdalena
--

ALTER SEQUENCE public.contacto_id_contacto_seq OWNED BY public.contacto.id_contacto;


--
-- TOC entry 238 (class 1259 OID 16525)
-- Name: detalle; Type: TABLE; Schema: public; Owner: magdalena
--

CREATE TABLE public.detalle (
    id_detalle integer NOT NULL,
    id_orden integer NOT NULL,
    id_item integer NOT NULL,
    id_operacion integer NOT NULL,
    cantidad integer NOT NULL,
    valor_unitario numeric(12,2) NOT NULL,
    total numeric(14,2) GENERATED ALWAYS AS (((cantidad)::numeric * valor_unitario)) STORED,
    CONSTRAINT detalle_cantidad_check CHECK ((cantidad > 0)),
    CONSTRAINT detalle_valor_unitario_check CHECK ((valor_unitario >= (0)::numeric))
);


ALTER TABLE public.detalle OWNER TO magdalena;

--
-- TOC entry 237 (class 1259 OID 16524)
-- Name: detalle_id_detalle_seq; Type: SEQUENCE; Schema: public; Owner: magdalena
--

CREATE SEQUENCE public.detalle_id_detalle_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.detalle_id_detalle_seq OWNER TO magdalena;

--
-- TOC entry 3577 (class 0 OID 0)
-- Dependencies: 237
-- Name: detalle_id_detalle_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: magdalena
--

ALTER SEQUENCE public.detalle_id_detalle_seq OWNED BY public.detalle.id_detalle;


--
-- TOC entry 232 (class 1259 OID 16456)
-- Name: item; Type: TABLE; Schema: public; Owner: magdalena
--

CREATE TABLE public.item (
    id_item integer NOT NULL,
    nombre character varying(120) NOT NULL,
    id_categoria integer NOT NULL,
    precio numeric(12,2)
);


ALTER TABLE public.item OWNER TO magdalena;

--
-- TOC entry 231 (class 1259 OID 16455)
-- Name: item_id_item_seq; Type: SEQUENCE; Schema: public; Owner: magdalena
--

CREATE SEQUENCE public.item_id_item_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.item_id_item_seq OWNER TO magdalena;

--
-- TOC entry 3578 (class 0 OID 0)
-- Dependencies: 231
-- Name: item_id_item_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: magdalena
--

ALTER SEQUENCE public.item_id_item_seq OWNED BY public.item.id_item;


--
-- TOC entry 224 (class 1259 OID 16412)
-- Name: locacion; Type: TABLE; Schema: public; Owner: magdalena
--

CREATE TABLE public.locacion (
    id_locacion integer NOT NULL,
    nombre character varying(80) NOT NULL
);


ALTER TABLE public.locacion OWNER TO magdalena;

--
-- TOC entry 223 (class 1259 OID 16411)
-- Name: locacion_id_locacion_seq; Type: SEQUENCE; Schema: public; Owner: magdalena
--

CREATE SEQUENCE public.locacion_id_locacion_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.locacion_id_locacion_seq OWNER TO magdalena;

--
-- TOC entry 3579 (class 0 OID 0)
-- Dependencies: 223
-- Name: locacion_id_locacion_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: magdalena
--

ALTER SEQUENCE public.locacion_id_locacion_seq OWNED BY public.locacion.id_locacion;


--
-- TOC entry 230 (class 1259 OID 16445)
-- Name: operacion; Type: TABLE; Schema: public; Owner: magdalena
--

CREATE TABLE public.operacion (
    id_operacion integer NOT NULL,
    nombre character varying(60) NOT NULL
);


ALTER TABLE public.operacion OWNER TO magdalena;

--
-- TOC entry 229 (class 1259 OID 16444)
-- Name: operacion_id_operacion_seq; Type: SEQUENCE; Schema: public; Owner: magdalena
--

CREATE SEQUENCE public.operacion_id_operacion_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.operacion_id_operacion_seq OWNER TO magdalena;

--
-- TOC entry 3580 (class 0 OID 0)
-- Dependencies: 229
-- Name: operacion_id_operacion_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: magdalena
--

ALTER SEQUENCE public.operacion_id_operacion_seq OWNED BY public.operacion.id_operacion;


--
-- TOC entry 236 (class 1259 OID 16501)
-- Name: orden; Type: TABLE; Schema: public; Owner: magdalena
--

CREATE TABLE public.orden (
    id_orden integer NOT NULL,
    referencia character varying(20) NOT NULL,
    fecha date NOT NULL,
    id_sede integer NOT NULL,
    id_contacto integer NOT NULL
);


ALTER TABLE public.orden OWNER TO magdalena;

--
-- TOC entry 235 (class 1259 OID 16500)
-- Name: orden_id_orden_seq; Type: SEQUENCE; Schema: public; Owner: magdalena
--

CREATE SEQUENCE public.orden_id_orden_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.orden_id_orden_seq OWNER TO magdalena;

--
-- TOC entry 3581 (class 0 OID 0)
-- Dependencies: 235
-- Name: orden_id_orden_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: magdalena
--

ALTER SEQUENCE public.orden_id_orden_seq OWNED BY public.orden.id_orden;


--
-- TOC entry 220 (class 1259 OID 16390)
-- Name: organizacion; Type: TABLE; Schema: public; Owner: magdalena
--

CREATE TABLE public.organizacion (
    id_organizacion integer NOT NULL,
    nombre character varying(120) NOT NULL
);


ALTER TABLE public.organizacion OWNER TO magdalena;

--
-- TOC entry 219 (class 1259 OID 16389)
-- Name: organizacion_id_organizacion_seq; Type: SEQUENCE; Schema: public; Owner: magdalena
--

CREATE SEQUENCE public.organizacion_id_organizacion_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.organizacion_id_organizacion_seq OWNER TO magdalena;

--
-- TOC entry 3582 (class 0 OID 0)
-- Dependencies: 219
-- Name: organizacion_id_organizacion_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: magdalena
--

ALTER SEQUENCE public.organizacion_id_organizacion_seq OWNED BY public.organizacion.id_organizacion;


--
-- TOC entry 234 (class 1259 OID 16473)
-- Name: sede; Type: TABLE; Schema: public; Owner: magdalena
--

CREATE TABLE public.sede (
    id_sede integer NOT NULL,
    id_organizacion integer NOT NULL,
    id_ciudad integer NOT NULL,
    id_locacion integer NOT NULL
);


ALTER TABLE public.sede OWNER TO magdalena;

--
-- TOC entry 233 (class 1259 OID 16472)
-- Name: sede_id_sede_seq; Type: SEQUENCE; Schema: public; Owner: magdalena
--

CREATE SEQUENCE public.sede_id_sede_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.sede_id_sede_seq OWNER TO magdalena;

--
-- TOC entry 3583 (class 0 OID 0)
-- Dependencies: 233
-- Name: sede_id_sede_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: magdalena
--

ALTER SEQUENCE public.sede_id_sede_seq OWNED BY public.sede.id_sede;


--
-- TOC entry 3338 (class 2604 OID 16437)
-- Name: categoria id_categoria; Type: DEFAULT; Schema: public; Owner: magdalena
--

ALTER TABLE ONLY public.categoria ALTER COLUMN id_categoria SET DEFAULT nextval('public.categoria_id_categoria_seq'::regclass);


--
-- TOC entry 3335 (class 2604 OID 16404)
-- Name: ciudad id_ciudad; Type: DEFAULT; Schema: public; Owner: magdalena
--

ALTER TABLE ONLY public.ciudad ALTER COLUMN id_ciudad SET DEFAULT nextval('public.ciudad_id_ciudad_seq'::regclass);


--
-- TOC entry 3337 (class 2604 OID 16426)
-- Name: contacto id_contacto; Type: DEFAULT; Schema: public; Owner: magdalena
--

ALTER TABLE ONLY public.contacto ALTER COLUMN id_contacto SET DEFAULT nextval('public.contacto_id_contacto_seq'::regclass);


--
-- TOC entry 3343 (class 2604 OID 16528)
-- Name: detalle id_detalle; Type: DEFAULT; Schema: public; Owner: magdalena
--

ALTER TABLE ONLY public.detalle ALTER COLUMN id_detalle SET DEFAULT nextval('public.detalle_id_detalle_seq'::regclass);


--
-- TOC entry 3340 (class 2604 OID 16459)
-- Name: item id_item; Type: DEFAULT; Schema: public; Owner: magdalena
--

ALTER TABLE ONLY public.item ALTER COLUMN id_item SET DEFAULT nextval('public.item_id_item_seq'::regclass);


--
-- TOC entry 3336 (class 2604 OID 16415)
-- Name: locacion id_locacion; Type: DEFAULT; Schema: public; Owner: magdalena
--

ALTER TABLE ONLY public.locacion ALTER COLUMN id_locacion SET DEFAULT nextval('public.locacion_id_locacion_seq'::regclass);


--
-- TOC entry 3339 (class 2604 OID 16448)
-- Name: operacion id_operacion; Type: DEFAULT; Schema: public; Owner: magdalena
--

ALTER TABLE ONLY public.operacion ALTER COLUMN id_operacion SET DEFAULT nextval('public.operacion_id_operacion_seq'::regclass);


--
-- TOC entry 3342 (class 2604 OID 16504)
-- Name: orden id_orden; Type: DEFAULT; Schema: public; Owner: magdalena
--

ALTER TABLE ONLY public.orden ALTER COLUMN id_orden SET DEFAULT nextval('public.orden_id_orden_seq'::regclass);


--
-- TOC entry 3334 (class 2604 OID 16393)
-- Name: organizacion id_organizacion; Type: DEFAULT; Schema: public; Owner: magdalena
--

ALTER TABLE ONLY public.organizacion ALTER COLUMN id_organizacion SET DEFAULT nextval('public.organizacion_id_organizacion_seq'::regclass);


--
-- TOC entry 3341 (class 2604 OID 16476)
-- Name: sede id_sede; Type: DEFAULT; Schema: public; Owner: magdalena
--

ALTER TABLE ONLY public.sede ALTER COLUMN id_sede SET DEFAULT nextval('public.sede_id_sede_seq'::regclass);


--
-- TOC entry 3558 (class 0 OID 16434)
-- Dependencies: 228
-- Data for Name: categoria; Type: TABLE DATA; Schema: public; Owner: magdalena
--

COPY public.categoria (id_categoria, nombre) FROM stdin;
\.


--
-- TOC entry 3552 (class 0 OID 16401)
-- Dependencies: 222
-- Data for Name: ciudad; Type: TABLE DATA; Schema: public; Owner: magdalena
--

COPY public.ciudad (id_ciudad, nombre) FROM stdin;
\.


--
-- TOC entry 3556 (class 0 OID 16423)
-- Dependencies: 226
-- Data for Name: contacto; Type: TABLE DATA; Schema: public; Owner: magdalena
--

COPY public.contacto (id_contacto, nombre) FROM stdin;
\.


--
-- TOC entry 3568 (class 0 OID 16525)
-- Dependencies: 238
-- Data for Name: detalle; Type: TABLE DATA; Schema: public; Owner: magdalena
--

COPY public.detalle (id_detalle, id_orden, id_item, id_operacion, cantidad, valor_unitario) FROM stdin;
\.


--
-- TOC entry 3562 (class 0 OID 16456)
-- Dependencies: 232
-- Data for Name: item; Type: TABLE DATA; Schema: public; Owner: magdalena
--

COPY public.item (id_item, nombre, id_categoria, precio) FROM stdin;
\.


--
-- TOC entry 3554 (class 0 OID 16412)
-- Dependencies: 224
-- Data for Name: locacion; Type: TABLE DATA; Schema: public; Owner: magdalena
--

COPY public.locacion (id_locacion, nombre) FROM stdin;
\.


--
-- TOC entry 3560 (class 0 OID 16445)
-- Dependencies: 230
-- Data for Name: operacion; Type: TABLE DATA; Schema: public; Owner: magdalena
--

COPY public.operacion (id_operacion, nombre) FROM stdin;
\.


--
-- TOC entry 3566 (class 0 OID 16501)
-- Dependencies: 236
-- Data for Name: orden; Type: TABLE DATA; Schema: public; Owner: magdalena
--

COPY public.orden (id_orden, referencia, fecha, id_sede, id_contacto) FROM stdin;
\.


--
-- TOC entry 3550 (class 0 OID 16390)
-- Dependencies: 220
-- Data for Name: organizacion; Type: TABLE DATA; Schema: public; Owner: magdalena
--

COPY public.organizacion (id_organizacion, nombre) FROM stdin;
\.


--
-- TOC entry 3564 (class 0 OID 16473)
-- Dependencies: 234
-- Data for Name: sede; Type: TABLE DATA; Schema: public; Owner: magdalena
--

COPY public.sede (id_sede, id_organizacion, id_ciudad, id_locacion) FROM stdin;
\.


--
-- TOC entry 3584 (class 0 OID 0)
-- Dependencies: 227
-- Name: categoria_id_categoria_seq; Type: SEQUENCE SET; Schema: public; Owner: magdalena
--

SELECT pg_catalog.setval('public.categoria_id_categoria_seq', 1, false);


--
-- TOC entry 3585 (class 0 OID 0)
-- Dependencies: 221
-- Name: ciudad_id_ciudad_seq; Type: SEQUENCE SET; Schema: public; Owner: magdalena
--

SELECT pg_catalog.setval('public.ciudad_id_ciudad_seq', 1, false);


--
-- TOC entry 3586 (class 0 OID 0)
-- Dependencies: 225
-- Name: contacto_id_contacto_seq; Type: SEQUENCE SET; Schema: public; Owner: magdalena
--

SELECT pg_catalog.setval('public.contacto_id_contacto_seq', 1, false);


--
-- TOC entry 3587 (class 0 OID 0)
-- Dependencies: 237
-- Name: detalle_id_detalle_seq; Type: SEQUENCE SET; Schema: public; Owner: magdalena
--

SELECT pg_catalog.setval('public.detalle_id_detalle_seq', 1, false);


--
-- TOC entry 3588 (class 0 OID 0)
-- Dependencies: 231
-- Name: item_id_item_seq; Type: SEQUENCE SET; Schema: public; Owner: magdalena
--

SELECT pg_catalog.setval('public.item_id_item_seq', 1, false);


--
-- TOC entry 3589 (class 0 OID 0)
-- Dependencies: 223
-- Name: locacion_id_locacion_seq; Type: SEQUENCE SET; Schema: public; Owner: magdalena
--

SELECT pg_catalog.setval('public.locacion_id_locacion_seq', 1, false);


--
-- TOC entry 3590 (class 0 OID 0)
-- Dependencies: 229
-- Name: operacion_id_operacion_seq; Type: SEQUENCE SET; Schema: public; Owner: magdalena
--

SELECT pg_catalog.setval('public.operacion_id_operacion_seq', 1, false);


--
-- TOC entry 3591 (class 0 OID 0)
-- Dependencies: 235
-- Name: orden_id_orden_seq; Type: SEQUENCE SET; Schema: public; Owner: magdalena
--

SELECT pg_catalog.setval('public.orden_id_orden_seq', 1, false);


--
-- TOC entry 3592 (class 0 OID 0)
-- Dependencies: 219
-- Name: organizacion_id_organizacion_seq; Type: SEQUENCE SET; Schema: public; Owner: magdalena
--

SELECT pg_catalog.setval('public.organizacion_id_organizacion_seq', 1, false);


--
-- TOC entry 3593 (class 0 OID 0)
-- Dependencies: 233
-- Name: sede_id_sede_seq; Type: SEQUENCE SET; Schema: public; Owner: magdalena
--

SELECT pg_catalog.setval('public.sede_id_sede_seq', 1, false);


--
-- TOC entry 3364 (class 2606 OID 16443)
-- Name: categoria categoria_nombre_key; Type: CONSTRAINT; Schema: public; Owner: magdalena
--

ALTER TABLE ONLY public.categoria
    ADD CONSTRAINT categoria_nombre_key UNIQUE (nombre);


--
-- TOC entry 3366 (class 2606 OID 16441)
-- Name: categoria categoria_pkey; Type: CONSTRAINT; Schema: public; Owner: magdalena
--

ALTER TABLE ONLY public.categoria
    ADD CONSTRAINT categoria_pkey PRIMARY KEY (id_categoria);


--
-- TOC entry 3352 (class 2606 OID 16410)
-- Name: ciudad ciudad_nombre_key; Type: CONSTRAINT; Schema: public; Owner: magdalena
--

ALTER TABLE ONLY public.ciudad
    ADD CONSTRAINT ciudad_nombre_key UNIQUE (nombre);


--
-- TOC entry 3354 (class 2606 OID 16408)
-- Name: ciudad ciudad_pkey; Type: CONSTRAINT; Schema: public; Owner: magdalena
--

ALTER TABLE ONLY public.ciudad
    ADD CONSTRAINT ciudad_pkey PRIMARY KEY (id_ciudad);


--
-- TOC entry 3360 (class 2606 OID 16432)
-- Name: contacto contacto_nombre_key; Type: CONSTRAINT; Schema: public; Owner: magdalena
--

ALTER TABLE ONLY public.contacto
    ADD CONSTRAINT contacto_nombre_key UNIQUE (nombre);


--
-- TOC entry 3362 (class 2606 OID 16430)
-- Name: contacto contacto_pkey; Type: CONSTRAINT; Schema: public; Owner: magdalena
--

ALTER TABLE ONLY public.contacto
    ADD CONSTRAINT contacto_pkey PRIMARY KEY (id_contacto);


--
-- TOC entry 3390 (class 2606 OID 16539)
-- Name: detalle detalle_pkey; Type: CONSTRAINT; Schema: public; Owner: magdalena
--

ALTER TABLE ONLY public.detalle
    ADD CONSTRAINT detalle_pkey PRIMARY KEY (id_detalle);


--
-- TOC entry 3373 (class 2606 OID 16466)
-- Name: item item_nombre_key; Type: CONSTRAINT; Schema: public; Owner: magdalena
--

ALTER TABLE ONLY public.item
    ADD CONSTRAINT item_nombre_key UNIQUE (nombre);


--
-- TOC entry 3375 (class 2606 OID 16464)
-- Name: item item_pkey; Type: CONSTRAINT; Schema: public; Owner: magdalena
--

ALTER TABLE ONLY public.item
    ADD CONSTRAINT item_pkey PRIMARY KEY (id_item);


--
-- TOC entry 3356 (class 2606 OID 16421)
-- Name: locacion locacion_nombre_key; Type: CONSTRAINT; Schema: public; Owner: magdalena
--

ALTER TABLE ONLY public.locacion
    ADD CONSTRAINT locacion_nombre_key UNIQUE (nombre);


--
-- TOC entry 3358 (class 2606 OID 16419)
-- Name: locacion locacion_pkey; Type: CONSTRAINT; Schema: public; Owner: magdalena
--

ALTER TABLE ONLY public.locacion
    ADD CONSTRAINT locacion_pkey PRIMARY KEY (id_locacion);


--
-- TOC entry 3368 (class 2606 OID 16454)
-- Name: operacion operacion_nombre_key; Type: CONSTRAINT; Schema: public; Owner: magdalena
--

ALTER TABLE ONLY public.operacion
    ADD CONSTRAINT operacion_nombre_key UNIQUE (nombre);


--
-- TOC entry 3370 (class 2606 OID 16452)
-- Name: operacion operacion_pkey; Type: CONSTRAINT; Schema: public; Owner: magdalena
--

ALTER TABLE ONLY public.operacion
    ADD CONSTRAINT operacion_pkey PRIMARY KEY (id_operacion);


--
-- TOC entry 3386 (class 2606 OID 16511)
-- Name: orden orden_pkey; Type: CONSTRAINT; Schema: public; Owner: magdalena
--

ALTER TABLE ONLY public.orden
    ADD CONSTRAINT orden_pkey PRIMARY KEY (id_orden);


--
-- TOC entry 3388 (class 2606 OID 16513)
-- Name: orden orden_referencia_key; Type: CONSTRAINT; Schema: public; Owner: magdalena
--

ALTER TABLE ONLY public.orden
    ADD CONSTRAINT orden_referencia_key UNIQUE (referencia);


--
-- TOC entry 3348 (class 2606 OID 16399)
-- Name: organizacion organizacion_nombre_key; Type: CONSTRAINT; Schema: public; Owner: magdalena
--

ALTER TABLE ONLY public.organizacion
    ADD CONSTRAINT organizacion_nombre_key UNIQUE (nombre);


--
-- TOC entry 3350 (class 2606 OID 16397)
-- Name: organizacion organizacion_pkey; Type: CONSTRAINT; Schema: public; Owner: magdalena
--

ALTER TABLE ONLY public.organizacion
    ADD CONSTRAINT organizacion_pkey PRIMARY KEY (id_organizacion);


--
-- TOC entry 3380 (class 2606 OID 16484)
-- Name: sede sede_id_organizacion_id_ciudad_id_locacion_key; Type: CONSTRAINT; Schema: public; Owner: magdalena
--

ALTER TABLE ONLY public.sede
    ADD CONSTRAINT sede_id_organizacion_id_ciudad_id_locacion_key UNIQUE (id_organizacion, id_ciudad, id_locacion);


--
-- TOC entry 3382 (class 2606 OID 16482)
-- Name: sede sede_pkey; Type: CONSTRAINT; Schema: public; Owner: magdalena
--

ALTER TABLE ONLY public.sede
    ADD CONSTRAINT sede_pkey PRIMARY KEY (id_sede);


--
-- TOC entry 3391 (class 1259 OID 16561)
-- Name: idx_detalle_item; Type: INDEX; Schema: public; Owner: magdalena
--

CREATE INDEX idx_detalle_item ON public.detalle USING btree (id_item);


--
-- TOC entry 3392 (class 1259 OID 16560)
-- Name: idx_detalle_orden; Type: INDEX; Schema: public; Owner: magdalena
--

CREATE INDEX idx_detalle_orden ON public.detalle USING btree (id_orden);


--
-- TOC entry 3371 (class 1259 OID 16562)
-- Name: idx_item_categoria; Type: INDEX; Schema: public; Owner: magdalena
--

CREATE INDEX idx_item_categoria ON public.item USING btree (id_categoria);


--
-- TOC entry 3383 (class 1259 OID 16559)
-- Name: idx_orden_contacto; Type: INDEX; Schema: public; Owner: magdalena
--

CREATE INDEX idx_orden_contacto ON public.orden USING btree (id_contacto);


--
-- TOC entry 3384 (class 1259 OID 16558)
-- Name: idx_orden_sede; Type: INDEX; Schema: public; Owner: magdalena
--

CREATE INDEX idx_orden_sede ON public.orden USING btree (id_sede);


--
-- TOC entry 3376 (class 1259 OID 16556)
-- Name: idx_sede_ciudad; Type: INDEX; Schema: public; Owner: magdalena
--

CREATE INDEX idx_sede_ciudad ON public.sede USING btree (id_ciudad);


--
-- TOC entry 3377 (class 1259 OID 16557)
-- Name: idx_sede_locacion; Type: INDEX; Schema: public; Owner: magdalena
--

CREATE INDEX idx_sede_locacion ON public.sede USING btree (id_locacion);


--
-- TOC entry 3378 (class 1259 OID 16555)
-- Name: idx_sede_organizacion; Type: INDEX; Schema: public; Owner: magdalena
--

CREATE INDEX idx_sede_organizacion ON public.sede USING btree (id_organizacion);


--
-- TOC entry 3399 (class 2606 OID 16545)
-- Name: detalle detalle_id_item_fkey; Type: FK CONSTRAINT; Schema: public; Owner: magdalena
--

ALTER TABLE ONLY public.detalle
    ADD CONSTRAINT detalle_id_item_fkey FOREIGN KEY (id_item) REFERENCES public.item(id_item);


--
-- TOC entry 3400 (class 2606 OID 16550)
-- Name: detalle detalle_id_operacion_fkey; Type: FK CONSTRAINT; Schema: public; Owner: magdalena
--

ALTER TABLE ONLY public.detalle
    ADD CONSTRAINT detalle_id_operacion_fkey FOREIGN KEY (id_operacion) REFERENCES public.operacion(id_operacion);


--
-- TOC entry 3401 (class 2606 OID 16540)
-- Name: detalle detalle_id_orden_fkey; Type: FK CONSTRAINT; Schema: public; Owner: magdalena
--

ALTER TABLE ONLY public.detalle
    ADD CONSTRAINT detalle_id_orden_fkey FOREIGN KEY (id_orden) REFERENCES public.orden(id_orden) ON DELETE CASCADE;


--
-- TOC entry 3393 (class 2606 OID 16467)
-- Name: item item_id_categoria_fkey; Type: FK CONSTRAINT; Schema: public; Owner: magdalena
--

ALTER TABLE ONLY public.item
    ADD CONSTRAINT item_id_categoria_fkey FOREIGN KEY (id_categoria) REFERENCES public.categoria(id_categoria);


--
-- TOC entry 3397 (class 2606 OID 16519)
-- Name: orden orden_id_contacto_fkey; Type: FK CONSTRAINT; Schema: public; Owner: magdalena
--

ALTER TABLE ONLY public.orden
    ADD CONSTRAINT orden_id_contacto_fkey FOREIGN KEY (id_contacto) REFERENCES public.contacto(id_contacto);


--
-- TOC entry 3398 (class 2606 OID 16514)
-- Name: orden orden_id_sede_fkey; Type: FK CONSTRAINT; Schema: public; Owner: magdalena
--

ALTER TABLE ONLY public.orden
    ADD CONSTRAINT orden_id_sede_fkey FOREIGN KEY (id_sede) REFERENCES public.sede(id_sede);


--
-- TOC entry 3394 (class 2606 OID 16490)
-- Name: sede sede_id_ciudad_fkey; Type: FK CONSTRAINT; Schema: public; Owner: magdalena
--

ALTER TABLE ONLY public.sede
    ADD CONSTRAINT sede_id_ciudad_fkey FOREIGN KEY (id_ciudad) REFERENCES public.ciudad(id_ciudad);


--
-- TOC entry 3395 (class 2606 OID 16495)
-- Name: sede sede_id_locacion_fkey; Type: FK CONSTRAINT; Schema: public; Owner: magdalena
--

ALTER TABLE ONLY public.sede
    ADD CONSTRAINT sede_id_locacion_fkey FOREIGN KEY (id_locacion) REFERENCES public.locacion(id_locacion);


--
-- TOC entry 3396 (class 2606 OID 16485)
-- Name: sede sede_id_organizacion_fkey; Type: FK CONSTRAINT; Schema: public; Owner: magdalena
--

ALTER TABLE ONLY public.sede
    ADD CONSTRAINT sede_id_organizacion_fkey FOREIGN KEY (id_organizacion) REFERENCES public.organizacion(id_organizacion);


-- Completed on 2026-07-05 14:24:13

--
-- PostgreSQL database dump complete
--

\unrestrict a0bJQsVaRsQc9NdZ61GZc2oPmufVsVGniOYljdgPiChKcbu4f56aQlxZunAjkQf

