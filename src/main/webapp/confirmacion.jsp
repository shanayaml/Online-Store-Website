<%@ page language="java" contentType="text/html; charset=UTF-8" import="tienda.*" pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="icon" type="image/ico" href="img/presentacion/logo.png" sizes="64x64">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="css/estilos.css">
    <title>Pedido Confirmado - Retro Shop</title>
</head>
<body>
    <!-- Cabecera personalizada -->
    <mi-cabecera></mi-cabecera>

    <!-- Menú personalizado -->
    <mi-menu></mi-menu>

    <!-- Contenido principal: Pedido Creado -->
    <main class="container mt-4">
        <section class="text-center">
            <h2>¡Pedido Creado con Éxito!</h2>
            <div class="alert alert-success mt-4">
                <%
                    HttpSession sesion = request.getSession(false); 

                    // Obtener el código del pedido desde el parámetro de la URL
                    String codigoPedido = request.getParameter("pedido");
                    if (codigoPedido != null) {
                        String nombreUsuario = (String) sesion.getAttribute("usuario");
                %>
                <p>Gracias por tu compra, <strong><%= nombreUsuario != null ? nombreUsuario : "Usuario" %></strong>.</p>
                <p>Número de pedido: <strong>#<%= codigoPedido %></strong></p>
                <% } else { %>
                <p>Gracias por tu compra. No se pudo obtener el número de pedido.</p>
                <% } %>
                <p><a href="pedidos_usuario.jsp" class="btn btn-primary mi-boton">Ver mis pedidos</a></p>
            </div>
        </section>
    </main>

    <!-- Pie de página personalizado -->
    <mi-pie></mi-pie>

    <!-- Script para eliminar el carrito del cliente -->
    <script src="./js/carrito.js"></script>
    <script>
        // Llamar a la función eliminarCarrito() para limpiar el carrito
        eliminarCarrito();
    </script>
    <script src="./js/mis-etiquetas.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js" integrity="sha384-YvpcrYf0tY3lHB60NNkmXc5s9fDVZLESaAA55NDzOxhy9GkcIdslK1eN7N6jIeHz" crossorigin="anonymous"></script>
</body>
</html>