CREATE USER IF NOT EXISTS 'olimpiadas_app'@'%'
IDENTIFIED BY 'olimpiadas_dev';

GRANT SELECT, INSERT, UPDATE, DELETE, EXECUTE
ON olimpiadas_db.*
TO 'olimpiadas_app'@'%';

FLUSH PRIVILEGES;