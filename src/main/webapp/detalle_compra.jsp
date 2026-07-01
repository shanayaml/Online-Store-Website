<%@ page language="java" contentType="text/html; charset=UTF-8" import="tienda.*" pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <link rel="icon" type="image/ico" href="img/logo.png" sizes="64x64">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="css/estilos.css">
    
    <title>Detalle de Compra - Retro Shop</title>
</head>
<body>
    <%
    HttpSession sesion = request.getSession(false); 

    if (sesion == null || sesion.getAttribute("codigo") == null) {
        response.sendRedirect("loginUsuario.jsp?url=detalle_compra.jsp"); // Redirige al login si no hay sesión
        return;
    }

    Integer codigo = (Integer)sesion.getAttribute("codigo"); 
    
    AccesoBD con = AccesoBD.getInstance();
    UsuarioBD u = con.obtenerUsuarioPorCodigo(codigo); // Asignar el resultado
    
    if (u == null) {
        response.sendRedirect("loginUsuario.jsp?url=detalle_compra.jsp"); 
        return;
    }
    
    String usuario = u.getUsuario();
    String domicilio = u.getDomicilio();
    String telefono = u.getTelefono();
%>
    <!-- Cabecera personalizada -->
    <mi-cabecera></mi-cabecera>

    <!-- Menú personalizado -->
    <mi-menu></mi-menu>

    <!-- Contenido principal: Detalle de Compra -->
    <main class="container mt-4">
        <section>
            <h1 class="text-center">Detalle de Compra</h1>
            
            <div class="row justify-content-center"> <!-- Centrado horizontal -->
                    <div id="contenido-ticket" ></div> <!-- Ticket -->
                    <div class="text-center"> <!-- Botón centrado -->
                        <button id="comprar" class="mi-boton" onclick="EnviarCarrito('procesarPedido.html',carrito)">
                            Comprar ahora
                        </button>
                    </div>
            </div>
        </section>
    </main>

    <!-- Pie de página personalizado -->
    <mi-pie></mi-pie>
    <script src="./js/mis-etiquetas.js"></script>
    <script src="./js/carrito.js"></script>
    <script src="./js/libjson.js"></script>


</body>
</html>