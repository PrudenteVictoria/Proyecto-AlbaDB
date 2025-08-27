-- ********* Usuarios *********
USE ALBADB;
-- 1. Creación de usuario del profesional
CREATE USER IF NOT EXISTS 'hospitalalba@localhost' IDENTIFIED BY 'H2uU72Kjg8pr';
CREATE USER IF NOT EXISTS 'recepcionalba@localhost' IDENTIFIED BY 'J2uU83Kiu9pr';
-- 2. Otorgo permisos de lectura y actualización
GRANT SELECT, UPDATE ON historia_clinica TO 'hospitalalba@localhost';
GRANT SELECT ON albadb.* TO 'recepcionalba@localhost';
GRANT UPDATE ON pacientes TO 'recepcionalba@localhost';
GRANT UPDATE ON turnos TO 'recepcionalba@localhost';
GRANT UPDATE ON ingresos TO 'recepcionalba@localhost';

-- Prueba
SELECT * FROM mysql.user;
SHOW GRANTS FOR 'recepcionalba@localhost';
SHOW GRANTS FOR 'hospitalalba@localhost';