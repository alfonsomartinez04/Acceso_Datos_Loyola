package es.uloyola.adbbdd.tpi3;

import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.cfg.Configuration;

import java.sql.*;
import java.util.List;

/**
 * Programa sencillo que compara las dos formas de acceder a la base de datos:
 *   1. JDBC Tradicional (escribiendo SQL y extrayendo columnas a mano con ResultSet).
 *   2. ORM Hibernate (trabajando directamente con objetos Java de la clase Reserva).
 */
public class ComparativaJdbcHibernate {

    public static void main(String[] args) {
        String url = "jdbc:postgresql://localhost:5434/loyola_tpi3_db";
        String user = "loyola_admin";
        String pass = "loyola_pass_2026";

        System.out.println("==================================================================");
        System.out.println(" TPI 3: COMPARATIVA DE ACCESO A DATOS (JDBC vs ORM HIBERNATE)");
        System.out.println("==================================================================");

        // ------------------------------------------------------------------
        // PARTE 1: ACCESO CON JDBC TRADICIONAL
        // ------------------------------------------------------------------
        System.out.println("\n---> 1. CONSULTA CON JDBC TRADICIONAL (PreparedStatement + ResultSet):");
        String sql = "SELECT id_reserva, residencia, zona, precio_mensual FROM reservas WHERE zona = ?";

        try (Connection conn = DriverManager.getConnection(url, user, pass);
             PreparedStatement ps = conn.prepareStatement(sql)) {

            // Buena práctica: Parámetro '?' para evitar Inyección SQL
            ps.setString(1, "Entrenucleos");

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    // Mapeo manual columna por columna
                    System.out.printf("   [JDBC] ID: %d | Residencia: %-26s | Zona: %-14s | Precio: %.2f EUR%n",
                            rs.getInt("id_reserva"),
                            rs.getString("residencia"),
                            rs.getString("zona"),
                            rs.getDouble("precio_mensual"));
                }
            }
        } catch (SQLException e) {
            System.err.println("Error en JDBC: " + e.getMessage());
        }

        // ------------------------------------------------------------------
        // PARTE 2: ACCESO CON ORM HIBERNATE
        // ------------------------------------------------------------------
        System.out.println("\n---> 2. CONSULTA CON ORM HIBERNATE (HQL orientado a objetos):");

        try (SessionFactory factory = new Configuration().configure("hibernate.cfg.xml").buildSessionFactory();
             Session session = factory.openSession()) {

            // En HQL consultamos la clase Java 'Reserva', no la tabla SQL, y recibimos objetos directamente
            List<Reserva> lista = session.createQuery("FROM Reserva r WHERE r.zona = :zonaBuscada", Reserva.class)
                    .setParameter("zonaBuscada", "Montequinto")
                    .getResultList();

            for (Reserva r : lista) {
                System.out.printf("   [ORM]  ID: %d | Residencia: %-26s | Zona: %-14s | Precio: %.2f EUR%n",
                        r.getIdReserva(),
                        r.getResidencia(),
                        r.getZona(),
                        r.getPrecioMensual());
            }
        } catch (Exception e) {
            System.err.println("Error en Hibernate: " + e.getMessage());
        }

        System.out.println("\n==================================================================");
        System.out.println(" [OK] Ejecución finalizada correctamente.");
        System.out.println("==================================================================");
    }
}
