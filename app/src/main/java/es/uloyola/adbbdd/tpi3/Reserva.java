package es.uloyola.adbbdd.tpi3;

import jakarta.persistence.*;
import java.math.BigDecimal;

/**
 * Entidad ORM Hibernate: Conecta la clase Java 'Reserva'
 * directamente con la tabla 'reservas' de PostgreSQL.
 */
@Entity
@Table(name = "reservas")
public class Reserva {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "id_reserva")
    private Integer idReserva;

    @Column(name = "id_estudiante")
    private Integer idEstudiante;

    @Column(name = "residencia")
    private String residencia;

    @Column(name = "zona")
    private String zona;

    @Column(name = "precio_mensual")
    private BigDecimal precioMensual;

    @Column(name = "estado")
    private String estado;

    public Reserva() {}

    public Integer getIdReserva() { return idReserva; }
    public Integer getIdEstudiante() { return idEstudiante; }
    public String getResidencia() { return residencia; }
    public String getZona() { return zona; }
    public BigDecimal getPrecioMensual() { return precioMensual; }
    public String getEstado() { return estado; }
}
