<%@ page language="java" contentType="text/html; charset=UTF-8" import="tienda.*" pageEncoding="UTF-8" %>
<%@ page import="jakarta.servlet.http.HttpSession" %>

<%
    HttpSession sesion = request.getSession(false);
    if (sesion == null || sesion.getAttribute("codigo") == null) {
        response.sendRedirect("loginUsuario.jsp"); // Redirige al login si no hay sesión
        return;
    }

    Integer codigoUsuario = (Integer) sesion.getAttribute("codigo");
    AccesoBD acceso = AccesoBD.getInstance();
    UsuarioBD usuario = acceso.obtenerUsuarioPorCodigo(codigoUsuario);

    if (usuario == null) {
        response.sendRedirect("loginUsuario.jsp"); // Redirige si no se encuentra el usuario
        return;
    }
%>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Actualizar Usuario - Retro Shop</title>
    <link rel="icon" type="image/ico" href="img/logo.png" sizes="64x64">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="css/estilos.css">
</head>
<body>
    <mi-cabecera></mi-cabecera>
    <mi-menu></mi-menu>

    <div class="container mt-4">
        <h2 class="text-center mb-4">Actualizar Datos del Usuario</h2>

        <%
        String mensaje = (String) sesion.getAttribute("mensaje");
        if (mensaje != null) {
        %>
            <div class="alert alert-info text-center" role="alert">
                <%= mensaje %>
            </div>
        <%
            sesion.removeAttribute("mensaje"); // Elimina el mensaje después de mostrarlo
        }
        %>

        <form action="registro.html" method="post">
            <input type="hidden" name="url" value="actualizar-usuario.jsp">

            <!-- Datos personales -->
            <div class="mb-4 p-3 border rounded shadow-sm">
                <h3>Datos Personales</h3>
                <div class="mb-2">
                    <label>Nombre</label>
                    <input class="form-control" name="nombre" value="<%= usuario.getNombre() %>" required>
                </div>
                <div class="mb-2">
                    <label>Apellidos</label>
                    <input class="form-control" name="apellidos" value="<%= usuario.getApellidos() %>" required>
                </div>
                
            </div>

            <!-- Contraseña -->
            <div class="mb-4 p-3 border rounded shadow-sm">
                <h3>Contraseña</h3>
                <div class="mb-2">
                    <label>Nueva Contraseña</label>
                    <input type="password" class="form-control" name="password" placeholder="Nueva contraseña">
                </div>
                <div class="mb-2">
                    <label>Confirmar Contraseña</label>
                    <input type="password" class="form-control" name="confirmPassword" placeholder="Confirmar contraseña">
                </div>
            </div>

            <!-- Dirección -->
            <div class="mb-4 p-3 border rounded shadow-sm">
                <h3>Dirección</h3>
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

            <!-- Contacto -->
            <div class="mb-4 p-3 border rounded shadow-sm">
                <h3>Contacto</h3>
                <div class="mb-2">
                    <label>Teléfono</label>
                    <input class="form-control" name="telefono" value="<%= usuario.getTelefono() %>">
                </div>
            </div>

            <button type="submit" class="btn mi-boton w-100">Actualizar Datos</button>
        </form>
    </div>

    <mi-pie></mi-pie>
    <script src="./js/mis-etiquetas.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>