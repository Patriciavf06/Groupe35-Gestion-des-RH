--
-- PostgreSQL database dump
--

\restrict ebneq4XaWtlsfY4GFeowIjTD0zcge5uqMtIOYeYaFzvJgxm3U8jt0jla5khQHKS

-- Dumped from database version 18.4
-- Dumped by pg_dump version 18.4

-- Started on 2026-12-06 00:15:31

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
-- TOC entry 234 (class 1259 OID 65692)
-- Name: besoin_personnel; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.besoin_personnel (
    id_besoin integer NOT NULL,
    id_responsable integer NOT NULL,
    poste character varying(100) NOT NULL,
    nb_postes integer DEFAULT 1 NOT NULL,
    justification text NOT NULL,
    priorite character varying(20) NOT NULL,
    date_analyse date NOT NULL,
    statut character varying(20) DEFAULT 'en attente'::character varying NOT NULL,
    CONSTRAINT besoin_personnel_nb_postes_check CHECK ((nb_postes > 0)),
    CONSTRAINT besoin_personnel_statut_check CHECK (((statut)::text = ANY ((ARRAY['en attente'::character varying, 'validé'::character varying, 'rejeté'::character varying])::text[])))
);


ALTER TABLE public.besoin_personnel OWNER TO postgres;

--
-- TOC entry 233 (class 1259 OID 65691)
-- Name: besoin_personnel_id_besoin_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.besoin_personnel_id_besoin_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.besoin_personnel_id_besoin_seq OWNER TO postgres;

--
-- TOC entry 5186 (class 0 OID 0)
-- Dependencies: 233
-- Name: besoin_personnel_id_besoin_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.besoin_personnel_id_besoin_seq OWNED BY public.besoin_personnel.id_besoin;


--
-- TOC entry 250 (class 1259 OID 65906)
-- Name: bulletin_paie; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.bulletin_paie (
    id_bulletin integer NOT NULL,
    id_responsable integer NOT NULL,
    id_employe integer NOT NULL,
    id_periode integer NOT NULL,
    salaire_brut numeric(12,2) NOT NULL,
    total_primes numeric(12,2) DEFAULT 0 NOT NULL,
    total_retenues numeric(12,2) DEFAULT 0 NOT NULL,
    montant_heures_sup numeric(12,2) DEFAULT 0 NOT NULL,
    cotisations numeric(12,2) DEFAULT 0 NOT NULL,
    salaire_net numeric(12,2) DEFAULT 0 NOT NULL,
    statut character varying(20) DEFAULT 'brouillon'::character varying NOT NULL,
    date_validation date,
    CONSTRAINT bulletin_paie_statut_check CHECK (((statut)::text = ANY ((ARRAY['brouillon'::character varying, 'validé'::character varying])::text[])))
);


ALTER TABLE public.bulletin_paie OWNER TO postgres;

--
-- TOC entry 249 (class 1259 OID 65905)
-- Name: bulletin_paie_id_bulletin_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.bulletin_paie_id_bulletin_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.bulletin_paie_id_bulletin_seq OWNER TO postgres;

--
-- TOC entry 5187 (class 0 OID 0)
-- Dependencies: 249
-- Name: bulletin_paie_id_bulletin_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.bulletin_paie_id_bulletin_seq OWNED BY public.bulletin_paie.id_bulletin;


--
-- TOC entry 227 (class 1259 OID 65594)
-- Name: candidat; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.candidat (
    id_candidat integer NOT NULL,
    nom character varying(100) NOT NULL,
    prenom character varying(100) NOT NULL,
    email character varying(254) NOT NULL,
    telephone character varying(20) NOT NULL,
    cv character varying(255)
);


ALTER TABLE public.candidat OWNER TO postgres;

--
-- TOC entry 226 (class 1259 OID 65593)
-- Name: candidat_id_candidat_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.candidat_id_candidat_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.candidat_id_candidat_seq OWNER TO postgres;

--
-- TOC entry 5188 (class 0 OID 0)
-- Dependencies: 226
-- Name: candidat_id_candidat_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.candidat_id_candidat_seq OWNED BY public.candidat.id_candidat;


--
-- TOC entry 238 (class 1259 OID 65749)
-- Name: candidature; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.candidature (
    id_candidature integer NOT NULL,
    id_offre integer NOT NULL,
    id_candidat integer NOT NULL,
    id_responsable integer,
    date_depot date DEFAULT CURRENT_DATE NOT NULL,
    lettre_motivation text,
    statut character varying(20) DEFAULT 'déposée'::character varying NOT NULL,
    CONSTRAINT candidature_statut_check CHECK (((statut)::text = ANY ((ARRAY['déposée'::character varying, 'acceptée'::character varying, 'refusée'::character varying])::text[])))
);


ALTER TABLE public.candidature OWNER TO postgres;

--
-- TOC entry 237 (class 1259 OID 65748)
-- Name: candidature_id_candidature_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.candidature_id_candidature_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.candidature_id_candidature_seq OWNER TO postgres;

--
-- TOC entry 5189 (class 0 OID 0)
-- Dependencies: 237
-- Name: candidature_id_candidature_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.candidature_id_candidature_seq OWNED BY public.candidature.id_candidature;


--
-- TOC entry 232 (class 1259 OID 65667)
-- Name: compte; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.compte (
    id_compte integer NOT NULL,
    id_employe integer NOT NULL,
    login character varying(50) NOT NULL,
    mot_de_passe_hash character varying(128) NOT NULL,
    statut character varying(20) DEFAULT 'actif'::character varying NOT NULL,
    date_creation date DEFAULT CURRENT_DATE NOT NULL,
    CONSTRAINT compte_statut_check CHECK (((statut)::text = ANY ((ARRAY['actif'::character varying, 'désactivé'::character varying])::text[])))
);


ALTER TABLE public.compte OWNER TO postgres;

--
-- TOC entry 231 (class 1259 OID 65666)
-- Name: compte_id_compte_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.compte_id_compte_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.compte_id_compte_seq OWNER TO postgres;

--
-- TOC entry 5190 (class 0 OID 0)
-- Dependencies: 231
-- Name: compte_id_compte_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.compte_id_compte_seq OWNED BY public.compte.id_compte;


--
-- TOC entry 242 (class 1259 OID 65810)
-- Name: contrat; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.contrat (
    id_contrat integer NOT NULL,
    id_responsable integer NOT NULL,
    id_employe integer NOT NULL,
    type character varying(20) NOT NULL,
    date_debut date NOT NULL,
    date_fin date,
    salaire numeric(12,2) NOT NULL,
    statut character varying(20) DEFAULT 'actif'::character varying NOT NULL,
    CONSTRAINT contrat_check CHECK (((date_fin IS NULL) OR (date_fin >= date_debut))),
    CONSTRAINT contrat_salaire_check CHECK ((salaire >= (0)::numeric)),
    CONSTRAINT contrat_statut_check CHECK (((statut)::text = ANY ((ARRAY['actif'::character varying, 'renouvelé'::character varying, 'résilié'::character varying])::text[])))
);


ALTER TABLE public.contrat OWNER TO postgres;

--
-- TOC entry 241 (class 1259 OID 65809)
-- Name: contrat_id_contrat_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.contrat_id_contrat_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.contrat_id_contrat_seq OWNER TO postgres;

--
-- TOC entry 5191 (class 0 OID 0)
-- Dependencies: 241
-- Name: contrat_id_contrat_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.contrat_id_contrat_seq OWNED BY public.contrat.id_contrat;


--
-- TOC entry 222 (class 1259 OID 65557)
-- Name: droit_acces; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.droit_acces (
    id_droit integer NOT NULL,
    code character varying(50) NOT NULL,
    description character varying(255)
);


ALTER TABLE public.droit_acces OWNER TO postgres;

--
-- TOC entry 221 (class 1259 OID 65556)
-- Name: droit_acces_id_droit_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.droit_acces_id_droit_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.droit_acces_id_droit_seq OWNER TO postgres;

--
-- TOC entry 5192 (class 0 OID 0)
-- Dependencies: 221
-- Name: droit_acces_id_droit_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.droit_acces_id_droit_seq OWNED BY public.droit_acces.id_droit;


--
-- TOC entry 252 (class 1259 OID 65948)
-- Name: element_paie; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.element_paie (
    id_element integer NOT NULL,
    id_bulletin integer NOT NULL,
    libelle character varying(150) NOT NULL,
    type character varying(20) NOT NULL,
    montant numeric(12,2) NOT NULL
);


ALTER TABLE public.element_paie OWNER TO postgres;

--
-- TOC entry 251 (class 1259 OID 65947)
-- Name: element_paie_id_element_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.element_paie_id_element_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.element_paie_id_element_seq OWNER TO postgres;

--
-- TOC entry 5193 (class 0 OID 0)
-- Dependencies: 251
-- Name: element_paie_id_element_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.element_paie_id_element_seq OWNED BY public.element_paie.id_element;


--
-- TOC entry 229 (class 1259 OID 65610)
-- Name: employe; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.employe (
    id_employe integer NOT NULL,
    matricule character varying(20) NOT NULL,
    nom character varying(100) NOT NULL,
    prenom character varying(100) NOT NULL,
    email character varying(254) NOT NULL,
    telephone character varying(20) NOT NULL,
    poste character varying(100) NOT NULL,
    date_embauche date NOT NULL,
    salaire_base numeric(12,2) NOT NULL,
    id_service integer,
    id_role integer,
    id_candidat integer,
    CONSTRAINT employe_salaire_base_check CHECK ((salaire_base >= (0)::numeric))
);


ALTER TABLE public.employe OWNER TO postgres;

--
-- TOC entry 228 (class 1259 OID 65609)
-- Name: employe_id_employe_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.employe_id_employe_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.employe_id_employe_seq OWNER TO postgres;

--
-- TOC entry 5194 (class 0 OID 0)
-- Dependencies: 228
-- Name: employe_id_employe_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.employe_id_employe_seq OWNED BY public.employe.id_employe;


--
-- TOC entry 240 (class 1259 OID 65783)
-- Name: entretien; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.entretien (
    id_entretien integer NOT NULL,
    id_candidature integer NOT NULL,
    id_responsable integer NOT NULL,
    date_entretien date NOT NULL,
    heure time without time zone NOT NULL,
    lieu character varying(150) NOT NULL,
    type character varying(30) NOT NULL,
    resultat character varying(100),
    statut character varying(20) DEFAULT 'planifié'::character varying NOT NULL,
    CONSTRAINT entretien_statut_check CHECK (((statut)::text = ANY ((ARRAY['planifié'::character varying, 'réalisé'::character varying, 'annulé'::character varying])::text[])))
);


ALTER TABLE public.entretien OWNER TO postgres;

--
-- TOC entry 239 (class 1259 OID 65782)
-- Name: entretien_id_entretien_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.entretien_id_entretien_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.entretien_id_entretien_seq OWNER TO postgres;

--
-- TOC entry 5195 (class 0 OID 0)
-- Dependencies: 239
-- Name: entretien_id_entretien_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.entretien_id_entretien_seq OWNED BY public.entretien.id_entretien;


--
-- TOC entry 248 (class 1259 OID 65885)
-- Name: heure_sup; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.heure_sup (
    id_heure_sup integer NOT NULL,
    id_employe integer NOT NULL,
    date date NOT NULL,
    nb_heures numeric(5,2) NOT NULL,
    taux_majoration numeric(4,2) NOT NULL,
    statut character varying(20) DEFAULT 'en attente'::character varying NOT NULL,
    CONSTRAINT heure_sup_nb_heures_check CHECK ((nb_heures > (0)::numeric)),
    CONSTRAINT heure_sup_statut_check CHECK (((statut)::text = ANY ((ARRAY['en attente'::character varying, 'validée'::character varying])::text[])))
);


ALTER TABLE public.heure_sup OWNER TO postgres;

--
-- TOC entry 247 (class 1259 OID 65884)
-- Name: heure_sup_id_heure_sup_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.heure_sup_id_heure_sup_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.heure_sup_id_heure_sup_seq OWNER TO postgres;

--
-- TOC entry 5196 (class 0 OID 0)
-- Dependencies: 247
-- Name: heure_sup_id_heure_sup_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.heure_sup_id_heure_sup_seq OWNED BY public.heure_sup.id_heure_sup;


--
-- TOC entry 236 (class 1259 OID 65718)
-- Name: offre_emploi; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.offre_emploi (
    id_offre integer NOT NULL,
    id_responsable integer NOT NULL,
    id_besoin integer,
    titre character varying(200) NOT NULL,
    description text NOT NULL,
    profil_requis text NOT NULL,
    date_publication date DEFAULT CURRENT_DATE NOT NULL,
    date_limite date NOT NULL,
    statut character varying(20) DEFAULT 'ouverte'::character varying NOT NULL,
    CONSTRAINT offre_emploi_check CHECK ((date_limite >= date_publication)),
    CONSTRAINT offre_emploi_statut_check CHECK (((statut)::text = ANY ((ARRAY['ouverte'::character varying, 'clôturée'::character varying])::text[])))
);


ALTER TABLE public.offre_emploi OWNER TO postgres;

--
-- TOC entry 235 (class 1259 OID 65717)
-- Name: offre_emploi_id_offre_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.offre_emploi_id_offre_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.offre_emploi_id_offre_seq OWNER TO postgres;

--
-- TOC entry 5197 (class 0 OID 0)
-- Dependencies: 235
-- Name: offre_emploi_id_offre_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.offre_emploi_id_offre_seq OWNED BY public.offre_emploi.id_offre;


--
-- TOC entry 246 (class 1259 OID 65866)
-- Name: periode_paie; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.periode_paie (
    id_periode integer NOT NULL,
    mois smallint NOT NULL,
    annee smallint NOT NULL,
    date_debut date NOT NULL,
    date_fin date NOT NULL,
    statut character varying(20) DEFAULT 'ouverte'::character varying NOT NULL,
    CONSTRAINT periode_paie_check CHECK ((date_fin >= date_debut)),
    CONSTRAINT periode_paie_mois_check CHECK (((mois >= 1) AND (mois <= 12))),
    CONSTRAINT periode_paie_statut_check CHECK (((statut)::text = ANY ((ARRAY['ouverte'::character varying, 'clôturée'::character varying])::text[])))
);


ALTER TABLE public.periode_paie OWNER TO postgres;

--
-- TOC entry 245 (class 1259 OID 65865)
-- Name: periode_paie_id_periode_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.periode_paie_id_periode_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.periode_paie_id_periode_seq OWNER TO postgres;

--
-- TOC entry 5198 (class 0 OID 0)
-- Dependencies: 245
-- Name: periode_paie_id_periode_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.periode_paie_id_periode_seq OWNED BY public.periode_paie.id_periode;


--
-- TOC entry 244 (class 1259 OID 65838)
-- Name: permission; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.permission (
    id_permission integer NOT NULL,
    id_employe integer NOT NULL,
    id_responsable integer,
    motif character varying(255) NOT NULL,
    date_demande date DEFAULT CURRENT_DATE NOT NULL,
    date_debut date NOT NULL,
    date_fin date NOT NULL,
    statut character varying(20) DEFAULT 'en attente'::character varying NOT NULL,
    CONSTRAINT permission_check CHECK ((date_fin >= date_debut)),
    CONSTRAINT permission_statut_check CHECK (((statut)::text = ANY ((ARRAY['en attente'::character varying, 'acceptée'::character varying, 'refusée'::character varying])::text[])))
);


ALTER TABLE public.permission OWNER TO postgres;

--
-- TOC entry 243 (class 1259 OID 65837)
-- Name: permission_id_permission_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.permission_id_permission_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.permission_id_permission_seq OWNER TO postgres;

--
-- TOC entry 5199 (class 0 OID 0)
-- Dependencies: 243
-- Name: permission_id_permission_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.permission_id_permission_seq OWNED BY public.permission.id_permission;


--
-- TOC entry 230 (class 1259 OID 65654)
-- Name: responsable_rh; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.responsable_rh (
    id_employe integer NOT NULL,
    date_prise_fonction date NOT NULL
);


ALTER TABLE public.responsable_rh OWNER TO postgres;

--
-- TOC entry 224 (class 1259 OID 65568)
-- Name: role; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.role (
    id_role integer NOT NULL,
    libelle character varying(100) NOT NULL,
    description character varying(255)
);


ALTER TABLE public.role OWNER TO postgres;

--
-- TOC entry 225 (class 1259 OID 65576)
-- Name: role_droit_acces; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.role_droit_acces (
    id_role integer NOT NULL,
    id_droit integer NOT NULL
);


ALTER TABLE public.role_droit_acces OWNER TO postgres;

--
-- TOC entry 223 (class 1259 OID 65567)
-- Name: role_id_role_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.role_id_role_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.role_id_role_seq OWNER TO postgres;

--
-- TOC entry 5200 (class 0 OID 0)
-- Dependencies: 223
-- Name: role_id_role_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.role_id_role_seq OWNED BY public.role.id_role;


