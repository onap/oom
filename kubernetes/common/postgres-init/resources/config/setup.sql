--- User Setup
\getenv pg_user PG_USER
\getenv pg_password PG_PASSWORD
\getenv pg_database PG_DATABASE
SELECT format('CREATE USER %I LOGIN', :'pg_user')
WHERE NOT EXISTS (SELECT FROM pg_catalog.pg_roles WHERE rolname = :'pg_user')
\gexec
ALTER USER :"pg_user" PASSWORD :'pg_password';

SELECT format('CREATE DATABASE %I', :'pg_database')
WHERE NOT EXISTS (SELECT FROM pg_catalog.pg_database WHERE datname = :'pg_database')
\gexec
GRANT ALL PRIVILEGES ON DATABASE :"pg_database" TO :"pg_user";

--- PG_DATABASE Setup

\c :"pg_database"

CREATE EXTENSION IF NOT EXISTS pg_stat_statements;

--- Create schema for PG_USER

CREATE SCHEMA IF NOT EXISTS :"pg_user" AUTHORIZATION :"pg_user";
