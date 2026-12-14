# Camachos — Sistema de pedidos

Aplicación web para el menú de Camachos y el registro de pedidos, desarrollada con **Java 17, Spring Boot 3.4.5, Spring Data JPA y MySQL**. El frontend está incluido en Spring Boot y se sirve desde `http://localhost:8080`.

Para usar el ejecutable incluido, sigue LEEME.txt.

## 1. Arquitectura

Se mantiene la arquitectura por capas utilizada en LogiTrack:

- `controller`: endpoints REST (`ProductoController`, `PedidoController`).
- `service/interfaces`: contratos de negocio.
- `service/impl`: consulta de productos y creación transaccional de pedidos.
- `repository`: interfaces Spring Data JPA.
- `entity`: entidades que representan las tablas existentes.
- `dto`: objetos de entrada y salida de la API.
- `mapper`: conversión de entidades a DTO.
- `exception`: excepciones de negocio y manejo global de errores.
- `config`: configuración CORS.

## 2. Requisitos

- JDK 17.
- Maven 3.8+ (o Maven Wrapper si se agrega).
- MySQL 8+.
- Base de datos `camachos` con las tablas `categorias` y `productos` y sus registros.

## 3. Preparar MySQL

1. Abre MySQL Workbench.
2. Ejecuta `database/IA2Database_original.txt` si todavía no has creado el esquema.
3. Si `pedido` y `detalle_pedido` no existen, ejecuta `database/02_pedidos_detalle.sql`.
4. Verifica que `categorias` y `productos` tengan productos cargados. Este proyecto **no crea ni administra productos**: los consulta desde la base de datos existente.

La tabla `productos` debe conservar las columnas `id_producto`, `nombre`, `descripcion`, `precio`, `stock`, `id_categoria`. La tabla `categorias` debe conservar `id_categoria`, `nombre`, `descripcion`.

## 4. Configurar conexión

Edita `src/main/resources/application.properties` o define variables de entorno:

- `DB_URL` (por defecto `jdbc:mysql://localhost:3306/camachos?...`)
- `DB_USERNAME` (por defecto `root`)
- `DB_PASSWORD` (por defecto vacío)
- `PORT` (por defecto `8080`)

No se utiliza `ddl-auto=update`: el backend no altera las tablas de productos/categorías.

## 5. Ejecutar

Desde la carpeta que contiene `pom.xml`:

```bash
mvn clean spring-boot:run
```

Abre `http://localhost:8080`. El frontend está servido por Spring Boot; no necesitas Live Server.

También puedes abrir el proyecto en IntelliJ IDEA o Spring Tool Suite, esperar a que Maven descargue dependencias y ejecutar `CamachosApplication`.

## 6. Endpoints

### Consultar menú

`GET /api/productos`

Devuelve productos existentes, con categoría, precio y stock. No hay endpoints de creación, edición ni eliminación de productos.

### Crear pedido

`POST /api/pedidos`

Ejemplo:

```json
{
  "nombreCompleto": "María Pérez",
  "documentoCliente": 123456789,
  "telefono": "3001234567",
  "direccionEntrega": "Calle 45 # 20-10, Bucaramanga",
  "metodoPago": "EFECTIVO",
  "items": [
    { "idProducto": 1, "cantidad": 2 },
    { "idProducto": 3, "cantidad": 1 }
  ]
}
```

`documentoCliente` es opcional y puede enviarse como `null`. Valores permitidos para `metodoPago`: `EFECTIVO`, `TRANSFERENCIA`, `TARJETA`.

El backend vuelve a consultar y bloquear cada producto durante la transacción, valida stock, calcula el total con los precios de MySQL, crea `pedido` y `detalle_pedido`, guarda el precio unitario histórico y descuenta stock. Si falla cualquier validación, la transacción se revierte.

### Consultar pedido

`GET /api/pedidos/{id}`

Devuelve el encabezado del pedido y sus detalles.

## 7. Pruebas rápidas en Postman

1. `GET http://localhost:8080/api/productos`
2. Copia dos valores `idProducto` de la respuesta.
3. Envía el JSON de ejemplo a `POST http://localhost:8080/api/pedidos`.
4. Consulta el `idPedido` devuelto con `GET /api/pedidos/{id}`.
5. Comprueba en MySQL las tablas `pedido`, `detalle_pedido` y el stock actualizado en `productos`.

Errores previstos:
- `404 RESOURCE_NOT_FOUND`: producto o pedido inexistente.
- `400 INSUFFICIENT_STOCK`: stock insuficiente.
- `400 VALIDATION_ERROR`: datos requeridos incorrectos.

## 8. Frontend

El frontend se sirve desde `src/main/resources/static`:
- `index.html`: menú, carrito, formulario de entrega y confirmación.
- `css/app.css`: estilos responsive.
- `js/app.js`: consulta de productos, carrito local, checkout y envío del pedido.
- `js/product-images.json`: correspondencia visual de imágenes del menú original por nombre de producto.
- `js/config.js`: URL base de API configurable si se usa un servidor frontend separado.

Las imágenes se sirven desde static/media. Las fichas conservan el diseño del menú original.

## 9. Alcance y decisiones

- No hay CRUD de productos ni categorías.
- El carrito se conserva en `localStorage` del navegador; el pedido solo se registra al confirmar.
- Los precios enviados por el navegador no se aceptan: el servidor usa los precios actuales de MySQL.
- La creación de pedido, detalles y descuento de stock se realiza en una transacción.
- El estado inicial es `RECIBIDO`.
- No se implementó panel administrativo ni cambio de estado del pedido, porque no se solicitó.
- El checkout registra el método de pago elegido, pero no integra una pasarela ni procesa pagos en línea.


## Cargar el menu inicial de Camachos

1. Crea la base de datos y las tablas ejecutando `database/IA2Database_original.txt` (si aun no lo has hecho).
2. Ejecuta `database/02_pedidos_detalle.sql` para crear las tablas de pedidos, si tu esquema aun no las tiene.
3. Ejecuta `database/03_productos_menu_camachos.sql` para insertar las 11 categorias y los 95 productos extraidos del HTML original.
4. El script asigna stock inicial de 50 unidades por producto solo para pruebas. Cambialo por las existencias reales.
5. Las descripciones de las fichas originales se conservan cuando la descripción de MySQL está vacía.