--
-- TOC entry 220 (class 1259 OID 65543)
-- Name: service; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.service (
    id_service integer NOT NULL,
    nom character varying(100) NOT NULL,
    description text,
    id_chef integer
);


ALTER TABLE public.service OWNER TO postgres;

--
-- TOC entry 219 (class 1259 OID 65542)
-- Name: service_id_service_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.service_id_service_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.service_id_service_seq OWNER TO postgres;

--
-- TOC entry 5201 (class 0 OID 0)
-- Dependencies: 219
-- Name: service_id_service_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.service_id_service_seq OWNED BY public.service.id_service;


--
-- TOC entry 254 (class 1259 OID 65965)
-- Name: tableau_de_bord; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.tableau_de_bord (
    id_tableau integer NOT NULL,
    nb_employes integer DEFAULT 0 NOT NULL,
    nb_candidatures integer DEFAULT 0 NOT NULL,
    nb_permissions_en_attente integer DEFAULT 0 NOT NULL,
    masse_salariale numeric(14,2) DEFAULT 0 NOT NULL,
    date_actualisation timestamp without time zone DEFAULT now() NOT NULL,
    id_responsable integer NOT NULL
);


ALTER TABLE public.tableau_de_bord OWNER TO postgres;

--
-- TOC entry 253 (class 1259 OID 65964)
-- Name: tableau_de_bord_id_tableau_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.tableau_de_bord_id_tableau_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.tableau_de_bord_id_tableau_seq OWNER TO postgres;

--
-- TOC entry 5202 (class 0 OID 0)
-- Dependencies: 253
-- Name: tableau_de_bord_id_tableau_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.tableau_de_bord_id_tableau_seq OWNED BY public.tableau_de_bord.id_tableau;


--
-- TOC entry 4851 (class 2604 OID 65695)
-- Name: besoin_personnel id_besoin; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.besoin_personnel ALTER COLUMN id_besoin SET DEFAULT nextval('public.besoin_personnel_id_besoin_seq'::regclass);


--
-- TOC entry 4871 (class 2604 OID 65909)
-- Name: bulletin_paie id_bulletin; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.bulletin_paie ALTER COLUMN id_bulletin SET DEFAULT nextval('public.bulletin_paie_id_bulletin_seq'::regclass);


--
-- TOC entry 4846 (class 2604 OID 65597)
-- Name: candidat id_candidat; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.candidat ALTER COLUMN id_candidat SET DEFAULT nextval('public.candidat_id_candidat_seq'::regclass);


--
-- TOC entry 4857 (class 2604 OID 65752)
-- Name: candidature id_candidature; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.candidature ALTER COLUMN id_candidature SET DEFAULT nextval('public.candidature_id_candidature_seq'::regclass);


--
-- TOC entry 4848 (class 2604 OID 65670)
-- Name: compte id_compte; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.compte ALTER COLUMN id_compte SET DEFAULT nextval('public.compte_id_compte_seq'::regclass);


--
-- TOC entry 4862 (class 2604 OID 65813)
-- Name: contrat id_contrat; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.contrat ALTER COLUMN id_contrat SET DEFAULT nextval('public.contrat_id_contrat_seq'::regclass);


--
-- TOC entry 4844 (class 2604 OID 65560)
-- Name: droit_acces id_droit; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.droit_acces ALTER COLUMN id_droit SET DEFAULT nextval('public.droit_acces_id_droit_seq'::regclass);


--
-- TOC entry 4878 (class 2604 OID 65951)
-- Name: element_paie id_element; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.element_paie ALTER COLUMN id_element SET DEFAULT nextval('public.element_paie_id_element_seq'::regclass);


--
-- TOC entry 4847 (class 2604 OID 65613)
-- Name: employe id_employe; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.employe ALTER COLUMN id_employe SET DEFAULT nextval('public.employe_id_employe_seq'::regclass);


--
-- TOC entry 4860 (class 2604 OID 65786)
-- Name: entretien id_entretien; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.entretien ALTER COLUMN id_entretien SET DEFAULT nextval('public.entretien_id_entretien_seq'::regclass);


--
-- TOC entry 4869 (class 2604 OID 65888)
-- Name: heure_sup id_heure_sup; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.heure_sup ALTER COLUMN id_heure_sup SET DEFAULT nextval('public.heure_sup_id_heure_sup_seq'::regclass);


--
-- TOC entry 4854 (class 2604 OID 65721)
-- Name: offre_emploi id_offre; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.offre_emploi ALTER COLUMN id_offre SET DEFAULT nextval('public.offre_emploi_id_offre_seq'::regclass);


--
-- TOC entry 4867 (class 2604 OID 65869)
-- Name: periode_paie id_periode; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.periode_paie ALTER COLUMN id_periode SET DEFAULT nextval('public.periode_paie_id_periode_seq'::regclass);


--
-- TOC entry 4864 (class 2604 OID 65841)
-- Name: permission id_permission; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.permission ALTER COLUMN id_permission SET DEFAULT nextval('public.permission_id_permission_seq'::regclass);


--
-- TOC entry 4845 (class 2604 OID 65571)
-- Name: role id_role; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.role ALTER COLUMN id_role SET DEFAULT nextval('public.role_id_role_seq'::regclass);


--
-- TOC entry 4843 (class 2604 OID 65546)
-- Name: service id_service; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.service ALTER COLUMN id_service SET DEFAULT nextval('public.service_id_service_seq'::regclass);


--
-- TOC entry 4879 (class 2604 OID 65968)
-- Name: tableau_de_bord id_tableau; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tableau_de_bord ALTER COLUMN id_tableau SET DEFAULT nextval('public.tableau_de_bord_id_tableau_seq'::regclass);


--
-- TOC entry 5160 (class 0 OID 65692)
-- Dependencies: 234
-- Data for Name: besoin_personnel; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.besoin_personnel (id_besoin, id_responsable, poste, nb_postes, justification, priorite, date_analyse, statut) FROM stdin;
1	1	Développeur Backend Django	2	Renforcement de l'équipe : besoin n°1 pour le poste de Développeur Backend Django	moyenne	2025-10-22	validé
2	2	Comptable senior	3	Renforcement de l'équipe : besoin n°2 pour le poste de Comptable senior	basse	2025-11-05	validé
3	3	Chargé(e) de recrutement	1	Renforcement de l'équipe : besoin n°3 pour le poste de Chargé(e) de recrutement	haute	2025-11-19	validé
4	4	Technicien réseau	2	Renforcement de l'équipe : besoin n°4 pour le poste de Technicien réseau	moyenne	2025-12-03	validé
5	1	Assistant(e) juridique	3	Renforcement de l'équipe : besoin n°5 pour le poste de Assistant(e) juridique	basse	2025-12-17	validé
6	2	Community manager	1	Renforcement de l'équipe : besoin n°6 pour le poste de Community manager	haute	2025-12-31	validé
7	3	Magasinier	2	Renforcement de l'équipe : besoin n°7 pour le poste de Magasinier	moyenne	2026-01-14	validé
8	4	Ingénieur qualité	3	Renforcement de l'équipe : besoin n°8 pour le poste de Ingénieur qualité	basse	2026-01-28	validé
9	1	Conseiller clientèle	1	Renforcement de l'équipe : besoin n°9 pour le poste de Conseiller clientèle	haute	2026-02-11	validé
10	2	Analyste de données	2	Renforcement de l'équipe : besoin n°10 pour le poste de Analyste de données	moyenne	2026-02-25	validé
11	3	Administrateur systèmes	3	Renforcement de l'équipe : besoin n°11 pour le poste de Administrateur systèmes	basse	2026-03-11	validé
12	4	Contrôleur de gestion	1	Renforcement de l'équipe : besoin n°12 pour le poste de Contrôleur de gestion	haute	2026-03-25	validé
13	1	Gestionnaire de paie	2	Renforcement de l'équipe : besoin n°13 pour le poste de Gestionnaire de paie	moyenne	2026-04-08	en attente
14	2	Responsable logistique	3	Renforcement de l'équipe : besoin n°14 pour le poste de Responsable logistique	basse	2026-04-22	rejeté
15	3	Juriste d'entreprise	1	Renforcement de l'équipe : besoin n°15 pour le poste de Juriste d'entreprise	haute	2026-05-06	rejeté
\.


--
-- TOC entry 5176 (class 0 OID 65906)
-- Dependencies: 250
-- Data for Name: bulletin_paie; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.bulletin_paie (id_bulletin, id_responsable, id_employe, id_periode, salaire_brut, total_primes, total_retenues, montant_heures_sup, cotisations, salaire_net, statut, date_validation) FROM stdin;
1	1	1	9	710000.00	35500.00	28400.00	0.00	19880.00	697220.00	validé	2026-10-05
2	2	2	9	640000.00	32000.00	25600.00	0.00	17920.00	628480.00	validé	2026-10-05
3	3	3	9	630000.00	31500.00	25200.00	0.00	17640.00	618660.00	validé	2026-10-05
4	4	4	9	620000.00	55800.00	24800.00	0.00	17360.00	633640.00	validé	2026-10-05
5	1	5	9	450000.00	22500.00	18000.00	20899.44	12600.00	462799.44	validé	2026-10-05
6	2	6	9	390000.00	19500.00	15600.00	5062.60	10920.00	388042.60	validé	2026-10-05
7	3	7	9	320000.00	16000.00	12800.00	0.00	8960.00	314240.00	validé	2026-10-05
8	4	8	9	360000.00	32400.00	14400.00	0.00	10080.00	367920.00	validé	2026-10-05
9	1	9	9	280000.00	14000.00	11200.00	0.00	7840.00	274960.00	validé	2026-10-05
10	2	10	9	500000.00	25000.00	20000.00	10384.82	14000.00	501384.82	validé	2026-10-05
11	3	11	9	290000.00	14500.00	11600.00	0.00	8120.00	284780.00	validé	2026-10-05
12	4	12	9	280000.00	25200.00	11200.00	0.00	7840.00	286160.00	validé	2026-10-05
13	1	13	9	510000.00	25500.00	20400.00	7061.67	14280.00	507881.67	validé	2026-10-05
14	2	14	9	560000.00	28000.00	22400.00	9692.49	15680.00	559612.49	validé	2026-10-05
15	3	15	9	360000.00	18000.00	14400.00	6230.89	10080.00	359750.89	validé	2026-10-05
16	4	16	9	310000.00	27900.00	12400.00	5812.61	8680.00	322632.61	validé	2026-10-05
17	1	17	9	580000.00	29000.00	23200.00	0.00	16240.00	569560.00	validé	2026-10-05
18	2	18	9	360000.00	18000.00	14400.00	0.00	10080.00	353520.00	validé	2026-10-05
19	3	19	9	460000.00	23000.00	18400.00	0.00	12880.00	451720.00	validé	2026-10-05
20	4	20	9	230000.00	20700.00	9200.00	11876.19	6440.00	246936.19	validé	2026-10-05
21	1	21	9	340000.00	17000.00	13600.00	0.00	9520.00	333880.00	validé	2026-10-05
22	2	22	9	270000.00	13500.00	10800.00	5607.80	7560.00	270747.80	validé	2026-10-05
23	3	23	9	430000.00	21500.00	17200.00	0.00	12040.00	422260.00	validé	2026-10-05
24	4	24	9	640000.00	57600.00	25600.00	0.00	17920.00	654080.00	validé	2026-10-05
25	1	25	9	220000.00	11000.00	8800.00	8250.16	6160.00	224290.16	validé	2026-10-05
26	2	26	9	510000.00	25500.00	20400.00	5296.26	14280.00	506116.26	validé	2026-10-05
27	3	27	9	220000.00	11000.00	8800.00	0.00	6160.00	216040.00	validé	2026-10-05
28	4	28	9	510000.00	45900.00	20400.00	0.00	14280.00	521220.00	validé	2026-10-05
29	1	29	9	510000.00	25500.00	20400.00	26481.28	14280.00	527301.28	validé	2026-10-05
30	2	30	9	450000.00	22500.00	18000.00	4673.17	12600.00	446573.17	validé	2026-10-05
31	3	1	10	710000.00	35500.00	28400.00	0.00	19880.00	697220.00	validé	2026-11-05
32	4	2	10	640000.00	32000.00	25600.00	26585.13	17920.00	655065.13	validé	2026-11-05
33	1	3	10	630000.00	31500.00	25200.00	10904.06	17640.00	629564.06	validé	2026-11-05
34	2	4	10	620000.00	55800.00	24800.00	0.00	17360.00	633640.00	validé	2026-11-05
35	3	5	10	450000.00	22500.00	18000.00	0.00	12600.00	441900.00	validé	2026-11-05
36	4	6	10	390000.00	19500.00	15600.00	0.00	10920.00	382980.00	validé	2026-11-05
37	1	7	10	320000.00	16000.00	12800.00	0.00	8960.00	314240.00	validé	2026-11-05
38	2	8	10	360000.00	32400.00	14400.00	28662.09	10080.00	396582.09	validé	2026-11-05
39	3	9	10	280000.00	14000.00	11200.00	0.00	7840.00	274960.00	validé	2026-11-05
40	4	10	10	500000.00	25000.00	20000.00	0.00	14000.00	491000.00	validé	2026-11-05
41	1	11	10	290000.00	14500.00	11600.00	0.00	8120.00	284780.00	validé	2026-11-05
42	2	12	10	280000.00	25200.00	11200.00	3150.06	7840.00	289310.06	validé	2026-11-05
43	3	13	10	510000.00	25500.00	20400.00	22950.44	14280.00	523770.44	validé	2026-11-05
44	4	14	10	560000.00	28000.00	22400.00	0.00	15680.00	549920.00	validé	2026-11-05
45	1	15	10	360000.00	18000.00	14400.00	0.00	10080.00	353520.00	validé	2026-11-05
46	2	16	10	310000.00	27900.00	12400.00	0.00	8680.00	316820.00	validé	2026-11-05
47	3	17	10	580000.00	29000.00	23200.00	10038.65	16240.00	579598.65	validé	2026-11-05
48	4	18	10	360000.00	18000.00	14400.00	20977.33	10080.00	374497.33	validé	2026-11-05
49	1	19	10	460000.00	23000.00	18400.00	7961.69	12880.00	459681.69	validé	2026-11-05
50	2	20	10	230000.00	20700.00	9200.00	4777.01	6440.00	239837.01	validé	2026-11-05
51	3	21	10	340000.00	17000.00	13600.00	0.00	9520.00	333880.00	validé	2026-11-05
52	4	22	10	270000.00	13500.00	10800.00	0.00	7560.00	265140.00	validé	2026-11-05
53	1	23	10	430000.00	21500.00	17200.00	0.00	12040.00	422260.00	validé	2026-11-05
54	2	24	10	640000.00	57600.00	25600.00	33231.41	17920.00	687311.41	validé	2026-11-05
55	3	25	10	220000.00	11000.00	8800.00	0.00	6160.00	216040.00	validé	2026-11-05
56	4	26	10	510000.00	25500.00	20400.00	0.00	14280.00	500820.00	validé	2026-11-05
57	1	27	10	220000.00	11000.00	8800.00	0.00	6160.00	216040.00	validé	2026-11-05
58	2	28	10	510000.00	45900.00	20400.00	14123.35	14280.00	535343.35	validé	2026-11-05
59	3	29	10	510000.00	25500.00	20400.00	0.00	14280.00	500820.00	validé	2026-11-05
60	4	30	10	450000.00	22500.00	18000.00	0.00	12600.00	441900.00	validé	2026-11-05
61	1	1	11	710000.00	35500.00	28400.00	0.00	19880.00	697220.00	brouillon	\N
62	2	2	11	640000.00	32000.00	25600.00	26585.13	17920.00	655065.13	brouillon	\N
63	3	3	11	630000.00	31500.00	25200.00	0.00	17640.00	618660.00	brouillon	\N
64	4	4	11	620000.00	55800.00	24800.00	13413.72	17360.00	647053.72	brouillon	\N
65	1	5	11	450000.00	22500.00	18000.00	0.00	12600.00	441900.00	brouillon	\N
66	2	6	11	390000.00	19500.00	15600.00	8437.66	10920.00	391417.66	brouillon	\N
67	3	7	11	320000.00	16000.00	12800.00	0.00	8960.00	314240.00	brouillon	\N
68	4	8	11	360000.00	32400.00	14400.00	0.00	10080.00	367920.00	brouillon	\N
69	1	9	11	280000.00	14000.00	11200.00	0.00	7840.00	274960.00	brouillon	\N
70	2	10	11	500000.00	25000.00	20000.00	0.00	14000.00	491000.00	brouillon	\N
71	3	11	11	290000.00	14500.00	11600.00	0.00	8120.00	284780.00	brouillon	\N
72	4	12	11	280000.00	25200.00	11200.00	0.00	7840.00	286160.00	brouillon	\N
73	1	13	11	510000.00	25500.00	20400.00	30894.82	14280.00	531714.82	brouillon	\N
74	2	14	11	560000.00	28000.00	22400.00	0.00	15680.00	549920.00	brouillon	\N
75	3	15	11	360000.00	18000.00	14400.00	4050.08	10080.00	357570.08	brouillon	\N
76	4	16	11	310000.00	27900.00	12400.00	0.00	8680.00	316820.00	brouillon	\N
77	1	17	11	580000.00	29000.00	23200.00	12548.32	16240.00	582108.32	brouillon	\N
78	2	18	11	360000.00	18000.00	14400.00	0.00	10080.00	353520.00	brouillon	\N
79	3	19	11	460000.00	23000.00	18400.00	0.00	12880.00	451720.00	brouillon	\N
80	4	20	11	230000.00	20700.00	9200.00	0.00	6440.00	235060.00	brouillon	\N
81	1	21	11	340000.00	17000.00	13600.00	0.00	9520.00	333880.00	brouillon	\N
82	2	22	11	270000.00	13500.00	10800.00	0.00	7560.00	265140.00	brouillon	\N
83	3	23	11	430000.00	21500.00	17200.00	0.00	12040.00	422260.00	brouillon	\N
84	4	24	11	640000.00	57600.00	25600.00	0.00	17920.00	654080.00	brouillon	\N
85	1	25	11	220000.00	11000.00	8800.00	0.00	6160.00	216040.00	brouillon	\N
86	2	26	11	510000.00	25500.00	20400.00	0.00	14280.00	500820.00	brouillon	\N
87	3	27	11	220000.00	11000.00	8800.00	0.00	6160.00	216040.00	brouillon	\N
88	4	28	11	510000.00	45900.00	20400.00	0.00	14280.00	521220.00	brouillon	\N
89	1	29	11	510000.00	25500.00	20400.00	5296.26	14280.00	506116.26	brouillon	\N
90	2	30	11	450000.00	22500.00	18000.00	0.00	12600.00	441900.00	brouillon	\N
\.


