\getenv owner SO_OWNER
\getenv app SO_USER

DO $$
BEGIN
    IF (SELECT datdba <> current_user::regrole FROM pg_database WHERE datname = current_database()) THEN
        RAISE EXCEPTION 'SO must own the database before provisioning its schema';
    END IF;
END $$;

-- A retry after Liquibase started must cover existing objects as well as later migrations.
GRANT CONNECT ON DATABASE :"DBNAME" TO :"app";
GRANT USAGE ON SCHEMA public TO :"app";
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO :"app";
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO :"app";
ALTER DEFAULT PRIVILEGES FOR ROLE :"owner" IN SCHEMA public
    GRANT SELECT, INSERT, UPDATE, DELETE ON TABLES TO :"app";
ALTER DEFAULT PRIVILEGES FOR ROLE :"owner" IN SCHEMA public
    GRANT USAGE, SELECT ON SEQUENCES TO :"app";
