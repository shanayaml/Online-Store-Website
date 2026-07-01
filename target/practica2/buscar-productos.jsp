<%@ page language="java" contentType="text/html; charset=UTF-8" import="java.util.List,tienda.*" pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html lang="es">
<head>
    <title>Resultados de Búsqueda - Retro Shop</title>
    <meta charset="UTF-8">
    <link rel="icon" type="image/ico" href="img/presentacion/logo.png" sizes="64x64">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="css/estilos.css">
</head>
<body>
    <mi-cabecera></mi-cabecera>
    <mi-menu></mi-menu>

    <div class="container py-4 mi-contenedor">
        <h2 class="text-center mb-4">Resultados de Búsqueda</h2>

        <%
        String query = (String) request.getAttribute("query");
        List<ProductoBD> productos = (List<ProductoBD>) request.getAttribute("productos");

        if (productos == null || productos.isEmpty()) {
        %>
            <div class="alert alert-info text-center" role="alert">
                No se encontraron productos para "<%= query %>".
            </div>
        <%
        } else {
        %>
            <div class="row row-cols-1 row-cols-md-2 row-cols-lg-3 g-4">
                <% for (ProductoBD producto : productos) { %>
                <div class="col">
                    <div class="card mi-card h-100">
                        <a href="producto.jsp?codigo=<%= producto.getCodigo() %>">
                            <img src="img/<%= producto.getImagen() %>" class="card-img-top" alt="<%= producto.getDescripcion() %>">
                        </a>
                        <div class="card-body d-flex flex-column">
                            <h5 class="card-title"><%= producto.getDescripcion() %></h5>
                            <p class="card-text">Precio: <strong><%= String.format("%.2f", producto.getPrecio()) %> €</strong></p>
                            <% if (producto.getStock() > 0) { %>
                                <button class="btn btn-primary mi-boton mt-auto"
                                        onclick="anadirCarrito(<%= producto.getCodigo() %>, '<%= producto.getDescripcion().replace("'", "\\'") %>', 'img/<%= producto.getImagen() %>', <%= producto.getPrecio() %>, <%= producto.getStock() %>)">
                                    Añadir al carrito
                                </button>
                            <% } else { %>
                                <p class="text-danger mt-auto">Agotado</p>
                            <% } %>
                        </div>
                    </div>
                </div>
                <% } %>
            </div>
        <%
        }
        %>
    </div>

    <mi-pie></mi-pie>
    <script src="js/carrito.js"></script>
    <script src="./js/mis-etiquetas.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js" crossorigin="anonymous"></script>
</body>
</html>