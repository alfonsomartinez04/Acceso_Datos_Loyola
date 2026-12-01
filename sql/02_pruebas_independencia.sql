-- ============================================================================
-- 02_PRUEBAS_INDEPENDENCIA.SQL
-- Pruebas sencillas de Nivel Externo, Independencia Física e Independencia Lógica
-- ============================================================================

\pset border 2

\echo '=== 1. CONSULTA A LAS VISTAS DEL NIVEL EXTERNO ==='
\echo '-> Vista para Secretaria:'
SELECT * FROM vista_secretaria;

\echo '-> Vista para Oficina de Becas:'
SELECT * FROM vista_oficina_becas;

\echo '=== 2. PRUEBA DE INDEPENDENCIA FISICA (NIVEL INTERNO) ==='
\echo '-> Creamos un indice fisico en disco sobre precio_mensual:'
CREATE INDEX IF NOT EXISTS idx_fisico_precio ON reservas USING btree (precio_mensual);
EXPLAIN SELECT residencia, precio_mensual FROM reservas WHERE precio_mensual < 400;

\echo '=== 3. PRUEBA DE INDEPENDENCIA LOGICA (NIVEL CONCEPTUAL) ==='
\echo '-> Anadimos una columna nueva (telefono) a la tabla conceptual estudiantes:'
ALTER TABLE estudiantes ADD COLUMN IF NOT EXISTS telefono VARCHAR(20) DEFAULT '600-000-000';

\echo '-> Comprobamos que la vista externa vista_secretaria sigue funcionando sin cambios:'
SELECT id_reserva, estudiante, residencia, precio_mensual FROM vista_secretaria LIMIT 4;