--
-- TOC entry 5153 (class 0 OID 65594)
-- Dependencies: 227
-- Data for Name: candidat; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.candidat (id_candidat, nom, prenom, email, telephone, cv) FROM stdin;
1	Ateba	Lydie	lydie.ateba1@yahoo.fr	+237619869800	cv/ateba_lydie_1.pdf
2	Essomba	Gilbert	gilbert.essomba2@outlook.com	+237641268798	cv/essomba_gilbert_2.pdf
3	Talla	Eric	eric.talla3@gmail.com	+237675530932	cv/talla_eric_3.pdf
4	Mekongo	Armand	armand.mekongo4@yahoo.fr	+237611289796	cv/mekongo_armand_4.pdf
5	Tagne	Eric	eric.tagne5@outlook.com	+237699592242	cv/tagne_eric_5.pdf
6	Eyenga	Sylvie	sylvie.eyenga6@gmail.com	+237691160452	cv/eyenga_sylvie_6.pdf
7	Essomba	Boris	boris.essomba7@yahoo.fr	+237694332989	cv/essomba_boris_7.pdf
8	Tamba	Pascaline	pascaline.tamba8@outlook.com	+237614737247	cv/tamba_pascaline_8.pdf
9	Atangana	Viviane	viviane.atangana9@gmail.com	+237667551302	cv/atangana_viviane_9.pdf
10	Atangana	Rachel	rachel.atangana10@yahoo.fr	+237655060033	cv/atangana_rachel_10.pdf
11	Tagne	Clarisse	clarisse.tagne11@outlook.com	+237690815683	cv/tagne_clarisse_11.pdf
12	Kouam	Viviane	viviane.kouam12@gmail.com	+237684126363	cv/kouam_viviane_12.pdf
13	Biyong	Patrick	patrick.biyong13@yahoo.fr	+237654930131	cv/biyong_patrick_13.pdf
14	Ndzana	Franck	franck.ndzana14@outlook.com	+237676777011	cv/ndzana_franck_14.pdf
15	Mekongo	Lydie	lydie.mekongo15@gmail.com	+237660029909	cv/mekongo_lydie_15.pdf
16	Fouda	Nadège	nadege.fouda16@yahoo.fr	+237634005908	cv/fouda_nadege_16.pdf
17	Tagne	Flora	flora.tagne17@outlook.com	+237687788275	cv/tagne_flora_17.pdf
18	Mbarga	Viviane	viviane.mbarga18@gmail.com	+237642117091	cv/mbarga_viviane_18.pdf
19	Onana	Landry	landry.onana19@yahoo.fr	+237669369735	cv/onana_landry_19.pdf
20	Ateba	Cédric	cedric.ateba20@outlook.com	+237652106254	cv/ateba_cedric_20.pdf
21	Fokou	Mireille	mireille.fokou21@gmail.com	+237634338505	cv/fokou_mireille_21.pdf
22	Bello	Danielle	danielle.bello22@yahoo.fr	+237630826546	cv/bello_danielle_22.pdf
23	Tchoua	Estelle	estelle.tchoua23@outlook.com	+237616767588	cv/tchoua_estelle_23.pdf
24	Eyenga	Lydie	lydie.eyenga24@gmail.com	+237649043390	cv/eyenga_lydie_24.pdf
25	Belinga	Gilbert	gilbert.belinga25@yahoo.fr	+237692296848	cv/belinga_gilbert_25.pdf
26	Eyenga	Mireille	mireille.eyenga26@outlook.com	+237610424100	cv/eyenga_mireille_26.pdf
27	Kamga	Hervé	herve.kamga27@gmail.com	+237618539641	cv/kamga_herve_27.pdf
28	Nana	Ornella	ornella.nana28@yahoo.fr	+237638135006	cv/nana_ornella_28.pdf
29	Talla	Viviane	viviane.talla29@outlook.com	+237634860246	cv/talla_viviane_29.pdf
30	Ngo	Patrick	patrick.ngo30@gmail.com	+237612179567	cv/ngo_patrick_30.pdf
31	Mbarga	Franck	franck.mbarga31@yahoo.fr	+237654129823	cv/mbarga_franck_31.pdf
32	Belinga	Murielle	murielle.belinga32@outlook.com	+237670649934	cv/belinga_murielle_32.pdf
33	Abena	Yannick	yannick.abena33@gmail.com	+237622003403	cv/abena_yannick_33.pdf
34	Mballa	Brice	brice.mballa34@yahoo.fr	+237614338855	cv/mballa_brice_34.pdf
35	Owona	Prisca	prisca.owona35@outlook.com	+237685709993	cv/owona_prisca_35.pdf
36	Djoumessi	Josiane	josiane.djoumessi36@gmail.com	+237665474701	cv/djoumessi_josiane_36.pdf
37	Fokou	Laurette	laurette.fokou37@yahoo.fr	+237660373617	cv/fokou_laurette_37.pdf
38	Mbarga	Marie	marie.mbarga38@outlook.com	+237673952817	cv/mbarga_marie_38.pdf
39	Djoumessi	Estelle	estelle.djoumessi39@gmail.com	+237636671212	cv/djoumessi_estelle_39.pdf
40	Nkoulou	Laurette	laurette.nkoulou40@yahoo.fr	+237625071139	cv/nkoulou_laurette_40.pdf
41	Fouda	Estelle	estelle.fouda41@outlook.com	+237629498917	cv/fouda_estelle_41.pdf
42	Tamba	Ornella	ornella.tamba42@gmail.com	+237617200122	cv/tamba_ornella_42.pdf
43	Tamba	Gilbert	gilbert.tamba43@yahoo.fr	+237697052282	cv/tamba_gilbert_43.pdf
44	Nguefack	Laurette	laurette.nguefack44@outlook.com	+237616990974	cv/nguefack_laurette_44.pdf
45	Fokou	Estelle	estelle.fokou45@gmail.com	+237655639037	cv/fokou_estelle_45.pdf
46	Belinga	Carine	carine.belinga46@yahoo.fr	+237695064060	cv/belinga_carine_46.pdf
47	Belinga	Boris	boris.belinga47@outlook.com	+237610134039	cv/belinga_boris_47.pdf
48	Mballa	Aïcha	aicha.mballa48@gmail.com	+237646520855	cv/mballa_aicha_48.pdf
49	Nguefack	Cédric	cedric.nguefack49@yahoo.fr	+237677353558	cv/nguefack_cedric_49.pdf
50	Ateba	Brice	brice.ateba50@outlook.com	+237629980697	cv/ateba_brice_50.pdf
51	Onana	Patrick	patrick.onana51@gmail.com	+237682616594	cv/onana_patrick_51.pdf
52	Atangana	Hervé	herve.atangana52@yahoo.fr	+237685662440	cv/atangana_herve_52.pdf
53	Abena	Jean	jean.abena53@outlook.com	+237695560394	cv/abena_jean_53.pdf
54	Tala	Paul	paul.tala54@gmail.com	+237625023093	cv/tala_paul_54.pdf
55	Ndongo	Lydie	lydie.ndongo55@yahoo.fr	+237692676572	cv/ndongo_lydie_55.pdf
56	Ndongo	Ornella	ornella.ndongo56@outlook.com	+237627951188	cv/ndongo_ornella_56.pdf
57	Fokou	Carine	carine.fokou57@gmail.com	+237637567978	cv/fokou_carine_57.pdf
58	Ngo	Pascaline	pascaline.ngo58@yahoo.fr	+237692471478	cv/ngo_pascaline_58.pdf
59	Owona	Carine	carine.owona59@outlook.com	+237619211297	cv/owona_carine_59.pdf
60	Ndongo	Serge	serge.ndongo60@gmail.com	+237687114799	cv/ndongo_serge_60.pdf
\.


--
-- TOC entry 5164 (class 0 OID 65749)
-- Dependencies: 238
-- Data for Name: candidature; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.candidature (id_candidature, id_offre, id_candidat, id_responsable, date_depot, lettre_motivation, statut) FROM stdin;
1	1	1	1	2025-11-07	Madame, Monsieur, je soumets ma candidature au poste de Développeur Backend Django. Candidat n°1 : Lydie Ateba.	acceptée
2	2	2	2	2025-11-22	Madame, Monsieur, je soumets ma candidature au poste de Comptable senior. Candidat n°2 : Gilbert Essomba.	acceptée
3	3	3	3	2025-12-07	Madame, Monsieur, je soumets ma candidature au poste de Chargé(e) de recrutement. Candidat n°3 : Eric Talla.	acceptée
4	4	4	4	2025-12-22	Madame, Monsieur, je soumets ma candidature au poste de Technicien réseau. Candidat n°4 : Armand Mekongo.	acceptée
5	5	5	1	2026-01-06	Madame, Monsieur, je soumets ma candidature au poste de Assistant(e) juridique. Candidat n°5 : Eric Tagne.	acceptée
6	6	6	2	2026-01-21	Madame, Monsieur, je soumets ma candidature au poste de Community manager. Candidat n°6 : Sylvie Eyenga.	acceptée
7	7	7	3	2026-02-05	Madame, Monsieur, je soumets ma candidature au poste de Magasinier. Candidat n°7 : Boris Essomba.	acceptée
8	8	8	4	2026-02-20	Madame, Monsieur, je soumets ma candidature au poste de Ingénieur qualité. Candidat n°8 : Pascaline Tamba.	acceptée
9	9	9	1	2026-03-07	Madame, Monsieur, je soumets ma candidature au poste de Conseiller clientèle. Candidat n°9 : Viviane Atangana.	acceptée
10	10	10	2	2026-03-12	Madame, Monsieur, je soumets ma candidature au poste de Analyste de données. Candidat n°10 : Rachel Atangana.	acceptée
11	11	11	3	2026-03-27	Madame, Monsieur, je soumets ma candidature au poste de Administrateur systèmes. Candidat n°11 : Clarisse Tagne.	acceptée
12	12	12	4	2026-04-11	Madame, Monsieur, je soumets ma candidature au poste de Contrôleur de gestion. Candidat n°12 : Viviane Kouam.	acceptée
13	13	13	1	2026-04-26	Madame, Monsieur, je soumets ma candidature au poste de Gestionnaire de paie. Candidat n°13 : Patrick Biyong.	acceptée
14	14	14	2	2026-05-11	Madame, Monsieur, je soumets ma candidature au poste de Responsable logistique. Candidat n°14 : Franck Ndzana.	acceptée
15	15	15	3	2026-05-26	Madame, Monsieur, je soumets ma candidature au poste de Juriste d'entreprise. Candidat n°15 : Lydie Mekongo.	acceptée
16	16	16	4	2026-06-10	Madame, Monsieur, je soumets ma candidature au poste de Chef d'équipe production. Candidat n°16 : Nadège Fouda.	refusée
17	17	17	\N	2026-10-30	Madame, Monsieur, je soumets ma candidature au poste de Chargé(e) de communication. Candidat n°17 : Flora Tagne.	déposée
18	18	18	\N	2026-11-05	Madame, Monsieur, je soumets ma candidature au poste de Téléconseiller. Candidat n°18 : Viviane Mbarga.	déposée
19	19	19	\N	2026-11-11	Madame, Monsieur, je soumets ma candidature au poste de Développeur Frontend. Candidat n°19 : Landry Onana.	déposée
20	20	20	\N	2026-11-07	Madame, Monsieur, je soumets ma candidature au poste de Trésorier. Candidat n°20 : Cédric Ateba.	déposée
21	1	21	1	2025-11-07	Madame, Monsieur, je soumets ma candidature au poste de Développeur Backend Django. Candidat n°21 : Mireille Fokou.	refusée
22	2	22	2	2025-11-22	Madame, Monsieur, je soumets ma candidature au poste de Comptable senior. Candidat n°22 : Danielle Bello.	refusée
23	3	23	3	2025-12-07	Madame, Monsieur, je soumets ma candidature au poste de Chargé(e) de recrutement. Candidat n°23 : Estelle Tchoua.	refusée
24	4	24	4	2025-12-22	Madame, Monsieur, je soumets ma candidature au poste de Technicien réseau. Candidat n°24 : Lydie Eyenga.	refusée
25	5	25	1	2026-01-06	Madame, Monsieur, je soumets ma candidature au poste de Assistant(e) juridique. Candidat n°25 : Gilbert Belinga.	refusée
26	6	26	2	2026-01-21	Madame, Monsieur, je soumets ma candidature au poste de Community manager. Candidat n°26 : Mireille Eyenga.	refusée
27	7	27	3	2026-02-05	Madame, Monsieur, je soumets ma candidature au poste de Magasinier. Candidat n°27 : Hervé Kamga.	refusée
28	8	28	4	2026-02-20	Madame, Monsieur, je soumets ma candidature au poste de Ingénieur qualité. Candidat n°28 : Ornella Nana.	refusée
29	9	29	1	2026-03-07	Madame, Monsieur, je soumets ma candidature au poste de Conseiller clientèle. Candidat n°29 : Viviane Talla.	refusée
30	10	30	2	2026-03-12	Madame, Monsieur, je soumets ma candidature au poste de Analyste de données. Candidat n°30 : Patrick Ngo.	refusée
31	11	31	3	2026-03-27	Madame, Monsieur, je soumets ma candidature au poste de Administrateur systèmes. Candidat n°31 : Franck Mbarga.	refusée
32	12	32	4	2026-04-11	Madame, Monsieur, je soumets ma candidature au poste de Contrôleur de gestion. Candidat n°32 : Murielle Belinga.	refusée
33	13	33	1	2026-04-26	Madame, Monsieur, je soumets ma candidature au poste de Gestionnaire de paie. Candidat n°33 : Yannick Abena.	refusée
34	14	34	2	2026-05-11	Madame, Monsieur, je soumets ma candidature au poste de Responsable logistique. Candidat n°34 : Brice Mballa.	refusée
35	15	35	3	2026-05-26	Madame, Monsieur, je soumets ma candidature au poste de Juriste d'entreprise. Candidat n°35 : Prisca Owona.	refusée
36	16	36	4	2026-06-10	Madame, Monsieur, je soumets ma candidature au poste de Chef d'équipe production. Candidat n°36 : Josiane Djoumessi.	refusée
37	17	37	\N	2026-10-30	Madame, Monsieur, je soumets ma candidature au poste de Chargé(e) de communication. Candidat n°37 : Laurette Fokou.	déposée
38	18	38	\N	2026-11-05	Madame, Monsieur, je soumets ma candidature au poste de Téléconseiller. Candidat n°38 : Marie Mbarga.	déposée
39	19	39	\N	2026-11-11	Madame, Monsieur, je soumets ma candidature au poste de Développeur Frontend. Candidat n°39 : Estelle Djoumessi.	déposée
40	20	40	\N	2026-11-07	Madame, Monsieur, je soumets ma candidature au poste de Trésorier. Candidat n°40 : Laurette Nkoulou.	déposée
41	1	41	1	2025-11-07	Madame, Monsieur, je soumets ma candidature au poste de Développeur Backend Django. Candidat n°41 : Estelle Fouda.	refusée
42	2	42	2	2025-11-22	Madame, Monsieur, je soumets ma candidature au poste de Comptable senior. Candidat n°42 : Ornella Tamba.	refusée
43	3	43	3	2025-12-07	Madame, Monsieur, je soumets ma candidature au poste de Chargé(e) de recrutement. Candidat n°43 : Gilbert Tamba.	refusée
44	4	44	4	2025-12-22	Madame, Monsieur, je soumets ma candidature au poste de Technicien réseau. Candidat n°44 : Laurette Nguefack.	refusée
45	5	45	1	2026-01-06	Madame, Monsieur, je soumets ma candidature au poste de Assistant(e) juridique. Candidat n°45 : Estelle Fokou.	refusée
46	6	46	2	2026-01-21	Madame, Monsieur, je soumets ma candidature au poste de Community manager. Candidat n°46 : Carine Belinga.	refusée
47	7	47	3	2026-02-05	Madame, Monsieur, je soumets ma candidature au poste de Magasinier. Candidat n°47 : Boris Belinga.	refusée
48	8	48	4	2026-02-20	Madame, Monsieur, je soumets ma candidature au poste de Ingénieur qualité. Candidat n°48 : Aïcha Mballa.	refusée
49	9	49	1	2026-03-07	Madame, Monsieur, je soumets ma candidature au poste de Conseiller clientèle. Candidat n°49 : Cédric Nguefack.	refusée
50	10	50	2	2026-03-12	Madame, Monsieur, je soumets ma candidature au poste de Analyste de données. Candidat n°50 : Brice Ateba.	refusée
51	11	51	3	2026-03-27	Madame, Monsieur, je soumets ma candidature au poste de Administrateur systèmes. Candidat n°51 : Patrick Onana.	refusée
52	12	52	4	2026-04-11	Madame, Monsieur, je soumets ma candidature au poste de Contrôleur de gestion. Candidat n°52 : Hervé Atangana.	refusée
53	13	53	1	2026-04-26	Madame, Monsieur, je soumets ma candidature au poste de Gestionnaire de paie. Candidat n°53 : Jean Abena.	refusée
54	14	54	2	2026-05-11	Madame, Monsieur, je soumets ma candidature au poste de Responsable logistique. Candidat n°54 : Paul Tala.	refusée
55	15	55	3	2026-05-26	Madame, Monsieur, je soumets ma candidature au poste de Juriste d'entreprise. Candidat n°55 : Lydie Ndongo.	refusée
56	16	56	4	2026-06-10	Madame, Monsieur, je soumets ma candidature au poste de Chef d'équipe production. Candidat n°56 : Ornella Ndongo.	refusée
57	17	57	\N	2026-10-30	Madame, Monsieur, je soumets ma candidature au poste de Chargé(e) de communication. Candidat n°57 : Carine Fokou.	déposée
58	18	58	\N	2026-11-05	Madame, Monsieur, je soumets ma candidature au poste de Téléconseiller. Candidat n°58 : Pascaline Ngo.	déposée
59	19	59	\N	2026-11-11	Madame, Monsieur, je soumets ma candidature au poste de Développeur Frontend. Candidat n°59 : Carine Owona.	déposée
60	20	60	\N	2026-11-07	Madame, Monsieur, je soumets ma candidature au poste de Trésorier. Candidat n°60 : Serge Ndongo.	déposée
\.


