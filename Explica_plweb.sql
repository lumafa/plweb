create database Explica_plweb;
use Explica_plweb;

Create table Clientes(
Id_usuario int primary key auto_increment,
Nombre_cliente varchar (255) not null,
Contacto varchar(20),
Correo varchar(100),
Telefono varchar(20)
);

insert into cliente (nombre_cliente, correo, telefono) values
('Ana Peres', 'ana@example.com', '3160000000'),
('Luis Camargo', 'luis@example', '3200000000'),
('Amanda Ruiz', 'amanda@example', '3400000000'),
('Carlos Concha', 'carlos@example', '3100000000')
