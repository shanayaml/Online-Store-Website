package tienda;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

public class Registro extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
                
        HttpSession session = request.getSession(true);
        Integer codigoUsuario = (Integer) session.getAttribute("codigo");
        String url = request.getParameter("url");
    
        // Recogemos todos los parámetros (aunque algunos pueden ser nulos)
        String nombre = request.getParameter("nombre");
        String apellidos = request.getParameter("apellidos");
        String usuario = request.getParameter("usuario");
        String password = request.getParameter("password");
        String confirmPassword = request.getParameter("confirmPassword");
        String direccion = request.getParameter("direccion");
        String poblacion = request.getParameter("poblacion");
        String provincia = request.getParameter("provincia");
        String cp = request.getParameter("cp");
        String telefono = request.getParameter("telefono");
    
        AccesoBD con = AccesoBD.getInstance();
    
        if (codigoUsuario != null) {
            // Actualización de datos para usuario logueado
            if (password != null && !password.isEmpty() && !password.equals(confirmPassword)) {
                session.setAttribute("mensaje", "Las contraseñas no coinciden");
            } else {
                boolean exito = con.actualizarUsuario(codigoUsuario, nombre, apellidos, usuario, password,
                                                      direccion, poblacion, provincia, cp, telefono);
                if (exito) {
                    session.setAttribute("mensaje", "Datos actualizados exitosamente.");
                } else {
                    session.setAttribute("mensaje", "Error al actualizar los datos. Intenta de nuevo.");
                }
            }
    
        } else {
            // Registro nuevo
            if (password == null || !password.equals(confirmPassword)) {
                session.setAttribute("mensaje", "Las contraseñas no coinciden");
            } else {
                boolean exito = con.registrarUsuario(nombre, apellidos, usuario, password,
                                                     direccion, poblacion, provincia, cp, telefono);
                if (exito) {
                    session.setAttribute("mensaje", "Registro exitoso. Ahora puedes iniciar sesión.");
                    response.sendRedirect("loginUsuario.jsp");
                    return;
                } else {
                    session.setAttribute("mensaje", "Error al registrar el usuario. Intenta de nuevo.");
                }
            }
        }
        request.getRequestDispatcher(url).forward(request, response);
    }
    
}
