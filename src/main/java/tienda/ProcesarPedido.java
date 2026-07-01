package tienda;

import java.io.IOException;
import java.io.InputStreamReader;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;

import jakarta.json.Json;
import jakarta.json.JsonArray;
import jakarta.json.JsonObject;
import jakarta.json.JsonReader;
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

public class ProcesarPedido extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
    throws ServletException, IOException {

        HttpSession sesion = request.getSession(true);

        ArrayList<Producto> carritoJSON = new ArrayList<>();
        AccesoBD con = AccesoBD.getInstance();

        if (sesion.getAttribute("carritoJSON") != null) {
            sesion.removeAttribute("carritoJSON");
        }

        // Leer y procesar JSON
        JsonReader jsonReader = Json.createReader(
                new InputStreamReader(request.getInputStream(), StandardCharsets.UTF_8));

        JsonArray jobj = jsonReader.readArray();

        for (int i = 0; i < jobj.size(); i++) {
            try {
                JsonObject prod = jobj.getJsonObject(i);
                Producto nuevo = new Producto();

                nuevo.setCodigo(prod.getInt("codigo"));
                nuevo.setDescripcion(prod.getString("descripcion"));
                nuevo.setImagen(prod.getString("imagen"));

                float precio = (float) prod.getJsonNumber("precio").doubleValue();
                nuevo.setPrecio(precio);

                int cantidad = prod.getInt("cantidad");
                int existencias = con.obtenerExistencias(nuevo.getCodigo());

                if (cantidad > existencias) {
                    cantidad = existencias;
                }
                if (cantidad > 0) {
                    nuevo.setCantidad(cantidad);
                    carritoJSON.add(nuevo);
                }

            } catch (Exception e) {
                e.printStackTrace(); // registrar error pero continuar
            }
        }

        if (!carritoJSON.isEmpty()) {
            sesion.setAttribute("carritoJSON", carritoJSON);
        } else {
            response.sendRedirect("carrito.jsp?error=sin_stock");
            return;
        }

        RequestDispatcher rd = request.getRequestDispatcher("resguardo.jsp");
        rd.forward(request, response);
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
    throws ServletException, IOException {
        doPost(request, response);
    }
}
