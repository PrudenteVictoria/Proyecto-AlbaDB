
-- ************ FUNCTIONS ************
USE ALBADB;
-- 1. Comprobar si existe el paciente. 
DROP FUNCTION IF EXISTS fn_buscarpaciente;
DELIMITER //
	CREATE FUNCTION fn_buscarpaciente (p_dni INT)
	RETURNS BOOLEAN
    DETERMINISTIC
		BEGIN
			DECLARE existePaciente BOOLEAN;
			SELECT COUNT(*) INTO existePaciente FROM pacientes WHERE dni = p_dni;
            RETURN existePaciente;
		END //
DELIMITER ;
 
SELECT fn_buscarpaciente(40641857);
 
 
 
-- ---------------------------------------------------------------------------------------------------------------------
-- 2. Calcular la cantidad de pacientes atendidos por un médico en un período de tiempo determinado
DROP FUNCTION IF EXISTS fn_pacientes_atendidos;
DELIMITER //
	CREATE FUNCTION fn_pacientes_atendidos (p_id_medico INT, p_desde DATE, p_hasta DATE)
	RETURNS INT
    DETERMINISTIC
		BEGIN
			DECLARE cant_pacientes INT;
			SELECT COUNT(id_paciente) INTO cant_pacientes FROM turnos  
			WHERE id_medico = p_id_medico AND fecha BETWEEN p_desde AND p_hasta;
			RETURN cant_pacientes;
		END //
DELIMITER ; 

-- prueba
SELECT fn_pacientes_atendidos (5, '2024-03-26', '2024-03-30') AS 'Cantidad de pacientes atendidos';
