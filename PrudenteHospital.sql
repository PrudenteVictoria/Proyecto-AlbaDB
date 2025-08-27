-- Creación de schema AlbaDB
DROP SCHEMA IF EXISTS AlbaDB;
CREATE SCHEMA IF NOT EXISTS AlbaDB;
USE AlbaDB;

-- TABLAS
-- Tabla Pacientes
CREATE TABLE PACIENTES (
	id_paciente INT NOT NULL AUTO_INCREMENT,
	dni INT NOT NULL,
    nombre VARCHAR(20) NOT NULL,
	apellido VARCHAR(20) NOT NULL,
	id_obra_social INT NOT NULL,
	fecha_nacimiento DATE NOT NULL,
	sexo ENUM ('F', 'M') NOT NULL,
	email VARCHAR(100),
	tel INT NOT NULL,
	direccion VARCHAR(50) NOT NULL,
    CONSTRAINT PK_pacientes PRIMARY KEY (id_paciente, dni)
);

-- Tabla Médicos
CREATE TABLE MEDICOS (
	id_medico INT NOT NULL AUTO_INCREMENT,
    matricula INT NOT NULL,
	nombre VARCHAR(20) NOT NULL,
	apellido VARCHAR(20) NOT NULL,
	id_especialidad INT NOT NULL,
    id_obra_social INT NOT NULL,
    tel INT NOT NULL,
    CONSTRAINT PK_medicos PRIMARY KEY (id_medico, matricula)
);

-- Tabla Especialidad
CREATE TABLE ESPECIALIDAD (
	id_especialidad INT NOT NULL AUTO_INCREMENT,
    nombre VARCHAR(50) NOT NULL,
    CONSTRAINT PK_especialidad PRIMARY KEY (id_especialidad)
);

-- Tabla Obra Social
CREATE TABLE OBRA_SOCIAL (
	id_obra_social INT NOT NULL AUTO_INCREMENT,
    nombre VARCHAR(30) NOT NULL,
    CONSTRAINT PK_obra_social PRIMARY KEY (id_obra_social)
);

-- Tabla Historia Clínica
CREATE TABLE HISTORIA_CLINICA (
	id_historia_clinica INT NOT NULL AUTO_INCREMENT,
    id_paciente INT NOT NULL,
    id_medico INT NOT NULL,
    condicion_medica VARCHAR(50),
    tratamiento VARCHAR(50),
    observacion VARCHAR(100),
    CONSTRAINT PK_historia_clinica PRIMARY KEY (id_historia_clinica, id_paciente)
);

-- Tabla Ingresos
CREATE TABLE INGRESOS (
	id_ingreso INT NOT NULL AUTO_INCREMENT,
    id_paciente INT NOT NULL,
    id_medico INT NOT NULL,
    fecha_ingreso DATE NOT NULL,
    fecha_salida DATE NOT NULL,
    motivo ENUM ('Examen','Tratamiento', 'Cirugía', 'Hospitalización', 'Emergencia'),
    diagnostico VARCHAR(50),
    habitacion INT NOT NULL,
    cama INT NOT NULL,
    monto DECIMAL(7,2),
    observacion VARCHAR(100),
    CONSTRAINT PK_ingresos PRIMARY KEY (id_ingreso, id_paciente)
);
-- Tabla Turnos:
CREATE TABLE TURNOS (
	id_turno INT NOT NULL AUTO_INCREMENT,
    id_paciente INT NOT NULL,
    id_medico INT NOT NULL,
    fecha DATE NOT NULL,
    hora TIME NOT NULL,
    asistencia ENUM ('s','n'),
    CONSTRAINT PK_turnos PRIMARY KEY (id_turno, id_paciente)
);

CREATE TABLE HORARIOS (
	id_horario INT NOT NULL AUTO_INCREMENT,
    id_medico INT NOT NULL,
    dia_semana varchar(10),
    horario varchar(13),
    cant_horas INT not null,
    turnos_dia INT,
    CONSTRAINT PK_horarios PRIMARY KEY (id_horario, id_medico)
);

-- Foreign keys
-- Reference: FK_pacientes_obra_social (table pacientes)
ALTER TABLE PACIENTES 
ADD CONSTRAINT FK_PACIENTES_OBRA_SOCIAL 
FOREIGN KEY (id_obra_social) REFERENCES OBRA_SOCIAL (id_obra_social);

