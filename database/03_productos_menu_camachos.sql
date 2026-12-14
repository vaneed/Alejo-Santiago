-- ===============================================================
-- CAMACHOS - CARGA INICIAL DEL MENU
-- Fuente: grupocamachos_limpio(1).zip / index.html
-- Se extrajeron 95 productos, sus precios y categorias visibles.
-- Las tarjetas HTML no incluyen descripciones detalladas; por eso
-- descripcion queda NULL. La interfaz muestra un texto alternativo.
--
-- STOCK: se asignan 50 unidades por producto SOLO para pruebas.
-- Ajusta estos valores al inventario real antes de operar.
-- Las imagenes se cargan desde static/js/product-images.json,
-- por lo que no es necesario agregar una columna a productos.
-- ===============================================================

USE camachos;

START TRANSACTION;

-- Categorias encontradas en las clases product_cat-* del HTML.
INSERT INTO categorias (nombre, descripcion) VALUES
('Adicionales', 'Categoria del menu Camachos: Adicionales.'),
('Bebidas', 'Categoria del menu Camachos: Bebidas.'),
('Cervezas', 'Categoria del menu Camachos: Cervezas.'),
('Cócteles', 'Categoria del menu Camachos: Cócteles.'),
('Entradas', 'Categoria del menu Camachos: Entradas.'),
('Hamburguesas', 'Categoria del menu Camachos: Hamburguesas.'),
('Malteadas', 'Categoria del menu Camachos: Malteadas.'),
('Menú infantil', 'Categoria del menu Camachos: Menú infantil.'),
('Papas', 'Categoria del menu Camachos: Papas.'),
('Perros', 'Categoria del menu Camachos: Perros.'),
('Sodas', 'Categoria del menu Camachos: Sodas.')
ON DUPLICATE KEY UPDATE descripcion = VALUES(descripcion);

