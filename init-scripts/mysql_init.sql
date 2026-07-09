CREATE DATABASE IF NOT EXISTS supermercado_ventas;
USE supermercado_ventas;

CREATE TABLE IF NOT EXISTS categorias_producto (
    id_categoria INT PRIMARY KEY,
    nombre_categoria VARCHAR(100)
);

CREATE TABLE IF NOT EXISTS ventas (
    id_venta INT AUTO_INCREMENT PRIMARY KEY,
    fecha_venta DATE,
    monto_total DECIMAL(10,2),
    id_cliente INT,
    id_categoria INT,
    sucursal VARCHAR(50)
);