--
-- TOC entry 5158 (class 0 OID 65667)
-- Dependencies: 232
-- Data for Name: compte; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.compte (id_compte, id_employe, login, mot_de_passe_hash, statut, date_creation) FROM stdin;
1	1	nadege.ngono1	sha256$89049f14d3375c2e751182fc84528ac90556c1a4b2ddf353cb5e31f0b0c23748	actif	2019-02-17
2	2	patrick.atangana2	sha256$6629139d2ef946853a87efa296d0f5c59ffc3c470bc4a8d1a4909b9d016db1f0	actif	2023-04-11
3	3	carine.mekongo3	sha256$d8fdbd4657e419b3978a9ae2ca836353147d693f941544f306e31b751ba8cf33	actif	2021-08-08
4	4	alain.fouda4	sha256$6e541839807c0e7479c9e8af95ff777c9e49b59afeea7955e5d8461368dfbdfb	actif	2020-08-10
5	5	estelle.atangana5	sha256$019f0b63cf1398aef17fec41bf32cbd38f745a0c8ced0d0bd2a7c6fb8101bb20	actif	2020-05-07
6	6	samuel.mvondo6	sha256$61c5a4a4f568646604d016aa8270324237e942c17502515416f91dfe65df99c1	actif	2015-07-15
7	7	yannick.ngono7	sha256$2157ec663674d4d902a7ad6c9d961c4ee34980802ea56d158b0a92e089f3e2fd	actif	2023-03-03
8	8	christian.tchinda8	sha256$a0ee22bb803ee99bb285f56a7eeda7c7f11b6282fea7eede94a53ae8fbc564ef	actif	2021-03-27
9	9	sandrine.bello9	sha256$4c7159a0cb59c4c7b9b089402909a738fc3e9a739ce05fe3d8df941e73b30738	actif	2016-07-10
10	10	brice.nana10	sha256$23007e5c0f26f32fdd1a13d5846d784f76fb09bf8234e6567048f087362bc507	actif	2019-01-15
11	11	samuel.njoya11	sha256$8255e38e4402f9127f8d955bee024864ae2ba61a4951b4a02127e1ed269c6bba	actif	2023-02-08
12	12	mireille.talla12	sha256$f195b0f4b33c69fa95360db382a782b9fe823ddceaeb30a0dd4405323a861636	actif	2022-07-05
13	13	alain.djoumessi13	sha256$ef262a62358bfe83e4e5ab9c9ba3f9b2da1d5e00c82e800e1652a868b5efeb24	actif	2022-05-05
14	14	paul.mekongo14	sha256$e69e96511f336b1ec56b475a006446ec61fc8bf7764fa417a92539135837dbad	actif	2020-01-26
15	15	aicha.belinga15	sha256$2e029a6fba605f51f40c2041dc0ca643a65125021e205b021a137899e8481aa8	actif	2016-09-10
16	16	eric.onana16	sha256$9ed4805534a696122657bdf01bfb95b5ea77884849f1545b52262367125795b1	actif	2021-06-13
17	17	yannick.tchoua17	sha256$413e3e359b9958cc99bf8d8a2b3c6b6796d6a656d34923a9b83d6a480f7e52ff	actif	2022-12-27
18	18	patrick.etoundi18	sha256$2e10ea7efbe4a1a55f59e0de057e9924f9bfe5f9195f147d124bb5805a6c45ce	actif	2018-10-05
19	19	murielle.simo19	sha256$af13eb1cc38cf7ab3824102c478db888267a4b73a2796c022c3f679d861a2c85	actif	2018-08-21
20	20	jean.nana20	sha256$8395e3a980f444d22440e20df3585724d7fe17c866b69ee7d333f940525967aa	actif	2016-06-19
21	21	murielle.fotso21	sha256$0d8bb41cf735679bd308b90339602f75d273cb3d7e29279f81813a68920d55dc	actif	2016-08-04
22	22	sylvie.mvondo22	sha256$9a669935250a63078d9df44c22e381102630ef98639522153664a5636311d095	actif	2021-08-20
23	23	marie.talla23	sha256$8593a89006d3ce94183ea81dc0f4dc351a1ff3e91bd6df68e1ea8097dff27ed4	actif	2023-03-19
24	24	clarisse.ngono24	sha256$aac3099ce993457b18ffef554489c38e96b4c8eb6479a3ae6c45e2e57d6d516b	actif	2017-08-08
25	25	fabrice.biyong25	sha256$d9e0d8d21ebb1279a7d7155e0d4ac42aaf43ff7b5731f8ab720a31fa8999beb8	actif	2018-12-05
26	26	serge.essomba26	sha256$5a68166ca4632368817406ea4d6efc8e9069649f1e4a164d034ad5a3bba1bf20	actif	2016-03-02
27	27	yannick.nkoulou27	sha256$38f5df53d91bb6fedab8443999f423abf766eb1a9699552841e01e5615b57981	actif	2017-03-23
28	28	viviane.kamga28	sha256$e54e35bf73f66f4e548a07dc05d83d507ad8f15f821d0503c85cfb50acced190	actif	2019-01-24
29	29	flora.belinga29	sha256$ef9858f7209ebcefe7df6406219e6ddcd205e02bc09a8798e6b8862da0be60fc	actif	2021-10-05
30	30	ornella.yimga30	sha256$1345519b673cf609499f90c0a3fa379187b47bf55e360d54acb7ad03444d9e6b	actif	2016-10-28
31	31	alain.tchoua31	sha256$a625ec7aa8904d4e90fe87a8bf9010204e8280d2c32fe06b247c050e39a55b01	actif	2016-11-26
32	32	alain.nkoulou32	sha256$e55a47d22d7fb63f919ec5225914ee0e49ed58f5af210f684198052cec7e7e2c	actif	2022-11-11
33	33	patrick.tchoua33	sha256$d153e4e1d08461302c1ae6fe94486fb5ec1a800ecf188207046d38095aa77951	désactivé	2020-09-24
34	34	eric.fokou34	sha256$6db8575213b993a1735cfcc71a7f0494d722fc84ccb6d8c7f5a47db1fabf58a8	actif	2019-05-28
35	35	estelle.mekongo35	sha256$b507c86b9ea2b9cd63abd8b5b9fc037255208f730ec06157a9f1fb9f79dd5371	actif	2024-04-24
36	36	josiane.fokou36	sha256$05c3c6d050541a98d87388dd117e312a5d0415013db9f32146ea7cd5bafcb843	désactivé	2017-10-14
37	37	carine.tagne37	sha256$2ee0e5e545d6a5835126f14496e040fb74dae97b5eb7e1e1a7cb3313d7fe2101	actif	2022-09-04
38	38	franck.owona38	sha256$6f9de3e1cb9acbdcd95ee464793b7bfb04bf9279e7d5dbbc96b2ca7006aaa809	actif	2017-01-08
39	39	lydie.nana39	sha256$7a6da009cdec7fcdfd59adb996e4bb537935433bf9b887c89a8d3d65d7af4ef4	désactivé	2020-06-07
40	40	paul.eyenga40	sha256$0e03109d5afc2352da377108466c66e9d8189d3929a55976fb2c5cc9a62f595e	actif	2015-03-24
41	41	alain.yimga41	sha256$95cf5819eeb7304edcf28e91624bb31f8332221a0925999cca42a573b442218a	actif	2018-12-26
42	42	roland.fokou42	sha256$0e900221e4368a564f7ea5b72366acf10fc53f510d69ef3f787fff127a7b7fdc	désactivé	2016-05-04
43	43	christian.kenfack43	sha256$786d505dec792615a7c36b8c416ec88d7a061c16defbef44536a1d72cd4bcc52	actif	2015-03-30
44	44	clarisse.djoumessi44	sha256$19f6b398c1241141ec8164c89e17fe789959a108a84d32b18c4f78feebefe746	actif	2021-05-22
45	45	murielle.bello45	sha256$af51d25035a48091cec360b4a25a484155d9ed9a212c5410446293190cd98fb5	désactivé	2023-08-22
46	46	lydie.ateba46	sha256$a895d97dd9d9704e42ed67a0a80319b02410a663c18db5e368e0c9e51e308b5a	actif	2025-12-03
47	47	gilbert.essomba47	sha256$4fdc6a6ce59ef1f926866cb56267dc01ed08777f3894e67f4595ba1ba819d76c	actif	2025-12-18
48	48	eric.talla48	sha256$515d4e7851f56a95c289b0d35c56e7522b30a46076bc8b8426212989badfc2ac	actif	2026-01-02
49	49	armand.mekongo49	sha256$ea5a4dd806f593feb1e9c640e41a4ef72e5510e45a5131c4f555b2edf53f6762	actif	2026-01-17
50	50	eric.tagne50	sha256$40cc9ecfe5c7f6dcb02df3c97918d9f0e1d78c2d7182453ccfe1947c8ed9303a	actif	2026-02-01
51	51	sylvie.eyenga51	sha256$d7b9bd97d24938c9f1eb01eaa02fd7e50a64ebd9a52cb48b993d94fbb5e25974	actif	2026-02-16
52	52	boris.essomba52	sha256$db7823a44d6e65f609d4a086b5a354386179b2502030253829fa7687ef58d7f8	actif	2026-03-03
53	53	pascaline.tamba53	sha256$198299a2929eabcb8dac12746a448a7338ff9edadcfee6c8c0e0b353d400eea0	actif	2026-03-18
54	54	viviane.atangana54	sha256$7281ed4c164f304b9fa4f8c99db2b143cfe74badd557a5cbd4e9427547322b03	actif	2026-04-02
55	55	rachel.atangana55	sha256$9f857f31a8da533e891a3cb92f41e171cd59e0a259533b433cc08078311f3185	actif	2026-04-07
56	56	clarisse.tagne56	sha256$7e101fc6c728d480f66b65c69e9f4808e78961430a23160d5c770a77de6713c9	actif	2026-04-22
57	57	viviane.kouam57	sha256$99aab5cba8d1b906d73ef06c3c485c2f9ef21a558da0412b853be6140f618a9d	actif	2026-05-07
58	58	patrick.biyong58	sha256$2881d5f223d88b1bb91e3e286a87c81bcc7d98b21e8b1cc7c0074831075b220f	actif	2026-05-22
59	59	franck.ndzana59	sha256$d19f0261fa36727823aa274d9d35347464595b0b26d525097b5d03a80e9e8f8d	actif	2026-06-06
60	60	lydie.mekongo60	sha256$60ac82cd38250b393ab2eb85b5fcd1d5e0befc84e1a8a251893871b76d222ccf	actif	2026-06-21
\.


--
-- TOC entry 5168 (class 0 OID 65810)
-- Dependencies: 242
-- Data for Name: contrat; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.contrat (id_contrat, id_responsable, id_employe, type, date_debut, date_fin, salaire, statut) FROM stdin;
1	1	1	CDI	2019-02-16	\N	710000.00	actif
2	2	2	CDI	2023-04-10	\N	640000.00	actif
3	3	3	CDD	2021-08-07	2027-03-31	630000.00	actif
4	4	4	CDI	2020-08-09	\N	620000.00	actif
5	1	5	CDI	2020-05-06	\N	450000.00	actif
6	2	6	CDD	2015-07-14	2027-03-31	390000.00	renouvelé
7	3	7	CDI	2023-03-02	\N	320000.00	actif
8	4	8	CDI	2021-03-26	\N	360000.00	actif
9	1	9	CDD	2016-07-09	2027-03-31	280000.00	actif
10	2	10	CDI	2019-01-14	\N	500000.00	actif
11	3	11	CDI	2023-02-07	\N	290000.00	actif
12	4	12	CDD	2022-07-04	2027-03-31	280000.00	renouvelé
13	1	13	CDI	2022-05-04	\N	510000.00	actif
14	2	14	CDI	2020-01-25	\N	560000.00	actif
15	3	15	CDD	2016-09-09	2027-03-31	360000.00	actif
16	4	16	CDI	2021-06-12	\N	310000.00	actif
17	1	17	CDI	2022-12-26	\N	580000.00	actif
18	2	18	CDD	2018-10-04	2027-03-31	360000.00	renouvelé
19	3	19	CDI	2018-08-20	\N	460000.00	actif
20	4	20	CDI	2016-06-18	\N	230000.00	actif
21	1	21	CDD	2016-08-03	2027-03-31	340000.00	actif
22	2	22	CDI	2021-08-19	\N	270000.00	actif
23	3	23	CDI	2023-03-18	\N	430000.00	actif
24	4	24	CDD	2017-08-07	2027-03-31	640000.00	renouvelé
25	1	25	CDI	2018-12-04	\N	220000.00	actif
26	2	26	CDI	2016-03-01	\N	510000.00	actif
27	3	27	CDD	2017-03-22	2027-03-31	220000.00	actif
28	4	28	CDI	2019-01-23	\N	510000.00	actif
29	1	29	CDI	2021-10-04	\N	510000.00	actif
30	2	30	CDD	2016-10-27	2027-03-31	450000.00	renouvelé
31	3	31	CDI	2016-11-25	\N	310000.00	actif
32	4	32	CDI	2022-11-10	\N	350000.00	actif
33	1	33	CDD	2020-09-23	2026-08-02	340000.00	résilié
34	2	34	CDI	2019-05-27	\N	370000.00	actif
35	3	35	CDI	2024-04-23	\N	540000.00	actif
36	4	36	CDD	2017-10-13	2026-08-05	270000.00	résilié
37	1	37	CDI	2022-09-03	\N	670000.00	actif
38	2	38	CDI	2017-01-07	\N	410000.00	actif
39	3	39	CDD	2020-06-06	2026-08-08	400000.00	résilié
40	4	40	CDI	2015-03-23	\N	300000.00	actif
41	1	41	CDI	2018-12-25	\N	250000.00	actif
42	2	42	CDD	2016-05-03	2026-08-11	520000.00	résilié
43	3	43	CDI	2015-03-29	\N	310000.00	actif
44	4	44	CDI	2021-05-21	\N	270000.00	actif
45	1	45	CDD	2023-08-21	2026-08-14	450000.00	résilié
46	2	46	CDI	2025-12-02	\N	530000.00	actif
47	3	47	CDI	2025-12-17	\N	420000.00	actif
48	4	48	CDD	2026-01-01	2027-03-31	630000.00	renouvelé
49	1	49	CDI	2026-01-16	\N	600000.00	actif
50	2	50	CDI	2026-01-31	\N	330000.00	actif
51	3	51	CDD	2026-02-15	2027-03-31	430000.00	actif
52	4	52	CDI	2026-03-02	\N	500000.00	actif
53	1	53	CDI	2026-03-17	\N	510000.00	actif
54	2	54	CDD	2026-04-01	2027-04-01	290000.00	renouvelé
55	3	55	CDI	2026-04-06	\N	300000.00	actif
56	4	56	CDI	2026-04-21	\N	340000.00	actif
57	1	57	CDD	2026-05-06	2027-05-06	240000.00	actif
58	2	58	CDI	2026-05-21	\N	530000.00	actif
59	3	59	CDI	2026-06-05	\N	240000.00	actif
60	4	60	CDD	2026-06-20	2027-06-20	260000.00	renouvelé
\.


