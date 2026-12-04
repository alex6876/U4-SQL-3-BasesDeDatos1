# Gestion de Clinica Medica en SQL (DDL y DML)

Este repositorio contiene el script SQL basado en el modelo de clinica medica normalizado en 3FN (`Paciente`, `Medico`, `Especialidades`, `Medico_Especialidad`, `Medicamentos`, `Turnos` y `Detalle_Recetas`).

## En Que Consiste el Trabajo

El trabajo consiste en tomar el proceso de normalizacion desde 0FN hasta 3FN para el circuito de atencion medica, turnos, medicos, especialidades y recetas, y traducirlo a un script SQL ejecutable que define la estructura de la base de datos (`CREATE TABLE`, claves primarias, claves foraneas y restricciones), carga los datos iniciales (`INSERT`) y realiza consultas, filtros, ordenamientos, actualizaciones y eliminaciones (`SELECT`, `WHERE`, `DISTINCT`, `ORDER BY`, `UPDATE`, `DELETE`).

## Que Trabajamos

- Introduccion al lenguaje SQL: estructura de sentencias, tipos de datos, claves primarias (`PK`), claves foraneas (`FK`) y restricciones de integridad.
- Consulta de datos con `SELECT`: seleccion de columnas, alias (`AS`) y valores unicos (`DISTINCT`).
- Filtrado de informacion con `WHERE`: operadores de comparacion, combinacion logica (`AND`), patrones (`LIKE`) y valores nulos (`IS NOT NULL`).
- Ordenamiento de resultados con `ORDER BY`: orden ascendente (`ASC`) y descendente (`DESC`) por uno o mas criterios.
- Insercion de registros (`INSERT`): carga de filas en tablas respetando dependencias referenciales.
- Actualizacion de registros (`UPDATE`): modificacion de valores existentes mediante `SET` y `WHERE`.
- Eliminacion de registros (`DELETE`): borrado de registros puntuales manteniendo la integridad referencial.

## Que Debo Lograr

- Realizar consultas basicas sobre una base de datos.
- Filtrar y ordenar informacion segun condiciones establecidas.
- Insertar nuevos registros de forma valida y ordenada.
- Modificar y eliminar datos de manera controlada.
```[cite: 24]




<img width="2048" height="6146" alt="carbon (1)" src="https://github.com/user-attachments/assets/33a90ae4-3774-4e25-b2d5-018c4783e0a1" />
