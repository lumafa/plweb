create database PLWeb;
use PLWeb;

Create table Cliente(
Id_usuario int primary key auto_increment,
Nombre_cliente varchar (255) not null,
Contacto varchar(20),
Correo varchar(100),
Telefono varchar(20)
);

Create table Empresa(
Id_Empresa int primary key auto_increment,
Nombre_Empresa Varchar(100),
Direccion_Empresa Varchar(150),
Telefono Varchar(25),
Correo varchar(100),
Nit varchar(20)
);

Create table Roles(
Id_Rol int primary key auto_increment,
Nombre_Rol varchar(50) not null unique 
);

Create table Empleados(
Id_Empleado int primary key auto_increment,
Nombre_Empleado Varchar(100) not null,
Contacto_Emergencia varchar(255),
Usuario varchar(50) not null unique,
Contraseña varchar(255) not null,
Id_Rol int,
foreign key (Id_Rol) References roles(Id_Rol)
);

Create table Categorias(
Id_Categoria int primary key auto_increment,
Nombre_Categoria varchar(50) not null unique 
);

Create table producto(
Id_producto int primary key auto_increment,
Nombre_Producto Varchar(50) not null,
Descripcion Varchar(255),
Precio Decimal(10,2) not null,
Stock int not null,
Id_Categoria int,
foreign key (Id_Categoria) References Categorias(Id_Categoria)
);

Create table Inventario(
Id_Inventario int primary key auto_increment,
Id_Producto int not null,
Movimiento enum('Entrada', 'Salida') not null,
Cantidad int not null,
Fecha timestamp default current_timestamp,
Comentario VARCHAR(255),
foreign key (Id_Producto) references Producto(Id_Producto)
);

Create table Pedidos(
Id_Pedido int primary key auto_increment,
Id_Usuario int not null,
Id_Empleado int not null,
Ubicacion Varchar(255) not null,
Fecha_Pedido timestamp default current_timestamp,
foreign key (Id_Usuario) references Cliente(Id_Usuario),
foreign key (Id_Empleado) references Empleados(Id_Empleado)
);

Create table Detalle_Pedidos(
Id_Pedido int,
Id_Producto int,
Cantidad int not null,
Precio_Unitario Decimal(10,2) not null,
primary key (Id_Pedido, Id_Producto),
Foreign key (Id_Pedido) references Pedidos(Id_Pedido),
Foreign key (Id_Producto) references Producto(Id_Producto)
);

create table Historial_Pedidos (
  Id_Historial int primary key auto_increment,
  Id_Pedido int not null,
  Estado varchar(50) not null,
  Fecha timestamp default current_timestamp,
  foreign key (Id_Pedido) references Pedidos(Id_Pedido)
);

Create table Factura (
  Id_Factura int primary key auto_increment,
  Id_Pedido int not null,
  Fecha_Factura timestamp default current_timestamp,
  Total decimal(10,2) not null,
  Estado varchar(50) not null,
  foreign key (Id_Pedido) references Pedidos(Id_Pedido)
);

create table Detalle_Factura(
  Id_Factura int,
  Id_Producto int,
  Cantidad int not null,
  Precio_Unitario decimal(10,2) not null,
  primary key (Id_Factura, Id_Producto),
  foreign key (Id_Factura) references Factura(Id_Factura),
  foreign key (Id_Producto) references Producto(Id_Producto)
);

Create table Historial_Factura (
  Id_Historial int primary key auto_increment,
  Id_Factura int not null,
  Estado varchar(50) not null,
  Fecha timestamp default current_timestamp,
  Foreign Key (Id_Factura) references Factura(Id_Factura)
);

Create table Despachos (
  Id_Despacho int primary key auto_increment,
  Id_Pedido int not null,
  Fecha_Despacho timestamp default current_timestamp,
  Estado varchar(50) not null,
  Foreign Key (Id_Pedido) references Pedidos(Id_Pedido)
);

Create table Seguimiento_Despachos (
  Id_Seguimiento int primary key auto_increment,
  Id_Despacho int not null,
  Fecha timestamp default current_timestamp,
  Ubicacion varchar(255) not null,
  Estado varchar(50),
  Foreign Key (Id_Despacho) references Despachos(Id_Despacho)
);

Create table Pagos_En_Linea (
  Id_Pago int primary key auto_increment,
  Id_Factura int not null,
  Metodo_Pago varchar(50) not null,
  Monto decimal(10,2) not null,
  Fecha_Pago timestamp default current_timestamp,
  Estado varchar(50),
  Foreign Key (Id_Factura) references Factura(Id_Factura)
);

Create table Devoluciones (
  Id_Devolucion int primary key auto_increment,
  Id_Pedido int not null,
  Fecha_Devolucion timestamp default current_timestamp,
  Motivo varchar(255) not null,
  Estado varchar(50) not null, -- Ejemplo: Pendiente, Aprobada, Rechazada
  Comentarios text,
  foreign key (Id_Pedido) references Pedidos(Id_Pedido)
);

Create table Reportes_Ventas (
  Id_Reporte int primary key auto_increment,
  Fecha_Reporte date not null,
  Total_Ventas decimal(12,2) not null,
  Total_Pedidos int not null,
  Total_Devoluciones int not null,
  Comentarios text
);

Create view Ventas_Diarias as
select 
  date(Fecha_Pedido) as Fecha,
  count(Id_Pedido) as Total_Pedidos,
  sum((select sum(Cantidad * Precio_Unitario) from Detalle_Pedidos where Id_Pedido = Pedidos.Id_Pedido)) as Total_Ventas
from Pedidos
group by date(Fecha_Pedido);











