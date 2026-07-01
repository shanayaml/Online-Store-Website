<%@ page language="java" contentType="text/html; charset=UTF-8" import="java.util.List,tienda.*,java.text.SimpleDateFormat" pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="icon" type="image/ico" href="img/presentacion/logo.png" sizes="64x64">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="css/estilos.css">
    <title>Mis Pedidos - Retro Shop</title>
</head>
<body>
    <!-- Cabecera personalizada -->
    <mi-cabecera></mi-cabecera>
    
    <!-- Menú personalizado -->
    <mi-menu></mi-menu>


<%
String mensaje = request.getParameter("mensaje");
String error = request.getParameter("error");

if (mensaje != null) {
    if (mensaje.equals("pedido_cancelado")) {
%>
        <div class="alert alert-success text-center" role="alert">
            El pedido ha sido cancelado con éxito.
        </div>
<%
    }
}

if (error != null) {
    if (error.equals("no_se_pudo_cancelar")) {
%>
        <div class="alert alert-danger text-center" role="alert">
            No se pudo cancelar el pedido. Inténtalo de nuevo.
        </div>
<%
    }
}
%>

<main class="container py-4 mi-contenedor">

    <!-- Contenido principal: Mis Pedidos -->
    <main class="container py-4 mi-contenedor">
        <section>
            <h2 class="text-center mb-4">Mis Pedidos</h2>
            
            <%
            // Obtener el código del usuario de la sesión
            Integer codigoUsuario = (Integer) session.getAttribute("codigo");
            
            if (codigoUsuario == null) {
                // Redirigir si no hay usuario logueado
                response.sendRedirect("login.jsp");
                return;
            }
            
            AccesoBD con = AccesoBD.getInstance();
            List<PedidoBD> pedidos = con.obtenerPedidosUsuario(codigoUsuario);
            SimpleDateFormat sdf = new SimpleDateFormat("dd/MM/yyyy");
            
            if (pedidos == null || pedidos.isEmpty()) {
            %>
                <div class="alert alert-info text-center" role="alert">
                    No tienes pedidos realizados todavía.
                </div>
            <%
            } else {
            %>
                <div class="row row-cols-1 row-cols-md-2 row-cols-lg-3 g-4">
                    <%
                    for (PedidoBD pedido : pedidos) {
                        String estado = "";
                        switch(pedido.getEstado()) {
                            case 1: estado = "Pendiente"; break;
                            case 2: estado = "Enviado"; break;
                            case 3: estado = "Entregado"; break;
                            case 4: estado = "Cancelado"; break;
                            default: estado = "Desconocido";
                        }
                    %>
                    <div class="col">
                        <div class="card mi-card h-100">
                            <div class="card-body d-flex flex-column">
                                <h5 class="card-title">Pedido #<%= pedido.getCodigo() %></h5>
                                <p class="card-text"><strong>Fecha:</strong> <%= sdf.format(pedido.getFecha()) %></p>
                                <p class="card-text"><strong>Estado:</strong> <%= estado %></p>
                                <p class="card-text"><strong>Total:</strong> <%= String.format("%.2f", pedido.getImporte()) %> €</p>
                                <a href="detalle-pedido.jsp?codigo=<%= pedido.getCodigo() %>" class="btn mi-boton">Ver Detalles</a>
                                <% if (pedido.getEstado() == 1) { %>
                                    <form action="cancelar.html" method="post" class="mt-2">
                                        <input type="hidden" name="codigoPedido" value="<%= pedido.getCodigo() %>">
                                        <button type="submit" class="btn btn-danger">Cancelar Pedido</button>
                                    </form>
                                <% } %>
                            </div>
                        </div>
                    </div>
                    <%
                    }
                    %>
                </div>
            <%
            }
            %>
        </section>
    </main>

    <!-- Pie de página personalizado -->
    <mi-pie></mi-pie>

    <script src="./js/mis-etiquetas.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js" crossorigin="anonymous"></script>
</body>
</html>