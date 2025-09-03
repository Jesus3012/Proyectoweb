<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="RegistroProd.aspx.cs" Inherits="Tienda.RegistroProd" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
    <title>Registro </title>
    <link rel="icon" type="image/x-icon" href="img/incono.ico" />
    <link href="formularioRegistro.css" rel="stylesheet" />
    <link rel="stylesheet" href="Recursos/CSS/login.css ">
</head>
<body class="bg-light">
    <div id="contenedor">
       
        <header>
            <nav class="navegacion">
                <ul>
                    <li><a href="formulario.aspx">Pagina Inicial</a></li>
                </ul>
            </nav>
        </header>
        <section id="section">
            <form id="form1" runat="server">
                <asp:Label ID="Label1" class="label" runat="server" Text="Nombre:"></asp:Label>
                <asp:TextBox ID="txtNombre" class="textbox" runat="server" placeholder="Escribe tu nombre" required></asp:TextBox>

                <asp:Label ID="Label2" class="label" runat="server" Text="Apellidos:"></asp:Label>
                <asp:TextBox ID="txtApellidos" class="textbox" runat="server" placeholder="Apellidos" required></asp:TextBox>

                <asp:Label ID="Label3" class="label" runat="server" Text="Correo:"></asp:Label>
                <asp:TextBox ID="txtEmail" class="textbox" runat="server" placeholder="@gmail.com" required></asp:TextBox>

                <asp:Label ID="Label4" class="label" runat="server" Text="Trabajo:"></asp:Label>
                <asp:TextBox ID="txtAsunto" class="textbox" runat="server" placeholder="" required></asp:TextBox>

                <asp:Label ID="Label5" class="label" runat="server" Text="Comentario:"></asp:Label>
                <asp:TextBox ID="txtComentarios" class="textarea" runat="server" placeholder="Sobre su trabajo a realizar" maxlength="300"></asp:TextBox>

                <asp:Button ID="btnEnviar" runat="server" Text="Enviar" OnClick="btnEnviar_Click" /> 
            </form>
        </section>

    </div>
</body>
</html>