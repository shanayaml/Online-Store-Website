class Cabecera extends HTMLElement {
    constructor() {
        super()
        this.innerHTML=`
        <div class="container-fluid">
            <div class="row">
                <div class="col-sm-12 p-4 ">
                    <a href="index.jsp"> <img src="./img/logo.png" alt="Logo tienda" class="mx-auto d-block"> </a>
                </div>
            </div>
        </div>
        `
    }
}
window.customElements.define('mi-cabecera', Cabecera);

class Pie extends HTMLElement {
    constructor() {
        super()
        this.innerHTML = `
            <div class="social-media">
                <p>Síguenos en:</p>
                <a href="https://facebook.com" target="_blank"class="fa fa-facebook" ></a>
                <a href="https://x.com" target="_blank"class="fa fa-twitter" ></a>
                <a href="https://instagram.com" target="_blank"class="fa fa-instagram" ></a>
            </div>
            <div class="contact-info">
                    <p>Contacto:</p>
                    <a href="tel:+1234567890">+1 (234) 567-890</a>
            </div>

`
    }
}
window.customElements.define('mi-pie', Pie);

class Menu extends HTMLElement {
    constructor() {
        super();
        this.innerHTML = `
            <nav class="navbar navbar-expand-sm bg-light sticky-top">
                <div class="container-fluid">
                    <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                        <span class="navbar-toggler-icon"></span>
                    </button>
                    <div class="collapse navbar-collapse" id="navbarNav">
                        <ul class="navbar-nav">
                           <li class="nav-item dropdown">
                                <a class="nav-link dropdown-toggle" role="button" data-bs-toggle="dropdown">Ver productos</a>
                                <ul class="dropdown-menu">
                                    <li><a class="dropdown-item" href="./productos.jsp">Ver todos</a></li> 
                                    <li><a class="dropdown-item" href="./collares.jsp">Collares</a></li>
                                    <li><a class="dropdown-item" href="./pulseras.jsp">Pulseras</a></li>
                                    <li><a class="dropdown-item" href="./charms.jsp">Charms</a></li>
                                </ul>
                            </li>
                            <li class="nav-item">
                                <a class="nav-link" href="./empresa.html">Sobre nosotros</a>
                            </li>
                            <li class="nav-item">
                                <a class="nav-link" href="./carrito.html"><i class="fa fa-shopping-cart"></i></a>
                            </li>
                            <li class="nav-item">
                                <a class="nav-link" href="./zonaUsuario.jsp"><i class="fa fa-user"></i></a>
                            </li>
                            <li class="nav-item">
                                <a class="nav-link" href="./contacto.html"><i class="fa fa-envelope-o"></i></a>
                            </li>
                        </ul>
                        <form action="buscarProductos.html" method="get" class="d-flex">
                            <input class="form-control me-2" type="search" name="query" placeholder="Buscar productos..." aria-label="Buscar" required>
                            <button class="btn mi-boton" type="submit">Buscar</button>
                        </form>
                    </div>
                </div>
            </nav>
        `
    }
}
window.customElements.define('mi-menu', Menu);

