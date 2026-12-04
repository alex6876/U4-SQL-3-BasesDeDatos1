CREATE DATABASE IF NOT EXISTS clinica_3fn;
USE clinica_3fn;

CREATE TABLE Paciente (
    N_Clinica INT PRIMARY KEY,
    DNI VARCHAR(20) NOT NULL UNIQUE,
    Nombre VARCHAR(80) NOT NULL,
    Apellido VARCHAR(80) NOT NULL,
    Fecha_de_Nacimiento DATE,
    Domicilio VARCHAR(120),
    Obra_social VARCHAR(80)
);

CREATE TABLE Medico (
    matricula VARCHAR(20) PRIMARY KEY,
    Nombre VARCHAR(100) NOT NULL,
    Telefono VARCHAR(30),
    Especialidad_Principal VARCHAR(80),
    Especialidad_Secundaria VARCHAR(80)
);

CREATE TABLE Especialidades (
    id_especialidad INT PRIMARY KEY,
    nombre VARCHAR(80) NOT NULL,
    nivel VARCHAR(40),
    area_medica VARCHAR(80),
    descripcion VARCHAR(150)
);

CREATE TABLE Medico_Especialidad (
    matricula VARCHAR(20) NOT NULL,
    id_especialidad INT NOT NULL,
    PRIMARY KEY (matricula, id_especialidad),
    CONSTRAINT fk_medico_esp_medico
        FOREIGN KEY (matricula) REFERENCES Medico(matricula)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT fk_medico_esp_especialidad
        FOREIGN KEY (id_especialidad) REFERENCES Especialidades(id_especialidad)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE TABLE Medicamentos (
    Codigo_Medicamento VARCHAR(20) PRIMARY KEY,
    Codigo_alfanumerico VARCHAR(20),
    Nombre_comercial VARCHAR(100) NOT NULL,
    Monodroga VARCHAR(100),
    Laboratorio VARCHAR(100)
);

CREATE TABLE Turnos (
    id_Turnos INT PRIMARY KEY,
    N_Clinica INT NOT NULL,
    matricula VARCHAR(20) NOT NULL,
    fecha_y_hora DATETIME NOT NULL,
    estado VARCHAR(40),
    Diagnostico VARCHAR(150),
    CONSTRAINT fk_turnos_paciente
        FOREIGN KEY (N_Clinica) REFERENCES Paciente(N_Clinica)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT fk_turnos_medico
        FOREIGN KEY (matricula) REFERENCES Medico(matricula)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE TABLE Detalle_Recetas (
    id_Turnos INT NOT NULL,
    Codigo_Medicamento VARCHAR(20) NOT NULL,
    PRIMARY KEY (id_Turnos, Codigo_Medicamento),
    CONSTRAINT fk_detalle_recetas_turno
        FOREIGN KEY (id_Turnos) REFERENCES Turnos(id_Turnos)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT fk_detalle_recetas_medicamento
        FOREIGN KEY (Codigo_Medicamento) REFERENCES Medicamentos(Codigo_Medicamento)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

INSERT INTO Paciente (N_Clinica, DNI, Nombre, Apellido, Fecha_de_Nacimiento, Domicilio, Obra_social) VALUES
    (101, '46633544', 'Lucía', 'Sosa', '1998-04-12', 'San Martín 450', 'OSDE'),
    (102, '24154786', 'Martín', 'Quiroga', '1985-08-26', 'Belgrano 120', 'Swiss Medical');

INSERT INTO Medico (matricula, Nombre, Telefono, Especialidad_Principal, Especialidad_Secundaria) VALUES
    ('M-1234', 'Dr. Gómez', '261-400111', 'Clínica Médica', 'Neurología'),
    ('M-5678', 'Dra. Ruiz', '261-400222', 'Cardiología', 'Clínica Médica');

INSERT INTO Especialidades (id_especialidad, nombre, nivel, area_medica, descripcion) VALUES
    (1, 'Clínica Médica', 'Nivel 1', 'General', 'Atención general'),
    (2, 'Cardiología', 'Nivel 2', 'Cardiovascular', 'Control cardíaco');

INSERT INTO Medico_Especialidad (matricula, id_especialidad) VALUES
    ('M-1234', 1),
    ('M-5678', 2);

INSERT INTO Medicamentos (Codigo_Medicamento, Codigo_alfanumerico, Nombre_comercial, Monodroga, Laboratorio) VALUES
    ('MED-10', 'A10', 'Migral', 'Ergotamina', 'Lab Norte'),
    ('MED-25', 'B25', 'Cardiex', 'Atenolol', 'Lab Sur');

INSERT INTO Turnos (id_Turnos, N_Clinica, matricula, fecha_y_hora, estado, Diagnostico) VALUES
    (501, 101, 'M-1234', '2026-10-08 09:00:00', 'Atendido', 'Cefalea tensional'),
    (502, 101, 'M-5678', '2026-10-08 11:30:00', 'Programado', 'Control');

INSERT INTO Detalle_Recetas (id_Turnos, Codigo_Medicamento) VALUES
    (501, 'MED-10'),
    (502, 'MED-25');

SELECT * FROM Paciente;

SELECT
    N_Clinica AS historia_clinica,
    Nombre AS nombre_paciente,
    Apellido AS apellido_paciente,
    Obra_social
FROM Paciente;

SELECT DISTINCT estado
FROM Turnos;

SELECT id_Turnos, N_Clinica, matricula, fecha_y_hora, estado
FROM Turnos
WHERE estado = 'Atendido' AND fecha_y_hora >= '2026-10-01 00:00:00';

SELECT Codigo_Medicamento, Nombre_comercial, Laboratorio
FROM Medicamentos
WHERE Nombre_comercial LIKE '%i%';

SELECT id_Turnos, N_Clinica, fecha_y_hora, Diagnostico
FROM Turnos
WHERE Diagnostico IS NOT NULL;

SELECT id_Turnos, fecha_y_hora, estado
FROM Turnos
ORDER BY fecha_y_hora DESC, id_Turnos ASC;

SELECT matricula, Nombre, Especialidad_Principal
FROM Medico
ORDER BY Nombre ASC;

UPDATE Turnos
SET estado = 'Atendido', Diagnostico = 'Control cardíaco realizado'
WHERE id_Turnos = 502;

UPDATE Paciente
SET Obra_social = 'Swiss Medical'
WHERE N_Clinica = 101;

DELETE FROM Detalle_Recetas
WHERE id_Turnos = 502 AND Codigo_Medicamento = 'MED-25';