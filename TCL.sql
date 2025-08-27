-- ********* Usuarios *********
USE albadb;
-- Habilitar el uso de transacciones
SELECT @@autocommit;
SET autocommit = 0;

-- empezar transacción
START TRANSACTION;

-- Primer savepoint antes de hacer modificaciones
SAVEPOINT restaurar_todo;

-- modificacion: update
UPDATE pacientes SET direccion = 'Resero 4777' WHERE id_paciente = 20;

-- otro savepoint
SAVEPOINT insercion;

-- modificación: inserción
INSERT INTO especialidad (nombre) VALUES ('obstetricia');

-- savepoint para deletes
SAVEPOINT deletes;

-- modificación: delete
DELETE FROM ingresos WHERE id_ingreso = 4;

-- se confirman los cambios
COMMIT;
-- Pruebas para retornar
ROLLBACK TO restaurar_todo;
ROLLBACK TO insercion;
ROLLBACK TO deletes;


