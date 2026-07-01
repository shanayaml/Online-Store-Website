<%@ page language="java" contentType="text/html; charset=UTF-8" import="tienda.*" pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Zona de Usuario - Retro Shop</title>
    <link rel="icon" type="image/ico" href="img/logo.png" sizes="64x64">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="css/estilos.css">
</head>
<body>

    <mi-cabecera></mi-cabecera>
    <mi-menu></mi-menu>

    <main class="container py-4">
        <%
    HttpSession sesion = request.getSession(false); 

    if (sesion == null || sesion.getAttribute("codigo") == null) {
        response.sendRedirect("loginUsuario.jsp"); // Redirige al login si no hay sesión
        return;
    }

    Integer codigo = (Integer)sesion.getAttribute("codigo"); 
    
    AccesoBD con = AccesoBD.getInstance();
    UsuarioBD u = con.obtenerUsuarioPorCodigo(codigo); // Asignar el resultado
    
    if (u == null) {
        response.sendRedirect("loginUsuario.jsp"); 
        return;
    }
    
    String usuario = u.getUsuario();
    String domicilio = u.getDomicilio();
    String telefono = u.getTelefono();
%>
                <section>
                    <h2>Mi Cuenta</h2>
                    <div>
                        <p>Bienvenido, <strong><%= usuario %></strong></p>
                        <p>Dirección: <%= domicilio %></p>
                        <p>Teléfono: <%= telefono %></p>
                    </div>
                </section>

                <section>
                    <h3>Historial de Pedidos</h3>
                    <ul>
                        <li>Pedido #1234 - 01/01/2025 - Enviado</li>
                        <li>Pedido #1235 - 15/01/2025 - Entregado</li>
                        <li>Pedido #1236 - 20/01/2025 - En proceso</li>
                    </ul>
                    <a href="pedidos_usuario.jsp" class="btn btn-primary mi-boton">Ver todos mis pedidos</a>
                </section>

                <section>
                    <h3>Notificaciones</h3>
                    <ul>
                        <li>Su pedido #1234 ha sido enviado.</li>
                        <li>Su perfil ha sido actualizado correctamente.</li>
                    </ul>
                </section>

                <section>
                    <h3>Actualizar Perfil</h3>
                    <div class="mb-4 p-3 border rounded shadow-sm">
                        <h4>Datos del Usuario</h4>
                        <p><strong>Nombre:</strong> <%= u.getNombre() %></p>
                        <p><strong>Apellidos:</strong> <%= u.getApellidos() %></p>
                        <p><strong>Usuario:</strong> <%= u.getUsuario() %></p>
                        <p><strong>Dirección:</strong> <%= u.getDomicilio() %></p>
                        <p><strong>Población:</strong> <%= u.getPoblacion() %></p>
                        <p><strong>Provincia:</strong> <%= u.getProvincia() %></p>
                        <p><strong>Código Postal:</strong> <%= u.getCp() %></p>
                        <p><strong>Teléfono:</strong> <%= u.getTelefono() %></p>
                    </div>
                    <a href="actualizar-usuario.jsp" class="btn mi-boton">Editar Perfil</a>
                </section>

                
                <form action="logout.html" method="post">
                    <input type="hidden" name="redirect" value="loginUsuario.jsp" />
                    <button type="submit" class="mi-boton">Cerrar sesión</button>
                </form>                    
                
      
    </main>

    <mi-pie></mi-pie>

    <script src="js/mis-etiquetas.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>