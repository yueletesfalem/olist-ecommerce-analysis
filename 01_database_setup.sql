--
-- PostgreSQL database dump
--

\restrict TjOnvR1U33Tm5odKGAGJuH35p5EZx5aGVhJbyQgQlcZ46cbpzNcbrexOqgtRhMP

-- Dumped from database version 17.12
-- Dumped by pg_dump version 17.12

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
-- Name: customers; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.customers (
    customer_id character varying(32),
    customer_unique_id character varying(32),
    customer_zip_code_prefix character varying(5),
    customer_city character varying(100),
    customer_state character varying(2)
);


--
-- Name: geolocation; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.geolocation (
    geolocation_zip_code_prefix character varying(5),
    geolocation_lat double precision,
    geolocation_lng double precision,
    geolocation_city text,
    geolocation_state character varying(2)
);


--
-- Name: order_items; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.order_items (
    order_id character varying(32),
    order_item_id integer,
    product_id character varying(32),
    seller_id character varying(32),
    shipping_limit_date timestamp without time zone,
    price numeric(12,2),
    freight_value numeric(12,2)
);


--
-- Name: order_payments; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.order_payments (
    order_id character varying(32),
    payment_sequential integer,
    payment_type character varying(50),
    payment_installments integer,
    payment_value numeric(12,2)
);


--
-- Name: order_reviews; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.order_reviews (
    review_id character varying(32),
    order_id character varying(32),
    review_score integer,
    review_comment_title text,
    review_comment_message text,
    review_creation_date timestamp without time zone,
    review_answer_timestamp timestamp without time zone
);


--
-- Name: orders; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.orders (
    order_id character varying(32),
    customer_id character varying(32),
    order_status character varying(30),
    order_purchase_timestamp timestamp without time zone,
    order_approved_at timestamp without time zone,
    order_delivered_carrier_date timestamp without time zone,
    order_delivered_customer_date timestamp without time zone,
    order_estimated_delivery_date timestamp without time zone
);


--
-- Name: product_category_translation; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.product_category_translation (
    product_category_name character varying(100),
    product_category_name_english character varying(100)
);


--
-- Name: products; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.products (
    product_id character varying(32),
    product_category_name character varying(100),
    product_name_length numeric,
    product_description_length numeric,
    product_photos_qty numeric,
    product_weight_g numeric,
    product_length_cm numeric,
    product_height_cm numeric,
    product_width_cm numeric
);


--
-- Name: sellers; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.sellers (
    seller_id character varying(32),
    seller_zip_code_prefix character varying(5),
    seller_city character varying(100),
    seller_state character varying(2)
);


--
-- PostgreSQL database dump complete
--

\unrestrict TjOnvR1U33Tm5odKGAGJuH35p5EZx5aGVhJbyQgQlcZ46cbpzNcbrexOqgtRhMP

