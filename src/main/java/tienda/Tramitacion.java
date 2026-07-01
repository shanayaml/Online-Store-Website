package tienda;

import java.io.IOException;
import java.sql.Date;
import java.util.ArrayList;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

public class Tramitacion extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession sesion = request.getSession();
        AccesoBD acceso = AccesoBD.getInstance();

        // Obtener el carrito de la sesión
        ArrayList<Producto> carrito = (ArrayList<Producto>) sesion.getAttribute("carritoJSON");
        if (carrito == null || carrito.isEmpty()) {
            response.sendRedirect("resguardo.jsp?error=carrito_vacio");
            return;
        }

        // Obtener el código del usuario desde la sesión
        Integer codigoUsuario = (Integer) sesion.getAttribute("codigo");
        if (codigoUsuario == null) {
            response.sendRedirect("loginUsuario.jsp?error=sesion_expirada");
            return;
        }

        // Calcular el importe total del pedido
        float total = 0;
        for (Producto p : carrito) {
            total += p.getCantidad() * p.getPrecio();
        }
        final float gastosEnvio = 2.5f;
        total += gastosEnvio;

        // Registrar el pedido y sus detalles
        
        int codigoPedido = acceso.registrarPedido(codigoUsuario, new Date(System.currentTimeMillis()), total, 1, carrito);
        if (codigoPedido == -1) {
            response.sendRedirect("resguardo.jsp?error=registro_pedido");
            return;
        }

        // Actualizar el stock de los productos
        if (!acceso.actualizarStock(carrito)) {
            response.sendRedirect("resguardo.jsp?error=actualizar_stock");
            return;
        }

        // Guardar los datos de la tarjeta
        String numeroTarjeta = request.getParameter("cardNumber");
        String nombreTitular = request.getParameter("cardName");
        String fechaVencimiento = request.getParameter("expiryDate");
        String cvv = request.getParameter("cvv");

        if (numeroTarjeta != null && nombreTitular != null && fechaVencimiento != null && cvv != null) {
            acceso.guardarDatosTarjeta(codigoUsuario, numeroTarjeta, nombreTitular);
        }

        // Limpiar el carrito de la sesión
        sesion.removeAttribute("carritoJSON");

        // Redirigir a una página de confirmación
        response.sendRedirect("confirmacion.jsp?pedido=" + codigoPedido);
    }
}