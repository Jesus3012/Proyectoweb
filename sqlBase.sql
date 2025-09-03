create database tienda
go

use tienda
go

create table registro (
idUsu int IDENTITY(1,1),
nombre varchar(30),
apellido varchar(30),
email varchar(50),
asunto varchar(30),
comentario varchar(300),
estado varchar (10)
);

create table usuarios (
idCliente int IDENTITY(1,1),
usuario varchar(30),
contrasena varchar(30));

select * from registro;
