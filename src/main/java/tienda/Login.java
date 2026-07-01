package tienda;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

public class Login extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
    throws ServletException, IOException {

        // Recogemos los datos del formulario
        String usuario = request.getParameter("usuario");
        String clave = request.getParameter("clave");
        String url = request.getParameter("url"); // Captura la URL de origen

        // Accedemos al entorno de sesión (o lo creamos si no existe)
        HttpSession session = request.getSession(true);

        // Acceso a la base de datos
        AccesoBD con = AccesoBD.getInstance();

        // Comprobamos el usuario y la clave
        if ((usuario != null) && (clave != null)) {
            int codigo = con.comprobarUsuarioBD(usuario, clave);
            if (codigo > 0) {
                session.setAttribute("codigo", codigo);
                session.setAttribute("usuario", usuario); 

                // Redirige a la URL de origen o a zonaUsuario.jsp si no se especifica
                response.sendRedirect(url != null && !url.isEmpty() ? url : "zonaUsuario.jsp");
            } else {
                session.setAttribute("mensaje", "Usuario y/o clave incorrectos");
                response.sendRedirect("loginUsuario.jsp?url=" + (url != null ? url : "zonaUsuario.jsp"));
            }
        } else {
            session.setAttribute("mensaje", "Usuario y/o clave incorrectos");
            response.sendRedirect("loginUsuario.jsp?url=" + (url != null ? url : "zonaUsuario.jsp"));
        }
    }
}
