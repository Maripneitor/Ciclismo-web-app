--
-- PostgreSQL database dump
--

-- Dumped from database version 16.10 (Ubuntu 16.10-0ubuntu0.24.04.1)
-- Dumped by pg_dump version 17.5

-- Started on 2025-10-20 16:31:11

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

--
-- TOC entry 905 (class 1247 OID 41264)
-- Name: enum_eventos_estado; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public.enum_eventos_estado AS ENUM (
    'Próximo',
    'En Curso',
    'Finalizado'
);


ALTER TYPE public.enum_eventos_estado OWNER TO postgres;

--
-- TOC entry 902 (class 1247 OID 41256)
-- Name: enum_usuarios_rol; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public.enum_usuarios_rol AS ENUM (
    'usuario',
    'organizador',
    'admin'
);


ALTER TYPE public.enum_usuarios_rol OWNER TO postgres;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 229 (class 1259 OID 41106)
-- Name: categorias_evento; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.categorias_evento (
    categoria_id integer NOT NULL,
    evento_id integer NOT NULL,
    nombre character varying(100) NOT NULL,
    descripcion text,
    cuota_categoria numeric(10,2),
    maximo_participantes_categoria integer,
    punto_control_final_id integer NOT NULL
);


ALTER TABLE public.categorias_evento OWNER TO postgres;

--
-- TOC entry 228 (class 1259 OID 41105)
-- Name: categorias_evento_categoria_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.categorias_evento_categoria_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.categorias_evento_categoria_id_seq OWNER TO postgres;

--
-- TOC entry 3573 (class 0 OID 0)
-- Dependencies: 228
-- Name: categorias_evento_categoria_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.categorias_evento_categoria_id_seq OWNED BY public.categorias_evento.categoria_id;


--
-- TOC entry 241 (class 1259 OID 57434)
-- Name: categories_evento; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.categories_evento (
    categoria_id integer NOT NULL,
    evento_id integer NOT NULL,
    nombre character varying(100) NOT NULL,
    descripcion text,
    cuota_categoria numeric(10,2),
    maximo_participantes_categoria integer,
    punto_control_final_id integer
);


ALTER TABLE public.categories_evento OWNER TO postgres;

--
-- TOC entry 240 (class 1259 OID 57433)
-- Name: categories_evento_categoria_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.categories_evento_categoria_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.categories_evento_categoria_id_seq OWNER TO postgres;

--
-- TOC entry 3574 (class 0 OID 0)
-- Dependencies: 240
-- Name: categories_evento_categoria_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.categories_evento_categoria_id_seq OWNED BY public.categories_evento.categoria_id;


