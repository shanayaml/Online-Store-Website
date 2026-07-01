class ProductoCarrito {
    constructor(codigo, descripcion, imagen, cantidad, precio, existencias) {
        this.codigo = codigo;
        this.descripcion = descripcion;
        this.imagen = imagen;
        this.cantidad = cantidad;
        this.precio = precio;
        this.existencias = existencias;
    }
}

var carrito = null;

function cargarCarrito() {
    if (carrito === null) {
        carrito = JSON.parse(localStorage.getItem("mi-carrito-almacenado"));
        if (carrito === null) carrito = [];
    }
}

function guardarCarrito() {
    localStorage.setItem("mi-carrito-almacenado", JSON.stringify(carrito));
}

function anadirCarrito(codigo, descripcion, imagen, precio, existencias) {
    cargarCarrito();
    let index = carrito.findIndex(p => p.codigo === codigo);
    if (index !== -1) {
        if (carrito[index].cantidad < carrito[index].existencias) {
            carrito[index].cantidad += 1;
            alert("Cantidad aumentada en el carrito");
        } else {
            alert("No hay más existencias disponibles");
        }
    } else {
        let nuevo = new ProductoCarrito(codigo, descripcion, imagen, 1, precio, existencias);
        carrito.push(nuevo);
        alert("Producto añadido al carrito");
    }
    guardarCarrito();
}

function eliminarProducto(codigo) {
    cargarCarrito();
    carrito = carrito.filter(p => p.codigo !== codigo);
    guardarCarrito();
    location.reload();
}

function modificarCantidad(codigo, incremento) {
    cargarCarrito();
    let producto = carrito.find(p => p.codigo === codigo);
    if (producto) {
        producto.cantidad += incremento;
        if (producto.cantidad <= 0) {
            eliminarProducto(codigo);
        } else if (producto.cantidad > producto.existencias) {
            producto.cantidad = producto.existencias;
            alert("No puedes añadir más de las existencias disponibles");
        }
        guardarCarrito();
        location.reload();
    }
}

function mostrarCarrito() {
    cargarCarrito();
    const contenedor = document.getElementById("contenido-carrito");
    const totalPedido = document.getElementById("total-pedido");
    contenedor.innerHTML = "";
    let total = 0;

    if (carrito.length === 0) {
        contenedor.innerHTML = "<p class='text-center'>Tu carrito está vacío.</p>";
        totalPedido.textContent = "0.00 €";
        return;
    }

    carrito.forEach(p => {
        total += p.precio * p.cantidad;

        contenedor.innerHTML += `
            <div class="col-md-8">
                <div class="card mi-card mb-3">
                    <div class="row g-0">
                        <div class="col-md-4">
                            <img src="${p.imagen}" class="img-fluid rounded-start" alt="${p.descripcion}">
                        </div>
                        <div class="col-md-8">
                            <div class="card-body">
                                <h5 class="card-title">${p.descripcion}</h5>
                                <p class="card-text">Precio unitario: ${p.precio.toFixed(2)} €</p>
                                <div class="d-flex justify-content-between align-items-center">
                                    <div class="input-group">
                                        <button class="btn btn-outline-secondary" onclick="modificarCantidad(${p.codigo}, -1)">-</button>
                                        <input type="text" class="form-control text-center" value="${p.cantidad}" readonly>
                                        <button class="btn btn-outline-secondary" onclick="modificarCantidad(${p.codigo}, 1)">+</button>
                                    </div>
                                    <button class="btn mi-boton" onclick="eliminarProducto(${p.codigo})">Eliminar</button>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        `;
    });

    totalPedido.textContent = total.toFixed(2) + " €";
}

function mostrarTicket() {
    cargarCarrito();
    let contenedor = document.getElementById("contenido-ticket");

    if (!contenedor) {
        console.error("No se encontró el contenedor 'contenido-ticket'.");
        return;
    }

    contenedor.innerHTML = "";
    let total = 0;
    let gastosEnvio = 2.50;

    if (carrito.length === 0) {
        contenedor.innerHTML = `
            <div class="ticket p-4 ">
                <h2 class="ticket-header text-center mb-4"> Ticket de Compra</h2>
                <p class="text-center">El carrito está vacío.</p>
            </div>`;
        return;
    }

    let contenido = `
    <div class="ticket p-4  ">
        <h2 class="ticket-header text-center mb-4">Ticket de Compra</h2>
        <table class="ticket-table table table-striped align-middle text-center">
            <thead>
                <tr>
                    <th>Producto</th>
                    <th>Cantidad</th>
                    <th>Descripción</th>
                    <th>Subtotal</th>
                </tr>
            </thead>
            <tbody>`;

    carrito.forEach(p => {
        let subtotal = p.precio * p.cantidad;
        total += subtotal;
        contenido += `
            <tr>
                <td><img src="${p.imagen}" alt="${p.descripcion}" style="width: 60px; height: auto;" class="img-thumbnail"></td>
                <td>${p.cantidad}</td>
                <td>${p.descripcion}</td>
                <td>${subtotal.toFixed(2)} €</td>
            </tr>`;
    });

    let totalConEnvio = total + gastosEnvio;

    contenido += `
                </tbody>
            </table>
            <div class="text-end pe-3">
                <p class="mb-1">Subtotal: <strong>${total.toFixed(2)} €</strong></p>
                <p class="mb-1">Gastos de envío: <strong>${gastosEnvio.toFixed(2)} €</strong></p>
                <hr>
                <p class="fs-5 fw-bold">Total: ${totalConEnvio.toFixed(2)} €</p>
            </div>
            <p class="text-center mt-4 fst-italic">Gracias por comprar en Retro Shop ❤</p>
        </div>`;

    contenedor.innerHTML = contenido;
}


function eliminarCarrito() {
    carrito = [];
    guardarCarrito();
}

// Ejecutar funciones correctas según la página
document.addEventListener("DOMContentLoaded", () => {
    const path = location.pathname;

    if (path.includes("carrito.html")) {
        mostrarCarrito();
    }

    if (path.includes("detalle_compra.jsp")) {
        mostrarTicket();
    }
});
