<%@page language="java" contentType="text/html;charset=UTF-8" import="tienda.*" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Login - Retro Shop</title>
    <link rel="icon" type="image/ico" href="img/presentacion/logo.png" sizes="64x64">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="css/estilos.css">
    
</head>
<body>
    <mi-cabecera></mi-cabecera>
    <mi-menu></mi-menu>
    <div class="container-fluid">
        <div class="row g-0">
            <!-- Columna izquierda - Formulario (manteniendo TODO tu código original) -->
            <div class="col-lg-6 p-4">
                <section>
                    <h2>Inicia sesión</h2>

                    <%-- Utilizamos una variable en la sesión para informar de los mensajes de Error --%>
                    <%
                    String mensaje = (String)session.getAttribute("mensaje");

                    if (mensaje != null) {
                    %>
                    <%-- Eliminamos el mensaje consumido --%>
                    <%
                        session.removeAttribute("mensaje");
                    %>
                    <div class="card border-danger mb-3" style="max-width: 100%;">
                        <div class="card-header bg-danger text-white">
                            <i class="fa fa-exclamation-triangle"></i> Error
                        </div>
                        <div class="card-body text-danger">
                            <h5 class="card-title">Ocurrió un problema</h5>
                            <p class="card-text"><%=mensaje%></p>
                        </div>
                    </div>
                    <%
                    }
                    %>

                    <%-- Si no hay código de usuario o no es válido --%>

                    <%
                    if ((session.getAttribute("codigo") == null) ||
                        ((Integer)session.getAttribute("codigo") <=0 ))
                    {
                    %>
                    <%-- Mostramos el formulario para la introducción del usuario y la clave --%>
                    
                    <form method="post" action="login.html" class="align-center">
                        <input type="hidden" name="url" value="<%= request.getParameter("url") != null ? request.getParameter("url") : "zonaUsuario.jsp" %>">
                        <div class="col-md-6">
                            <label for="usuario" class="form-label">Usuario:</label>
                            <input type="text" id="usuario" name="usuario" class="form-control" required>
                        </div>
                        <div class="col-md-6">
                            <label for="clave" class="form-label">Contraseña:</label>
                            <input type="password" id="clave" name="clave" class="form-control" required>
                        </div>
                        <a href="registro.jsp">Crea una cuenta</a>
                        <br/><br/>
                        <input type="submit" class="mi-boton" value="Entrar"/>
                        <input type="reset" class="mi-boton" value="Cancelar"/>
                    </form>
                    <%
                    } else {
                        response.sendRedirect("./zonaUsuario.jsp");
                    }
                    %>
                </section>
            </div>
            
            <!-- Columna derecha - Imagen -->
            <div class="col-lg-6 d-none d-lg-block">
                <img src="img/img1Presentacion.jpg" alt=pres>
            </div>
        </div>
    </div>

    <script src="js/mis-etiquetas.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>