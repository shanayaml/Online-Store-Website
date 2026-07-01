<%@ page language="java" contentType="text/html; charset=UTF-8" import="java.util.List,tienda.*" pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="icon" type="image/ico" href="img/presentacion/logo.png" sizes="64x64">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="css/estilos.css">
    <title>Detalle del Pedido - Retro Shop</title>
</head>
<body>
    <!-- Cabecera personalizada -->
    <mi-cabecera></mi-cabecera>
    
    <!-- Menú personalizado -->
    <mi-menu></mi-menu>

    <!-- Contenido principal: Detalle del Pedido -->
    <main class="container py-4 mi-contenedor">
        <section>
            <h2 class="text-center mb-4">Detalle del Pedido</h2>
            
            <%
            // Obtener el código del pedido desde el parámetro de la URL
            String codigoPedidoParam = request.getParameter("codigo");
            if (codigoPedidoParam == null) {
                response.sendRedirect("pedidos_usuario.jsp");
                return;
            }

            int codigoPedido = Integer.parseInt(codigoPedidoParam);
            AccesoBD con = AccesoBD.getInstance();
            List<DetallePedido> detalles = con.obtenerDetallePedido(codigoPedido);

            if (detalles == null || detalles.isEmpty()) {
            %>
                <div class="alert alert-info text-center" role="alert">
                    No se encontraron detalles para este pedido.
                </div>
            <%
            } else {
            %>
                <table class="table table-striped">
                    <thead>
                        <tr>
                            <th>Imagen</th>
                            <th>Descripción</th>
                            <th>Unidades</th>
                            <th>Precio Unitario</th>
                            <th>Subtotal</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                        double total = 0;
                        for (DetallePedido detalle : detalles) {
                            ProductoBD producto = con.obtenerProductoPorCodigo(detalle.getCodigoProducto());
                            if (producto != null) {
                                double subtotal = detalle.getUnidades() * detalle.getPrecioUnitario();
                                total += subtotal;
                        %>
                        <tr>
                            <td><img src="img/<%= producto.getImagen() %>" alt="<%= producto.getDescripcion() %>" style="width: 50px; height: 50px;"></td>
                            <td><%= producto.getDescripcion() %></td>
                            <td><%= detalle.getUnidades() %></td>
                            <td><%= String.format("%.2f", detalle.getPrecioUnitario()) %> €</td>
                            <td><%= String.format("%.2f", subtotal) %> €</td>
                        </tr>
                        <%
                            }
                        }
                        %>
                    </tbody>
                    <tfoot>
                        <tr>
                            <th colspan="4" class="text-end">Total:</th>
                            <th><%= String.format("%.2f", total) %> €</th>
                        </tr>
                    </tfoot>
                </table>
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