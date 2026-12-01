# TPI 3: Acceso a Bases de Datos y Arquitectura de Tres Niveles (Campus Loyola)

**Asignatura:** Ampliación de Bases de Datos (Grado en Ingeniería del Software - 3.º)  
**Universidad:** Universidad Loyola Andalucía  
**Profesor:** Dr. Anier Soria Lorente  
**Estudiante:** Alfonso Nicolás Martínez Márquez  

---

## Estructura del Proyecto (Sencilla y Directa)

* `compose.yaml`: Contenedor ligero de PostgreSQL 16 (`loyola-postgres-tpi3` en el puerto `5434`).
* `sql/01_arquitectura_3_niveles.sql`:
  * **Nivel Conceptual:** Tablas `estudiantes` y `reservas`.
  * **Nivel Interno (Físico):** Índice B-Tree `idx_reservas_zona`.
  * **Nivel Externo:** Vistas `vista_secretaria` y `vista_oficina_becas`.
* `sql/02_pruebas_independencia.sql`: Demostración práctica de **Independencia Física** (`CREATE INDEX`) e **Independencia Lógica** (`ALTER TABLE ... ADD COLUMN` sin romper las vistas externas).
* `app/`: Código Java comparativo entre **JDBC Tradicional** (`PreparedStatement` + `ResultSet`) y **ORM Hibernate** (`@Entity Reserva` + consulta HQL).

## Cómo ejecutar las pruebas SQL en 1 paso

```powershell
docker compose up -d
docker exec -i loyola-postgres-tpi3 psql -U loyola_admin -d loyola_tpi3_db -f /scripts_sql/02_pruebas_independencia.sql
```
