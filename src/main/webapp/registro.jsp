<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="icon" type="image/ico" href="img/presentacion/logo.png" sizes="64x64">

    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="css/estilos.css">

    <title>Registro - Retro Shop</title>
</head>
<body>
    <!-- Cabecera personalizada -->
    <mi-cabecera></mi-cabecera>
    <mi-menu></mi-menu>
    <div class="container-fluid">
        <div class="row g-0">

            <div class="container py-4">
                <section>
                <h2 class="text-center mb-4">Regístrate</h2>

                <% String error = request.getParameter("error"); %>
                <% if ("true".equals(error)) { %>
                    <div class="card border-danger mb-3">
                        <div class="card-header bg-danger text-white">
                            <i class="fa fa-exclamation-triangle"></i> Error
                        </div>
                        <div class="card-body text-danger">
                            <h5 class="card-title">Ocurrió un problema</h5>
                            <p class="card-text">Hubo un error en el registro. Por favor, intenta de nuevo.</p>
                        </div>
                    </div>
                <% } %>

                <form action="registro.html" method="post" class="row g-3">
                    <input type="hidden" name="url" value="./registro.jsp">

                    <div class="col-md-6">
                        <label for="nombre" class="form-label">Nombre:</label>
                        <input type="text" id="nombre" name="nombre" class="form-control" required>
                    </div>
                    <div class="col-md-6">
                        <label for="apellidos" class="form-label">Apellidos:</label>
                        <input type="text" id="apellidos" name="apellidos" class="form-control" required>
                    </div>
                    <div class="col-md-6">
                        <label for="usuario" class="form-label">Usuario:</label>
                        <input type="text" id="usuario" name="usuario" class="form-control" required>
                    </div>
                    <div class="col-md-6">
                        <label for="password" class="form-label">Contraseña:</label>
                        <input type="password" id="password" name="password" class="form-control" required>
                    </div>
                    <div class="col-md-6">
                        <label for="confirmPassword" class="form-label">Confirmar Contraseña:</label>
                        <input type="password" id="confirmPassword" name="confirmPassword" class="form-control" required>
                    </div>
                    <div class="col-md-6">
                        <label for="direccion" class="form-label">Dirección:</label>
                        <input type="text" id="direccion" name="direccion" class="form-control">
                    </div>
                    <div class="col-md-6">
                        <label for="poblacion" class="form-label">Población:</label>
                        <input type="text" id="poblacion" name="poblacion" class="form-control">
                    </div>
                    <div class="col-md-6">
                        <label for="provincia" class="form-label">Provincia:</label>
                        <input type="text" id="provincia" name="provincia" class="form-control">
                    </div>
                    <div class="col-md-6">
                        <label for="cp" class="form-label">Código postal:</label>
                        <input type="text" id="cp" name="cp" class="form-control">
                    </div>
                    <div class="col-md-6">
                        <label for="telefono" class="form-label">Teléfono:</label>
                        <input type="tel" id="telefono" name="telefono" class="form-control">
                    </div>
                    <div class="col-12 text-center">
                        <button type="submit" class="btn btn-primary mi-boton">Registrarse</button>
                    </div>
                </form>

                <!-- Enlace para Iniciar Sesión -->
                <div class="mt-3 text-center">
                    <p>¿Ya tienes una cuenta? <a href="loginUsuario.jsp">Inicia sesión aquí</a></p>
                </div>
            </section>
            </div>
        </div>      
    </div>

    <mi-pie></mi-pie>

    <script src="./js/mis-etiquetas.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"
            integrity="sha384-YvpcrYf0tY3lHB60NNkmXc5s9fDVZLESaAA55NDzOxhy9GkcIdslK1eN7N6jIeHz" crossorigin="anonymous"></script>
</body>
</html>
