package tienda;
import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

public class LogoutServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Obtener la sesión actual, si existe
        HttpSession session = request.getSession(false);
        if (session != null) {
            session.invalidate();  // Invalida la sesión
        } 

        // Obtener la URL de redirección desde el formulario
        String redirectURL = request.getParameter("redirect");
        if (redirectURL == null || redirectURL.isEmpty()) {
            redirectURL = "index.jsp"; // Valor por defecto si no se pasa una URL
        }

        // Redirigir a la URL especificada
        response.sendRedirect(redirectURL);
    }
}