-- Productos del menu. No se modifican productos ya existentes con
-- el mismo nombre dentro de la misma categoria.
INSERT INTO productos (nombre, descripcion, precio, stock, id_categoria)
SELECT 'LA COPA', NULL, 36900.00, 50, c.id_categoria
FROM categorias c
WHERE c.nombre = 'Hamburguesas'
AND NOT EXISTS (
    SELECT 1 FROM productos p
    WHERE p.nombre = 'LA COPA' AND p.id_categoria = c.id_categoria
);
INSERT INTO productos (nombre, descripcion, precio, stock, id_categoria)
SELECT 'LA COPA DOBLE CARNE', NULL, 43900.00, 50, c.id_categoria
FROM categorias c
WHERE c.nombre = 'Hamburguesas'
AND NOT EXISTS (
    SELECT 1 FROM productos p
    WHERE p.nombre = 'LA COPA DOBLE CARNE' AND p.id_categoria = c.id_categoria
);
INSERT INTO productos (nombre, descripcion, precio, stock, id_categoria)
SELECT 'LA KOBE BOMB', NULL, 60900.00, 50, c.id_categoria
FROM categorias c
WHERE c.nombre = 'Hamburguesas'
AND NOT EXISTS (
    SELECT 1 FROM productos p
    WHERE p.nombre = 'LA KOBE BOMB' AND p.id_categoria = c.id_categoria
);
INSERT INTO productos (nombre, descripcion, precio, stock, id_categoria)
SELECT 'LA PROPIA', NULL, 36900.00, 50, c.id_categoria
FROM categorias c
WHERE c.nombre = 'Hamburguesas'
AND NOT EXISTS (
    SELECT 1 FROM productos p
    WHERE p.nombre = 'LA PROPIA' AND p.id_categoria = c.id_categoria
);
INSERT INTO productos (nombre, descripcion, precio, stock, id_categoria)
SELECT 'LA ROCKY DOBLE CARNE', NULL, 43900.00, 50, c.id_categoria
FROM categorias c
WHERE c.nombre = 'Hamburguesas'
AND NOT EXISTS (
    SELECT 1 FROM productos p
    WHERE p.nombre = 'LA ROCKY DOBLE CARNE' AND p.id_categoria = c.id_categoria
);
INSERT INTO productos (nombre, descripcion, precio, stock, id_categoria)
SELECT 'LA TOTE DOBLE CARNE', NULL, 43900.00, 50, c.id_categoria
FROM categorias c
WHERE c.nombre = 'Hamburguesas'
AND NOT EXISTS (
    SELECT 1 FROM productos p
    WHERE p.nombre = 'LA TOTE DOBLE CARNE' AND p.id_categoria = c.id_categoria
);
INSERT INTO productos (nombre, descripcion, precio, stock, id_categoria)
SELECT 'LA PROPIA DOBLE CARNE', NULL, 43900.00, 50, c.id_categoria
FROM categorias c
WHERE c.nombre = 'Hamburguesas'
AND NOT EXISTS (
    SELECT 1 FROM productos p
    WHERE p.nombre = 'LA PROPIA DOBLE CARNE' AND p.id_categoria = c.id_categoria
);
INSERT INTO productos (nombre, descripcion, precio, stock, id_categoria)
SELECT 'LA ROCKY', NULL, 36900.00, 50, c.id_categoria
FROM categorias c
WHERE c.nombre = 'Hamburguesas'
AND NOT EXISTS (
    SELECT 1 FROM productos p
    WHERE p.nombre = 'LA ROCKY' AND p.id_categoria = c.id_categoria
);
INSERT INTO productos (nombre, descripcion, precio, stock, id_categoria)
SELECT 'LA POWER BURGER', NULL, 42900.00, 50, c.id_categoria
FROM categorias c
WHERE c.nombre = 'Hamburguesas'
AND NOT EXISTS (
    SELECT 1 FROM productos p
    WHERE p.nombre = 'LA POWER BURGER' AND p.id_categoria = c.id_categoria
);
INSERT INTO productos (nombre, descripcion, precio, stock, id_categoria)
SELECT 'LA ORGASMIC DOBLE CARNE', NULL, 43900.00, 50, c.id_categoria
FROM categorias c
WHERE c.nombre = 'Hamburguesas'
AND NOT EXISTS (
    SELECT 1 FROM productos p
    WHERE p.nombre = 'LA ORGASMIC DOBLE CARNE' AND p.id_categoria = c.id_categoria
);
INSERT INTO productos (nombre, descripcion, precio, stock, id_categoria)
SELECT 'LA ORGASMIC', NULL, 36900.00, 50, c.id_categoria
FROM categorias c
WHERE c.nombre = 'Hamburguesas'
AND NOT EXISTS (
    SELECT 1 FROM productos p
    WHERE p.nombre = 'LA ORGASMIC' AND p.id_categoria = c.id_categoria
);
INSERT INTO productos (nombre, descripcion, precio, stock, id_categoria)
SELECT 'LA GRINGA DOBLE CARNE', NULL, 43900.00, 50, c.id_categoria
FROM categorias c
WHERE c.nombre = 'Hamburguesas'
AND NOT EXISTS (
    SELECT 1 FROM productos p
    WHERE p.nombre = 'LA GRINGA DOBLE CARNE' AND p.id_categoria = c.id_categoria
);
INSERT INTO productos (nombre, descripcion, precio, stock, id_categoria)
SELECT 'LA GRINGA', NULL, 36900.00, 50, c.id_categoria
FROM categorias c
WHERE c.nombre = 'Hamburguesas'
AND NOT EXISTS (
    SELECT 1 FROM productos p
    WHERE p.nombre = 'LA GRINGA' AND p.id_categoria = c.id_categoria
);
INSERT INTO productos (nombre, descripcion, precio, stock, id_categoria)
SELECT 'LA DEL GUETTO', NULL, 42900.00, 50, c.id_categoria
FROM categorias c
WHERE c.nombre = 'Hamburguesas'
AND NOT EXISTS (
    SELECT 1 FROM productos p
    WHERE p.nombre = 'LA DEL GUETTO' AND p.id_categoria = c.id_categoria
);
INSERT INTO productos (nombre, descripcion, precio, stock, id_categoria)
SELECT 'COMBO LEOPARDO (Disponible únicamente en los días de partido)', NULL, 39900.00, 50, c.id_categoria
FROM categorias c
WHERE c.nombre = 'Hamburguesas'
AND NOT EXISTS (
    SELECT 1 FROM productos p
    WHERE p.nombre = 'COMBO LEOPARDO (Disponible únicamente en los días de partido)' AND p.id_categoria = c.id_categoria
);
INSERT INTO productos (nombre, descripcion, precio, stock, id_categoria)
SELECT 'COMBO TINY', NULL, 24900.00, 50, c.id_categoria
FROM categorias c
WHERE c.nombre = 'Hamburguesas'
AND NOT EXISTS (
    SELECT 1 FROM productos p
    WHERE p.nombre = 'COMBO TINY' AND p.id_categoria = c.id_categoria
);
INSERT INTO productos (nombre, descripcion, precio, stock, id_categoria)
SELECT 'LA MÁS CULONA', NULL, 36900.00, 50, c.id_categoria
FROM categorias c
WHERE c.nombre = 'Hamburguesas'
AND NOT EXISTS (
    SELECT 1 FROM productos p
    WHERE p.nombre = 'LA MÁS CULONA' AND p.id_categoria = c.id_categoria
);
INSERT INTO productos (nombre, descripcion, precio, stock, id_categoria)
SELECT 'LA POWER BACON', NULL, 40900.00, 50, c.id_categoria
FROM categorias c
WHERE c.nombre = 'Hamburguesas'
AND NOT EXISTS (
    SELECT 1 FROM productos p
    WHERE p.nombre = 'LA POWER BACON' AND p.id_categoria = c.id_categoria
);
INSERT INTO productos (nombre, descripcion, precio, stock, id_categoria)
SELECT 'LA BREVE', NULL, 30900.00, 50, c.id_categoria
FROM categorias c
WHERE c.nombre = 'Hamburguesas'
AND NOT EXISTS (
    SELECT 1 FROM productos p
    WHERE p.nombre = 'LA BREVE' AND p.id_categoria = c.id_categoria
);
INSERT INTO productos (nombre, descripcion, precio, stock, id_categoria)
SELECT 'LA VEGGIE', NULL, 38900.00, 50, c.id_categoria
FROM categorias c
WHERE c.nombre = 'Hamburguesas'
AND NOT EXISTS (
    SELECT 1 FROM productos p
    WHERE p.nombre = 'LA VEGGIE' AND p.id_categoria = c.id_categoria
);
INSERT INTO productos (nombre, descripcion, precio, stock, id_categoria)
SELECT 'LA TOTE', NULL, 36900.00, 50, c.id_categoria
FROM categorias c
WHERE c.nombre = 'Hamburguesas'
AND NOT EXISTS (
    SELECT 1 FROM productos p
    WHERE p.nombre = 'LA TOTE' AND p.id_categoria = c.id_categoria
);
INSERT INTO productos (nombre, descripcion, precio, stock, id_categoria)
SELECT 'PULPO KIDS', NULL, 19900.00, 50, c.id_categoria
FROM categorias c
WHERE c.nombre = 'Menú infantil'
AND NOT EXISTS (
    SELECT 1 FROM productos p
    WHERE p.nombre = 'PULPO KIDS' AND p.id_categoria = c.id_categoria
);
INSERT INTO productos (nombre, descripcion, precio, stock, id_categoria)
SELECT 'PAWER KIDS', NULL, 20900.00, 50, c.id_categoria
FROM categorias c
WHERE c.nombre = 'Menú infantil'
AND NOT EXISTS (
    SELECT 1 FROM productos p
    WHERE p.nombre = 'PAWER KIDS' AND p.id_categoria = c.id_categoria
);
INSERT INTO productos (nombre, descripcion, precio, stock, id_categoria)
SELECT 'PERRO E RICO', NULL, 36400.00, 50, c.id_categoria
FROM categorias c
WHERE c.nombre = 'Perros'
AND NOT EXISTS (
    SELECT 1 FROM productos p
    WHERE p.nombre = 'PERRO E RICO' AND p.id_categoria = c.id_categoria
);
INSERT INTO productos (nombre, descripcion, precio, stock, id_categoria)
SELECT 'PAPAS ORGASMIC', NULL, 38400.00, 50, c.id_categoria
FROM categorias c
WHERE c.nombre = 'Papas'
AND NOT EXISTS (
    SELECT 1 FROM productos p
    WHERE p.nombre = 'PAPAS ORGASMIC' AND p.id_categoria = c.id_categoria
);
INSERT INTO productos (nombre, descripcion, precio, stock, id_categoria)
SELECT 'SEVERO PORRONGO', NULL, 44400.00, 50, c.id_categoria
FROM categorias c
WHERE c.nombre = 'Papas'
AND NOT EXISTS (
    SELECT 1 FROM productos p
    WHERE p.nombre = 'SEVERO PORRONGO' AND p.id_categoria = c.id_categoria
);
INSERT INTO productos (nombre, descripcion, precio, stock, id_categoria)
SELECT 'SEVERAS FRIES JR', NULL, 29400.00, 50, c.id_categoria
FROM categorias c
WHERE c.nombre = 'Papas'
AND NOT EXISTS (
    SELECT 1 FROM productos p
    WHERE p.nombre = 'SEVERAS FRIES JR' AND p.id_categoria = c.id_categoria
);
INSERT INTO productos (nombre, descripcion, precio, stock, id_categoria)
SELECT 'SEVERAS FRIES', NULL, 35400.00, 50, c.id_categoria
FROM categorias c
WHERE c.nombre = 'Papas'
AND NOT EXISTS (
    SELECT 1 FROM productos p
    WHERE p.nombre = 'SEVERAS FRIES' AND p.id_categoria = c.id_categoria
);
INSERT INTO productos (nombre, descripcion, precio, stock, id_categoria)
SELECT 'PLATANITOS', NULL, 10900.00, 50, c.id_categoria
FROM categorias c
WHERE c.nombre = 'Entradas'
AND NOT EXISTS (
    SELECT 1 FROM productos p
    WHERE p.nombre = 'PLATANITOS' AND p.id_categoria = c.id_categoria
);
INSERT INTO productos (nombre, descripcion, precio, stock, id_categoria)
SELECT 'PAPAS ENGALLADAS', NULL, 15900.00, 50, c.id_categoria
FROM categorias c
WHERE c.nombre = 'Entradas'
AND NOT EXISTS (
    SELECT 1 FROM productos p
    WHERE p.nombre = 'PAPAS ENGALLADAS' AND p.id_categoria = c.id_categoria
);
INSERT INTO productos (nombre, descripcion, precio, stock, id_categoria)
SELECT 'AROS DE CEBOLLA', NULL, 19900.00, 50, c.id_categoria
FROM categorias c
WHERE c.nombre = 'Entradas'
AND NOT EXISTS (
    SELECT 1 FROM productos p
    WHERE p.nombre = 'AROS DE CEBOLLA' AND p.id_categoria = c.id_categoria
);
INSERT INTO productos (nombre, descripcion, precio, stock, id_categoria)
SELECT 'OJOS DE JALAPA', NULL, 25900.00, 50, c.id_categoria
FROM categorias c
WHERE c.nombre = 'Entradas'
AND NOT EXISTS (
    SELECT 1 FROM productos p
    WHERE p.nombre = 'OJOS DE JALAPA' AND p.id_categoria = c.id_categoria
);
INSERT INTO productos (nombre, descripcion, precio, stock, id_categoria)
SELECT 'ESFERAS DEL TRAGÓN', NULL, 26900.00, 50, c.id_categoria
FROM categorias c
WHERE c.nombre = 'Entradas'
AND NOT EXISTS (
    SELECT 1 FROM productos p
    WHERE p.nombre = 'ESFERAS DEL TRAGÓN' AND p.id_categoria = c.id_categoria
);
INSERT INTO productos (nombre, descripcion, precio, stock, id_categoria)
SELECT 'REDMEFIR', NULL, 11900.00, 50, c.id_categoria
FROM categorias c
WHERE c.nombre = 'Sodas'
AND NOT EXISTS (
    SELECT 1 FROM productos p
    WHERE p.nombre = 'REDMEFIR' AND p.id_categoria = c.id_categoria
);
INSERT INTO productos (nombre, descripcion, precio, stock, id_categoria)
SELECT 'MARACUPAWER', NULL, 11900.00, 50, c.id_categoria
FROM categorias c
WHERE c.nombre = 'Sodas'
AND NOT EXISTS (
    SELECT 1 FROM productos p
    WHERE p.nombre = 'MARACUPAWER' AND p.id_categoria = c.id_categoria
);
INSERT INTO productos (nombre, descripcion, precio, stock, id_categoria)
SELECT 'SODA AURIVERDE', NULL, 11900.00, 50, c.id_categoria
FROM categorias c
WHERE c.nombre = 'Sodas'
AND NOT EXISTS (
    SELECT 1 FROM productos p
    WHERE p.nombre = 'SODA AURIVERDE' AND p.id_categoria = c.id_categoria
);
INSERT INTO productos (nombre, descripcion, precio, stock, id_categoria)
SELECT 'SODA BERRIE', NULL, 11900.00, 50, c.id_categoria
FROM categorias c
WHERE c.nombre = 'Sodas'
AND NOT EXISTS (
    SELECT 1 FROM productos p
    WHERE p.nombre = 'SODA BERRIE' AND p.id_categoria = c.id_categoria
);
INSERT INTO productos (nombre, descripcion, precio, stock, id_categoria)
SELECT 'EL PROPIO', NULL, 33900.00, 50, c.id_categoria
FROM categorias c
WHERE c.nombre = 'Cócteles'
AND NOT EXISTS (
    SELECT 1 FROM productos p
    WHERE p.nombre = 'EL PROPIO' AND p.id_categoria = c.id_categoria
);
INSERT INTO productos (nombre, descripcion, precio, stock, id_categoria)
SELECT 'SIETE MISTERIOS', NULL, 39900.00, 50, c.id_categoria
FROM categorias c
WHERE c.nombre = 'Cócteles'
AND NOT EXISTS (
    SELECT 1 FROM productos p
    WHERE p.nombre = 'SIETE MISTERIOS' AND p.id_categoria = c.id_categoria
);
INSERT INTO productos (nombre, descripcion, precio, stock, id_categoria)
SELECT 'GIN POWER', NULL, 33900.00, 50, c.id_categoria
FROM categorias c
WHERE c.nombre = 'Cócteles'
AND NOT EXISTS (
    SELECT 1 FROM productos p
    WHERE p.nombre = 'GIN POWER' AND p.id_categoria = c.id_categoria
);
INSERT INTO productos (nombre, descripcion, precio, stock, id_categoria)
SELECT 'MOJITO SOTE', NULL, 33900.00, 50, c.id_categoria
FROM categorias c
WHERE c.nombre = 'Cócteles'
AND NOT EXISTS (
    SELECT 1 FROM productos p
    WHERE p.nombre = 'MOJITO SOTE' AND p.id_categoria = c.id_categoria
);
INSERT INTO productos (nombre, descripcion, precio, stock, id_categoria)
SELECT 'MOSCOW MULE', NULL, 33900.00, 50, c.id_categoria
FROM categorias c
WHERE c.nombre = 'Cócteles'
AND NOT EXISTS (
    SELECT 1 FROM productos p
    WHERE p.nombre = 'MOSCOW MULE' AND p.id_categoria = c.id_categoria
);
INSERT INTO productos (nombre, descripcion, precio, stock, id_categoria)
SELECT 'MARGARITA ORGASMIC', NULL, 33900.00, 50, c.id_categoria
FROM categorias c
WHERE c.nombre = 'Cócteles'
AND NOT EXISTS (
    SELECT 1 FROM productos p
    WHERE p.nombre = 'MARGARITA ORGASMIC' AND p.id_categoria = c.id_categoria
);
INSERT INTO productos (nombre, descripcion, precio, stock, id_categoria)
SELECT 'SEVERO COCKTAIL', NULL, 33900.00, 50, c.id_categoria
FROM categorias c
WHERE c.nombre = 'Cócteles'
AND NOT EXISTS (
    SELECT 1 FROM productos p
    WHERE p.nombre = 'SEVERO COCKTAIL' AND p.id_categoria = c.id_categoria
);
INSERT INTO productos (nombre, descripcion, precio, stock, id_categoria)
SELECT 'COCKTAIL MONSTER', NULL, 33900.00, 50, c.id_categoria
FROM categorias c
WHERE c.nombre = 'Cócteles'
AND NOT EXISTS (
    SELECT 1 FROM productos p
    WHERE p.nombre = 'COCKTAIL MONSTER' AND p.id_categoria = c.id_categoria
);
INSERT INTO productos (nombre, descripcion, precio, stock, id_categoria)
SELECT 'MALTEADA BAILEYS & OREO SHAKE', NULL, 24900.00, 50, c.id_categoria
FROM categorias c
WHERE c.nombre = 'Malteadas'
AND NOT EXISTS (
    SELECT 1 FROM productos p
    WHERE p.nombre = 'MALTEADA BAILEYS & OREO SHAKE' AND p.id_categoria = c.id_categoria
);
INSERT INTO productos (nombre, descripcion, precio, stock, id_categoria)
SELECT 'MALTEADA STRAWBERRY', NULL, 24900.00, 50, c.id_categoria
FROM categorias c
WHERE c.nombre = 'Malteadas'
AND NOT EXISTS (
    SELECT 1 FROM productos p
    WHERE p.nombre = 'MALTEADA STRAWBERRY' AND p.id_categoria = c.id_categoria
);
INSERT INTO productos (nombre, descripcion, precio, stock, id_categoria)
SELECT 'MALTEADA COCO-AREQUIPE', NULL, 24900.00, 50, c.id_categoria
FROM categorias c
WHERE c.nombre = 'Malteadas'
AND NOT EXISTS (
    SELECT 1 FROM productos p
    WHERE p.nombre = 'MALTEADA COCO-AREQUIPE' AND p.id_categoria = c.id_categoria
);
INSERT INTO productos (nombre, descripcion, precio, stock, id_categoria)
SELECT 'TÉ DURAZNO O LIMÓN', NULL, 6900.00, 50, c.id_categoria
FROM categorias c
WHERE c.nombre = 'Bebidas'
AND NOT EXISTS (
    SELECT 1 FROM productos p
    WHERE p.nombre = 'TÉ DURAZNO O LIMÓN' AND p.id_categoria = c.id_categoria
);
INSERT INTO productos (nombre, descripcion, precio, stock, id_categoria)
SELECT 'AGUA BRISA MANZANA', NULL, 6900.00, 50, c.id_categoria
FROM categorias c
WHERE c.nombre = 'Bebidas'
AND NOT EXISTS (
    SELECT 1 FROM productos p
    WHERE p.nombre = 'AGUA BRISA MANZANA' AND p.id_categoria = c.id_categoria
);
INSERT INTO productos (nombre, descripcion, precio, stock, id_categoria)
SELECT 'GINGER', NULL, 6900.00, 50, c.id_categoria
FROM categorias c
WHERE c.nombre = 'Bebidas'
AND NOT EXISTS (
    SELECT 1 FROM productos p
    WHERE p.nombre = 'GINGER' AND p.id_categoria = c.id_categoria
);
INSERT INTO productos (nombre, descripcion, precio, stock, id_categoria)
SELECT 'AGUA CON O SIN GAS', NULL, 6900.00, 50, c.id_categoria
FROM categorias c
WHERE c.nombre = 'Bebidas'
AND NOT EXISTS (
    SELECT 1 FROM productos p
    WHERE p.nombre = 'AGUA CON O SIN GAS' AND p.id_categoria = c.id_categoria
);
INSERT INTO productos (nombre, descripcion, precio, stock, id_categoria)
SELECT 'GASEOSA 330ML', NULL, 6900.00, 50, c.id_categoria
FROM categorias c
WHERE c.nombre = 'Bebidas'
AND NOT EXISTS (
    SELECT 1 FROM productos p
    WHERE p.nombre = 'GASEOSA 330ML' AND p.id_categoria = c.id_categoria
);
INSERT INTO productos (nombre, descripcion, precio, stock, id_categoria)
SELECT 'LIMONADA DE COCO', NULL, 12500.00, 50, c.id_categoria
FROM categorias c
WHERE c.nombre = 'Bebidas'
AND NOT EXISTS (
    SELECT 1 FROM productos p
    WHERE p.nombre = 'LIMONADA DE COCO' AND p.id_categoria = c.id_categoria
);
INSERT INTO productos (nombre, descripcion, precio, stock, id_categoria)
SELECT 'CEREZADA', NULL, 10900.00, 50, c.id_categoria
FROM categorias c
WHERE c.nombre = 'Bebidas'
AND NOT EXISTS (
    SELECT 1 FROM productos p
    WHERE p.nombre = 'CEREZADA' AND p.id_categoria = c.id_categoria
);
INSERT INTO productos (nombre, descripcion, precio, stock, id_categoria)
SELECT 'LIMONADA', NULL, 10900.00, 50, c.id_categoria
FROM categorias c
WHERE c.nombre = 'Bebidas'
AND NOT EXISTS (
    SELECT 1 FROM productos p
    WHERE p.nombre = 'LIMONADA' AND p.id_categoria = c.id_categoria
);
INSERT INTO productos (nombre, descripcion, precio, stock, id_categoria)
SELECT 'NARANJADA', NULL, 10900.00, 50, c.id_categoria
FROM categorias c
WHERE c.nombre = 'Bebidas'
AND NOT EXISTS (
    SELECT 1 FROM productos p
    WHERE p.nombre = 'NARANJADA' AND p.id_categoria = c.id_categoria
);
INSERT INTO productos (nombre, descripcion, precio, stock, id_categoria)
SELECT 'MANDARINADA', NULL, 10900.00, 50, c.id_categoria
FROM categorias c
WHERE c.nombre = 'Bebidas'
AND NOT EXISTS (
    SELECT 1 FROM productos p
    WHERE p.nombre = 'MANDARINADA' AND p.id_categoria = c.id_categoria
);
INSERT INTO productos (nombre, descripcion, precio, stock, id_categoria)
SELECT 'LIMONADA HIERBABUENA', NULL, 10900.00, 50, c.id_categoria
FROM categorias c
WHERE c.nombre = 'Bebidas'
AND NOT EXISTS (
    SELECT 1 FROM productos p
    WHERE p.nombre = 'LIMONADA HIERBABUENA' AND p.id_categoria = c.id_categoria
);
INSERT INTO productos (nombre, descripcion, precio, stock, id_categoria)
SELECT 'FRUTOS AMARELOS', NULL, 10900.00, 50, c.id_categoria
FROM categorias c
WHERE c.nombre = 'Bebidas'
AND NOT EXISTS (
    SELECT 1 FROM productos p
    WHERE p.nombre = 'FRUTOS AMARELOS' AND p.id_categoria = c.id_categoria
);
INSERT INTO productos (nombre, descripcion, precio, stock, id_categoria)
SELECT 'STELLA ARTOIS 300 ML', NULL, 11900.00, 50, c.id_categoria
FROM categorias c
WHERE c.nombre = 'Cervezas'
AND NOT EXISTS (
    SELECT 1 FROM productos p
    WHERE p.nombre = 'STELLA ARTOIS 300 ML' AND p.id_categoria = c.id_categoria
);
INSERT INTO productos (nombre, descripcion, precio, stock, id_categoria)
SELECT 'CLUB COLOMBIA DRAFT 330ml', NULL, 8500.00, 50, c.id_categoria
FROM categorias c
WHERE c.nombre = 'Cervezas'
AND NOT EXISTS (
    SELECT 1 FROM productos p
    WHERE p.nombre = 'CLUB COLOMBIA DRAFT 330ml' AND p.id_categoria = c.id_categoria
);
INSERT INTO productos (nombre, descripcion, precio, stock, id_categoria)
SELECT 'BBC DRAFT CAJICA MIEL 570ML', NULL, 9000.00, 50, c.id_categoria
FROM categorias c
WHERE c.nombre = 'Cervezas'
AND NOT EXISTS (
    SELECT 1 FROM productos p
    WHERE p.nombre = 'BBC DRAFT CAJICA MIEL 570ML' AND p.id_categoria = c.id_categoria
);
INSERT INTO productos (nombre, descripcion, precio, stock, id_categoria)
SELECT 'ÁGUILA LIGHT', NULL, 8500.00, 50, c.id_categoria
FROM categorias c
WHERE c.nombre = 'Cervezas'
AND NOT EXISTS (
    SELECT 1 FROM productos p
    WHERE p.nombre = 'ÁGUILA LIGHT' AND p.id_categoria = c.id_categoria
);
INSERT INTO productos (nombre, descripcion, precio, stock, id_categoria)
SELECT 'CORONA', NULL, 10900.00, 50, c.id_categoria
FROM categorias c
WHERE c.nombre = 'Cervezas'
AND NOT EXISTS (
    SELECT 1 FROM productos p
    WHERE p.nombre = 'CORONA' AND p.id_categoria = c.id_categoria
);
INSERT INTO productos (nombre, descripcion, precio, stock, id_categoria)
SELECT 'MICHELADA MEFIR', NULL, 4900.00, 50, c.id_categoria
FROM categorias c
WHERE c.nombre = 'Cervezas'
AND NOT EXISTS (
    SELECT 1 FROM productos p
    WHERE p.nombre = 'MICHELADA MEFIR' AND p.id_categoria = c.id_categoria
);
INSERT INTO productos (nombre, descripcion, precio, stock, id_categoria)
SELECT 'MICHELADA TRADICIONAL', NULL, 2900.00, 50, c.id_categoria
FROM categorias c
WHERE c.nombre = 'Cervezas'
AND NOT EXISTS (
    SELECT 1 FROM productos p
    WHERE p.nombre = 'MICHELADA TRADICIONAL' AND p.id_categoria = c.id_categoria
);
INSERT INTO productos (nombre, descripcion, precio, stock, id_categoria)
SELECT 'HUEVOS CODORNIZ', NULL, 5900.00, 50, c.id_categoria
FROM categorias c
WHERE c.nombre = 'Adicionales'
AND NOT EXISTS (
    SELECT 1 FROM productos p
    WHERE p.nombre = 'HUEVOS CODORNIZ' AND p.id_categoria = c.id_categoria
);
INSERT INTO productos (nombre, descripcion, precio, stock, id_categoria)
SELECT 'CEBOLLA CRUNCH', NULL, 3500.00, 50, c.id_categoria
FROM categorias c
WHERE c.nombre = 'Adicionales'
AND NOT EXISTS (
    SELECT 1 FROM productos p
    WHERE p.nombre = 'CEBOLLA CRUNCH' AND p.id_categoria = c.id_categoria
);
INSERT INTO productos (nombre, descripcion, precio, stock, id_categoria)
SELECT 'GRATINADA EN QUESO CHEDDAR', NULL, 11000.00, 50, c.id_categoria
FROM categorias c
WHERE c.nombre = 'Adicionales'
AND NOT EXISTS (
    SELECT 1 FROM productos p
    WHERE p.nombre = 'GRATINADA EN QUESO CHEDDAR' AND p.id_categoria = c.id_categoria
);
INSERT INTO productos (nombre, descripcion, precio, stock, id_categoria)
SELECT 'GRATINADA EN QUESO BLANCO', NULL, 7500.00, 50, c.id_categoria
FROM categorias c
WHERE c.nombre = 'Adicionales'
AND NOT EXISTS (
    SELECT 1 FROM productos p
    WHERE p.nombre = 'GRATINADA EN QUESO BLANCO' AND p.id_categoria = c.id_categoria
);
INSERT INTO productos (nombre, descripcion, precio, stock, id_categoria)
SELECT 'PAPAS ENCHULADAS', NULL, 9900.00, 50, c.id_categoria
FROM categorias c
WHERE c.nombre = 'Adicionales'
AND NOT EXISTS (
    SELECT 1 FROM productos p
    WHERE p.nombre = 'PAPAS ENCHULADAS' AND p.id_categoria = c.id_categoria
);
INSERT INTO productos (nombre, descripcion, precio, stock, id_categoria)
SELECT 'PAPAS ENGALLADAS', NULL, 5900.00, 50, c.id_categoria
FROM categorias c
WHERE c.nombre = 'Adicionales'
AND NOT EXISTS (
    SELECT 1 FROM productos p
    WHERE p.nombre = 'PAPAS ENGALLADAS' AND p.id_categoria = c.id_categoria
);
INSERT INTO productos (nombre, descripcion, precio, stock, id_categoria)
SELECT 'KETTO', NULL, 6900.00, 50, c.id_categoria
FROM categorias c
WHERE c.nombre = 'Adicionales'
AND NOT EXISTS (
    SELECT 1 FROM productos p
    WHERE p.nombre = 'KETTO' AND p.id_categoria = c.id_categoria
);
INSERT INTO productos (nombre, descripcion, precio, stock, id_categoria)
SELECT 'TOCINETA BROASTER', NULL, 8900.00, 50, c.id_categoria
FROM categorias c
WHERE c.nombre = 'Adicionales'
AND NOT EXISTS (
    SELECT 1 FROM productos p
    WHERE p.nombre = 'TOCINETA BROASTER' AND p.id_categoria = c.id_categoria
);
INSERT INTO productos (nombre, descripcion, precio, stock, id_categoria)
SELECT 'QUESO COTTAGE', NULL, 5500.00, 50, c.id_categoria
FROM categorias c
WHERE c.nombre = 'Adicionales'
AND NOT EXISTS (
    SELECT 1 FROM productos p
    WHERE p.nombre = 'QUESO COTTAGE' AND p.id_categoria = c.id_categoria
);
INSERT INTO productos (nombre, descripcion, precio, stock, id_categoria)
SELECT 'POLLO DESMECHADO', NULL, 10900.00, 50, c.id_categoria
FROM categorias c
WHERE c.nombre = 'Adicionales'
AND NOT EXISTS (
    SELECT 1 FROM productos p
    WHERE p.nombre = 'POLLO DESMECHADO' AND p.id_categoria = c.id_categoria
);
INSERT INTO productos (nombre, descripcion, precio, stock, id_categoria)
SELECT 'FAJITAS CARNE ANGUS', NULL, 14900.00, 50, c.id_categoria
FROM categorias c
WHERE c.nombre = 'Adicionales'
AND NOT EXISTS (
    SELECT 1 FROM productos p
    WHERE p.nombre = 'FAJITAS CARNE ANGUS' AND p.id_categoria = c.id_categoria
);
INSERT INTO productos (nombre, descripcion, precio, stock, id_categoria)
SELECT 'SALSA ORGASMICA', NULL, 5500.00, 50, c.id_categoria
FROM categorias c
WHERE c.nombre = 'Adicionales'
AND NOT EXISTS (
    SELECT 1 FROM productos p
    WHERE p.nombre = 'SALSA ORGASMICA' AND p.id_categoria = c.id_categoria
);
INSERT INTO productos (nombre, descripcion, precio, stock, id_categoria)
SELECT 'CARNE VEGGIE', NULL, 14900.00, 50, c.id_categoria
FROM categorias c
WHERE c.nombre = 'Adicionales'
AND NOT EXISTS (
    SELECT 1 FROM productos p
    WHERE p.nombre = 'CARNE VEGGIE' AND p.id_categoria = c.id_categoria
);
INSERT INTO productos (nombre, descripcion, precio, stock, id_categoria)
SELECT 'GUACAMOLE', NULL, 7900.00, 50, c.id_categoria
FROM categorias c
WHERE c.nombre = 'Adicionales'
AND NOT EXISTS (
    SELECT 1 FROM productos p
    WHERE p.nombre = 'GUACAMOLE' AND p.id_categoria = c.id_categoria
);
INSERT INTO productos (nombre, descripcion, precio, stock, id_categoria)
SELECT 'QUESO COSTEÑO', NULL, 5900.00, 50, c.id_categoria
FROM categorias c
WHERE c.nombre = 'Adicionales'
AND NOT EXISTS (
    SELECT 1 FROM productos p
    WHERE p.nombre = 'QUESO COSTEÑO' AND p.id_categoria = c.id_categoria
);
INSERT INTO productos (nombre, descripcion, precio, stock, id_categoria)
SELECT 'PEPINILLOS', NULL, 4500.00, 50, c.id_categoria
FROM categorias c
WHERE c.nombre = 'Adicionales'
AND NOT EXISTS (
    SELECT 1 FROM productos p
    WHERE p.nombre = 'PEPINILLOS' AND p.id_categoria = c.id_categoria
);
INSERT INTO productos (nombre, descripcion, precio, stock, id_categoria)
SELECT 'AREPA SANTANDEREANA', NULL, 5500.00, 50, c.id_categoria
FROM categorias c
WHERE c.nombre = 'Adicionales'
AND NOT EXISTS (
    SELECT 1 FROM productos p
    WHERE p.nombre = 'AREPA SANTANDEREANA' AND p.id_categoria = c.id_categoria
);
INSERT INTO productos (nombre, descripcion, precio, stock, id_categoria)
SELECT 'CHEDDAR', NULL, 5500.00, 50, c.id_categoria
FROM categorias c
WHERE c.nombre = 'Adicionales'
AND NOT EXISTS (
    SELECT 1 FROM productos p
    WHERE p.nombre = 'CHEDDAR' AND p.id_categoria = c.id_categoria
);
INSERT INTO productos (nombre, descripcion, precio, stock, id_categoria)
SELECT 'TOMATE CHERRY', NULL, 6900.00, 50, c.id_categoria
FROM categorias c
WHERE c.nombre = 'Adicionales'
AND NOT EXISTS (
    SELECT 1 FROM productos p
    WHERE p.nombre = 'TOMATE CHERRY' AND p.id_categoria = c.id_categoria
);
INSERT INTO productos (nombre, descripcion, precio, stock, id_categoria)
SELECT 'QUESO DOBLE CREMA', NULL, 3900.00, 50, c.id_categoria
FROM categorias c
WHERE c.nombre = 'Adicionales'
AND NOT EXISTS (
    SELECT 1 FROM productos p
    WHERE p.nombre = 'QUESO DOBLE CREMA' AND p.id_categoria = c.id_categoria
);
INSERT INTO productos (nombre, descripcion, precio, stock, id_categoria)
SELECT 'GRATINADA', NULL, 7500.00, 50, c.id_categoria
FROM categorias c
WHERE c.nombre = 'Adicionales'
AND NOT EXISTS (
    SELECT 1 FROM productos p
    WHERE p.nombre = 'GRATINADA' AND p.id_categoria = c.id_categoria
);
INSERT INTO productos (nombre, descripcion, precio, stock, id_categoria)
SELECT 'AGUACATE', NULL, 5900.00, 50, c.id_categoria
FROM categorias c
WHERE c.nombre = 'Adicionales'
AND NOT EXISTS (
    SELECT 1 FROM productos p
    WHERE p.nombre = 'AGUACATE' AND p.id_categoria = c.id_categoria
);
INSERT INTO productos (nombre, descripcion, precio, stock, id_categoria)
SELECT 'CHAMPIÑONES', NULL, 7900.00, 50, c.id_categoria
FROM categorias c
WHERE c.nombre = 'Adicionales'
AND NOT EXISTS (
    SELECT 1 FROM productos p
    WHERE p.nombre = 'CHAMPIÑONES' AND p.id_categoria = c.id_categoria
);
INSERT INTO productos (nombre, descripcion, precio, stock, id_categoria)
SELECT 'TOCINETA LONJAS', NULL, 8900.00, 50, c.id_categoria
FROM categorias c
WHERE c.nombre = 'Adicionales'
AND NOT EXISTS (
    SELECT 1 FROM productos p
    WHERE p.nombre = 'TOCINETA LONJAS' AND p.id_categoria = c.id_categoria
);
INSERT INTO productos (nombre, descripcion, precio, stock, id_categoria)
SELECT 'TOCINETA CRISPY', NULL, 8500.00, 50, c.id_categoria
FROM categorias c
WHERE c.nombre = 'Adicionales'
AND NOT EXISTS (
    SELECT 1 FROM productos p
    WHERE p.nombre = 'TOCINETA CRISPY' AND p.id_categoria = c.id_categoria
);
INSERT INTO productos (nombre, descripcion, precio, stock, id_categoria)
SELECT 'CARNE 200GR', NULL, 15900.00, 50, c.id_categoria
FROM categorias c
WHERE c.nombre = 'Adicionales'
AND NOT EXISTS (
    SELECT 1 FROM productos p
    WHERE p.nombre = 'CARNE 200GR' AND p.id_categoria = c.id_categoria
);
INSERT INTO productos (nombre, descripcion, precio, stock, id_categoria)
SELECT 'POLLO', NULL, 10900.00, 50, c.id_categoria
FROM categorias c
WHERE c.nombre = 'Adicionales'
AND NOT EXISTS (
    SELECT 1 FROM productos p
    WHERE p.nombre = 'POLLO' AND p.id_categoria = c.id_categoria
);
INSERT INTO productos (nombre, descripcion, precio, stock, id_categoria)
SELECT 'CHORIZO', NULL, 7900.00, 50, c.id_categoria
FROM categorias c
WHERE c.nombre = 'Adicionales'
AND NOT EXISTS (
    SELECT 1 FROM productos p
    WHERE p.nombre = 'CHORIZO' AND p.id_categoria = c.id_categoria
);

COMMIT;

-- Verificacion de carga:
SELECT c.nombre AS categoria, COUNT(p.id_producto) AS productos
FROM categorias c LEFT JOIN productos p ON p.id_categoria = c.id_categoria
GROUP BY c.id_categoria, c.nombre ORDER BY c.nombre;

-- Total esperado en una base vacia: 11 categorias y 95 productos.
