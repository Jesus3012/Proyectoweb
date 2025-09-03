<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="administrador.aspx.cs" Inherits="Tienda.administrador" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title></title>
     <link rel="stylesheet" href="Recursos/CSS/login.css ">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.2.0-beta1/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-0evHe/X+R7YkIZDRvuzKMRqM+OrBnVFBL6DOitfPri4tjfHxaWutUpFmBp4vmVor" crossorigin="anonymous">

</head>
    
  <body class="bg-light">
      <form id="form1" runat="server">
          <div class="row1">
            <asp:Button ID="Button1" CssClass="btn btn-primary btn-dark" runat="server" Text="Regresar" OnClick="BtnRegresar_Click"/>
          </div>
  <div class="wrapper">
    <div class="formcontent">
      
          
        <div class="form-control">
          <div class="col-md-6 text-center mb-5">
            <asp:label class="h2" ID="lblBienvenida" runat="server" Text="Bienvenido al sistema"></asp:label>
          </div>
          <div>
            <asp:Label ID="lblUsuario" runat="server" Text="Usuario:"></asp:Label>
            <asp:TextBox ID="tbUsuario" CssClass="form-control" runat="server" placeholder="Nombre de Usuario"></asp:TextBox>
          </div>
          <div>
            <asp:Label ID="lblPassword" runat="server" Text="Password:"></asp:Label>
            <asp:TextBox ID="tbPassword" CssClass="form-control" TextMode="Password" runat="server" placeholder="Password"></asp:TextBox>
          </div>
          <hr />
            <div class="row">
                <asp:Label runat="server" CssClass="alert-danger" ID="lblError"></asp:Label>
            </div>
            <br />
          <div class="row">
            <asp:Button ID="BtnIngresar" CssClass="btn btn-primary btn-dark" runat="server" Text="Ingresar" OnClick="BtnIngresar_Click"/>
          </div>
          </div>
    
    </div>
  </div>
          </form>
  </body>
</html>
