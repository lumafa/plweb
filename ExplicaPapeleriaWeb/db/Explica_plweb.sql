create database Explica_plweb;
use Explica_plweb;

Create table Clientes(
Id_usuario int primary key auto_increment,
Nombre_cliente varchar (255) not null,
Contacto varchar(20),
Correo varchar(100),
Telefono varchar(20)
);

insert into clientes (nombre_cliente, correo, telefono) values
('Ana Peres', 'ana@example.com', '3160000000'),
('Luis Camargo', 'luis@example', '3200000000'),
('Amanda Ruiz', 'amanda@example', '3400000000'),
('Carlos Concha', 'carlos@example', '3100000000');


Create table Empresa(
Id_Empresa int primary key auto_increment,
Nombre_Empresa Varchar(100),
Direccion_Empresa Varchar(150),
Telefono Varchar(25),
Correo varchar(100),
Nit varchar(20)
);

INSERT into Empresa (Nombre_Empresa, Direccion_Empresa, Telefono, Correo, Nit) VALUES
('Papeleria Lucelly.', 'Carrera 40 # 38-59, Pereira', '3333333333', 'pllucelly@papeleria.com', '900123456-7');

Create table Roles(
Id_Rol int primary key auto_increment,
Nombre_Rol varchar(50) not null unique 
);

INSERT into Roles (Nombre_Rol) VALUES
('Administrador'),
('Secretaria'),
('Vendedor'),
('Gerente'),
('Almacenista'),
('Contador'),
('Cliente');

Create table Empleados(
Id_Empleado int primary key auto_increment,
Nombre_Empleado Varchar(100) not null,
Contacto_Emergencia varchar(255),
Usuario varchar(50) not null unique,
Contraseña varchar(255) not null,
Id_Rol int,
foreign key (Id_Rol) References roles(Id_Rol)
);

INSERT INTO Empleados (Nombre_Empleado, Contacto_Emergencia, Usuario, Contraseña, Id_Rol) VALUES
('Ana García', '3151234567', 'anag', 'pass123', 1), -- Rol: Administrador
('Carlos Lopez', '3209876543', 'carlosl', 'pass456', 2), -- Rol: Secretaria
('Marta Torres', '3105556677', 'martat', 'pass789', 3), -- Rol: Vendedor
('David Ruiz', '3168889900', 'davidr', 'pass101', 4), -- Rol: Gerente
('Andres Pérez', '3160001122', 'andresp', 'pass102', 5), -- Rol: Almacenista
('Laura Gómez', '3162223344', 'laurag', 'pass103', 6); -- Rol: Contador

Create table Categorias(
Id_Categoria int primary key auto_increment,
Nombre_Categoria varchar(50) not null unique 
);

INSERT INTO Categorias (Nombre_Categoria) VALUES
('Utiles Escolares'),
('Materiales de Oficina'),
('Productos Esenciales');

Create table producto(
Id_producto int primary key auto_increment,
Nombre_Producto Varchar(50) not null,
Descripcion Varchar(255),
Precio Decimal(10,2) not null,
Stock int not null,
Id_Categoria int,
foreign key (Id_Categoria) References Categorias(Id_Categoria)
);

INSERT INTO Producto (Nombre_Producto, Descripcion, Precio, Stock, Id_Categoria) VALUES
('Portatil', 'Portatil de 14 pulgadas con 8GB de RAM', 850.50, 50, 1), -- Utiles Escolares
('Boligrafo', 'Boligrafo de tinta negra, punta fina', 1.25, 200, 2), -- Materiales de Oficina
('Cuaderno', 'Cuaderno de 100 hojas, tamaño carta', 3.00, 150, 1), -- Utiles Escolares
('Resma de papel', 'Caja de 500 hojas de papel bond', 15.75, 75, 2), -- Materiales de Oficina
('Escoba', 'Escoba de cerdas sintéticas', 8.99, 30, 3); -- Productos Esenciales

Create table Inventario(
Id_Inventario int primary key auto_increment,
Id_Producto int not null,
Movimiento enum('Entrada', 'Salida') not null,
Cantidad int not null,
Fecha timestamp default current_timestamp,
Comentario VARCHAR(255),
foreign key (Id_Producto) references Producto(Id_Producto)
);

