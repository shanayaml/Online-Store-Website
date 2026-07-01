package tienda;

public class DetallePedido {
    private int codigoPedido;      // Clave foránea a Pedido
    private int codigoProducto;    // Clave foránea a Producto
    private int unidades;
    private double precioUnitario;

    public DetallePedido() {}

    public DetallePedido(int codigoProducto, int unidades, double precioUnitario) {
        this.codigoProducto = codigoProducto;
        this.unidades = unidades;
        this.precioUnitario = precioUnitario;
    }

    // Getters y setters
    public int getCodigoPedido() {
        return codigoPedido;
    }

    public void setCodigoPedido(int codigoPedido) {
        this.codigoPedido = codigoPedido;
    }

    public int getCodigoProducto() {
        return codigoProducto;
    }

    public void setCodigoProducto(int codigoProducto) {
        this.codigoProducto = codigoProducto;
    }

    public int getUnidades() {
        return unidades;
    }

    public void setUnidades(int unidades) {
        this.unidades = unidades;
    }

    public double getPrecioUnitario() {
        return precioUnitario;
    }

    public void setPrecioUnitario(double precioUnitario) {
        this.precioUnitario = precioUnitario;
    }
}
