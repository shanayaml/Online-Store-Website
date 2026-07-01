package tienda;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

public class CancelarPedido extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int codigoPedido = Integer.parseInt(request.getParameter("codigoPedido"));
        AccesoBD acceso = AccesoBD.getInstance();

        boolean exito = acceso.cancelarPedido(codigoPedido);

        if (exito) {
            response.sendRedirect("pedidos_usuario.jsp?mensaje=pedido_cancelado");
        } else {
            response.sendRedirect("pedidos_usuario.jsp?error=no_se_pudo_cancelar");
        }
    }
}
