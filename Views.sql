
-- ************ Views ************
USE ALBADB;
-- 1. Historial clínico con información del paciente y médico ordenado alfabeticamente
-- Para esta vista se necesita usar inner join, las tablas a usar serán: historia_clinica, pacientes y medicos.

DROP VIEW IF EXISTS vw_historia_clinica_info;
CREATE VIEW vw_historia_clinica_info as 
	SELECT hc.id_historia_clinica, -- definir columnas
			p.nombre as nombre_paciente, 
			p.apellido as apellido_paciente, 
			m.nombre as nombre_medico, 
			m.apellido as apellido_medico, 
			hc.condicion_medica, hc.tratamiento, hc.observacion
	-- se ve la que tiene más registros y va primera en el join
    -- SELECT COUNT(*) FROM historia_clinica;  -- 23
	-- SELECT COUNT(*) FROM pacientes;  -- 23
	-- SELECT COUNT(*) FROM medicos; -- 27
	FROM historia_clinica as hc INNER JOIN pacientes as p  INNER JOIN medicos as m 
	-- select * from historia_clinica;
	-- select * from pacientes;
	-- select * from medicos;
    -- veo qué comparten
    ON hc.id_paciente = p.id_paciente AND hc.id_medico = m.id_medico
    ORDER BY p.apellido, p.nombre, m.apellido, m.nombre;

SELECT * FROM vw_historia_clinica_info;

-- -------------------------------------------------------------------------------------------------------------------------------

-- 2. Últimos 5 ingresos con información de médicos y pacientes
DROP VIEW IF EXISTS vw_ultimos_ingresos;

	SELECT COUNT(*) FROM ingresos;
	SELECT COUNT(*) FROM pacientes;
	SELECT COUNT(*) FROM medicos;
    
CREATE VIEW vw_ultimos_ingresos as
	SELECT i.id_ingreso, 
		p.id_paciente, 
        p.nombre AS nombre_paciente, 
        p.apellido AS apellido_paciente,
		m.id_medico, 
        m.nombre AS nombre_medico, 
        m.apellido AS apellido_medico,
		i.fecha_ingreso, i.fecha_salida, 
		i.motivo, i.diagnostico, i.habitacion, 
		i.cama, i.monto, i.observacion
	FROM medicos as m INNER JOIN pacientes as p INNER JOIN ingresos as i
	ON i.id_medico = m.id_medico AND i.id_paciente = p.id_paciente
	ORDER BY i.fecha_ingreso DESC
	LIMIT 5;

SELECT * FROM vw_ultimos_ingresos;

-- -------------------------------------------------------------------------------------------------------------------------------

-- 3. Pacientes de una obra social

drop view if exists vw_afiliados;
CREATE VIEW vw_afiliados as
	SELECT p.* 
    FROM pacientes as p INNER JOIN obra_social as o 
    ON p.id_obra_social = o.id_obra_social
	WHERE o.nombre = 'IOMA'; -- EJ IOMA
    
SELECT * FROM vw_afiliados;


-- -------------------------------------------------------------------------------------------------------------------------------

-- 4. Pacientes con su médico principal y su cantidad de turnos programados

DROP VIEW IF EXISTS vw_turnos_pacientes;

CREATE VIEW vw_turnos_pacientes AS
	SELECT CONCAT(pacientes.nombre, ' ', pacientes.apellido) as nombre_paciente,
			CONCAT(medicos.nombre, ' ', medicos.apellido) as nombre_medico, 
			COUNT(turnos.id_turno) as cant_turnos
	FROM medicos INNER JOIN turnos INNER JOIN pacientes 
    ON pacientes.id_paciente = turnos.id_paciente AND medicos.id_medico = turnos.id_medico
	GROUP BY pacientes.id_paciente, pacientes.nombre, pacientes.apellido, 
			medicos.id_medico, medicos.nombre, medicos.apellido;

SELECT * FROM vw_turnos_pacientes;


-- -------------------------------------------------------------------------------------------------------------------------------

-- 5. Médicos con su especialidad y el número total de turnos programados por médico ordenado por el número total de turnos
DROP VIEW IF EXISTS vw_totalturnos_medico;
CREATE VIEW vw_totalturnos_medico as
	SELECT CONCAT(m.nombre, ' ', m.apellido) as nombre_medico,
			e.nombre AS especialidad,
			COUNT(t.id_turno) as total_turnos
	FROM medicos as m INNER JOIN especialidad as e INNER JOIN turnos as t
	ON m.id_medico = t.id_medico
    AND m.id_especialidad = e.id_especialidad
	GROUP BY CONCAT(m.nombre, ' ', m.apellido), e.nombre
	ORDER BY total_turnos DESC;

SELECT * FROM vw_totalturnos_medico;