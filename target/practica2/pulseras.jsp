<%@ page language="java" contentType="text/html; charset=UTF-8" import="java.util.List,tienda.*" pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html lang="es">
<head>
    <title>Cadenas de Pulsera - Retro Shop</title>
    <meta charset="UTF-8">
    <link rel="icon" type="image/ico" href="img/presentacion/logo.png" sizes="64x64">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="css/estilos.css">
</head>
<body>
    <!-- Cabecera -->
    <mi-cabecera></mi-cabecera>

    <!-- Menú -->
    <mi-menu></mi-menu>

    <!-- Contenedor principal -->
    <div class="container py-4 mi-contenedor">
        <!-- Sección: Cadenas de Collar -->

        <%
        int categoria = 2;
        AccesoBD con=AccesoBD.getInstance();
        List<ProductoBD> productos = con.obtenerProductosBD(categoria);
        %>
        <section class="mb-5">
            <h2 class="text-center mb-4">Cadenas de Pulsera</h2>
            <div class="row row-cols-1 row-cols-md-2 row-cols-lg-3 g-4">
                <% for (ProductoBD producto : productos) {
                    int codigo = producto.getCodigo();
                    String descripcion = producto.getDescripcion();
                    float precio = producto.getPrecio();
                    int existencias = producto.getStock();
                    String imagen = producto.getImagen();
                %>
                <div class="col">
                    <div class="card mi-card h-100">
                        <a href="producto.jsp?codigo=<%= codigo %>">
                            <img src="img/<%= imagen %>" class="card-img-top" alt="<%= descripcion %>">
                        </a>
                        <div class="card-body d-flex flex-column">
                            <h5 class="card-title"><%= descripcion %></h5>
                            <p class="card-text">Precio: <strong><%= String.format("%.2f", precio) %> €</strong></p>
                            <% if (existencias > 0) { %>
                                <button class="btn btn-primary mi-boton mt-auto"
                                        onclick="anadirCarrito(<%= codigo %>, '<%= descripcion.replace("'", "\\'") %>', 'img/<%= imagen %>', <%= precio %>, <%= existencias %>)">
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
        </section>
    </div>

    <!-- Pie de página -->
    <mi-pie></mi-pie>
    
    <script src="js/carrito.js"></script>
    <script src="./js/mis-etiquetas.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js" integrity="sha384-YvpcrYf0tY3lHB60NNkmXc5s9fDVZLESaAA55NDzOxhy9GkcIdslK1eN7N6jIeHz" crossorigin="anonymous"></script>
</body>
</html>