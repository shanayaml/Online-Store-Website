<%@ page language="java" contentType="text/html; charset=UTF-8" import="java.util.List,tienda.*" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <title>Catálogo de Productos - Retro Shop</title>
    <meta charset="UTF-8">
    <link rel="icon" type="image/ico" href="img/presentacion/logo.png" sizes="64x64">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <!-- Estilos -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="css/estilos.css">
</head>

<body>
    <!-- Cabecera y menú -->
    <mi-cabecera></mi-cabecera>
    <mi-menu></mi-menu>

    <!-- Contenedor principal -->
    <div class="container py-4 mi-contenedor">

        <%
        AccesoBD con = AccesoBD.getInstance();

        int[] categorias = {1, 2, 3}; // 1: collares, 2: pulseras, 3: charms
        String[] titulos = {"Cadenas de Collar", "Cadenas de Pulsera", "Charms Sueltos"};

        for (int i = 0; i < categorias.length; i++) {
            int cat = categorias[i];
            String titulo = titulos[i];
            List<ProductoBD> productos = con.obtenerProductosBD(cat);

            if (productos != null && !productos.isEmpty()) {
        %>

        <!-- Sección de categoría -->
        <section class="mb-5">
            <h2 class="text-center mb-4"><%= titulo %></h2>
            <div class="row row-cols-1 row-cols-md-2 row-cols-lg-3 g-4">
                <%
                for (ProductoBD producto : productos) {
                    int codigo = producto.getCodigo();
                    String descripcion = producto.getDescripcion();
                    float precio = producto.getPrecio();
                    int existencias = producto.getStock();
                    String imagen = producto.getImagen();
                %>
                <div class="col">
                    <div class="card mi-card h-100">
                        
                            <img src="img/<%= imagen %>" class="card-img-top" alt="<%= descripcion %>">
                        
                        <div class="card-body d-flex flex-column">
                            <h5 class="card-title"><%= descripcion %></h5>
                            <p class="card-text">Precio: <strong><%= String.format("%.2f", precio) %> €</strong></p>
                            <% if (existencias > 0) { %>
                                <button class="btn btn-primary mi-boton mt-auto"
                                        onclick="anadirCarrito(<%= codigo %>, <%= descripcion %>, 'img/<%= imagen %>', <%= precio %>, <%= existencias %>)">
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

        <% } // fin if productos %>
        <% } // fin for categorias %>

    </div>

    <!-- Pie de página -->
    <mi-pie></mi-pie>

    <!-- Scripts -->
    <script src="js/carrito.js"></script>
    <script src="./js/mis-etiquetas.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js" crossorigin="anonymous"></script>
</body>
</html>