INSERT INTO Inventario (Id_Producto, Movimiento, Cantidad, Comentario) VALUES
(1, 'Salida', 5, 'Venta a cliente'),
(3, 'Entrada', 50, 'Proveedor A'),
(2, 'Salida', 10, 'Venta por internet'),
(1, 'Entrada', 30, 'Proveedor B');

Create table Pedidos(
Id_Pedido int primary key auto_increment,
Id_Usuario int not null,
Id_Empleado int not null,
Ubicacion Varchar(255) not null,
Fecha_Pedido timestamp default current_timestamp,
foreign key (Id_Usuario) references Clientes(Id_Usuario),
foreign key (Id_Empleado) references Empleados(Id_Empleado)
);

INSERT INTO Pedidos (Id_Usuario, Id_Empleado, Ubicacion) VALUES
(1, 1, 'Calle 10 # 5-20, Bogota'),     -- Pedido de Ana García (Id_Usuario=1) procesado por Ana García (Id_Empleado=1)
(2, 3, 'Avenida 30 # 45-80, Cali'),    -- Pedido de Luis Camargo (Id_Usuario=2) procesado por Marta Torres (Id_Empleado=3)
(3, 4, 'Carrera 20 # 15-10, Medellin'); -- Pedido de Amanda Ruiz (Id_Usuario=3) procesado por David Ruiz (Id_Empleado=4)

Create table Detalle_Pedido (
    Id_Pedido int,
    Id_Producto int,
    Cantidad int not null,
    Precio_Unitario decimal(10,2) not null,
    primary key (Id_Pedido, Id_Producto),
    foreign key (Id_Pedido) references pedidos(Id_Pedido),
    foreign key (Id_Producto) references producto(Id_Producto)
);

insert into Detalle_Pedido (Id_Pedido, Id_Producto, Cantidad, Precio_Unitario) values
(1, 1, 2, 850.50),  -- 2 unidades del producto 1 (portátil) en el pedido 1
(1, 3, 5, 3.00),   -- 5 unidades del producto 3 (cuaderno) en el pedido 1
(2, 2, 10, 1.25),  -- 10 unidades del producto 2 (bolígrafo) en el pedido 2
(3, 4, 1, 15.75);   -- 1 unidad del producto 4 (resma de papel) en el pedido 3

create table Historial_Pedidos (
  Id_Historial int primary key auto_increment,
  Id_Pedido int not null,
  Estado varchar(50) not null,
  Fecha timestamp default current_timestamp,
  foreign key (Id_Pedido) references Pedidos(Id_Pedido)
);

 insert into Historial_Pedidos (Id_Pedido, Estado) values
    (1, 'Pendiente'),
    (1, 'En proceso'),
    (2, 'Pendiente'),
    (3, 'Entregado');
    
Create table Factura (
  Id_Factura int primary key auto_increment,
  Id_Pedido int not null,
  Fecha_Factura timestamp default current_timestamp,
  Total decimal(10,2) not null,
  Estado varchar(50) not null,
  foreign key (Id_Pedido) references Pedidos(Id_Pedido)
);

insert into Factura (Id_Pedido, Total, Estado) values
(1, 1708.00, 'Pagada'),    -- Factura para el Pedido 1
(2, 12.50, 'Pendiente'),   -- Factura para el Pedido 2
(3, 15.75, 'Pagada');      -- Factura para el Pedido 3

create table Detalle_Factura(
  Id_Factura int,
  Id_Producto int,
  Cantidad int not null,
  Precio_Unitario decimal(10,2) not null,
  primary key (Id_Factura, Id_Producto),
  foreign key (Id_Factura) references Factura(Id_Factura),
  foreign key (Id_Producto) references Producto(Id_Producto)
);

