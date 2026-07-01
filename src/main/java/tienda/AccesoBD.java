package tienda;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public final class AccesoBD {
	private static AccesoBD instanciaUnica = null;
	private Connection conexionBD = null;

	public static AccesoBD getInstance(){
		if (instanciaUnica == null){
			instanciaUnica = new AccesoBD();
		}
		return instanciaUnica;
	}

	private AccesoBD() {
		abrirConexionBD();
	}

	public void abrirConexionBD() {
		if (conexionBD == null)
		{
			String JDBC_DRIVER = "org.mariadb.jdbc.Driver";
			// daw es el nombre de la base de datos que hemos creado con anterioridad.
			String DB_URL = "jdbc:mariadb://localhost:3306/daw";
			// El usuario root y su clave son los que se puso al instalar MariaDB.
			String USER = "root";
			String PASS = "040805sha";
			try {
				Class.forName(JDBC_DRIVER);
				conexionBD = DriverManager.getConnection(DB_URL,USER,PASS);
			}
			catch(Exception e) {
				System.err.println("No se ha podido conectar a la base de datos");
				System.err.println(e.getMessage());
                e.printStackTrace();
			}
		}
	}

	public boolean comprobarAcceso() {
		abrirConexionBD();
		return (conexionBD != null);
	}

	public int comprobarUsuarioBD(String usuario, String clave) {
		abrirConexionBD();
	
		int codigo = -1;
	
		try{
			String con = "SELECT codigo FROM usuarios WHERE usuario=? AND clave=?";
			PreparedStatement s = conexionBD.prepareStatement(con);
			s.setString(1,usuario);
			s.setString(2,clave);
	
			ResultSet resultado = s.executeQuery();
	
			// El usuario/clave se encuentra en la BD
	
			if ( resultado.next() ) {
				codigo =  resultado.getInt("codigo");
			}
		}
		catch(Exception e) {
	
			// Error en la conexión con la BD
			System.err.println("Error verificando usuario/clave");
			System.err.println(e.getMessage());
			e.printStackTrace();
		}
	
		return codigo;
	}
	
	public List<ProductoBD> obtenerProductosBD(int categoria) {
	abrirConexionBD();
	ArrayList<ProductoBD> productos = new ArrayList<>();

	try {
		String query = "SELECT codigo,descripcion,precio,existencias,imagen,categoria FROM productos WHERE categoria=?"; // Hay que tener en cuenta las columnas de la tabla de productos
		PreparedStatement s = conexionBD.prepareStatement(query);
		s.setInt(1,categoria);
		ResultSet resultado = s.executeQuery();
		while(resultado.next()){
			ProductoBD producto = new ProductoBD();
			producto.setCodigo(resultado.getInt("codigo"));
			producto.setDescripcion(resultado.getString("descripcion"));
			producto.setPrecio(resultado.getFloat("precio"));
			producto.setStock(resultado.getInt("existencias"));
			producto.setImagen(resultado.getString("imagen"));
			producto.setCategoria(resultado.getInt("categoria"));
			productos.add(producto);
		}
	} catch(Exception e) {
		System.err.println("Error ejecutando la consulta a la base de datos");
		System.err.println(e.getMessage());
	}
	return productos;
}

public UsuarioBD obtenerUsuarioPorCodigo(int codigoUsuario) {
    abrirConexionBD();
    UsuarioBD usuario = null;

    try {
        String query = "SELECT codigo, usuario, clave, activo, admin, nombre, apellidos, domicilio, poblacion, provincia, cp, telefono FROM usuarios WHERE codigo=?";
        PreparedStatement s = conexionBD.prepareStatement(query);
        s.setInt(1, codigoUsuario);
        ResultSet resultado = s.executeQuery();

        if (resultado.next()) {
            usuario = new UsuarioBD();
            usuario.setCodigo(resultado.getInt("codigo"));
            usuario.setUsuario(resultado.getString("usuario"));
            usuario.setClave(resultado.getString("clave"));
            usuario.setActivo(resultado.getInt("activo"));
            usuario.setAdmin(resultado.getInt("admin"));
            usuario.setNombre(resultado.getString("nombre"));
            usuario.setApellidos(resultado.getString("apellidos"));
            usuario.setDomicilio(resultado.getString("domicilio"));
            usuario.setPoblacion(resultado.getString("poblacion"));
            usuario.setProvincia(resultado.getString("provincia"));
            usuario.setCp(resultado.getString("cp"));
            usuario.setTelefono(resultado.getString("telefono"));
        }
    } catch (Exception e) {
        System.err.println("Error obteniendo el usuario desde la base de datos");
        System.err.println(e.getMessage());
    }

    return usuario;
}


public boolean registrarUsuario(String nombre, String apellidos, String usuario, String clave, 
                                String direccion, String poblacion, String provincia, String cp, String telefono) {
    boolean exito = false;

    try {
        String sql = "INSERT INTO usuarios (usuario, clave, activo, admin, nombre, apellidos, domicilio, poblacion, provincia, cp, telefono) "
                   + "VALUES (?, ?, 1, 0, ?, ?, ?, ?, ?, ?, ?)";

        try (PreparedStatement stmt = conexionBD.prepareStatement(sql)) {
            stmt.setString(1, usuario);     // usuario
            stmt.setString(2, clave);       // clave
            stmt.setString(3, nombre);      // nombre
            stmt.setString(4, apellidos);   // apellidos
            stmt.setString(5, direccion);   // domicilio
            stmt.setString(6, poblacion);   // poblacion
            stmt.setString(7, provincia);   // provincia
            stmt.setString(8, cp);          // cp
            stmt.setString(9, telefono);    // telefono

            int filasAfectadas = stmt.executeUpdate();
            exito = filasAfectadas > 0;
        }
    } catch (SQLException e) {
        System.err.println("Error al insertar usuario en la base de datos");
        e.printStackTrace();
    }

    return exito;
}

public int obtenerExistencias(int codigoProducto) {
    abrirConexionBD();
    int existencias = 0;

    try {
        String query = "SELECT existencias FROM productos WHERE codigo=?";
        PreparedStatement s = conexionBD.prepareStatement(query);
        s.setInt(1, codigoProducto);
        ResultSet resultado = s.executeQuery();

        if (resultado.next()) {
            existencias = resultado.getInt("existencias");
        }
    } catch (Exception e) {
        System.err.println("Error obteniendo existencias del producto con código: " + codigoProducto);
        System.err.println(e.getMessage());
        e.printStackTrace();
    }

    return existencias;
}

public boolean actualizarUsuario(int codigoUsuario, String nombre, String apellidos, String usuario, String password,
                                 String direccion, String poblacion, String provincia, String cp, String telefono) {
    boolean exito = false;

    // Obtener los datos actuales del usuario
    UsuarioBD usuarioActual = obtenerUsuarioPorCodigo(codigoUsuario);
    if (usuarioActual == null) {
        return false;
    }

    // Si algún campo viene null o vacío, se mantiene el valor actual
    String nuevoNombre = (nombre != null && !nombre.isEmpty()) ? nombre : usuarioActual.getNombre();
    String nuevosApellidos = (apellidos != null && !apellidos.isEmpty()) ? apellidos : usuarioActual.getApellidos();
    String nuevoUsuario = (usuario != null && !usuario.isEmpty()) ? usuario : usuarioActual.getUsuario();
    String nuevaClave = (password != null && !password.isEmpty()) ? password : usuarioActual.getClave();
    String nuevoDomicilio = (direccion != null && !direccion.isEmpty()) ? direccion : usuarioActual.getDomicilio();
    String nuevaPoblacion = (poblacion != null && !poblacion.isEmpty()) ? poblacion : usuarioActual.getPoblacion();
    String nuevaProvincia = (provincia != null && !provincia.isEmpty()) ? provincia : usuarioActual.getProvincia();
    String nuevoCp = (cp != null && !cp.isEmpty()) ? cp : usuarioActual.getCp();
    String nuevoTelefono = (telefono != null && !telefono.isEmpty()) ? telefono : usuarioActual.getTelefono();

    String sql = "UPDATE usuarios SET nombre=?, apellidos=?, usuario=?, clave=?, domicilio=?, poblacion=?, provincia=?, cp=?, telefono=? WHERE codigo=?";

    try (PreparedStatement stmt = conexionBD.prepareStatement(sql)) {
        stmt.setString(1, nuevoNombre);
        stmt.setString(2, nuevosApellidos);
        stmt.setString(3, nuevoUsuario);
        stmt.setString(4, nuevaClave);
        stmt.setString(5, nuevoDomicilio);
        stmt.setString(6, nuevaPoblacion);
        stmt.setString(7, nuevaProvincia);
        stmt.setString(8, nuevoCp);
        stmt.setString(9, nuevoTelefono);
        stmt.setInt(10, codigoUsuario);

        int filas = stmt.executeUpdate();
        exito = filas > 0;
    } catch (SQLException e) {
        System.err.println("Error al actualizar los datos del usuario:");
        e.printStackTrace();
    }

    return exito;
}



public int registrarPedido(int persona, java.sql.Date fecha, double importe, int estado, ArrayList<Producto> carrito) {
    abrirConexionBD();
    int codigoPedido = -1;

    String sql = "INSERT INTO pedidos (persona, fecha, importe, estado) VALUES (?, ?, ?, ?)";

    try {
        PreparedStatement s = conexionBD.prepareStatement(sql, PreparedStatement.RETURN_GENERATED_KEYS);
        s.setInt(1, persona);
        s.setDate(2, fecha);
        s.setDouble(3, importe);
        s.setInt(4, estado);

        int filas = s.executeUpdate();

        if (filas > 0) {
            ResultSet resultado = s.getGeneratedKeys();
            if (resultado.next()) {
                codigoPedido = Math.toIntExact(resultado.getLong(1)); // código generado

                // Registrar el detalle del pedido
                if (!registrarDetallePedido(codigoPedido, carrito)) {
                    throw new SQLException("Error al registrar el detalle del pedido");
                }
            }
        }
    } catch (SQLException e) {
        System.err.println("Error al registrar el pedido");
        e.printStackTrace();
    }

    return codigoPedido;
}


public boolean registrarDetallePedido(int codigoPedido, ArrayList<Producto> carrito) {
    abrirConexionBD();
    boolean exito = true;

    String sql = "INSERT INTO detalle (codigo_pedido, codigo_producto, unidades, precio_unitario) VALUES (?, ?, ?, ?)";

    try (PreparedStatement s = conexionBD.prepareStatement(sql)) {
        for (Producto producto : carrito) {
            s.setInt(1, codigoPedido);
            s.setInt(2, producto.getCodigo());
            s.setInt(3, producto.getCantidad());
            s.setDouble(4, producto.getPrecio());
            s.executeUpdate(); // Ejecutar cada inserción individualmente
        }
    } catch (SQLException e) {
        System.err.println("Error al registrar el detalle del pedido");
        e.printStackTrace();
        exito = false;
    }

    return exito;
}


public void guardarDatosTarjeta(int codigoUsuario, String numeroTarjeta, String nombreTitular) {
    abrirConexionBD();

    String sql = "INSERT INTO tarjetas (codigo_usuario, numero_tarjeta, nombre_titular) VALUES (?, ?, ?)";

    try {
        PreparedStatement s = conexionBD.prepareStatement(sql);
        s.setInt(1, codigoUsuario);
        s.setString(2, numeroTarjeta);
        s.setString(3, nombreTitular);
        s.executeUpdate();
    } catch (SQLException e) {
        System.err.println("Error al guardar los datos de la tarjeta");
        e.printStackTrace();
    }
}

public boolean actualizarStock(ArrayList<Producto> carrito) {
    abrirConexionBD();
    boolean exito = true;

    String sql = "UPDATE productos SET existencias = existencias - ? WHERE codigo = ?";

    try (PreparedStatement stmt = conexionBD.prepareStatement(sql)) {
        for (Producto producto : carrito) {
            stmt.setInt(1, producto.getCantidad()); // Cantidad a restar
            stmt.setInt(2, producto.getCodigo());   // Código del producto
            int filasAfectadas = stmt.executeUpdate();

            // Verificar si se actualizó el stock
            if (filasAfectadas == 0) {
                System.err.println("No se pudo actualizar el stock para el producto con código: " + producto.getCodigo());
                exito = false;
            }
        }
    } catch (SQLException e) {
        System.err.println("Error al actualizar el stock de los productos");
        e.printStackTrace();
        exito = false;
    }

    return exito;
}

public List<PedidoBD> obtenerPedidosUsuario(int codigoUsuario) {
    abrirConexionBD();
    List<PedidoBD> pedidos = new ArrayList<>();

    String sql = "SELECT codigo, fecha, importe, estado FROM pedidos WHERE persona = ? ORDER BY fecha DESC";

    try (PreparedStatement stmt = conexionBD.prepareStatement(sql)) {
        stmt.setInt(1, codigoUsuario);
        ResultSet resultado = stmt.executeQuery();

        while (resultado.next()) {
            PedidoBD pedido = new PedidoBD();
            pedido.setCodigo(resultado.getInt("codigo"));
            pedido.setFecha(resultado.getDate("fecha"));
            pedido.setImporte(resultado.getDouble("importe"));
            pedido.setEstado(resultado.getInt("estado"));
            pedidos.add(pedido);
        }
    } catch (SQLException e) {
        System.err.println("Error al obtener los pedidos del usuario con código: " + codigoUsuario);
        e.printStackTrace();
    }

    return pedidos;
}

public List<DetallePedido> obtenerDetallePedido(int codigoPedido) {
    abrirConexionBD();
    List<DetallePedido> detalles = new ArrayList<>();

    String sql = "SELECT d.codigo_producto, d.unidades, d.precio_unitario " +
                 "FROM detalle d " +
                 "JOIN productos p ON d.codigo_producto = p.codigo " +
                 "WHERE d.codigo_pedido = ?";

    try (PreparedStatement stmt = conexionBD.prepareStatement(sql)) {
        stmt.setInt(1, codigoPedido);
        ResultSet resultado = stmt.executeQuery();

        while (resultado.next()) {
            DetallePedido detalle = new DetallePedido();
            detalle.setCodigoProducto(resultado.getInt("codigo_producto"));
            detalle.setUnidades(resultado.getInt("unidades"));
            detalle.setPrecioUnitario(resultado.getDouble("precio_unitario"));
            detalles.add(detalle);
        }
    } catch (SQLException e) {
        System.err.println("Error al obtener los detalles del pedido con código: " + codigoPedido);
        e.printStackTrace();
    }

    return detalles;
}

public ProductoBD obtenerProductoPorCodigo(int codigoProducto) {
    abrirConexionBD();
    ProductoBD producto = null;

    String sql = "SELECT codigo, descripcion, precio, existencias, imagen, categoria " +
                 "FROM productos WHERE codigo = ?";

    try (PreparedStatement stmt = conexionBD.prepareStatement(sql)) {
        stmt.setInt(1, codigoProducto);
        ResultSet resultado = stmt.executeQuery();

        if (resultado.next()) {
            producto = new ProductoBD();
            producto.setCodigo(resultado.getInt("codigo"));
            producto.setDescripcion(resultado.getString("descripcion"));
            producto.setPrecio(resultado.getFloat("precio"));
            producto.setStock(resultado.getInt("existencias"));
            producto.setImagen(resultado.getString("imagen"));
            producto.setCategoria(resultado.getInt("categoria"));
        }
    } catch (SQLException e) {
        System.err.println("Error al obtener el producto con código: " + codigoProducto);
        e.printStackTrace();
    }

    return producto;
}

public boolean cancelarPedido(int codigoPedido) {
    abrirConexionBD();
    boolean exito = false;

    String sql = "UPDATE pedidos SET estado = 4 WHERE codigo = ? AND estado = 1";

    try (PreparedStatement stmt = conexionBD.prepareStatement(sql)) {
        stmt.setInt(1, codigoPedido);
        int filasAfectadas = stmt.executeUpdate();
        exito = filasAfectadas > 0;
    } catch (SQLException e) {
        System.err.println("Error al cancelar el pedido con código: " + codigoPedido);
        e.printStackTrace();
    }

    return exito;
}


public List<ProductoBD> buscarProductos(String query) {
    abrirConexionBD();
    List<ProductoBD> productos = new ArrayList<>();

    String sql = "SELECT codigo, descripcion, precio, existencias, imagen, categoria " +
                 "FROM productos WHERE descripcion LIKE ?";

    try (PreparedStatement stmt = conexionBD.prepareStatement(sql)) {
        stmt.setString(1, "%" + query + "%");
        ResultSet resultado = stmt.executeQuery();

        while (resultado.next()) {
            ProductoBD producto = new ProductoBD();
            producto.setCodigo(resultado.getInt("codigo"));
            producto.setDescripcion(resultado.getString("descripcion"));
            producto.setPrecio(resultado.getFloat("precio"));
            producto.setStock(resultado.getInt("existencias"));
            producto.setImagen(resultado.getString("imagen"));
            producto.setCategoria(resultado.getInt("categoria"));
            productos.add(producto);
        }
    } catch (SQLException e) {
        System.err.println("Error al buscar productos con el término: " + query);
        e.printStackTrace();
    }

    return productos;
}

}