-- Asegúrate de que el script cree las tablas fundamentales
CREATE TABLE IF NOT EXISTS zonas_geograficas (
    id_zona INT PRIMARY KEY, 
    provincia VARCHAR(50), 
    canton VARCHAR(50), 
    barrio VARCHAR(50)
);

CREATE TABLE IF NOT EXISTS locales_fisicos (
    codigo_local VARCHAR(50) PRIMARY KEY, 
    nombre_local VARCHAR(50), 
    id_zona INT REFERENCES zonas_geograficas(id_zona)
);

CREATE TABLE IF NOT EXISTS clientes (
    id_cliente INT PRIMARY KEY, 
    nombre VARCHAR(150), 
    id_segmento INT
);

CREATE TABLE IF NOT EXISTS feedback_de_servicio (
    id_encuesta SERIAL PRIMARY KEY, 
    id_cliente INT REFERENCES clientes(id_cliente), 
    codigo_local VARCHAR(50) REFERENCES locales_fisicos(codigo_local), 
    puntaje_satisfaccion INT, 
    comentarios_cajas TEXT, 
    fecha_respuesta DATE
);