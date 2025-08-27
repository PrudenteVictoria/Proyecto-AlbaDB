
-- *********** TRIGGERS ************
USE ALBADB;
-- 1. Cada vez que se registra un paciente nuevo, se guarda automaticamente en el historial clínico

DROP TRIGGER IF EXISTS TRG_HISTORIA_CLINICA;
DELIMITER //
CREATE TRIGGER TRG_historia_clinica 
AFTER INSERT ON turnos -- se usa la tabla de turnos para extraer el id del paciente y del médico
FOR EACH ROW
BEGIN
    DECLARE paciente_existente INT;
    SELECT COUNT(*) INTO paciente_existente FROM historia_clinica WHERE id_paciente = NEW.id_paciente;
    IF paciente_existente = 0 THEN -- si no existe
		INSERT INTO historia_clinica (id_paciente, id_medico)
        VALUES (NEW.id_paciente, NEW.id_medico);
	END IF;
END//
DELIMITER ;

select * from pacientes;
select * from turnos;
INSERT INTO pacientes (dni, nombre, apellido, id_obra_social, fecha_nacimiento, sexo, email, tel, direccion)
VALUES (19025369, 'Adriana', 'Visconti', 40, '1970-07-04', 'F' , 'adrianavisconti@gmail.com', 1154879600, 'Albarellos 254'),
		(24689005, 'Andrés', 'Mansilla', 39, '1976-11-27', 'M', 'am12387@outlook.com', 1158004780, 'Don Bosco 3532');
	
CALL sp_asignar_turno (19025369,10,'2024-03-30','09:40:00');
CALL sp_asignar_turno (24689005,10,'2024-03-30','10:40:00');

SELECT * FROM historia_clinica;

-- -----------------------------------------------------------------------------------------------------------------------------


-- 2. Inserciones, deletes y updates de la tabla historia_clinica
-- I. Crear la tabla de auditoría.
DROP TABLE IF EXISTS aud_historia_clinica;
CREATE TABLE aud_historia_clinica(
	id_aud INT AUTO_INCREMENT,
	accion VARCHAR(10),
    id_paciente INT,
	usuario VARCHAR(100), 
	fecha DATE, 
	CONSTRAINT PK_aud PRIMARY KEY (id_aud)
);

-- II. Inserción
DROP TRIGGER IF EXISTS TRG_LOG_historiaClinica;
DELIMITER &&
CREATE TRIGGER TRG_LOG_historiaClinica AFTER INSERT ON historia_clinica
FOR EACH ROW
BEGIN
    INSERT INTO aud_historia_clinica (accion, id_paciente, usuario, fecha)
    VALUES ('INSERT', NEW.id_paciente, CURRENT_USER(), NOW());
END &&
DELIMITER ;

-- III. Update

DROP TRIGGER IF EXISTS TRG_LOG_historiaClinica_update;
DELIMITER &&
CREATE TRIGGER TRG_LOG_historiaClinica_update 
AFTER UPDATE ON historia_clinica
FOR EACH ROW
BEGIN
    INSERT INTO aud_historia_clinica (accion, id_paciente, usuario, fecha)
    VALUES ('UPDATE', NEW.id_paciente, CURRENT_USER(), NOW());
END &&
DELIMITER ;

-- IV. Delete 
DROP TRIGGER IF EXISTS TRG_LOG_historiaClinica_delete;
DELIMITER &&
CREATE TRIGGER TRG_LOG_historiaClinica_delete 
AFTER DELETE ON historia_clinica
FOR EACH ROW
BEGIN
    INSERT INTO aud_historia_clinica (accion, id_paciente, usuario, fecha)
    VALUES ('DELETE', OLD.id_paciente, CURRENT_USER(), NOW());
END &&
DELIMITER ;

-- Inserción de prueba
INSERT INTO PACIENTES (dni, nombre, apellido, id_obra_social, fecha_nacimiento, sexo, email, tel, direccion)
VALUES (5269960, 'Martin', 'Pisso', 33, '2010-03-12', 'M', 'martinpisso05@gmail.com', 1158747805, 'Esperanza 45');
CALL sp_asignar_turno (5269960,26,'2024-04-01','10:20:00');

-- Para el update se prueba cambiando el médico.
UPDATE historia_clinica SET id_medico = 24 
WHERE id_paciente = 27;

-- Probamos delete
DELETE FROM historia_clinica
WHERE id_paciente = 27;

-- Verificación
SELECT * FROM aud_historia_clinica;