--
-- TOC entry 5148 (class 0 OID 65557)
-- Dependencies: 222
-- Data for Name: droit_acces; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.droit_acces (id_droit, code, description) FROM stdin;
1	LIRE_EMPLOYE	Consulter la fiche des employés
2	GERER_EMPLOYE	Créer et modifier les employés
3	GERER_OFFRE	Publier et clôturer les offres d'emploi
4	GERER_CANDIDATURE	Examiner les candidatures
5	GERER_ENTRETIEN	Planifier les entretiens
6	GERER_CONTRAT	Créer, renouveler et résilier les contrats
7	GERER_PAIE	Saisir les éléments de paie
8	VALIDER_BULLETIN	Valider les bulletins de paie
9	CONSULTER_BULLETIN	Consulter ses bulletins de paie
10	GERER_PERMISSION	Approuver ou refuser les permissions
11	DEMANDER_PERMISSION	Demander une permission
12	GERER_COMPTE	Créer les comptes et attribuer les rôles
13	VOIR_TABLEAU_BORD	Consulter le tableau de bord
\.


--
-- TOC entry 5178 (class 0 OID 65948)
-- Dependencies: 252
-- Data for Name: element_paie; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.element_paie (id_element, id_bulletin, libelle, type, montant) FROM stdin;
1	1	Prime de transport	Prime	35500.00
2	1	Cotisation CNPS	Cotisation	19880.00
3	1	Impôt sur le revenu	Retenue	28400.00
4	2	Prime de transport	Prime	32000.00
5	2	Cotisation CNPS	Cotisation	17920.00
6	2	Impôt sur le revenu	Retenue	25600.00
7	3	Prime de transport	Prime	31500.00
8	3	Cotisation CNPS	Cotisation	17640.00
9	3	Impôt sur le revenu	Retenue	25200.00
10	4	Prime de transport	Prime	31000.00
11	4	Prime de rendement	Prime	24800.00
12	4	Cotisation CNPS	Cotisation	17360.00
13	4	Impôt sur le revenu	Retenue	24800.00
14	5	Prime de transport	Prime	22500.00
15	5	Cotisation CNPS	Cotisation	12600.00
16	5	Impôt sur le revenu	Retenue	18000.00
17	6	Prime de transport	Prime	19500.00
18	6	Cotisation CNPS	Cotisation	10920.00
19	6	Impôt sur le revenu	Retenue	15600.00
20	7	Prime de transport	Prime	16000.00
21	7	Cotisation CNPS	Cotisation	8960.00
22	7	Impôt sur le revenu	Retenue	12800.00
23	8	Prime de transport	Prime	18000.00
24	8	Prime de rendement	Prime	14400.00
25	8	Cotisation CNPS	Cotisation	10080.00
26	8	Impôt sur le revenu	Retenue	14400.00
27	9	Prime de transport	Prime	14000.00
28	9	Cotisation CNPS	Cotisation	7840.00
29	9	Impôt sur le revenu	Retenue	11200.00
30	10	Prime de transport	Prime	25000.00
31	10	Cotisation CNPS	Cotisation	14000.00
32	10	Impôt sur le revenu	Retenue	20000.00
33	11	Prime de transport	Prime	14500.00
34	11	Cotisation CNPS	Cotisation	8120.00
35	11	Impôt sur le revenu	Retenue	11600.00
36	12	Prime de transport	Prime	14000.00
37	12	Prime de rendement	Prime	11200.00
38	12	Cotisation CNPS	Cotisation	7840.00
39	12	Impôt sur le revenu	Retenue	11200.00
40	13	Prime de transport	Prime	25500.00
41	13	Cotisation CNPS	Cotisation	14280.00
42	13	Impôt sur le revenu	Retenue	20400.00
43	14	Prime de transport	Prime	28000.00
44	14	Cotisation CNPS	Cotisation	15680.00
45	14	Impôt sur le revenu	Retenue	22400.00
46	15	Prime de transport	Prime	18000.00
47	15	Cotisation CNPS	Cotisation	10080.00
48	15	Impôt sur le revenu	Retenue	14400.00
49	16	Prime de transport	Prime	15500.00
50	16	Prime de rendement	Prime	12400.00
51	16	Cotisation CNPS	Cotisation	8680.00
52	16	Impôt sur le revenu	Retenue	12400.00
53	17	Prime de transport	Prime	29000.00
54	17	Cotisation CNPS	Cotisation	16240.00
55	17	Impôt sur le revenu	Retenue	23200.00
56	18	Prime de transport	Prime	18000.00
57	18	Cotisation CNPS	Cotisation	10080.00
58	18	Impôt sur le revenu	Retenue	14400.00
59	19	Prime de transport	Prime	23000.00
60	19	Cotisation CNPS	Cotisation	12880.00
61	19	Impôt sur le revenu	Retenue	18400.00
62	20	Prime de transport	Prime	11500.00
63	20	Prime de rendement	Prime	9200.00
64	20	Cotisation CNPS	Cotisation	6440.00
65	20	Impôt sur le revenu	Retenue	9200.00
66	21	Prime de transport	Prime	17000.00
67	21	Cotisation CNPS	Cotisation	9520.00
68	21	Impôt sur le revenu	Retenue	13600.00
69	22	Prime de transport	Prime	13500.00
70	22	Cotisation CNPS	Cotisation	7560.00
71	22	Impôt sur le revenu	Retenue	10800.00
72	23	Prime de transport	Prime	21500.00
73	23	Cotisation CNPS	Cotisation	12040.00
74	23	Impôt sur le revenu	Retenue	17200.00
75	24	Prime de transport	Prime	32000.00
76	24	Prime de rendement	Prime	25600.00
77	24	Cotisation CNPS	Cotisation	17920.00
78	24	Impôt sur le revenu	Retenue	25600.00
79	25	Prime de transport	Prime	11000.00
80	25	Cotisation CNPS	Cotisation	6160.00
81	25	Impôt sur le revenu	Retenue	8800.00
82	26	Prime de transport	Prime	25500.00
83	26	Cotisation CNPS	Cotisation	14280.00
84	26	Impôt sur le revenu	Retenue	20400.00
85	27	Prime de transport	Prime	11000.00
86	27	Cotisation CNPS	Cotisation	6160.00
87	27	Impôt sur le revenu	Retenue	8800.00
88	28	Prime de transport	Prime	25500.00
89	28	Prime de rendement	Prime	20400.00
90	28	Cotisation CNPS	Cotisation	14280.00
91	28	Impôt sur le revenu	Retenue	20400.00
92	29	Prime de transport	Prime	25500.00
93	29	Cotisation CNPS	Cotisation	14280.00
94	29	Impôt sur le revenu	Retenue	20400.00
95	30	Prime de transport	Prime	22500.00
96	30	Cotisation CNPS	Cotisation	12600.00
97	30	Impôt sur le revenu	Retenue	18000.00
98	31	Prime de transport	Prime	35500.00
99	31	Cotisation CNPS	Cotisation	19880.00
100	31	Impôt sur le revenu	Retenue	28400.00
101	32	Prime de transport	Prime	32000.00
102	32	Cotisation CNPS	Cotisation	17920.00
103	32	Impôt sur le revenu	Retenue	25600.00
104	33	Prime de transport	Prime	31500.00
105	33	Cotisation CNPS	Cotisation	17640.00
106	33	Impôt sur le revenu	Retenue	25200.00
107	34	Prime de transport	Prime	31000.00
108	34	Prime de rendement	Prime	24800.00
109	34	Cotisation CNPS	Cotisation	17360.00
110	34	Impôt sur le revenu	Retenue	24800.00
111	35	Prime de transport	Prime	22500.00
112	35	Cotisation CNPS	Cotisation	12600.00
113	35	Impôt sur le revenu	Retenue	18000.00
114	36	Prime de transport	Prime	19500.00
115	36	Cotisation CNPS	Cotisation	10920.00
116	36	Impôt sur le revenu	Retenue	15600.00
117	37	Prime de transport	Prime	16000.00
118	37	Cotisation CNPS	Cotisation	8960.00
119	37	Impôt sur le revenu	Retenue	12800.00
120	38	Prime de transport	Prime	18000.00
121	38	Prime de rendement	Prime	14400.00
122	38	Cotisation CNPS	Cotisation	10080.00
123	38	Impôt sur le revenu	Retenue	14400.00
124	39	Prime de transport	Prime	14000.00
125	39	Cotisation CNPS	Cotisation	7840.00
126	39	Impôt sur le revenu	Retenue	11200.00
127	40	Prime de transport	Prime	25000.00
128	40	Cotisation CNPS	Cotisation	14000.00
129	40	Impôt sur le revenu	Retenue	20000.00
130	41	Prime de transport	Prime	14500.00
131	41	Cotisation CNPS	Cotisation	8120.00
132	41	Impôt sur le revenu	Retenue	11600.00
133	42	Prime de transport	Prime	14000.00
134	42	Prime de rendement	Prime	11200.00
135	42	Cotisation CNPS	Cotisation	7840.00
136	42	Impôt sur le revenu	Retenue	11200.00
137	43	Prime de transport	Prime	25500.00
138	43	Cotisation CNPS	Cotisation	14280.00
139	43	Impôt sur le revenu	Retenue	20400.00
140	44	Prime de transport	Prime	28000.00
141	44	Cotisation CNPS	Cotisation	15680.00
142	44	Impôt sur le revenu	Retenue	22400.00
143	45	Prime de transport	Prime	18000.00
144	45	Cotisation CNPS	Cotisation	10080.00
145	45	Impôt sur le revenu	Retenue	14400.00
146	46	Prime de transport	Prime	15500.00
147	46	Prime de rendement	Prime	12400.00
148	46	Cotisation CNPS	Cotisation	8680.00
149	46	Impôt sur le revenu	Retenue	12400.00
150	47	Prime de transport	Prime	29000.00
151	47	Cotisation CNPS	Cotisation	16240.00
152	47	Impôt sur le revenu	Retenue	23200.00
153	48	Prime de transport	Prime	18000.00
154	48	Cotisation CNPS	Cotisation	10080.00
155	48	Impôt sur le revenu	Retenue	14400.00
156	49	Prime de transport	Prime	23000.00
157	49	Cotisation CNPS	Cotisation	12880.00
158	49	Impôt sur le revenu	Retenue	18400.00
159	50	Prime de transport	Prime	11500.00
160	50	Prime de rendement	Prime	9200.00
161	50	Cotisation CNPS	Cotisation	6440.00
162	50	Impôt sur le revenu	Retenue	9200.00
163	51	Prime de transport	Prime	17000.00
164	51	Cotisation CNPS	Cotisation	9520.00
165	51	Impôt sur le revenu	Retenue	13600.00
166	52	Prime de transport	Prime	13500.00
167	52	Cotisation CNPS	Cotisation	7560.00
168	52	Impôt sur le revenu	Retenue	10800.00
169	53	Prime de transport	Prime	21500.00
170	53	Cotisation CNPS	Cotisation	12040.00
171	53	Impôt sur le revenu	Retenue	17200.00
172	54	Prime de transport	Prime	32000.00
173	54	Prime de rendement	Prime	25600.00
174	54	Cotisation CNPS	Cotisation	17920.00
175	54	Impôt sur le revenu	Retenue	25600.00
176	55	Prime de transport	Prime	11000.00
177	55	Cotisation CNPS	Cotisation	6160.00
178	55	Impôt sur le revenu	Retenue	8800.00
179	56	Prime de transport	Prime	25500.00
180	56	Cotisation CNPS	Cotisation	14280.00
181	56	Impôt sur le revenu	Retenue	20400.00
182	57	Prime de transport	Prime	11000.00
183	57	Cotisation CNPS	Cotisation	6160.00
184	57	Impôt sur le revenu	Retenue	8800.00
185	58	Prime de transport	Prime	25500.00
186	58	Prime de rendement	Prime	20400.00
187	58	Cotisation CNPS	Cotisation	14280.00
188	58	Impôt sur le revenu	Retenue	20400.00
189	59	Prime de transport	Prime	25500.00
190	59	Cotisation CNPS	Cotisation	14280.00
191	59	Impôt sur le revenu	Retenue	20400.00
192	60	Prime de transport	Prime	22500.00
193	60	Cotisation CNPS	Cotisation	12600.00
194	60	Impôt sur le revenu	Retenue	18000.00
195	61	Prime de transport	Prime	35500.00
196	61	Cotisation CNPS	Cotisation	19880.00
197	61	Impôt sur le revenu	Retenue	28400.00
198	62	Prime de transport	Prime	32000.00
199	62	Cotisation CNPS	Cotisation	17920.00
200	62	Impôt sur le revenu	Retenue	25600.00
201	63	Prime de transport	Prime	31500.00
202	63	Cotisation CNPS	Cotisation	17640.00
203	63	Impôt sur le revenu	Retenue	25200.00
204	64	Prime de transport	Prime	31000.00
205	64	Prime de rendement	Prime	24800.00
206	64	Cotisation CNPS	Cotisation	17360.00
207	64	Impôt sur le revenu	Retenue	24800.00
208	65	Prime de transport	Prime	22500.00
209	65	Cotisation CNPS	Cotisation	12600.00
210	65	Impôt sur le revenu	Retenue	18000.00
211	66	Prime de transport	Prime	19500.00
212	66	Cotisation CNPS	Cotisation	10920.00
213	66	Impôt sur le revenu	Retenue	15600.00
214	67	Prime de transport	Prime	16000.00
215	67	Cotisation CNPS	Cotisation	8960.00
216	67	Impôt sur le revenu	Retenue	12800.00
217	68	Prime de transport	Prime	18000.00
218	68	Prime de rendement	Prime	14400.00
219	68	Cotisation CNPS	Cotisation	10080.00
220	68	Impôt sur le revenu	Retenue	14400.00
221	69	Prime de transport	Prime	14000.00
222	69	Cotisation CNPS	Cotisation	7840.00
223	69	Impôt sur le revenu	Retenue	11200.00
224	70	Prime de transport	Prime	25000.00
225	70	Cotisation CNPS	Cotisation	14000.00
226	70	Impôt sur le revenu	Retenue	20000.00
227	71	Prime de transport	Prime	14500.00
228	71	Cotisation CNPS	Cotisation	8120.00
229	71	Impôt sur le revenu	Retenue	11600.00
230	72	Prime de transport	Prime	14000.00
231	72	Prime de rendement	Prime	11200.00
232	72	Cotisation CNPS	Cotisation	7840.00
233	72	Impôt sur le revenu	Retenue	11200.00
234	73	Prime de transport	Prime	25500.00
235	73	Cotisation CNPS	Cotisation	14280.00
236	73	Impôt sur le revenu	Retenue	20400.00
237	74	Prime de transport	Prime	28000.00
238	74	Cotisation CNPS	Cotisation	15680.00
239	74	Impôt sur le revenu	Retenue	22400.00
240	75	Prime de transport	Prime	18000.00
241	75	Cotisation CNPS	Cotisation	10080.00
242	75	Impôt sur le revenu	Retenue	14400.00
243	76	Prime de transport	Prime	15500.00
244	76	Prime de rendement	Prime	12400.00
245	76	Cotisation CNPS	Cotisation	8680.00
246	76	Impôt sur le revenu	Retenue	12400.00
247	77	Prime de transport	Prime	29000.00
248	77	Cotisation CNPS	Cotisation	16240.00
249	77	Impôt sur le revenu	Retenue	23200.00
250	78	Prime de transport	Prime	18000.00
251	78	Cotisation CNPS	Cotisation	10080.00
252	78	Impôt sur le revenu	Retenue	14400.00
253	79	Prime de transport	Prime	23000.00
254	79	Cotisation CNPS	Cotisation	12880.00
255	79	Impôt sur le revenu	Retenue	18400.00
256	80	Prime de transport	Prime	11500.00
257	80	Prime de rendement	Prime	9200.00
258	80	Cotisation CNPS	Cotisation	6440.00
259	80	Impôt sur le revenu	Retenue	9200.00
260	81	Prime de transport	Prime	17000.00
261	81	Cotisation CNPS	Cotisation	9520.00
262	81	Impôt sur le revenu	Retenue	13600.00
263	82	Prime de transport	Prime	13500.00
264	82	Cotisation CNPS	Cotisation	7560.00
265	82	Impôt sur le revenu	Retenue	10800.00
266	83	Prime de transport	Prime	21500.00
267	83	Cotisation CNPS	Cotisation	12040.00
268	83	Impôt sur le revenu	Retenue	17200.00
269	84	Prime de transport	Prime	32000.00
270	84	Prime de rendement	Prime	25600.00
271	84	Cotisation CNPS	Cotisation	17920.00
272	84	Impôt sur le revenu	Retenue	25600.00
273	85	Prime de transport	Prime	11000.00
274	85	Cotisation CNPS	Cotisation	6160.00
275	85	Impôt sur le revenu	Retenue	8800.00
276	86	Prime de transport	Prime	25500.00
277	86	Cotisation CNPS	Cotisation	14280.00
278	86	Impôt sur le revenu	Retenue	20400.00
279	87	Prime de transport	Prime	11000.00
280	87	Cotisation CNPS	Cotisation	6160.00
281	87	Impôt sur le revenu	Retenue	8800.00
282	88	Prime de transport	Prime	25500.00
283	88	Prime de rendement	Prime	20400.00
284	88	Cotisation CNPS	Cotisation	14280.00
285	88	Impôt sur le revenu	Retenue	20400.00
286	89	Prime de transport	Prime	25500.00
287	89	Cotisation CNPS	Cotisation	14280.00
288	89	Impôt sur le revenu	Retenue	20400.00
289	90	Prime de transport	Prime	22500.00
290	90	Cotisation CNPS	Cotisation	12600.00
291	90	Impôt sur le revenu	Retenue	18000.00
\.


