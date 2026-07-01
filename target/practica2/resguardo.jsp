<%@ page language="java" contentType="text/html; charset=UTF-8" import="tienda.*" pageEncoding="UTF-8" %>
<%@ page import="jakarta.servlet.http.HttpSession" %>
<%@ page import="java.util.ArrayList" %>

<%
    HttpSession sesion = request.getSession();
    Integer codigoUsuario = (Integer) sesion.getAttribute("codigo");
    AccesoBD acceso = AccesoBD.getInstance();
    UsuarioBD usuario = acceso.obtenerUsuarioPorCodigo(codigoUsuario);
    
%>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Confirmación de pedido - Retro Shop</title>
    <link rel="icon" type="image/ico" href="img/logo.png" sizes="64x64">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="css/estilos.css">
</head>
<body>
<mi-cabecera></mi-cabecera>

<div class="container mt-4">
    <div class="row">
        <!-- Columna izquierda: Datos personales y de envío -->
        <div class="col-md-6">
            <form action="registro.html" method="post">
                <input type="hidden" name="url" value="resguardo.jsp">

                <div class="mb-4 p-3 border rounded shadow-sm">
                    <h2>Datos de contacto</h2>
                    <div class="mb-2">
                        <label>Nombre</label>
                        <input class="form-control" name="nombre" value="<%= usuario.getNombre() %>" required>
                    </div>
                    <div class="mb-2">
                        <label>Apellidos</label>
                        <input class="form-control" name="apellidos" value="<%= usuario.getApellidos() %>" required>
                    </div>
                    <div class="mb-2">
                        <label>Teléfono</label>
                        <input class="form-control" name="telefono" value="<%= usuario.getTelefono() %>">
                    </div>
                </div>

                <div class="mb-4 p-3 border rounded shadow-sm">
                    <h2>Datos de envío</h2>
                    <div class="mb-2">
                        <label>Dirección</label>
                        <input class="form-control" name="direccion" value="<%= usuario.getDomicilio() %>" required>
                    </div>
                    <div class="mb-2">
                        <label>Población</label>
                        <input class="form-control" name="poblacion" value="<%= usuario.getPoblacion() %>" required>
                    </div>
                    <div class="mb-2">
                        <label>Provincia</label>
                        <input class="form-control" name="provincia" value="<%= usuario.getProvincia() %>" required>
                    </div>
                    <div class="mb-2">
                        <label>Código Postal</label>
                        <input class="form-control" name="cp" value="<%= usuario.getCp() %>" required>
                    </div>
                </div>

                <button type="submit" class="btn mi-boton w-100">Actualizar datos</button>
            </form>
        </div>

        <!-- Columna derecha: Método de pago -->
       <div class="col-md-6">
            
            <%
            ArrayList<Producto> carrito = (ArrayList<Producto>) sesion.getAttribute("carritoJSON");
            float subtotal = 0;
            final float gastosEnvio = 2.5f;
            %>
        
            <div class="mb-4 p-3 border rounded shadow-sm">
                <h2>Resumen del pedido</h2>
                <table class="table">
                    <thead>
                        <tr>
                            <th>Producto</th>
                            <th>Cantidad</th>
                            <th>Precio</th>
                            <th>Subtotal</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                            
                                for (Producto p : carrito) {
                                    float sub = p.getPrecio() * p.getCantidad();
                                    subtotal += sub;
                        %>
                        <tr>
                            <td><%= p.getDescripcion() %></td>
                            <td><%= p.getCantidad() %></td>
                            <td><%= String.format("€%.2f", p.getPrecio()) %></td>
                            <td><%= String.format("€%.2f", sub) %></td>
                        </tr>
                        <%
                                }  
                        %>
                        <%
                            float total = subtotal + gastosEnvio;
                        %>
                    </tbody>
                    <tfoot>
                        <tr>
                            <th colspan="3" class="text-end">Subtotal:</th>
                            <th><%= String.format("€%.2f", subtotal) %></th>
                        </tr>
                        <tr>
                            <th colspan="3" class="text-end">Gastos de envío:</th>
                            <th><%= String.format("€%.2f", gastosEnvio) %></th>
                        </tr>
                        <tr>
                            <th colspan="3" class="text-end">Total:</th>
                            <th><%= String.format("€%.2f", total) %></th>
                        </tr>
                    </tfoot>
                </table>
            </div>
        
            

                <form method="post" action=" tramitacion.html">
                    <div class="mb-4 p-3 border rounded shadow-sm">
                        <div>
                            <h2>Datos de pago</h2>
                        </div>
                        <div class="form-group">
                            <label for="cardNumber">Número de tarjeta</label>
                            <input type="text" class="form-control" id="cardNumber" name="cardNumber" placeholder="1234 5678 9012 3456" required>
                        </div>
                
                        <div class="form-group">
                            <label for="cardName">Nombre del titular</label>
                            <input type="text" class="form-control" id="cardName" name="cardName" placeholder=<%=usuario.getNombre()+usuario.getApellidos()%> required>
                        </div>
                
                        <div class="form-row">
                            <div class="form-group col-md-6">
                                <label for="expiryDate">Fecha de vencimiento</label>
                                <input type="text" class="form-control" id="expiryDate" name="expiryDate" placeholder="MM/AA" required>
                            </div>
                
                            <div class="form-group col-md-6">
                                <label for="cvv">CVV</label>
                                <input type="text" class="form-control" id="cvv" name="cvv" placeholder="123" required>
                            </div>
                        </div>
                    </div>
                    <div class="d-flex">
                        <button class="btn mi-boton w-50" type="submit">Confirmar compra</button>
                        <a href="detalle_compra.jsp" class="btn mi-boton w-50 ms-2">Cancelar pedido</a>
                    </div>
                    
                </form> 
            </div>
    </div>

</div>

<mi-pie></mi-pie>
<script src="./js/mis-etiquetas.js"></script>

</body>
</html>
