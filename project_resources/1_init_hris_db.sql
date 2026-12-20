-- RUN THESE PER QUERY BLOCK

-- =======================================================================
-- 1. hris_app
-- =======================================================================
DO $$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'hris_app') THEN
        CREATE ROLE hris_app LOGIN PASSWORD 'P@ssw0rd';
    ELSE
        ALTER ROLE hris_app WITH LOGIN PASSWORD 'P@ssw0rd';
    END IF;
END
$$;

-- =======================================================================
-- 2. hris_db
-- =======================================================================
CREATE DATABASE hris_db
    OWNER postgres
    ENCODING 'UTF8'
    LC_COLLATE 'en_US.UTF-8'
    LC_CTYPE 'en_US.UTF-8'
    TEMPLATE template0;

-- =======================================================================
-- 3. hris_app access to hris_db
-- =======================================================================
REVOKE CONNECT ON DATABASE hris_db FROM PUBLIC;
GRANT CONNECT, TEMPORARY ON DATABASE hris_db TO hris_app;