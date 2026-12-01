-- ============================================================================
-- TPI 3: ARQUITECTURA DE TRES NIVELES (ANSI/SPARC)
-- Caso práctico sencillo: Reservas de Alojamientos Campus Loyola
-- ============================================================================

-- 1. NIVEL CONCEPTUAL (Tablas lógicas del negocio)
CREATE TABLE estudiantes (
    id_estudiante SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    grado VARCHAR(80) NOT NULL,
    becado BOOLEAN NOT NULL DEFAULT FALSE
);

CREATE TABLE reservas (
    id_reserva SERIAL PRIMARY KEY,
    id_estudiante INT NOT NULL REFERENCES estudiantes(id_estudiante),
    residencia VARCHAR(100) NOT NULL,
    zona VARCHAR(60) NOT NULL,
    precio_mensual NUMERIC(7,2) NOT NULL,
    estado VARCHAR(20) NOT NULL DEFAULT 'ACTIVA'
);

-- 2. NIVEL INTERNO / FÍSICO (Optimización de almacenamiento en disco)
CREATE INDEX idx_reservas_zona ON reservas USING btree (zona);

-- 3. NIVEL EXTERNO (Vistas adaptadas a cada perfil de usuario)

-- Vista 1: Para Secretaría (solo ve nombre, residencia, zona y cuota)
CREATE OR REPLACE VIEW vista_secretaria AS
SELECT
    r.id_reserva,
    e.nombre AS estudiante,
    e.grado,
    r.residencia,
    r.zona,
    r.precio_mensual,
    r.estado
FROM reservas r
JOIN estudiantes e ON r.id_estudiante = e.id_estudiante;

-- Vista 2: Para Oficina de Becas (solo ve alumnos con beca activa)
CREATE OR REPLACE VIEW vista_oficina_becas AS
SELECT
    e.id_estudiante,
    e.nombre AS estudiante_becado,
    e.grado,
    r.residencia,
    r.precio_mensual AS cuota_subvencionada
FROM estudiantes e
JOIN reservas r ON e.id_estudiante = r.id_estudiante
WHERE e.becado = TRUE;

-- 4. DATOS DE PRUEBA (Campus Loyola Sevilla)
INSERT INTO estudiantes (nombre, email, grado, becado) VALUES
('Alfonso Martinez', 'anmartinez@alumnado.uloyola.es', 'Ingenieria del Software', TRUE),
('Lucia Fernandez', 'lfernandez@alumnado.uloyola.es', 'Ingenieria del Software', FALSE),
('Carlos Mendoza', 'cmendoza@alumnado.uloyola.es', 'Ingenieria del Software', TRUE),
('Carmen Morales', 'cmorales@alumnado.uloyola.es', 'ADE y Derecho', FALSE),
('Pablo Sanchez', 'psanchez@alumnado.uloyola.es', 'Ingenieria Mecatronica', TRUE),
('Elena Ruiz', 'eruiz@alumnado.uloyola.es', 'Psicologia', FALSE);

INSERT INTO reservas (id_estudiante, residencia, zona, precio_mensual, estado) VALUES
(1, 'Residencia Campus Loyola', 'Entrenucleos', 550.00, 'ACTIVA'),
(2, 'Apartamentos Bulevar', 'Entrenucleos', 440.00, 'ACTIVA'),
(3, 'Piso Metro Montequinto', 'Montequinto', 320.00, 'ACTIVA'),
(4, 'Atico Avenida Europa', 'Montequinto', 360.00, 'ACTIVA'),
(5, 'Chalet Condequinto', 'Condequinto', 350.00, 'ACTIVA'),
(6, 'Residencia Los Bermejales', 'Los Bermejales', 480.00, 'PENDIENTE');
