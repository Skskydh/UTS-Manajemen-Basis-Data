-- 1️. Buat user backend_dev (CRUD)
CREATE USER backend_dev WITH PASSWORD 'backend123';
GRANT CONNECT ON DATABASE postgres TO backend_dev;
GRANT USAGE ON SCHEMA salam TO backend_dev;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA salam TO backend_dev;

-- 2️ Buat user bi_dev (read only)
CREATE USER bi_dev WITH PASSWORD 'bi123';
GRANT CONNECT ON DATABASE postgres TO bi_dev;
GRANT USAGE ON SCHEMA salam TO bi_dev;
GRANT SELECT ON ALL TABLES IN SCHEMA salam TO bi_dev;

-- 3️ Buat user data_engineer (akses penuh)
CREATE USER data_engineer WITH PASSWORD 'engineer123';
GRANT CONNECT ON DATABASE postgres TO data_engineer;
GRANT CREATE, USAGE ON SCHEMA salam TO data_engineer;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA salam TO data_engineer;
