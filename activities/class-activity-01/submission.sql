-- Rol propuesto: app_readonly
CREATE ROLE app_readonly;
GRANT CONNECT ON DATABASE advanced_databases TO app_readonly;
GRANT USAGE ON SCHEMA public TO app_readonly;
GRANT SELECT ON orders, payments TO app_readonly;

-- Rol propuesto: app_operator
CREATE ROLE app_operator;
GRANT CONNECT ON DATABASE advanced_databases TO app_operator;
GRANT USAGE ON SCHEMA public TO app_operator;
GRANT SELECT ON orders, payments TO app_operator;
GRANT UPDATE (order_status) ON orders TO app_operator;

-- Justificacion breve:
-- app_readonly consulta informacion.
-- app_operator puede cambiar estados operativos sin recibir privilegios administrativos.
