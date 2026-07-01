package tienda;

import java.io.IOException;
import java.util.List;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

public class BuscarProductos extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Obtener el término de búsqueda desde el parámetro "query"
        String query = request.getParameter("query");

        // Validar que el término de búsqueda no sea nulo o vacío
        if (query == null || query.trim().isEmpty()) {
            request.setAttribute("mensaje", "Por favor, ingresa un término de búsqueda.");
            request.getRequestDispatcher("buscar-productos.jsp").forward(request, response);
            return;
        }

        // Obtener la instancia de la base de datos
        AccesoBD con = AccesoBD.getInstance();

        // Buscar los productos que coincidan con el término
        List<ProductoBD> productos = con.buscarProductos(query);

        // Pasar los resultados y el término de búsqueda a la JSP
        request.setAttribute("productos", productos);
        request.setAttribute("query", query);

        // Redirigir a la página de resultados
        request.getRequestDispatcher("buscar-productos.jsp").forward(request, response);
    }
}