--
-- TOC entry 5155 (class 0 OID 65610)
-- Dependencies: 229
-- Data for Name: employe; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.employe (id_employe, matricule, nom, prenom, email, telephone, poste, date_embauche, salaire_base, id_service, id_role, id_candidat) FROM stdin;
1	EMP-0001	Ngono	Nadège	nadege.ngono1@rhmanagement.cm	+237657658652	Responsable RH	2019-02-16	710000.00	3	1	\N
2	EMP-0002	Atangana	Patrick	patrick.atangana2@rhmanagement.cm	+237675495037	Responsable recrutement	2023-04-10	640000.00	3	1	\N
3	EMP-0003	Mekongo	Carine	carine.mekongo3@rhmanagement.cm	+237627938777	Responsable paie	2021-08-07	630000.00	3	1	\N
4	EMP-0004	Fouda	Alain	alain.fouda4@rhmanagement.cm	+237663171723	Responsable administration du personnel	2020-08-09	620000.00	3	1	\N
5	EMP-0005	Atangana	Estelle	estelle.atangana5@rhmanagement.cm	+237683481453	Développeur	2020-05-06	450000.00	1	4	\N
6	EMP-0006	Mvondo	Samuel	samuel.mvondo6@rhmanagement.cm	+237639435912	Comptable	2015-07-14	390000.00	2	4	\N
7	EMP-0007	Ngono	Yannick	yannick.ngono7@rhmanagement.cm	+237655685932	Assistant RH	2023-03-02	320000.00	3	2	\N
8	EMP-0008	Tchinda	Christian	christian.tchinda8@rhmanagement.cm	+237628332890	Chargé de communication	2021-03-26	360000.00	4	4	\N
9	EMP-0009	Bello	Sandrine	sandrine.bello9@rhmanagement.cm	+237684087822	Magasinier	2016-07-09	280000.00	5	4	\N
10	EMP-0010	Nana	Brice	brice.nana10@rhmanagement.cm	+237638394882	Juriste	2019-01-14	500000.00	6	4	\N
11	EMP-0011	Njoya	Samuel	samuel.njoya11@rhmanagement.cm	+237692221064	Technicien de production	2023-02-07	290000.00	7	4	\N
12	EMP-0012	Talla	Mireille	mireille.talla12@rhmanagement.cm	+237642028812	Conseiller clientèle	2022-07-04	280000.00	8	4	\N
13	EMP-0013	Djoumessi	Alain	alain.djoumessi13@rhmanagement.cm	+237632288449	Administrateur systèmes	2022-05-04	510000.00	1	5	\N
14	EMP-0014	Mekongo	Paul	paul.mekongo14@rhmanagement.cm	+237678079468	Contrôleur de gestion	2020-01-25	560000.00	2	3	\N
15	EMP-0015	Belinga	Aïcha	aicha.belinga15@rhmanagement.cm	+237684500720	Chargé de recrutement	2016-09-09	360000.00	3	2	\N
16	EMP-0016	Onana	Eric	eric.onana16@rhmanagement.cm	+237678272815	Community manager	2021-06-12	310000.00	4	2	\N
17	EMP-0017	Tchoua	Yannick	yannick.tchoua17@rhmanagement.cm	+237624056256	Responsable logistique	2022-12-26	580000.00	5	2	\N
18	EMP-0018	Etoundi	Patrick	patrick.etoundi18@rhmanagement.cm	+237612813766	Assistant juridique	2018-10-04	360000.00	6	2	\N
19	EMP-0019	Simo	Murielle	murielle.simo19@rhmanagement.cm	+237647379716	Chef d'équipe	2018-08-20	460000.00	7	2	\N
20	EMP-0020	Nana	Jean	jean.nana20@rhmanagement.cm	+237647780896	Téléconseiller	2016-06-18	230000.00	8	2	\N
21	EMP-0021	Fotso	Murielle	murielle.fotso21@rhmanagement.cm	+237639736304	Technicien réseau	2016-08-03	340000.00	1	2	\N
22	EMP-0022	Mvondo	Sylvie	sylvie.mvondo22@rhmanagement.cm	+237630252491	Caissier	2021-08-19	270000.00	2	3	\N
23	EMP-0023	Talla	Marie	marie.talla23@rhmanagement.cm	+237687265618	Gestionnaire de paie	2023-03-18	430000.00	3	2	\N
24	EMP-0024	Ngono	Clarisse	clarisse.ngono24@rhmanagement.cm	+237619407537	Responsable marketing	2017-08-07	640000.00	4	2	\N
25	EMP-0025	Biyong	Fabrice	fabrice.biyong25@rhmanagement.cm	+237672561600	Chauffeur-livreur	2018-12-04	220000.00	5	2	\N
26	EMP-0026	Essomba	Serge	serge.essomba26@rhmanagement.cm	+237661085563	Juriste	2016-03-01	510000.00	6	2	\N
27	EMP-0027	Nkoulou	Yannick	yannick.nkoulou27@rhmanagement.cm	+237614915869	Opérateur de production	2017-03-22	220000.00	7	2	\N
28	EMP-0028	Kamga	Viviane	viviane.kamga28@rhmanagement.cm	+237687768825	Responsable service client	2019-01-23	510000.00	8	2	\N
29	EMP-0029	Belinga	Flora	flora.belinga29@rhmanagement.cm	+237631258149	Analyste de données	2021-10-04	510000.00	1	2	\N
30	EMP-0030	Yimga	Ornella	ornella.yimga30@rhmanagement.cm	+237642153128	Trésorier	2016-10-27	450000.00	2	3	\N
31	EMP-0031	Tchoua	Alain	alain.tchoua31@rhmanagement.cm	+237615722685	Assistant RH	2016-11-25	310000.00	3	2	\N
32	EMP-0032	Nkoulou	Alain	alain.nkoulou32@rhmanagement.cm	+237616183304	Chargé de communication	2022-11-10	350000.00	4	2	\N
33	EMP-0033	Tchoua	Patrick	patrick.tchoua33@rhmanagement.cm	+237662880823	Gestionnaire de stock	2020-09-23	340000.00	5	2	\N
34	EMP-0034	Fokou	Eric	eric.fokou34@rhmanagement.cm	+237633886743	Assistant juridique	2019-05-27	370000.00	6	2	\N
35	EMP-0035	Mekongo	Estelle	estelle.mekongo35@rhmanagement.cm	+237668704815	Ingénieur qualité	2024-04-23	540000.00	7	2	\N
36	EMP-0036	Fokou	Josiane	josiane.fokou36@rhmanagement.cm	+237654748867	Conseiller clientèle	2017-10-13	270000.00	8	2	\N
37	EMP-0037	Tagne	Carine	carine.tagne37@rhmanagement.cm	+237634662972	Chef de projet SI	2022-09-03	670000.00	1	2	\N
38	EMP-0038	Owona	Franck	franck.owona38@rhmanagement.cm	+237683284122	Comptable	2017-01-07	410000.00	2	3	\N
39	EMP-0039	Nana	Lydie	lydie.nana39@rhmanagement.cm	+237654774289	Chargé de recrutement	2020-06-06	400000.00	3	2	\N
40	EMP-0040	Eyenga	Paul	paul.eyenga40@rhmanagement.cm	+237690095282	Community manager	2015-03-23	300000.00	4	2	\N
41	EMP-0041	Yimga	Alain	alain.yimga41@rhmanagement.cm	+237640981531	Magasinier	2018-12-25	250000.00	5	2	\N
42	EMP-0042	Fokou	Roland	roland.fokou42@rhmanagement.cm	+237624993952	Juriste	2016-05-03	520000.00	6	2	\N
43	EMP-0043	Kenfack	Christian	christian.kenfack43@rhmanagement.cm	+237666522928	Technicien de production	2015-03-29	310000.00	7	2	\N
44	EMP-0044	Djoumessi	Clarisse	clarisse.djoumessi44@rhmanagement.cm	+237630310717	Téléconseiller	2021-05-21	270000.00	8	2	\N
45	EMP-0045	Bello	Murielle	murielle.bello45@rhmanagement.cm	+237621499847	Développeur	2023-08-21	450000.00	1	2	\N
46	EMP-0046	Ateba	Lydie	lydie.ateba1@mail.cm	+237619869800	Contrôleur de gestion	2025-12-02	530000.00	2	3	1
47	EMP-0047	Essomba	Gilbert	gilbert.essomba2@mail.cm	+237641268798	Gestionnaire de paie	2025-12-17	420000.00	3	2	2
48	EMP-0048	Talla	Eric	eric.talla3@mail.cm	+237675530932	Responsable marketing	2026-01-01	630000.00	4	2	3
49	EMP-0049	Mekongo	Armand	armand.mekongo4@mail.cm	+237611289796	Responsable logistique	2026-01-16	600000.00	5	2	4
50	EMP-0050	Tagne	Eric	eric.tagne5@mail.cm	+237699592242	Assistant juridique	2026-01-31	330000.00	6	2	5
51	EMP-0051	Eyenga	Sylvie	sylvie.eyenga6@mail.cm	+237691160452	Chef d'équipe	2026-02-15	430000.00	7	2	6
52	EMP-0052	Essomba	Boris	boris.essomba7@mail.cm	+237694332989	Responsable service client	2026-03-02	500000.00	8	2	7
53	EMP-0053	Tamba	Pascaline	pascaline.tamba8@mail.cm	+237614737247	Administrateur systèmes	2026-03-17	510000.00	1	2	8
54	EMP-0054	Atangana	Viviane	viviane.atangana9@mail.cm	+237667551302	Caissier	2026-04-01	290000.00	2	3	9
55	EMP-0055	Atangana	Rachel	rachel.atangana10@mail.cm	+237655060033	Assistant RH	2026-04-06	300000.00	3	2	10
56	EMP-0056	Tagne	Clarisse	clarisse.tagne11@mail.cm	+237690815683	Chargé de communication	2026-04-21	340000.00	4	2	11
57	EMP-0057	Kouam	Viviane	viviane.kouam12@mail.cm	+237684126363	Chauffeur-livreur	2026-05-06	240000.00	5	2	12
58	EMP-0058	Biyong	Patrick	patrick.biyong13@mail.cm	+237654930131	Juriste	2026-05-21	530000.00	6	2	13
59	EMP-0059	Ndzana	Franck	franck.ndzana14@mail.cm	+237676777011	Opérateur de production	2026-06-05	240000.00	7	2	14
60	EMP-0060	Mekongo	Lydie	lydie.mekongo15@mail.cm	+237660029909	Conseiller clientèle	2026-06-20	260000.00	8	2	15
\.


--
-- TOC entry 5166 (class 0 OID 65783)
-- Dependencies: 240
-- Data for Name: entretien; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.entretien (id_entretien, id_candidature, id_responsable, date_entretien, heure, lieu, type, resultat, statut) FROM stdin;
1	1	1	2025-11-17	09:00:00	Salle de réunion A	Visioconférence	Favorable	réalisé
2	2	2	2025-12-02	10:30:00	Visioconférence Zoom	Téléphonique	Favorable	réalisé
3	3	3	2025-12-17	11:00:00	Google Meet	Présentiel	Favorable	réalisé
4	4	4	2026-01-01	12:30:00	Agence de Yaoundé	Visioconférence	Favorable	réalisé
5	5	1	2026-01-16	13:00:00	Siège - Douala	Téléphonique	Favorable	réalisé
6	6	2	2026-01-31	14:30:00	Salle de réunion A	Présentiel	Favorable	réalisé
7	7	3	2026-02-15	15:00:00	Visioconférence Zoom	Visioconférence	Favorable	réalisé
8	8	4	2026-03-02	08:30:00	Google Meet	Téléphonique	Favorable	réalisé
9	9	1	2026-03-17	09:00:00	Agence de Yaoundé	Présentiel	Favorable	réalisé
10	10	2	2026-03-22	10:30:00	Siège - Douala	Visioconférence	Favorable	réalisé
11	11	3	2026-04-06	11:00:00	Salle de réunion A	Téléphonique	Favorable	réalisé
12	12	4	2026-04-21	12:30:00	Visioconférence Zoom	Présentiel	Favorable	réalisé
13	13	1	2026-05-06	13:00:00	Google Meet	Visioconférence	Favorable	réalisé
14	14	2	2026-05-21	14:30:00	Agence de Yaoundé	Téléphonique	Favorable	réalisé
15	15	3	2026-06-05	15:00:00	Siège - Douala	Présentiel	Favorable	réalisé
16	16	4	2026-06-20	08:30:00	Salle de réunion A	Visioconférence	Défavorable	réalisé
17	17	1	2026-12-08	09:00:00	Visioconférence Zoom	Téléphonique	\N	planifié
18	18	2	2026-12-09	10:30:00	Google Meet	Présentiel	\N	planifié
19	19	3	2026-12-10	11:00:00	Agence de Yaoundé	Visioconférence	\N	planifié
20	20	4	2026-12-11	12:30:00	Siège - Douala	Téléphonique	\N	planifié
21	21	1	2025-11-17	13:00:00	Salle de réunion A	Présentiel	Défavorable	réalisé
22	22	2	2025-12-02	14:30:00	Visioconférence Zoom	Visioconférence	Défavorable	réalisé
23	23	3	2025-12-17	15:00:00	Google Meet	Téléphonique	Défavorable	réalisé
24	24	4	2026-01-01	08:30:00	Agence de Yaoundé	Présentiel	Défavorable	réalisé
25	25	1	2026-01-16	09:00:00	Siège - Douala	Visioconférence	\N	annulé
26	26	2	2026-01-31	10:30:00	Salle de réunion A	Téléphonique	Défavorable	réalisé
27	27	3	2026-02-15	11:00:00	Visioconférence Zoom	Présentiel	Défavorable	réalisé
28	28	4	2026-03-02	12:30:00	Google Meet	Visioconférence	Défavorable	réalisé
29	29	1	2026-03-17	13:00:00	Agence de Yaoundé	Téléphonique	Défavorable	réalisé
30	30	2	2026-03-22	14:30:00	Siège - Douala	Présentiel	\N	annulé
\.