insert into Detalle_Factura (Id_Factura, Id_Producto, Cantidad, Precio_Unitario) values
(1, 1, 1, 850.50),  -- 1 unidad del Producto 1 (Portátil) en la Factura 1
(1, 3, 2, 3.00),    -- 2 unidades del Producto 3 (Cuaderno) en la Factura 1
(2, 2, 5, 1.25),    -- 5 unidades del Producto 2 (Bolígrafo) en la Factura 2
(3, 4, 1, 15.75);   -- 1 unidad del Producto 4 (Resma de papel) en la Factura 3

Create table Historial_Factura (
  Id_Historial int primary key auto_increment,
  Id_Factura int not null,
  Estado varchar(50) not null,
  Fecha timestamp default current_timestamp,
  Foreign Key (Id_Factura) references Factura(Id_Factura)
);

insert into Historial_Factura (Id_Factura, Estado) values
(1, 'Creada'),
(1, 'Enviada'),
(2, 'Creada'),
(3, 'Pagada');

Create table Despachos (
  Id_Despacho int primary key auto_increment,
  Id_Pedido int not null,
  Fecha_Despacho timestamp default current_timestamp,
  Estado varchar(50) not null,
  Foreign Key (Id_Pedido) references Pedidos(Id_Pedido)
);

insert into Despachos (Id_Pedido, Estado) values
(1, 'En preparación'),
(2, 'Enviado'),
(3, 'Entregado');

Create table Seguimiento_Despachos (
  Id_Seguimiento int primary key auto_increment,
  Id_Despacho int not null,
  Fecha timestamp default current_timestamp,
  Ubicacion varchar(255) not null,
  Estado varchar(50),
  Foreign Key (Id_Despacho) references Despachos(Id_Despacho)
);

insert into Seguimiento_Despachos (Id_Despacho, Ubicacion, Estado) values
(1, 'Centro de Distribución Bogotá', 'En Almacén'),
(1, 'En tránsito - Medellín', 'En Ruta'),
(2, 'Centro de Distribución Cali', 'En Almacén'),
(2, 'En tránsito - Pereira', 'En Ruta'),
(3, 'Cliente Final - Bogotá', 'Entregado');

Create table Pagos_En_Linea (
  Id_Pago int primary key auto_increment,
  Id_Factura int not null,
  Metodo_Pago varchar(50) not null,
  Monto decimal(10,2) not null,
  Fecha_Pago timestamp default current_timestamp,
  Estado varchar(50),
  Foreign Key (Id_Factura) references Factura(Id_Factura)
);

insert into Pagos_En_Linea (Id_Factura, Metodo_Pago, Monto, Estado) values
(1, 'Tarjeta de Crédito', 850.50, 'Completado'),
(2, 'PSE', 12.50, 'Pendiente'),
(3, 'Nequi', 15.75, 'Completado');

Create table Devoluciones (
  Id_Devolucion int primary key auto_increment,
  Id_Pedido int not null,
  Fecha_Devolucion timestamp default current_timestamp,
  Motivo varchar(255) not null,
  Estado varchar(50) not null, -- Ejemplo: Pendiente, Aprobada, Rechazada
  Comentarios text,
  foreign key (Id_Pedido) references Pedidos(Id_Pedido)
);

insert into Devoluciones (Id_Pedido, Motivo, Estado, Comentarios) values
(1, 'Producto defectuoso', 'Aprobada', 'Se envió reemplazo al cliente.'),
(2, 'Talla incorrecta', 'Pendiente', 'Esperando la devolución del producto original.'),
(3, 'Cambio de opinión', 'Rechazada', 'Fuera del plazo de devolución.');

Create table Reportes_Ventas (
  Id_Reporte int primary key auto_increment,
  Fecha_Reporte date not null,
  Total_Ventas decimal(12,2) not null,
  Total_Pedidos int not null,
  Total_Devoluciones int not null,
  Comentarios text
);

insert into Reportes_Ventas (Fecha_Reporte, Total_Ventas, Total_Pedidos, Total_Devoluciones, Comentarios) values
('2024-07-01', 15000.50, 120, 5, 'Reporte mensual de ventas de julio.'),
('2024-07-15', 7500.25, 60, 2, 'Reporte quincenal de mitad de mes.'),
('2024-08-01', 18000.00, 150, 8, 'Reporte mensual de ventas de agosto.');












