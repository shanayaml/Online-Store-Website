<!DOCTYPE html>
<html lang="es">
<head>
    <title>Retro Shop - Joyería Personalizable</title>
    <meta charset="UTF-8">
    <link rel="icon" type="image/ico" href="img/logo.png" sizes="64x64">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="css/estilos.css">
</head>

<body>

    <!-- Cabecera -->
    <mi-cabecera></mi-cabecera>

    <!-- Menú -->
    <mi-menu></mi-menu>

    <!-- Video de fondo -->
    <video autoplay muted loop id="miVideo">
        <source src="img/RR.mp4" type="video/mp4"> 
    </video>
    <!-- Contenedor principal de Bootstrap -->
    <div class="container my-4 mi-contenedor">
        <h1 class="text-center">Bienvenidos a Retro Shop</h1>
        <p class="text-center">En Retro Shop nos especializamos en joyería personalizable con charms. 
            Crea piezas únicas que reflejen tu estilo y personalidad. ¡Combina charms, collares y pulseras 
            para diseñar joyas que sean tan especiales como tú!
        </p>

        

        <!-- Cómo Funciona -->
        <section class="my-5">
            <h2 class="text-center">¿Cómo Funciona?</h2>
            <ol class="list-group list-group-numbered mi-lista">
                <li class="list-group-item">Elige una base: collar o pulsera.</li>
                <li class="list-group-item">Selecciona tus charms favoritos.</li>
                <li class="list-group-item">Combínalos para crear un diseño único.</li>
                <li class="list-group-item">¡Disfruta de tu joya personalizada!</li>
            </ol>
        </section>

        

        <!-- Reseñas -->
        <section class="my-5">
            <h2 class="text-center">Reseñas de Clientes</h2>
            <div class="row">
                <div class="col-md-4">
                    <div class="card mi-card">
                        <div class="card-body">
                            <h5 class="card-title">Ana García</h5>
                            <p class="card-text">"Me encantan los charms de Retro Shop. Son de excelente calidad y muy bonitos."</p>
                            <p class="text-muted">⭐⭐⭐⭐⭐</p>
                        </div>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="card mi-card">
                        <div class="card-body">
                            <h5 class="card-title">Carlos López</h5>
                            <p class="card-text">"La pulsera que compré es perfecta. El servicio al cliente fue excelente."</p>
                            <p class="text-muted">⭐⭐⭐⭐⭐</p>
                        </div>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="card mi-card">
                        <div class="card-body">
                            <h5 class="card-title">María Fernández</h5>
                            <p class="card-text">"Me encanta poder personalizar mis joyas. Definitivamente volveré a comprar."</p>
                            <p class="text-muted">⭐⭐⭐⭐⭐</p>
                        </div>
                    </div>
                </div>
            </div>
        </section>
    </div>

    <!-- Pie de página -->
    <mi-pie></mi-pie>

    <script src="./js/mis-etiquetas.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"
        integrity="sha384-YvpcrYf0tY3lHB60NNkmXc5s9fDVZLESaAA55NDzOxhy9GkcIdslK1eN7N6jIeHz" crossorigin="anonymous"></script>
</body>
</html>