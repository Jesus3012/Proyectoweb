create database InfoToolsSV
use InfoToolsSV

create table Usuarios
(
id int identity(1000,1),
Usuario varchar (50),
Contraseña varbinary (500)
)
create procedure SP_AgregarUsuario
@Usuario varchar(50),
@Contraseña varchar (50),
@Patron varchar(50)
as
begin
insert into Usuarios(Usuario, Contraseña) values (@Usuario, ENCRYPTBYPASSPHRASE(@Patron,@Contraseña))
End

create procedure SP_ValidarUsuario
@Usuario varchar (50),
@Contraseña varchar (50),
@Patron varchar(50)
as
begin
select*from Usuarios where Usuario=@Usuario and CONVERT(varchar(50), DECRYPTBYPASSPHRASE(@Patron, Contraseña))=@Contraseña
end

select*from Usuarios
Sp_AgregarUsuario 'Jesus', 'Contra1234', 'InfoToolsSV'
Sp_AgregarUsuario 'Jose', 'Contra1234', 'InfoToolsSV'
Sp_AgregarUsuario 'Luis', 'Contra1234', 'InfoToolsSV'