-- Reference: FK_medicos_especialidad (table medicos)
ALTER TABLE MEDICOS 
ADD CONSTRAINT FK_MEDICOS_ESPECIALIDAD
FOREIGN KEY (id_especialidad) REFERENCES ESPECIALIDAD (id_especialidad);

-- Reference: FK_medicos_obra_social (table medicos)
ALTER TABLE MEDICOS
ADD CONSTRAINT FK_MEDICOS_OBRA_SOCIAL 
FOREIGN KEY (id_obra_social) REFERENCES OBRA_SOCIAL (id_obra_social);

-- Reference: FK_historia_clinica_pacientes (table historia_clinica)
ALTER TABLE HISTORIA_CLINICA
ADD CONSTRAINT FK_HISTORIA_CLINICA_PACIENTES 
FOREIGN KEY (id_paciente) REFERENCES PACIENTES (id_paciente);

-- References: FK_historia_clinica_medicos (table historia_clinica)
ALTER TABLE HISTORIA_CLINICA
ADD CONSTRAINT FK_HISTORIA_CLINICA_MEDICOS
FOREIGN KEY (id_medico) REFERENCES MEDICOS (id_medico);

-- References: FK_ingresos_pacientes (table ingresos)
ALTER TABLE INGRESOS
ADD CONSTRAINT FK_INGRESOS_PACIENTES
FOREIGN KEY (id_paciente) REFERENCES PACIENTES (id_paciente);

-- References: FK_ingresos_medicos (table ingresos)
ALTER TABLE INGRESOS
ADD CONSTRAINT FK_INGRESOS_MEDICOS
FOREIGN KEY (id_medico) REFERENCES MEDICOS (id_medico);

-- References: FK_turnos_pacientes (table pacientes)
ALTER TABLE TURNOS
ADD CONSTRAINT FK_TURNOS_PACIENTES
FOREIGN KEY (id_paciente) REFERENCES PACIENTES (id_paciente);

-- References: FK_turnos_medicos (table turnos)
ALTER TABLE TURNOS
ADD CONSTRAINT FK_TURNOS_MEDICOS
FOREIGN KEY (id_medico) REFERENCES MEDICOS (id_medico);

-- References: FK_turnos_medicos (table turnos)
ALTER TABLE HORARIOS
ADD CONSTRAINT FK_HORARIO_MEDICOS
FOREIGN KEY (id_medico) REFERENCES MEDICOS (id_medico);

-- Insert
INSERT INTO especialidad(nombre) VALUES ('Alergia'),('Cardiología'),('Cardiología Infantil'),
                                        ('Cirugía General'),('Clínica Médica'),('Dermatología'),
                                        ('Diabetologia'),('Endocrinología'),('Endocrinología Infantil'),
										('Flebología'),('Gastroenterología'),('Ginecología'),
                                        ('Hepatología'),('Infectología'),('Mastologia'),
                                        ('Neumonologia'),('Neurología'),('Neurología Infantil'),
                                        ('Nutrición'),('Patologia Mamaria'),('Pediatria'),
                                        ('Reumatologia'),('Traumatología General'),('Traumatología de Cadera'),
                                        ('Traumatologia de Columna'),('Traumatología de Rodilla'),('Urología');

INSERT INTO obra_social(nombre) VALUES ('APM'),('DOSUBA'),('FIDEI SALUD'),('OSDEM'),('OSDEPYM'),('OSETYA'),
                                        ('OSFE'),('OSPAGA'),('OSPEJ'),('OSPIL'),('OSSEG'),('OSTIG'),('PAMI'),
                                        ('SMAI'),('ACCESMED'),('APRES'),('CEMIC'),('COBER'),('FEMEDICA'),
                                        ('HOMINIS'),('MEDICUS'),('MEDIFE'),('OMINT'),('OSDE'),('PROFINT'),
                                        ('PROSAL'),('THIRDAGE'),('UAI'),('VITAS'),('ACTIVA'),('ENSALUD'),
                                        ('OSPEDYC'),('OSPOCE'),('PRIVAMED'),('SAMI'),('SCIS'),('SYGMA'),
                                        ('AMEBPBA'),('CEDIAC'),('IOMA'),('OSCOEMA'),('OSCOEMA');

