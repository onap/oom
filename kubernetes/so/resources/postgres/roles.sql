\getenv owner SO_OWNER
\getenv owner_password SO_OWNER_PASSWORD
\getenv app SO_USER
\getenv app_password SO_USER_PASSWORD

-- Reserve separate logins for the SO migration owner and runtime clients.
SELECT format('CREATE ROLE %I LOGIN PASSWORD %L', role_name, role_password)
FROM (VALUES (:'owner', :'owner_password'), (:'app', :'app_password')) AS wanted(role_name, role_password)
WHERE NOT EXISTS (SELECT FROM pg_roles WHERE rolname = role_name)
\gexec

SELECT format('CREATE DATABASE %I OWNER %I', db_name, :'owner')
FROM (VALUES ('catalogdb'), ('requestdb'), ('camundabpmn')) AS wanted(db_name)
WHERE NOT EXISTS (SELECT FROM pg_database WHERE datname = db_name)
\gexec
