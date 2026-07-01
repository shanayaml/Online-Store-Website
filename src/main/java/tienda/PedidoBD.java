package tienda;

import java.sql.Date;
import java.util.List;

public class PedidoBD {
    private int codigo;             // Clave primaria
    private int persona;           // Clave foránea a usuario
    private Date fecha;
    private double importe;
    private int estado;

    private List<DetallePedido> detalles;  

    public PedidoBD() {}

    public PedidoBD(int persona, Date fecha, double importe, int estado) {
        this.persona = persona;
        this.fecha = fecha;
        this.importe = importe;
        this.estado = estado;
    }

    // Getters y setters
    public int getCodigo() {
        return codigo;
    }

    public void setCodigo(int codigo) {
        this.codigo = codigo;
    }

    public int getPersona() {
        return persona;
    }

    public void setPersona(int persona) {
        this.persona = persona;
    }

    public Date getFecha() {
        return fecha;
    }

    public void setFecha(Date fecha) {
        this.fecha = fecha;
    }

    public double getImporte() {
        return importe;
    }

    public void setImporte(double importe) {
        this.importe = importe;
    }

    public int getEstado() {
        return estado;
    }

    public void setEstado(int estado) {
        this.estado = estado;
    }

    public List<DetallePedido> getDetalles() {
        return detalles;
    }

    public void setDetalles(List<DetallePedido> detalles) {
        this.detalles = detalles;
    }
}
