
-- ************ PROCEDURES ************
USE ALBADB;
-- 1. Inserción de turnos con condicionales. 
DROP PROCEDURE IF EXISTS SP_ASIGNAR_TURNO;
DELIMITER //
CREATE PROCEDURE SP_ASIGNAR_TURNO -- parámetros
				(IN p_dni INT,
                 IN p_medico_id INT, 
				 IN p_fecha DATE, 
                 IN p_hora TIME)
	BEGIN 
		DECLARE cant_turnos_med INT;  -- variables
        DECLARE cant_turnos INT;
        DECLARE paciente_id INT;
        DECLARE existe_turno INT;	
		IF fn_buscarpaciente (p_dni) = 1 THEN  -- si el paciente existe...
			SELECT id_paciente INTO paciente_id FROM pacientes WHERE dni = p_dni; -- se les dan valores de los parámetros a las variables
			SELECT turnos_dia INTO cant_turnos_med FROM horarios WHERE id_medico = p_medico_id;
			SELECT COUNT(*) INTO cant_turnos FROM turnos WHERE id_medico = p_medico_id AND fecha = p_fecha;
            SELECT COUNT(*) INTO existe_turno FROM turnos WHERE fecha = p_fecha and hora = p_hora;
            IF cant_turnos_med > cant_turnos THEN -- si la cantidad de turnos solicitados no supera la cantidad de turnos por médico entonces...
				IF existe_turno = 1 THEN
					SELECT 'No se encuentra disponible este horario.' AS mensaje;
				ELSE
					INSERT INTO turnos (id_paciente, id_medico, fecha, hora) -- se agenda el turno
					VALUES (paciente_id, p_medico_id, p_fecha, p_hora);
					SELECT 'Turno ingresado correctamente.' AS mensaje;
                    END IF;
			ELSE 
				SELECT 'No hay turnos disponibles para esta fecha.' AS mensaje;
			END IF;
        ELSE       
			SELECT 'El DNI ingresado no coincide con un paciente registrado.' AS mensaje;
		END IF;
        END//
        DELIMITER ;

select COUNT(*) id_medico from turnos where id_medico = 5;  -- el médico ingresado para el día de la fecha tiene 21 turnos

CALL sp_asignar_turno (21387828,5,'2024-03-26','08:20:00');
CALL sp_asignar_turno (19845694,5,'2024-03-26','08:40:00');
CALL sp_asignar_turno (44771748,5,'2024-03-26','09:00:00');
CALL sp_asignar_turno (40641857,5,'2024-03-26','09:50:00');
CALL sp_asignar_turno (21387828,5,'2024-03-26','10:20:00');
CALL sp_asignar_turno (44771748,5,'2024-03-26','10:40:00');
CALL sp_asignar_turno (57575500,5,'2024-03-26','11:00:00');
CALL sp_asignar_turno (18945943,5,'2024-03-26','11:20:00');
CALL sp_asignar_turno (18945943,5,'2024-03-26','11:40:00');
CALL sp_asignar_turno (36549828,5,'2024-03-26','12:00:00');
CALL sp_asignar_turno (25212049,5,'2024-03-26','12:30:00');
CALL sp_asignar_turno (66604898,5,'2024-03-26','13:00:00');
CALL sp_asignar_turno (53574538,5,'2024-03-26','13:20:00');
CALL sp_asignar_turno (18945943,5,'2024-03-26','13:40:00');
CALL sp_asignar_turno (17158176,5,'2024-03-26','14:00:00');
CALL sp_asignar_turno (67966281,5,'2024-03-26','14:20:00');
CALL sp_asignar_turno (44771748,5,'2024-03-26','14:40:00');
CALL sp_asignar_turno (40641857,5,'2024-03-26','15:00:00');
CALL sp_asignar_turno (19845694,5,'2024-03-26','15:20:00');
CALL sp_asignar_turno (57575500,5,'2024-03-26','15:40:00');

-- Este turno ya no lo debería tomar 21=21
CALL sp_asignar_turno (25212049,5,'2024-03-26','16:00:00');
select * from turnos;




-- -----------------------------------------------------------------------------------------------------------------------

-- 2.  Insertar un nuevo ingreso y actualizar historia clínica
DROP PROCEDURE IF EXISTS SP_INGRESO;
DELIMITER &&
CREATE PROCEDURE SP_INGRESO (
					IN p_id_paciente INT,
                    IN p_id_medico INT,
                    IN p_fecha_ingreso DATE,
                    IN p_fecha_salida DATE,
                    IN p_motivo VARCHAR(50),
                    IN p_diagnostico VARCHAR(100),
                    IN p_tratamiento VARCHAR(50),
                    IN p_habitacion INT,
                    IN p_cama INT,
                    IN p_monto DECIMAL(10,2))
	BEGIN
		INSERT INTO ingresos (id_paciente, id_medico, fecha_ingreso, fecha_salida, motivo, diagnostico, habitacion, cama, monto)
        VALUES (p_id_paciente, p_id_medico, p_fecha_ingreso, p_fecha_salida, p_motivo, p_diagnostico, p_habitacion, p_cama, p_monto);
        UPDATE historia_clinica SET condicion_medica = p_diagnostico, tratamiento = p_tratamiento 
        WHERE id_paciente = p_id_paciente;
	END &&
    DELIMITER ;

-- prueba
CALL sp_ingreso (22, 10, CURDATE(), '2024-05-01', 'Emergencia', 'TVP', 'HBPM', 3, 2, 10500.00);
CALL sp_ingreso (24,10, CURDATE(),'2024-04-01', 'Examen', 'Tromboflebitis','naproxeno', 8,1,8000.00);

SELECT * FROM ingresos;
SELECT *  FROM historia_clinica;

-- 3. Ordenar tabla con sql dinámico 
DROP PROCEDURE IF EXISTS sp_order;
DELIMITER //
CREATE PROCEDURE sp_order (
    IN tabla_name VARCHAR(50), -- Nombre de la tabla que se quiere ordenar
    IN filtro VARCHAR(50), -- Filtro por el cual ordenar (dni, nombre, id, etc.)
    IN orden VARCHAR(10) -- Dirección de la ordenación (ascendente o descendente)
)
BEGIN
    SET @query = CONCAT('SELECT * FROM ', tabla_name, ' ORDER BY ', filtro, ' ', orden);
    PREPARE stmt FROM @query;
    EXECUTE stmt;
    DEALLOCATE PREPARE stmt;
END //
DELIMITER ;

-- prueba
CALL sp_order('pacientes', 'apellido', 'DESC');
