USE camachos;

-- Ejecuta este archivo solo si pedido y detalle_pedido todavía no existen.
-- Si ya ejecutaste IA2Database.txt, ambas tablas ya están creadas y no necesitas ejecutar esto.

CREATE TABLE IF NOT EXISTS pedido (
    id_pedido BIGINT AUTO_INCREMENT PRIMARY KEY,
    nombre_completo VARCHAR(150) NOT NULL,
    documento_cliente BIGINT NULL,
    telefono VARCHAR(20) NOT NULL,
    direccion_entrega VARCHAR(255) NOT NULL,
    fecha DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    estado ENUM('RECIBIDO','CONFIRMADO','EN_COCINA','EN_CAMINO') NOT NULL DEFAULT 'RECIBIDO',
    metodo_pago ENUM('EFECTIVO','TRANSFERENCIA','TARJETA') NOT NULL,
    total DECIMAL(12,2) NOT NULL DEFAULT 0.00
);

CREATE TABLE IF NOT EXISTS detalle_pedido (
    id_detalle BIGINT AUTO_INCREMENT PRIMARY KEY,
    id_pedido BIGINT NOT NULL,
    id_producto BIGINT NOT NULL,
    cantidad INT NOT NULL,
    precio_unitario DECIMAL(10,2) NOT NULL,
    CONSTRAINT fk_detalle_pedido FOREIGN KEY (id_pedido) REFERENCES pedido(id_pedido),
    CONSTRAINT fk_detalle_producto FOREIGN KEY (id_producto) REFERENCES productos(id_producto),
    CONSTRAINT chk_cantidad CHECK (cantidad > 0),
    CONSTRAINT chk_precio_pedido CHECK (precio_unitario >= 0),
    CONSTRAINT uq_pedido_producto UNIQUE (id_pedido,id_producto)
);