--
-- TOC entry 5174 (class 0 OID 65885)
-- Dependencies: 248
-- Data for Name: heure_sup; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.heure_sup (id_heure_sup, id_employe, date, nb_heures, taux_majoration, statut) FROM stdin;
1	18	2026-10-05	5.00	1.50	validée
2	10	2026-09-14	3.00	1.20	validée
3	16	2026-09-30	2.50	1.30	validée
4	12	2026-10-29	1.50	1.30	validée
5	13	2026-10-16	6.00	1.30	validée
6	30	2026-11-12	2.50	1.20	en attente
7	30	2026-09-02	1.50	1.20	validée
8	5	2026-09-02	2.50	1.30	validée
9	22	2026-09-25	3.00	1.20	validée
10	26	2026-11-12	4.00	1.30	en attente
11	6	2026-11-05	2.50	1.50	validée
12	3	2026-10-22	2.50	1.20	validée
13	17	2026-11-25	2.50	1.50	validée
14	5	2026-09-10	4.00	1.20	validée
15	4	2026-11-27	2.50	1.50	validée
16	8	2026-10-02	6.00	1.30	validée
17	8	2026-10-12	5.00	1.20	validée
18	20	2026-11-24	2.50	1.30	en attente
19	13	2026-11-11	5.00	1.50	validée
20	26	2026-09-02	1.50	1.20	validée
21	2	2026-10-06	6.00	1.20	validée
22	18	2026-10-06	2.00	1.30	validée
23	15	2026-09-15	2.50	1.20	validée
24	20	2026-10-09	3.00	1.20	validée
25	20	2026-09-25	2.50	1.50	validée
26	28	2026-10-29	4.00	1.20	validée
27	25	2026-09-28	5.00	1.30	validée
28	14	2026-09-22	2.50	1.20	validée
29	13	2026-11-25	2.50	1.20	validée
30	26	2026-11-03	4.00	1.20	en attente
31	29	2026-11-19	1.50	1.20	validée
32	29	2026-09-10	6.00	1.50	validée
33	15	2026-11-09	1.50	1.30	validée
34	6	2026-09-01	1.50	1.50	validée
35	17	2026-10-15	2.50	1.20	validée
36	19	2026-10-14	2.50	1.20	validée
37	24	2026-10-06	6.00	1.50	validée
38	13	2026-09-30	2.00	1.20	validée
39	2	2026-11-25	6.00	1.20	validée
40	20	2026-09-22	4.00	1.30	validée
\.


--
-- TOC entry 5162 (class 0 OID 65718)
-- Dependencies: 236
-- Data for Name: offre_emploi; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.offre_emploi (id_offre, id_responsable, id_besoin, titre, description, profil_requis, date_publication, date_limite, statut) FROM stdin;
1	1	1	Développeur Backend Django	Nous recherchons un(e) Développeur Backend Django pour rejoindre nos équipes à Douala (offre n°1).	Diplôme Bac+3 minimum, expérience pertinente pour le poste de Développeur Backend Django.	2025-11-03	2025-12-03	clôturée
2	2	2	Comptable senior	Nous recherchons un(e) Comptable senior pour rejoindre nos équipes à Douala (offre n°2).	Diplôme Bac+3 minimum, expérience pertinente pour le poste de Comptable senior.	2025-11-17	2025-12-17	clôturée
3	3	3	Chargé(e) de recrutement	Nous recherchons un(e) Chargé(e) de recrutement pour rejoindre nos équipes à Douala (offre n°3).	Diplôme Bac+3 minimum, expérience pertinente pour le poste de Chargé(e) de recrutement.	2025-12-01	2025-12-31	clôturée
4	4	4	Technicien réseau	Nous recherchons un(e) Technicien réseau pour rejoindre nos équipes à Douala (offre n°4).	Diplôme Bac+3 minimum, expérience pertinente pour le poste de Technicien réseau.	2025-12-15	2026-01-14	clôturée
5	1	5	Assistant(e) juridique	Nous recherchons un(e) Assistant(e) juridique pour rejoindre nos équipes à Douala (offre n°5).	Diplôme Bac+3 minimum, expérience pertinente pour le poste de Assistant(e) juridique.	2025-12-29	2026-01-28	clôturée
6	2	6	Community manager	Nous recherchons un(e) Community manager pour rejoindre nos équipes à Douala (offre n°6).	Diplôme Bac+3 minimum, expérience pertinente pour le poste de Community manager.	2026-01-12	2026-02-11	clôturée
7	3	7	Magasinier	Nous recherchons un(e) Magasinier pour rejoindre nos équipes à Douala (offre n°7).	Diplôme Bac+3 minimum, expérience pertinente pour le poste de Magasinier.	2026-01-26	2026-02-25	clôturée
8	4	8	Ingénieur qualité	Nous recherchons un(e) Ingénieur qualité pour rejoindre nos équipes à Douala (offre n°8).	Diplôme Bac+3 minimum, expérience pertinente pour le poste de Ingénieur qualité.	2026-02-09	2026-03-11	clôturée
9	1	9	Conseiller clientèle	Nous recherchons un(e) Conseiller clientèle pour rejoindre nos équipes à Douala (offre n°9).	Diplôme Bac+3 minimum, expérience pertinente pour le poste de Conseiller clientèle.	2026-02-23	2026-03-25	clôturée
10	2	10	Analyste de données	Nous recherchons un(e) Analyste de données pour rejoindre nos équipes à Douala (offre n°10).	Diplôme Bac+3 minimum, expérience pertinente pour le poste de Analyste de données.	2026-03-09	2026-04-08	clôturée
11	3	11	Administrateur systèmes	Nous recherchons un(e) Administrateur systèmes pour rejoindre nos équipes à Douala (offre n°11).	Diplôme Bac+3 minimum, expérience pertinente pour le poste de Administrateur systèmes.	2026-03-23	2026-04-22	clôturée
12	4	12	Contrôleur de gestion	Nous recherchons un(e) Contrôleur de gestion pour rejoindre nos équipes à Douala (offre n°12).	Diplôme Bac+3 minimum, expérience pertinente pour le poste de Contrôleur de gestion.	2026-04-06	2026-05-06	clôturée
13	1	\N	Gestionnaire de paie	Nous recherchons un(e) Gestionnaire de paie pour rejoindre nos équipes à Douala (offre n°13).	Diplôme Bac+3 minimum, expérience pertinente pour le poste de Gestionnaire de paie.	2026-04-20	2026-05-20	clôturée
14	2	\N	Responsable logistique	Nous recherchons un(e) Responsable logistique pour rejoindre nos équipes à Douala (offre n°14).	Diplôme Bac+3 minimum, expérience pertinente pour le poste de Responsable logistique.	2026-05-04	2026-06-03	clôturée
15	3	\N	Juriste d'entreprise	Nous recherchons un(e) Juriste d'entreprise pour rejoindre nos équipes à Douala (offre n°15).	Diplôme Bac+3 minimum, expérience pertinente pour le poste de Juriste d'entreprise.	2026-05-18	2026-06-17	clôturée
16	4	\N	Chef d'équipe production	Nous recherchons un(e) Chef d'équipe production pour rejoindre nos équipes à Douala (offre n°16).	Diplôme Bac+3 minimum, expérience pertinente pour le poste de Chef d'équipe production.	2026-06-01	2026-07-01	clôturée
17	1	\N	Chargé(e) de communication	Nous recherchons un(e) Chargé(e) de communication pour rejoindre nos équipes à Douala (offre n°17).	Diplôme Bac+3 minimum, expérience pertinente pour le poste de Chargé(e) de communication.	2026-10-20	2027-01-31	ouverte
18	2	\N	Téléconseiller	Nous recherchons un(e) Téléconseiller pour rejoindre nos équipes à Douala (offre n°18).	Diplôme Bac+3 minimum, expérience pertinente pour le poste de Téléconseiller.	2026-10-25	2027-01-31	ouverte
19	3	\N	Développeur Frontend	Nous recherchons un(e) Développeur Frontend pour rejoindre nos équipes à Douala (offre n°19).	Diplôme Bac+3 minimum, expérience pertinente pour le poste de Développeur Frontend.	2026-10-30	2027-01-31	ouverte
20	4	\N	Trésorier	Nous recherchons un(e) Trésorier pour rejoindre nos équipes à Douala (offre n°20).	Diplôme Bac+3 minimum, expérience pertinente pour le poste de Trésorier.	2026-11-04	2027-01-31	ouverte
\.


--
-- TOC entry 5172 (class 0 OID 65866)
-- Dependencies: 246
-- Data for Name: periode_paie; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.periode_paie (id_periode, mois, annee, date_debut, date_fin, statut) FROM stdin;
1	1	2026	2026-01-01	2026-01-31	clôturée
2	2	2026	2026-02-01	2026-02-28	clôturée
3	3	2026	2026-03-01	2026-03-31	clôturée
4	4	2026	2026-04-01	2026-04-30	clôturée
5	5	2026	2026-05-01	2026-05-31	clôturée
6	6	2026	2026-06-01	2026-06-30	clôturée
7	7	2026	2026-07-01	2026-07-31	clôturée
8	8	2026	2026-08-01	2026-08-31	clôturée
9	9	2026	2026-09-01	2026-09-30	clôturée
10	10	2026	2026-10-01	2026-10-31	clôturée
11	11	2026	2026-11-01	2026-11-30	ouverte
12	12	2026	2026-12-01	2026-12-31	ouverte
\.


--
-- TOC entry 5170 (class 0 OID 65838)
-- Dependencies: 244
-- Data for Name: permission; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.permission (id_permission, id_employe, id_responsable, motif, date_demande, date_debut, date_fin, statut) FROM stdin;
1	41	1	Rendez-vous médical (demande n°1)	2026-03-06	2026-03-10	2026-03-12	acceptée
2	47	2	Formation (demande n°2)	2026-03-13	2026-03-18	2026-03-21	acceptée
3	23	3	Démarches administratives (demande n°3)	2026-03-20	2026-03-26	2026-03-30	acceptée
4	45	4	Déménagement (demande n°4)	2026-03-28	2026-04-04	2026-04-05	refusée
5	42	1	Mariage d'un proche (demande n°5)	2026-04-09	2026-04-12	2026-04-14	acceptée
6	53	2	Deuil familial (demande n°6)	2026-04-16	2026-04-20	2026-04-23	acceptée
7	27	3	Examen universitaire (demande n°7)	2026-04-24	2026-04-29	2026-05-03	acceptée
8	22	4	Voyage professionnel (demande n°8)	2026-05-01	2026-05-07	2026-05-08	refusée
9	46	1	Cérémonie traditionnelle (demande n°9)	2026-05-08	2026-05-15	2026-05-17	acceptée
10	54	2	Événement familial (demande n°10)	2026-05-21	2026-05-24	2026-05-27	acceptée
11	44	3	Rendez-vous médical (demande n°11)	2026-05-28	2026-06-01	2026-06-05	acceptée
12	26	4	Formation (demande n°12)	2026-06-04	2026-06-09	2026-06-10	refusée
13	7	1	Démarches administratives (demande n°13)	2026-06-11	2026-06-17	2026-06-19	acceptée
14	33	2	Déménagement (demande n°14)	2026-06-19	2026-06-26	2026-06-29	acceptée
15	1	3	Mariage d'un proche (demande n°15)	2026-07-01	2026-07-04	2026-07-08	acceptée
16	5	4	Deuil familial (demande n°16)	2026-07-08	2026-07-12	2026-07-13	refusée
17	57	1	Examen universitaire (demande n°17)	2026-07-16	2026-07-21	2026-07-23	acceptée
18	19	2	Voyage professionnel (demande n°18)	2026-07-23	2026-07-29	2026-08-01	acceptée
19	48	3	Cérémonie traditionnelle (demande n°19)	2026-07-30	2026-08-06	2026-08-10	acceptée
20	28	4	Événement familial (demande n°20)	2026-08-12	2026-08-15	2026-08-16	refusée
21	60	1	Rendez-vous médical (demande n°21)	2026-08-19	2026-08-23	2026-08-25	acceptée
22	4	2	Formation (demande n°22)	2026-08-26	2026-08-31	2026-09-03	acceptée
23	8	3	Démarches administratives (demande n°23)	2026-09-02	2026-09-08	2026-09-12	acceptée
24	16	4	Déménagement (demande n°24)	2026-09-10	2026-09-17	2026-09-18	refusée
25	6	1	Mariage d'un proche (demande n°25)	2026-09-22	2026-09-25	2026-09-27	acceptée
26	35	2	Deuil familial (demande n°26)	2026-09-29	2026-10-03	2026-10-06	acceptée
27	49	3	Examen universitaire (demande n°27)	2026-10-07	2026-10-12	2026-10-16	acceptée
28	43	4	Voyage professionnel (demande n°28)	2026-10-14	2026-10-20	2026-10-21	refusée
29	31	1	Cérémonie traditionnelle (demande n°29)	2026-10-21	2026-10-28	2026-10-30	acceptée
30	25	2	Événement familial (demande n°30)	2026-11-03	2026-11-06	2026-11-09	acceptée
31	3	3	Rendez-vous médical (demande n°31)	2026-11-10	2026-11-14	2026-11-18	acceptée
32	51	4	Formation (demande n°32)	2026-11-17	2026-11-22	2026-11-23	refusée
33	40	1	Démarches administratives (demande n°33)	2026-11-24	2026-11-30	2026-12-02	acceptée
34	34	\N	Déménagement (demande n°34)	2026-12-02	2026-12-09	2026-12-12	en attente
35	21	\N	Mariage d'un proche (demande n°35)	2026-12-14	2026-12-17	2026-12-21	en attente
36	32	\N	Deuil familial (demande n°36)	2026-12-21	2026-12-25	2026-12-26	en attente
37	38	\N	Examen universitaire (demande n°37)	2026-12-29	2027-01-03	2027-01-05	en attente
38	39	\N	Voyage professionnel (demande n°38)	2027-01-05	2027-01-11	2027-01-14	en attente
39	59	\N	Cérémonie traditionnelle (demande n°39)	2027-01-12	2027-01-19	2027-01-23	en attente
40	36	\N	Événement familial (demande n°40)	2027-01-25	2027-01-28	2027-01-29	en attente
\.


--
-- TOC entry 5156 (class 0 OID 65654)
-- Dependencies: 230
-- Data for Name: responsable_rh; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.responsable_rh (id_employe, date_prise_fonction) FROM stdin;
1	2019-03-18
2	2023-05-10
3	2021-09-06
4	2020-09-08
\.


--
-- TOC entry 5150 (class 0 OID 65568)
-- Dependencies: 224
-- Data for Name: role; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.role (id_role, libelle, description) FROM stdin;
1	Responsable RH	Gestion complète des ressources humaines
2	Employé	Accès à son espace personnel
3	Comptable	Accès à la paie
4	Chef de service	Gestion de son service
5	Administrateur	Administration des comptes et des droits
\.


--
-- TOC entry 5151 (class 0 OID 65576)
-- Dependencies: 225
-- Data for Name: role_droit_acces; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.role_droit_acces (id_role, id_droit) FROM stdin;
1	1
1	2
1	3
1	4
1	5
1	6
1	7
1	8
1	9
1	10
1	11
1	12
1	13
2	9
2	11
3	1
3	7
3	8
3	9
3	11
4	1
4	9
4	10
4	11
4	13
5	1
5	12
5	13
\.


--
-- TOC entry 5146 (class 0 OID 65543)
-- Dependencies: 220
-- Data for Name: service; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.service (id_service, nom, description, id_chef) FROM stdin;
1	Informatique	Systèmes d'information et réseaux	5
2	Finance et Comptabilité	Comptabilité, trésorerie et contrôle de gestion	6
3	Ressources Humaines	Recrutement, paie et administration du personnel	1
4	Marketing	Communication et marketing	8
5	Logistique	Approvisionnement, stock et transport	9
6	Juridique	Conseil juridique et conformité	10
7	Production	Fabrication et contrôle qualité	11
8	Service Client	Relation client et assistance	12
\.


--
-- TOC entry 5180 (class 0 OID 65965)
-- Dependencies: 254
-- Data for Name: tableau_de_bord; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.tableau_de_bord (id_tableau, nb_employes, nb_candidatures, nb_permissions_en_attente, masse_salariale, date_actualisation, id_responsable) FROM stdin;
1	60	60	7	24850000.00	2026-12-01 08:00:00	1
\.


--
-- TOC entry 5203 (class 0 OID 0)
-- Dependencies: 233
-- Name: besoin_personnel_id_besoin_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.besoin_personnel_id_besoin_seq', 15, true);


--
-- TOC entry 5204 (class 0 OID 0)
-- Dependencies: 249
-- Name: bulletin_paie_id_bulletin_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.bulletin_paie_id_bulletin_seq', 90, true);


--
-- TOC entry 5205 (class 0 OID 0)
-- Dependencies: 226
-- Name: candidat_id_candidat_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.candidat_id_candidat_seq', 60, true);


--
-- TOC entry 5206 (class 0 OID 0)
-- Dependencies: 237
-- Name: candidature_id_candidature_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.candidature_id_candidature_seq', 60, true);


--
-- TOC entry 5207 (class 0 OID 0)
-- Dependencies: 231
-- Name: compte_id_compte_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.compte_id_compte_seq', 60, true);


--
-- TOC entry 5208 (class 0 OID 0)
-- Dependencies: 241
-- Name: contrat_id_contrat_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.contrat_id_contrat_seq', 60, true);


--
-- TOC entry 5209 (class 0 OID 0)
-- Dependencies: 221
-- Name: droit_acces_id_droit_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.droit_acces_id_droit_seq', 13, true);


--
-- TOC entry 5210 (class 0 OID 0)
-- Dependencies: 251
-- Name: element_paie_id_element_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.element_paie_id_element_seq', 291, true);


--
-- TOC entry 5211 (class 0 OID 0)
-- Dependencies: 228
-- Name: employe_id_employe_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.employe_id_employe_seq', 60, true);