--
-- TOC entry 220 (class 1259 OID 41061)
-- Name: equipos; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.equipos (
    equipo_id integer NOT NULL,
    nombre character varying(100) NOT NULL,
    capitan_usuario_id integer NOT NULL,
    enlace_invitacion character varying(255),
    fecha_creacion timestamp with time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.equipos OWNER TO postgres;

--
-- TOC entry 219 (class 1259 OID 41060)
-- Name: equipos_equipo_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.equipos_equipo_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.equipos_equipo_id_seq OWNER TO postgres;

--
-- TOC entry 3575 (class 0 OID 0)
-- Dependencies: 219
-- Name: equipos_equipo_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.equipos_equipo_id_seq OWNED BY public.equipos.equipo_id;


--
-- TOC entry 223 (class 1259 OID 41080)
-- Name: eventos; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.eventos (
    evento_id integer NOT NULL,
    organizador_id integer NOT NULL,
    nombre character varying(150) NOT NULL,
    fecha timestamp with time zone NOT NULL,
    descripcion text,
    estado character varying(20) NOT NULL,
    cuota_inscripcion numeric(10,2) DEFAULT 0.00 NOT NULL,
    maximo_participantes integer,
    maximo_miembros_por_equipo integer,
    permite_union_a_equipos boolean DEFAULT true,
    tipo character varying(50),
    CONSTRAINT eventos_estado_check CHECK (((estado)::text = ANY ((ARRAY['Próximo'::character varying, 'En Curso'::character varying, 'Finalizado'::character varying])::text[])))
);


ALTER TABLE public.eventos OWNER TO postgres;

--
-- TOC entry 222 (class 1259 OID 41079)
-- Name: eventos_evento_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.eventos_evento_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.eventos_evento_id_seq OWNER TO postgres;

--
-- TOC entry 3576 (class 0 OID 0)
-- Dependencies: 222
-- Name: eventos_evento_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.eventos_evento_id_seq OWNED BY public.eventos.evento_id;


--
-- TOC entry 233 (class 1259 OID 41123)
-- Name: inscripciones; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.inscripciones (
    inscripcion_id integer NOT NULL,
    usuario_id integer NOT NULL,
    evento_id integer NOT NULL,
    categoria_id integer NOT NULL,
    talla_playera_id integer NOT NULL,
    equipo_id integer,
    fecha_inscripcion timestamp with time zone DEFAULT CURRENT_TIMESTAMP,
    numero_dorsal integer NOT NULL,
    alias_dorsal character varying(3) NOT NULL,
    numero_telefono character varying(20),
    fecha_nacimiento date,
    genero character varying(50),
    nombre_contacto_emergencia character varying(100),
    telefono_contacto_emergencia character varying(20),
    url_identificacion text,
    estado character varying(20) DEFAULT 'Pendiente'::character varying,
    CONSTRAINT inscripciones_estado_check CHECK (((estado)::text = ANY ((ARRAY['Pendiente'::character varying, 'Confirmada'::character varying, 'Cancelada'::character varying])::text[])))
);


ALTER TABLE public.inscripciones OWNER TO postgres;

--
-- TOC entry 232 (class 1259 OID 41122)
-- Name: inscripciones_inscripcion_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.inscripciones_inscripcion_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.inscripciones_inscripcion_id_seq OWNER TO postgres;

--
-- TOC entry 3577 (class 0 OID 0)
-- Dependencies: 232
-- Name: inscripciones_inscripcion_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.inscripciones_inscripcion_id_seq OWNED BY public.inscripciones.inscripcion_id;


--
-- TOC entry 221 (class 1259 OID 41072)
-- Name: miembros_equipos; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.miembros_equipos (
    equipo_id integer NOT NULL,
    usuario_id integer NOT NULL
);


ALTER TABLE public.miembros_equipos OWNER TO postgres;

--
-- TOC entry 235 (class 1259 OID 41137)
-- Name: pagos; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.pagos (
    pago_id integer NOT NULL,
    inscripcion_id integer NOT NULL,
    fecha_pago date,
    numero_referencia character varying(100),
    url_comprobante text,
    estado character varying(20) NOT NULL,
    CONSTRAINT pagos_estado_check CHECK (((estado)::text = ANY ((ARRAY['Pendiente'::character varying, 'Aprobado'::character varying, 'Rechazado'::character varying])::text[])))
);


ALTER TABLE public.pagos OWNER TO postgres;

--
-- TOC entry 234 (class 1259 OID 41136)
-- Name: pagos_pago_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.pagos_pago_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.pagos_pago_id_seq OWNER TO postgres;

--
-- TOC entry 3578 (class 0 OID 0)
-- Dependencies: 234
-- Name: pagos_pago_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.pagos_pago_id_seq OWNED BY public.pagos.pago_id;


--
-- TOC entry 227 (class 1259 OID 41099)
-- Name: puntos_de_control; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.puntos_de_control (
    punto_control_id integer NOT NULL,
    ruta_id integer NOT NULL,
    nombre character varying(100) NOT NULL,
    orden integer NOT NULL
);


ALTER TABLE public.puntos_de_control OWNER TO postgres;

--
-- TOC entry 226 (class 1259 OID 41098)
-- Name: puntos_de_control_punto_control_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.puntos_de_control_punto_control_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.puntos_de_control_punto_control_id_seq OWNER TO postgres;

--
-- TOC entry 3579 (class 0 OID 0)
-- Dependencies: 226
-- Name: puntos_de_control_punto_control_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.puntos_de_control_punto_control_id_seq OWNED BY public.puntos_de_control.punto_control_id;


--
-- TOC entry 239 (class 1259 OID 41156)
-- Name: resultados_carrera; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.resultados_carrera (
    resultado_id integer NOT NULL,
    inscripcion_id integer NOT NULL,
    posicion_general integer,
    posicion_categoria integer,
    tiempo_total interval,
    estado character varying(20) NOT NULL,
    CONSTRAINT resultados_carrera_estado_check CHECK (((estado)::text = ANY ((ARRAY['Finalizó'::character varying, 'DNF'::character varying, 'DSQ'::character varying])::text[])))
);


ALTER TABLE public.resultados_carrera OWNER TO postgres;

--
-- TOC entry 238 (class 1259 OID 41155)
-- Name: resultados_carrera_resultado_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.resultados_carrera_resultado_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.resultados_carrera_resultado_id_seq OWNER TO postgres;

--
-- TOC entry 3580 (class 0 OID 0)
-- Dependencies: 238
-- Name: resultados_carrera_resultado_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.resultados_carrera_resultado_id_seq OWNED BY public.resultados_carrera.resultado_id;


--
-- TOC entry 225 (class 1259 OID 41092)
-- Name: rutas; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.rutas (
    ruta_id integer NOT NULL,
    evento_id integer NOT NULL,
    nombre character varying(100) NOT NULL,
    distancia_km numeric(6,2)
);


ALTER TABLE public.rutas OWNER TO postgres;

--
-- TOC entry 224 (class 1259 OID 41091)
-- Name: rutas_ruta_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.rutas_ruta_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.rutas_ruta_id_seq OWNER TO postgres;

--
-- TOC entry 3581 (class 0 OID 0)
-- Dependencies: 224
-- Name: rutas_ruta_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.rutas_ruta_id_seq OWNED BY public.rutas.ruta_id;


--
-- TOC entry 231 (class 1259 OID 41115)
-- Name: tallas_playera_evento; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.tallas_playera_evento (
    talla_id integer NOT NULL,
    evento_id integer NOT NULL,
    nombre_talla character varying(10) NOT NULL,
    disponibles integer NOT NULL,
    CONSTRAINT tallas_playera_evento_disponibles_check CHECK ((disponibles >= 0))
);


ALTER TABLE public.tallas_playera_evento OWNER TO postgres;

--
-- TOC entry 230 (class 1259 OID 41114)
-- Name: tallas_playera_evento_talla_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.tallas_playera_evento_talla_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.tallas_playera_evento_talla_id_seq OWNER TO postgres;

--
-- TOC entry 3582 (class 0 OID 0)
-- Dependencies: 230
-- Name: tallas_playera_evento_talla_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.tallas_playera_evento_talla_id_seq OWNED BY public.tallas_playera_evento.talla_id;


--
-- TOC entry 237 (class 1259 OID 41149)
-- Name: tiempos_carrera; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.tiempos_carrera (
    tiempo_id integer NOT NULL,
    inscripcion_id integer NOT NULL,
    punto_control_id integer NOT NULL,
    marca_de_tiempo timestamp with time zone NOT NULL
);


ALTER TABLE public.tiempos_carrera OWNER TO postgres;

--
-- TOC entry 236 (class 1259 OID 41148)
-- Name: tiempos_carrera_tiempo_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.tiempos_carrera_tiempo_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.tiempos_carrera_tiempo_id_seq OWNER TO postgres;

--
-- TOC entry 3583 (class 0 OID 0)
-- Dependencies: 236
-- Name: tiempos_carrera_tiempo_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.tiempos_carrera_tiempo_id_seq OWNED BY public.tiempos_carrera.tiempo_id;


--
-- TOC entry 218 (class 1259 OID 41049)
-- Name: usuarios; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.usuarios (
    usuario_id integer NOT NULL,
    nombre_completo character varying(100) NOT NULL,
    email character varying(100) NOT NULL,
    contrasena character varying(255) NOT NULL,
    rol character varying(20) NOT NULL,
    fecha_creacion timestamp with time zone DEFAULT CURRENT_TIMESTAMP,
    puede_crear_equipo boolean DEFAULT false,
    telefono character varying(20),
    CONSTRAINT usuarios_rol_check CHECK (((rol)::text = ANY ((ARRAY['usuario'::character varying, 'organizador'::character varying, 'admin'::character varying])::text[])))
);


ALTER TABLE public.usuarios OWNER TO postgres;

--
-- TOC entry 217 (class 1259 OID 41048)
-- Name: usuarios_usuario_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.usuarios_usuario_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.usuarios_usuario_id_seq OWNER TO postgres;

--
-- TOC entry 3584 (class 0 OID 0)
-- Dependencies: 217
-- Name: usuarios_usuario_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.usuarios_usuario_id_seq OWNED BY public.usuarios.usuario_id;


--
-- TOC entry 3324 (class 2604 OID 41109)
-- Name: categorias_evento categoria_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.categorias_evento ALTER COLUMN categoria_id SET DEFAULT nextval('public.categorias_evento_categoria_id_seq'::regclass);


--
-- TOC entry 3332 (class 2604 OID 57437)
-- Name: categories_evento categoria_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.categories_evento ALTER COLUMN categoria_id SET DEFAULT nextval('public.categories_evento_categoria_id_seq'::regclass);


--
-- TOC entry 3317 (class 2604 OID 41064)
-- Name: equipos equipo_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.equipos ALTER COLUMN equipo_id SET DEFAULT nextval('public.equipos_equipo_id_seq'::regclass);


--
-- TOC entry 3319 (class 2604 OID 41083)
-- Name: eventos evento_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.eventos ALTER COLUMN evento_id SET DEFAULT nextval('public.eventos_evento_id_seq'::regclass);


--
-- TOC entry 3326 (class 2604 OID 41126)
-- Name: inscripciones inscripcion_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.inscripciones ALTER COLUMN inscripcion_id SET DEFAULT nextval('public.inscripciones_inscripcion_id_seq'::regclass);


--
-- TOC entry 3329 (class 2604 OID 41140)
-- Name: pagos pago_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.pagos ALTER COLUMN pago_id SET DEFAULT nextval('public.pagos_pago_id_seq'::regclass);


--
-- TOC entry 3323 (class 2604 OID 41102)
-- Name: puntos_de_control punto_control_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.puntos_de_control ALTER COLUMN punto_control_id SET DEFAULT nextval('public.puntos_de_control_punto_control_id_seq'::regclass);


--
-- TOC entry 3331 (class 2604 OID 41159)
-- Name: resultados_carrera resultado_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.resultados_carrera ALTER COLUMN resultado_id SET DEFAULT nextval('public.resultados_carrera_resultado_id_seq'::regclass);


--
-- TOC entry 3322 (class 2604 OID 41095)
-- Name: rutas ruta_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.rutas ALTER COLUMN ruta_id SET DEFAULT nextval('public.rutas_ruta_id_seq'::regclass);


--
-- TOC entry 3325 (class 2604 OID 41118)
-- Name: tallas_playera_evento talla_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tallas_playera_evento ALTER COLUMN talla_id SET DEFAULT nextval('public.tallas_playera_evento_talla_id_seq'::regclass);


--
-- TOC entry 3330 (class 2604 OID 41152)
-- Name: tiempos_carrera tiempo_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tiempos_carrera ALTER COLUMN tiempo_id SET DEFAULT nextval('public.tiempos_carrera_tiempo_id_seq'::regclass);


--
-- TOC entry 3314 (class 2604 OID 41052)
-- Name: usuarios usuario_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.usuarios ALTER COLUMN usuario_id SET DEFAULT nextval('public.usuarios_usuario_id_seq'::regclass);


--
-- TOC entry 3555 (class 0 OID 41106)
-- Dependencies: 229
-- Data for Name: categorias_evento; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.categorias_evento (categoria_id, evento_id, nombre, descripcion, cuota_categoria, maximo_participantes_categoria, punto_control_final_id) FROM stdin;
\.


--
-- TOC entry 3567 (class 0 OID 57434)
-- Dependencies: 241
-- Data for Name: categories_evento; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.categories_evento (categoria_id, evento_id, nombre, descripcion, cuota_categoria, maximo_participantes_categoria, punto_control_final_id) FROM stdin;
\.


--
-- TOC entry 3546 (class 0 OID 41061)
-- Dependencies: 220
-- Data for Name: equipos; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.equipos (equipo_id, nombre, capitan_usuario_id, enlace_invitacion, fecha_creacion) FROM stdin;
\.


--
-- TOC entry 3549 (class 0 OID 41080)
-- Dependencies: 223
-- Data for Name: eventos; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.eventos (evento_id, organizador_id, nombre, fecha, descripcion, estado, cuota_inscripcion, maximo_participantes, maximo_miembros_por_equipo, permite_union_a_equipos, tipo) FROM stdin;
1	1	Gran Fondo Sierra Nevada	2024-02-15 08:00:00-06	Evento de montaña en la sierra nevada	Próximo	50.00	100	\N	t	montaña
2	1	Carrera Nocturna Madrid	2024-02-20 20:00:00-06	Carrera urbana nocturna por el centro de Madrid	Próximo	25.00	50	\N	t	urbano
3	1	Maratón Costa Barcelona	2024-03-10 09:00:00-06	Recorrido costero con vistas al Mediterráneo	Próximo	35.00	80	\N	t	ruta
\.


--
-- TOC entry 3559 (class 0 OID 41123)
-- Dependencies: 233
-- Data for Name: inscripciones; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.inscripciones (inscripcion_id, usuario_id, evento_id, categoria_id, talla_playera_id, equipo_id, fecha_inscripcion, numero_dorsal, alias_dorsal, numero_telefono, fecha_nacimiento, genero, nombre_contacto_emergencia, telefono_contacto_emergencia, url_identificacion, estado) FROM stdin;
\.


--
-- TOC entry 3547 (class 0 OID 41072)
-- Dependencies: 221
-- Data for Name: miembros_equipos; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.miembros_equipos (equipo_id, usuario_id) FROM stdin;
\.


--
-- TOC entry 3561 (class 0 OID 41137)
-- Dependencies: 235
-- Data for Name: pagos; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.pagos (pago_id, inscripcion_id, fecha_pago, numero_referencia, url_comprobante, estado) FROM stdin;
\.


--
-- TOC entry 3553 (class 0 OID 41099)
-- Dependencies: 227
-- Data for Name: puntos_de_control; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.puntos_de_control (punto_control_id, ruta_id, nombre, orden) FROM stdin;
\.


--
-- TOC entry 3565 (class 0 OID 41156)
-- Dependencies: 239
-- Data for Name: resultados_carrera; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.resultados_carrera (resultado_id, inscripcion_id, posicion_general, posicion_categoria, tiempo_total, estado) FROM stdin;
\.


--
-- TOC entry 3551 (class 0 OID 41092)
-- Dependencies: 225
-- Data for Name: rutas; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.rutas (ruta_id, evento_id, nombre, distancia_km) FROM stdin;
\.


--
-- TOC entry 3557 (class 0 OID 41115)
-- Dependencies: 231
-- Data for Name: tallas_playera_evento; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.tallas_playera_evento (talla_id, evento_id, nombre_talla, disponibles) FROM stdin;
\.


--
-- TOC entry 3563 (class 0 OID 41149)
-- Dependencies: 237
-- Data for Name: tiempos_carrera; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.tiempos_carrera (tiempo_id, inscripcion_id, punto_control_id, marca_de_tiempo) FROM stdin;
\.


--
-- TOC entry 3544 (class 0 OID 41049)
-- Dependencies: 218
-- Data for Name: usuarios; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.usuarios (usuario_id, nombre_completo, email, contrasena, rol, fecha_creacion, puede_crear_equipo, telefono) FROM stdin;
1	Usuario Test	test@ejemplo.com	$2a$10$mKpHdUqI.l2wd1xQ/WONy.vIcqPYdEJUYomM7yDeRmBzMC57z1wbq	usuario	2025-10-18 00:21:11.249-06	f	\N
2	Josias Martinez de los santos	Josias@gmail.com	$2a$10$5kZZFld/aeQkEmGlu1dXtergAQbG9ow8dx7ro5I/PjgILPonEPJr2	usuario	2025-10-18 00:42:15.437-06	f	\N
3	prueba	admin@ciclismo.com	$2a$10$XWMYjcT7JuO1lxFpKUTRZeZ5bTYRSnMaAitmwTAx6UPLhOySmtNGe	admin	2025-10-18 00:44:26.599-06	t	+34 600 111 222
4	Organizador de Eventos	organizador@ciclismo.com	$2a$10$nvoMl7Up5yIWzcjhekoy5OlMaumWrGVMwX48sWd4CD3pIrY9.JZ8O	organizador	2025-10-18 00:47:54.163-06	t	+34 600 333 444
5	Usuario Regular	usuario@ciclismo.com	$2a$10$zFYFWTKrdZ.nQOgOqEQFzOvXFfl8/ybrDbrDByosD3B3x3fpOcq/6	usuario	2025-10-18 00:47:54.242-06	f	+34 600 555 666
6	marioadmin	admin@test.com	$2a$10$zj6ThyQmiPWTpKEfDDdzZuRGf8NnAWDqU3g4tZ7OwH73BCYlh3hRa	usuario	2025-10-18 17:04:01.302-06	f	\N
7	Erick Gamaliel	mariomoguel09@gmail.com	$2a$10$A.E0kwDnoXwxOsHdJ.Z43OhloYuLmKtyyfM2AjhursCRQQ1raVpki	usuario	2025-10-18 17:05:43.062-06	f	\N
8	Maario Efrain Moguel Hernandez	test@ciclismo.com	$2a$10$7hG54g7XCO.KaNFbAMerwOvP74hhsJKgn0bTkjn/dqF1SFKb1P422	usuario	2025-10-18 17:06:29.735-06	f	\N
\.


--
-- TOC entry 3585 (class 0 OID 0)
-- Dependencies: 228
-- Name: categorias_evento_categoria_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.categorias_evento_categoria_id_seq', 1, false);


--
-- TOC entry 3586 (class 0 OID 0)
-- Dependencies: 240
-- Name: categories_evento_categoria_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.categories_evento_categoria_id_seq', 1, false);


--
-- TOC entry 3587 (class 0 OID 0)
-- Dependencies: 219
-- Name: equipos_equipo_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.equipos_equipo_id_seq', 1, false);


--
-- TOC entry 3588 (class 0 OID 0)
-- Dependencies: 222
-- Name: eventos_evento_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.eventos_evento_id_seq', 3, true);


--
-- TOC entry 3589 (class 0 OID 0)
-- Dependencies: 232
-- Name: inscripciones_inscripcion_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.inscripciones_inscripcion_id_seq', 1, false);


--
-- TOC entry 3590 (class 0 OID 0)
-- Dependencies: 234
-- Name: pagos_pago_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.pagos_pago_id_seq', 1, false);


--
-- TOC entry 3591 (class 0 OID 0)
-- Dependencies: 226
-- Name: puntos_de_control_punto_control_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.puntos_de_control_punto_control_id_seq', 1, false);


--
-- TOC entry 3592 (class 0 OID 0)
-- Dependencies: 238
-- Name: resultados_carrera_resultado_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.resultados_carrera_resultado_id_seq', 1, false);


--
-- TOC entry 3593 (class 0 OID 0)
-- Dependencies: 224
-- Name: rutas_ruta_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.rutas_ruta_id_seq', 1, false);


--
-- TOC entry 3594 (class 0 OID 0)
-- Dependencies: 230
-- Name: tallas_playera_evento_talla_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.tallas_playera_evento_talla_id_seq', 1, false);


--
-- TOC entry 3595 (class 0 OID 0)
-- Dependencies: 236
-- Name: tiempos_carrera_tiempo_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.tiempos_carrera_tiempo_id_seq', 1, false);


--
-- TOC entry 3596 (class 0 OID 0)
-- Dependencies: 217
-- Name: usuarios_usuario_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.usuarios_usuario_id_seq', 8, true);


--
-- TOC entry 3360 (class 2606 OID 41113)
-- Name: categorias_evento categorias_evento_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.categorias_evento
    ADD CONSTRAINT categorias_evento_pkey PRIMARY KEY (categoria_id);


--
-- TOC entry 3380 (class 2606 OID 57441)
-- Name: categories_evento categories_evento_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.categories_evento
    ADD CONSTRAINT categories_evento_pkey PRIMARY KEY (categoria_id);


--
-- TOC entry 3344 (class 2606 OID 41071)
-- Name: equipos equipos_enlace_invitacion_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.equipos
    ADD CONSTRAINT equipos_enlace_invitacion_key UNIQUE (enlace_invitacion);


--
-- TOC entry 3346 (class 2606 OID 41069)
-- Name: equipos equipos_nombre_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.equipos
    ADD CONSTRAINT equipos_nombre_key UNIQUE (nombre);


--
-- TOC entry 3348 (class 2606 OID 41067)
-- Name: equipos equipos_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.equipos
    ADD CONSTRAINT equipos_pkey PRIMARY KEY (equipo_id);


--
-- TOC entry 3354 (class 2606 OID 41090)
-- Name: eventos eventos_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.eventos
    ADD CONSTRAINT eventos_pkey PRIMARY KEY (evento_id);


--
-- TOC entry 3364 (class 2606 OID 41135)
-- Name: inscripciones inscripciones_evento_id_alias_dorsal_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.inscripciones
    ADD CONSTRAINT inscripciones_evento_id_alias_dorsal_key UNIQUE (evento_id, alias_dorsal);


--
-- TOC entry 3366 (class 2606 OID 41133)
-- Name: inscripciones inscripciones_evento_id_numero_dorsal_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.inscripciones
    ADD CONSTRAINT inscripciones_evento_id_numero_dorsal_key UNIQUE (evento_id, numero_dorsal);


--
-- TOC entry 3368 (class 2606 OID 41131)
-- Name: inscripciones inscripciones_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.inscripciones
    ADD CONSTRAINT inscripciones_pkey PRIMARY KEY (inscripcion_id);


--
-- TOC entry 3350 (class 2606 OID 41076)
-- Name: miembros_equipos miembros_equipos_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.miembros_equipos
    ADD CONSTRAINT miembros_equipos_pkey PRIMARY KEY (equipo_id, usuario_id);


--
-- TOC entry 3352 (class 2606 OID 41078)
-- Name: miembros_equipos miembros_equipos_usuario_id_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.miembros_equipos
    ADD CONSTRAINT miembros_equipos_usuario_id_key UNIQUE (usuario_id);


--
-- TOC entry 3370 (class 2606 OID 41147)
-- Name: pagos pagos_inscripcion_id_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.pagos
    ADD CONSTRAINT pagos_inscripcion_id_key UNIQUE (inscripcion_id);


--
-- TOC entry 3372 (class 2606 OID 41145)
-- Name: pagos pagos_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.pagos
    ADD CONSTRAINT pagos_pkey PRIMARY KEY (pago_id);


--
-- TOC entry 3358 (class 2606 OID 41104)
-- Name: puntos_de_control puntos_de_control_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.puntos_de_control
    ADD CONSTRAINT puntos_de_control_pkey PRIMARY KEY (punto_control_id);


--
-- TOC entry 3376 (class 2606 OID 41164)
-- Name: resultados_carrera resultados_carrera_inscripcion_id_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.resultados_carrera
    ADD CONSTRAINT resultados_carrera_inscripcion_id_key UNIQUE (inscripcion_id);


--
-- TOC entry 3378 (class 2606 OID 41162)
-- Name: resultados_carrera resultados_carrera_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.resultados_carrera
    ADD CONSTRAINT resultados_carrera_pkey PRIMARY KEY (resultado_id);


--
-- TOC entry 3356 (class 2606 OID 41097)
-- Name: rutas rutas_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.rutas
    ADD CONSTRAINT rutas_pkey PRIMARY KEY (ruta_id);


--
-- TOC entry 3362 (class 2606 OID 41121)
-- Name: tallas_playera_evento tallas_playera_evento_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tallas_playera_evento
    ADD CONSTRAINT tallas_playera_evento_pkey PRIMARY KEY (talla_id);


--
-- TOC entry 3374 (class 2606 OID 41154)
-- Name: tiempos_carrera tiempos_carrera_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tiempos_carrera
    ADD CONSTRAINT tiempos_carrera_pkey PRIMARY KEY (tiempo_id);


--
-- TOC entry 3340 (class 2606 OID 41059)
-- Name: usuarios usuarios_email_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.usuarios
    ADD CONSTRAINT usuarios_email_key UNIQUE (email);


--
-- TOC entry 3342 (class 2606 OID 41057)
-- Name: usuarios usuarios_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.usuarios
    ADD CONSTRAINT usuarios_pkey PRIMARY KEY (usuario_id);


--
-- TOC entry 3399 (class 2606 OID 57442)
-- Name: categories_evento categories_evento_evento_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.categories_evento
    ADD CONSTRAINT categories_evento_evento_id_fkey FOREIGN KEY (evento_id) REFERENCES public.eventos(evento_id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- TOC entry 3381 (class 2606 OID 41165)
-- Name: equipos fk_capitan_usuario; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.equipos
    ADD CONSTRAINT fk_capitan_usuario FOREIGN KEY (capitan_usuario_id) REFERENCES public.usuarios(usuario_id);


--
-- TOC entry 3390 (class 2606 OID 41220)
-- Name: inscripciones fk_categoria_id; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.inscripciones
    ADD CONSTRAINT fk_categoria_id FOREIGN KEY (categoria_id) REFERENCES public.categorias_evento(categoria_id);


--
-- TOC entry 3382 (class 2606 OID 41170)
-- Name: miembros_equipos fk_equipo_id; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.miembros_equipos
    ADD CONSTRAINT fk_equipo_id FOREIGN KEY (equipo_id) REFERENCES public.equipos(equipo_id);


--
-- TOC entry 3391 (class 2606 OID 41230)
-- Name: inscripciones fk_equipo_id; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.inscripciones
    ADD CONSTRAINT fk_equipo_id FOREIGN KEY (equipo_id) REFERENCES public.equipos(equipo_id);


--
-- TOC entry 3385 (class 2606 OID 41185)
-- Name: rutas fk_evento_id; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.rutas
    ADD CONSTRAINT fk_evento_id FOREIGN KEY (evento_id) REFERENCES public.eventos(evento_id);


--
-- TOC entry 3387 (class 2606 OID 41195)
-- Name: categorias_evento fk_evento_id; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.categorias_evento
    ADD CONSTRAINT fk_evento_id FOREIGN KEY (evento_id) REFERENCES public.eventos(evento_id);


--
-- TOC entry 3389 (class 2606 OID 41205)
-- Name: tallas_playera_evento fk_evento_id; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tallas_playera_evento
    ADD CONSTRAINT fk_evento_id FOREIGN KEY (evento_id) REFERENCES public.eventos(evento_id);


--
-- TOC entry 3392 (class 2606 OID 41215)
-- Name: inscripciones fk_evento_id; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.inscripciones
    ADD CONSTRAINT fk_evento_id FOREIGN KEY (evento_id) REFERENCES public.eventos(evento_id);


--
-- TOC entry 3395 (class 2606 OID 41235)
-- Name: pagos fk_inscripcion_id; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.pagos
    ADD CONSTRAINT fk_inscripcion_id FOREIGN KEY (inscripcion_id) REFERENCES public.inscripciones(inscripcion_id);


--
-- TOC entry 3396 (class 2606 OID 41240)
-- Name: tiempos_carrera fk_inscripcion_id; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tiempos_carrera
    ADD CONSTRAINT fk_inscripcion_id FOREIGN KEY (inscripcion_id) REFERENCES public.inscripciones(inscripcion_id);


--
-- TOC entry 3398 (class 2606 OID 41250)
-- Name: resultados_carrera fk_inscripcion_id; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.resultados_carrera
    ADD CONSTRAINT fk_inscripcion_id FOREIGN KEY (inscripcion_id) REFERENCES public.inscripciones(inscripcion_id);


--
-- TOC entry 3384 (class 2606 OID 41180)
-- Name: eventos fk_organizador_usuario; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.eventos
    ADD CONSTRAINT fk_organizador_usuario FOREIGN KEY (organizador_id) REFERENCES public.usuarios(usuario_id);


--
-- TOC entry 3388 (class 2606 OID 41200)
-- Name: categorias_evento fk_punto_control_final; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.categorias_evento
    ADD CONSTRAINT fk_punto_control_final FOREIGN KEY (punto_control_final_id) REFERENCES public.puntos_de_control(punto_control_id);


--
-- TOC entry 3397 (class 2606 OID 41245)
-- Name: tiempos_carrera fk_punto_control_id; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tiempos_carrera
    ADD CONSTRAINT fk_punto_control_id FOREIGN KEY (punto_control_id) REFERENCES public.puntos_de_control(punto_control_id);


--
-- TOC entry 3386 (class 2606 OID 41190)
-- Name: puntos_de_control fk_ruta_id; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.puntos_de_control
    ADD CONSTRAINT fk_ruta_id FOREIGN KEY (ruta_id) REFERENCES public.rutas(ruta_id);


--
-- TOC entry 3393 (class 2606 OID 41225)
-- Name: inscripciones fk_talla_playera_id; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.inscripciones
    ADD CONSTRAINT fk_talla_playera_id FOREIGN KEY (talla_playera_id) REFERENCES public.tallas_playera_evento(talla_id);


--
-- TOC entry 3383 (class 2606 OID 41175)
-- Name: miembros_equipos fk_usuario_id; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.miembros_equipos
    ADD CONSTRAINT fk_usuario_id FOREIGN KEY (usuario_id) REFERENCES public.usuarios(usuario_id);


--
-- TOC entry 3394 (class 2606 OID 41210)
-- Name: inscripciones fk_usuario_id; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.inscripciones
    ADD CONSTRAINT fk_usuario_id FOREIGN KEY (usuario_id) REFERENCES public.usuarios(usuario_id);


-- Completed on 2025-10-20 16:31:11

--
-- PostgreSQL database dump complete
--

