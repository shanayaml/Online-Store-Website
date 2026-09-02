# Retro Shop

**Retro Shop** es una tienda online ficticia de bisutería creada como proyecto académico para la asignatura **Programación Hipermedia** del Grado en Ingeniería Multimedia.

La aplicación sigue el patrón **Modelo-Vista-Controlador (MVC)** e incluye catálogo de productos, carrito de compra, registro e inicio de sesión de usuarios y gestión de pedidos.

## Tecnologías

- Java y Jakarta EE
- Servlets, JSP y JavaBeans
- Maven y Apache Tomcat
- MariaDB / MySQL
- HTML, CSS y JavaScript

## Ejecución

1. Importar la base de datos incluida en el proyecto.
2. Comprobar los datos de conexión a MariaDB/MySQL.
3. Compilar el proyecto:

   ```bash
   mvn clean package
   ```

4. Desplegar en Tomcat el archivo `.war` generado en `target`.
5. Abrir en el navegador:

   ```text
   http://localhost:8080/nombre-del-proyecto/
   ```

## Créditos

Las imágenes de los productos proceden de [Singularu](https://singularu.com/) y pertenecen a sus respectivos titulares. Se utilizan únicamente con fines académicos y sin finalidad comercial. Retro Shop no está afiliada a Singularu.

## Vídeo de demostración

[Ver demostración de Retro Shop](https://youtu.be/lj7bb_HBYFo)