--
-- TOC entry 5212 (class 0 OID 0)
-- Dependencies: 239
-- Name: entretien_id_entretien_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.entretien_id_entretien_seq', 30, true);


--
-- TOC entry 5213 (class 0 OID 0)
-- Dependencies: 247
-- Name: heure_sup_id_heure_sup_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.heure_sup_id_heure_sup_seq', 40, true);


--
-- TOC entry 5214 (class 0 OID 0)
-- Dependencies: 235
-- Name: offre_emploi_id_offre_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.offre_emploi_id_offre_seq', 20, true);


--
-- TOC entry 5215 (class 0 OID 0)
-- Dependencies: 245
-- Name: periode_paie_id_periode_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.periode_paie_id_periode_seq', 12, true);


--
-- TOC entry 5216 (class 0 OID 0)
-- Dependencies: 243
-- Name: permission_id_permission_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.permission_id_permission_seq', 40, true);


--
-- TOC entry 5217 (class 0 OID 0)
-- Dependencies: 223
-- Name: role_id_role_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.role_id_role_seq', 5, true);


--
-- TOC entry 5218 (class 0 OID 0)
-- Dependencies: 219
-- Name: service_id_service_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.service_id_service_seq', 8, true);


--
-- TOC entry 5219 (class 0 OID 0)
-- Dependencies: 253
-- Name: tableau_de_bord_id_tableau_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.tableau_de_bord_id_tableau_seq', 1, true);


--
-- TOC entry 4937 (class 2606 OID 65711)
-- Name: besoin_personnel besoin_personnel_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.besoin_personnel
    ADD CONSTRAINT besoin_personnel_pkey PRIMARY KEY (id_besoin);


--
-- TOC entry 4962 (class 2606 OID 65931)
-- Name: bulletin_paie bulletin_paie_id_employe_id_periode_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.bulletin_paie
    ADD CONSTRAINT bulletin_paie_id_employe_id_periode_key UNIQUE (id_employe, id_periode);


--
-- TOC entry 4964 (class 2606 OID 65929)
-- Name: bulletin_paie bulletin_paie_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.bulletin_paie
    ADD CONSTRAINT bulletin_paie_pkey PRIMARY KEY (id_bulletin);


--
-- TOC entry 4917 (class 2606 OID 65608)
-- Name: candidat candidat_email_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.candidat
    ADD CONSTRAINT candidat_email_key UNIQUE (email);


--
-- TOC entry 4919 (class 2606 OID 65606)
-- Name: candidat candidat_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.candidat
    ADD CONSTRAINT candidat_pkey PRIMARY KEY (id_candidat);


--
-- TOC entry 4942 (class 2606 OID 65766)
-- Name: candidature candidature_id_offre_id_candidat_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.candidature
    ADD CONSTRAINT candidature_id_offre_id_candidat_key UNIQUE (id_offre, id_candidat);


--
-- TOC entry 4944 (class 2606 OID 65764)
-- Name: candidature candidature_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.candidature
    ADD CONSTRAINT candidature_pkey PRIMARY KEY (id_candidature);


--
-- TOC entry 4931 (class 2606 OID 65683)
-- Name: compte compte_id_employe_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.compte
    ADD CONSTRAINT compte_id_employe_key UNIQUE (id_employe);


--
-- TOC entry 4933 (class 2606 OID 65685)
-- Name: compte compte_login_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.compte
    ADD CONSTRAINT compte_login_key UNIQUE (login);


--
-- TOC entry 4935 (class 2606 OID 65681)
-- Name: compte compte_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.compte
    ADD CONSTRAINT compte_pkey PRIMARY KEY (id_compte);


--
-- TOC entry 4950 (class 2606 OID 65826)
-- Name: contrat contrat_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.contrat
    ADD CONSTRAINT contrat_pkey PRIMARY KEY (id_contrat);


--
-- TOC entry 4909 (class 2606 OID 65566)
-- Name: droit_acces droit_acces_code_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.droit_acces
    ADD CONSTRAINT droit_acces_code_key UNIQUE (code);


--
-- TOC entry 4911 (class 2606 OID 65564)
-- Name: droit_acces droit_acces_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.droit_acces
    ADD CONSTRAINT droit_acces_pkey PRIMARY KEY (id_droit);


--
-- TOC entry 4968 (class 2606 OID 65958)
-- Name: element_paie element_paie_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.element_paie
    ADD CONSTRAINT element_paie_pkey PRIMARY KEY (id_element);


--
-- TOC entry 4921 (class 2606 OID 65631)
-- Name: employe employe_email_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.employe
    ADD CONSTRAINT employe_email_key UNIQUE (email);


--
-- TOC entry 4923 (class 2606 OID 65633)
-- Name: employe employe_id_candidat_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.employe
    ADD CONSTRAINT employe_id_candidat_key UNIQUE (id_candidat);


--
-- TOC entry 4925 (class 2606 OID 65629)
-- Name: employe employe_matricule_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.employe
    ADD CONSTRAINT employe_matricule_key UNIQUE (matricule);


--
-- TOC entry 4927 (class 2606 OID 65627)
-- Name: employe employe_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.employe
    ADD CONSTRAINT employe_pkey PRIMARY KEY (id_employe);


--
-- TOC entry 4948 (class 2606 OID 65798)
-- Name: entretien entretien_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.entretien
    ADD CONSTRAINT entretien_pkey PRIMARY KEY (id_entretien);


--
-- TOC entry 4960 (class 2606 OID 65899)
-- Name: heure_sup heure_sup_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.heure_sup
    ADD CONSTRAINT heure_sup_pkey PRIMARY KEY (id_heure_sup);


--
-- TOC entry 4940 (class 2606 OID 65737)
-- Name: offre_emploi offre_emploi_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.offre_emploi
    ADD CONSTRAINT offre_emploi_pkey PRIMARY KEY (id_offre);


--
-- TOC entry 4956 (class 2606 OID 65883)
-- Name: periode_paie periode_paie_mois_annee_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.periode_paie
    ADD CONSTRAINT periode_paie_mois_annee_key UNIQUE (mois, annee);


--
-- TOC entry 4958 (class 2606 OID 65881)
-- Name: periode_paie periode_paie_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.periode_paie
    ADD CONSTRAINT periode_paie_pkey PRIMARY KEY (id_periode);


--
-- TOC entry 4954 (class 2606 OID 65854)
-- Name: permission permission_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.permission
    ADD CONSTRAINT permission_pkey PRIMARY KEY (id_permission);


--
-- TOC entry 4929 (class 2606 OID 65660)
-- Name: responsable_rh responsable_rh_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.responsable_rh
    ADD CONSTRAINT responsable_rh_pkey PRIMARY KEY (id_employe);


--
-- TOC entry 4915 (class 2606 OID 65582)
-- Name: role_droit_acces role_droit_acces_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.role_droit_acces
    ADD CONSTRAINT role_droit_acces_pkey PRIMARY KEY (id_role, id_droit);


--
-- TOC entry 4913 (class 2606 OID 65575)
-- Name: role role_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.role
    ADD CONSTRAINT role_pkey PRIMARY KEY (id_role);


--
-- TOC entry 4905 (class 2606 OID 65554)
-- Name: service service_id_chef_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.service
    ADD CONSTRAINT service_id_chef_key UNIQUE (id_chef);


--
-- TOC entry 4907 (class 2606 OID 65552)
-- Name: service service_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.service
    ADD CONSTRAINT service_pkey PRIMARY KEY (id_service);


--
-- TOC entry 4971 (class 2606 OID 65981)
-- Name: tableau_de_bord tableau_de_bord_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tableau_de_bord
    ADD CONSTRAINT tableau_de_bord_pkey PRIMARY KEY (id_tableau);


--
-- TOC entry 4965 (class 1259 OID 65987)
-- Name: idx_bulletin_employe; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_bulletin_employe ON public.bulletin_paie USING btree (id_employe);


--
-- TOC entry 4966 (class 1259 OID 65988)
-- Name: idx_bulletin_periode; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_bulletin_periode ON public.bulletin_paie USING btree (id_periode);


--
-- TOC entry 4945 (class 1259 OID 65984)
-- Name: idx_candidature_candidat; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_candidature_candidat ON public.candidature USING btree (id_candidat);


--
-- TOC entry 4946 (class 1259 OID 65983)
-- Name: idx_candidature_offre; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_candidature_offre ON public.candidature USING btree (id_offre);


--
-- TOC entry 4951 (class 1259 OID 65985)
-- Name: idx_contrat_employe; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_contrat_employe ON public.contrat USING btree (id_employe);


--
-- TOC entry 4969 (class 1259 OID 65989)
-- Name: idx_element_bulletin; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_element_bulletin ON public.element_paie USING btree (id_bulletin);


--
-- TOC entry 4938 (class 1259 OID 65982)
-- Name: idx_offre_besoin; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_offre_besoin ON public.offre_emploi USING btree (id_besoin);


--
-- TOC entry 4952 (class 1259 OID 65986)
-- Name: idx_permission_employe; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_permission_employe ON public.permission USING btree (id_employe);


--
-- TOC entry 4980 (class 2606 OID 65712)
-- Name: besoin_personnel besoin_personnel_id_responsable_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.besoin_personnel
    ADD CONSTRAINT besoin_personnel_id_responsable_fkey FOREIGN KEY (id_responsable) REFERENCES public.responsable_rh(id_employe);


--
-- TOC entry 4993 (class 2606 OID 65937)
-- Name: bulletin_paie bulletin_paie_id_employe_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.bulletin_paie
    ADD CONSTRAINT bulletin_paie_id_employe_fkey FOREIGN KEY (id_employe) REFERENCES public.employe(id_employe) ON DELETE CASCADE;


--
-- TOC entry 4994 (class 2606 OID 65942)
-- Name: bulletin_paie bulletin_paie_id_periode_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.bulletin_paie
    ADD CONSTRAINT bulletin_paie_id_periode_fkey FOREIGN KEY (id_periode) REFERENCES public.periode_paie(id_periode);


--
-- TOC entry 4995 (class 2606 OID 65932)
-- Name: bulletin_paie bulletin_paie_id_responsable_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.bulletin_paie
    ADD CONSTRAINT bulletin_paie_id_responsable_fkey FOREIGN KEY (id_responsable) REFERENCES public.responsable_rh(id_employe);


--
-- TOC entry 4983 (class 2606 OID 65772)
-- Name: candidature candidature_id_candidat_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.candidature
    ADD CONSTRAINT candidature_id_candidat_fkey FOREIGN KEY (id_candidat) REFERENCES public.candidat(id_candidat) ON DELETE CASCADE;


--
-- TOC entry 4984 (class 2606 OID 65767)
-- Name: candidature candidature_id_offre_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.candidature
    ADD CONSTRAINT candidature_id_offre_fkey FOREIGN KEY (id_offre) REFERENCES public.offre_emploi(id_offre) ON DELETE CASCADE;


--
-- TOC entry 4985 (class 2606 OID 65777)
-- Name: candidature candidature_id_responsable_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.candidature
    ADD CONSTRAINT candidature_id_responsable_fkey FOREIGN KEY (id_responsable) REFERENCES public.responsable_rh(id_employe) ON DELETE SET NULL;


--
-- TOC entry 4979 (class 2606 OID 65686)
-- Name: compte compte_id_employe_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.compte
    ADD CONSTRAINT compte_id_employe_fkey FOREIGN KEY (id_employe) REFERENCES public.employe(id_employe) ON DELETE CASCADE;


--
-- TOC entry 4988 (class 2606 OID 65832)
-- Name: contrat contrat_id_employe_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.contrat
    ADD CONSTRAINT contrat_id_employe_fkey FOREIGN KEY (id_employe) REFERENCES public.employe(id_employe) ON DELETE CASCADE;


--
-- TOC entry 4989 (class 2606 OID 65827)
-- Name: contrat contrat_id_responsable_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.contrat
    ADD CONSTRAINT contrat_id_responsable_fkey FOREIGN KEY (id_responsable) REFERENCES public.responsable_rh(id_employe);


--
-- TOC entry 4996 (class 2606 OID 65959)
-- Name: element_paie element_paie_id_bulletin_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.element_paie
    ADD CONSTRAINT element_paie_id_bulletin_fkey FOREIGN KEY (id_bulletin) REFERENCES public.bulletin_paie(id_bulletin) ON DELETE CASCADE;


--
-- TOC entry 4975 (class 2606 OID 65644)
-- Name: employe employe_id_candidat_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.employe
    ADD CONSTRAINT employe_id_candidat_fkey FOREIGN KEY (id_candidat) REFERENCES public.candidat(id_candidat) ON DELETE SET NULL;


--
-- TOC entry 4976 (class 2606 OID 65639)
-- Name: employe employe_id_role_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.employe
    ADD CONSTRAINT employe_id_role_fkey FOREIGN KEY (id_role) REFERENCES public.role(id_role) ON DELETE SET NULL;


--
-- TOC entry 4977 (class 2606 OID 65634)
-- Name: employe employe_id_service_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.employe
    ADD CONSTRAINT employe_id_service_fkey FOREIGN KEY (id_service) REFERENCES public.service(id_service) ON DELETE SET NULL;


--
-- TOC entry 4986 (class 2606 OID 65799)
-- Name: entretien entretien_id_candidature_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.entretien
    ADD CONSTRAINT entretien_id_candidature_fkey FOREIGN KEY (id_candidature) REFERENCES public.candidature(id_candidature) ON DELETE CASCADE;


--
-- TOC entry 4987 (class 2606 OID 65804)
-- Name: entretien entretien_id_responsable_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.entretien
    ADD CONSTRAINT entretien_id_responsable_fkey FOREIGN KEY (id_responsable) REFERENCES public.responsable_rh(id_employe);


--
-- TOC entry 4972 (class 2606 OID 65649)
-- Name: service fk_service_chef; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.service
    ADD CONSTRAINT fk_service_chef FOREIGN KEY (id_chef) REFERENCES public.employe(id_employe) ON DELETE SET NULL;


--
-- TOC entry 4992 (class 2606 OID 65900)
-- Name: heure_sup heure_sup_id_employe_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.heure_sup
    ADD CONSTRAINT heure_sup_id_employe_fkey FOREIGN KEY (id_employe) REFERENCES public.employe(id_employe) ON DELETE CASCADE;


--
-- TOC entry 4981 (class 2606 OID 65743)
-- Name: offre_emploi offre_emploi_id_besoin_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.offre_emploi
    ADD CONSTRAINT offre_emploi_id_besoin_fkey FOREIGN KEY (id_besoin) REFERENCES public.besoin_personnel(id_besoin) ON DELETE SET NULL;


--
-- TOC entry 4982 (class 2606 OID 65738)
-- Name: offre_emploi offre_emploi_id_responsable_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.offre_emploi
    ADD CONSTRAINT offre_emploi_id_responsable_fkey FOREIGN KEY (id_responsable) REFERENCES public.responsable_rh(id_employe);


--
-- TOC entry 4990 (class 2606 OID 65855)
-- Name: permission permission_id_employe_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.permission
    ADD CONSTRAINT permission_id_employe_fkey FOREIGN KEY (id_employe) REFERENCES public.employe(id_employe) ON DELETE CASCADE;


--
-- TOC entry 4991 (class 2606 OID 65860)
-- Name: permission permission_id_responsable_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.permission
    ADD CONSTRAINT permission_id_responsable_fkey FOREIGN KEY (id_responsable) REFERENCES public.responsable_rh(id_employe) ON DELETE SET NULL;


--
-- TOC entry 4978 (class 2606 OID 65661)
-- Name: responsable_rh responsable_rh_id_employe_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.responsable_rh
    ADD CONSTRAINT responsable_rh_id_employe_fkey FOREIGN KEY (id_employe) REFERENCES public.employe(id_employe) ON DELETE CASCADE;


--
-- TOC entry 4973 (class 2606 OID 65588)
-- Name: role_droit_acces role_droit_acces_id_droit_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.role_droit_acces
    ADD CONSTRAINT role_droit_acces_id_droit_fkey FOREIGN KEY (id_droit) REFERENCES public.droit_acces(id_droit) ON DELETE CASCADE;


--
-- TOC entry 4974 (class 2606 OID 65583)
-- Name: role_droit_acces role_droit_acces_id_role_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.role_droit_acces
    ADD CONSTRAINT role_droit_acces_id_role_fkey FOREIGN KEY (id_role) REFERENCES public.role(id_role) ON DELETE CASCADE;


--
-- TOC entry 4997 (class 2606 OID 73733)
-- Name: tableau_de_bord tableau_de_bord_id_responsable_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tableau_de_bord
    ADD CONSTRAINT tableau_de_bord_id_responsable_fkey FOREIGN KEY (id_responsable) REFERENCES public.responsable_rh(id_employe);


-- Completed on 2026-12-06 00:15:32

--
-- PostgreSQL database dump complete
--

\unrestrict ebneq4XaWtlsfY4GFeowIjTD0zcge5uqMtIOYeYaFzvJgxm3U8jt0jla5khQHKS

