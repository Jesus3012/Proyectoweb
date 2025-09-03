<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Actualizar.aspx.cs" Inherits="Tienda.Actualizar" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title></title>
    <link rel="stylesheet" href="Recursos/CSS/login.css ">
</head>
<body>
    <form id="form1" runat="server">
        <div class="row1">
            <asp:Button ID="Button1" CssClass="btn btn-primary btn-dark" runat="server" Text="Regresar" OnClick="BtnRegresar_Click"/>
          </div>
            <br />
    <div class="mb-3">
       <label for="formGroupExampleInput" class="form-label">ID a actualizar:</label>
  <asp:TextBox ID="txbid4" runat="server" autocomplete="off" class="form-control" ></asp:TextBox>
</div>
    <center><asp:Button ID="btnBus" runat="server" Text="BUSCAR" class="btn btn-dark" OnClick="btnBus_Click" /></center>
    <br />
  <div class="mb-3">
  <label for="formGroupExampleInput" class="form-label">ID:</label>
  <asp:TextBox ID="txbid3" runat="server" autocomplete="off" class="form-control" ></asp:TextBox>
</div>
<div class="mb-3">
  <label for="formGroupExampleInput2" class="form-label">Nombre:</label>
 <asp:TextBox ID="txbnom2" runat="server" autocomplete="off" class="form-control" ></asp:TextBox>
</div>
  <div class="mb-3">
  <label for="formGroupExampleInput" class="form-label">Apellido:</label>
  <asp:TextBox ID="txbusr2" runat="server" autocomplete="off" class="form-control" ></asp:TextBox>
</div>
  <div class="mb-3">
  <label for="formGroupExampleInput" class="form-label">Estado:</label>
  <asp:TextBox ID="txbpswd2" runat="server" autocomplete="off" class="form-control" ></asp:TextBox>
</div>
  <div class="mb-3">
  <label for="formGroupExampleInput" class="form-label">Email:</label>
  <asp:TextBox ID="txbrol2" runat="server" autocomplete="off" class="form-control" ></asp:TextBox>
</div>
  <div class="mb-3">
  <label for="formGroupExampleInput" class="form-label">Comentario:</label>
  <asp:TextBox ID="txbtel2" runat="server" autocomplete="off" class="form-control" ></asp:TextBox> 
</div>

    <br />
    <center>
        <asp:Button ID="btnActu" runat="server" Text="Actualizar" class="btn btn-dark" OnClick="btnActu_Click1" />
    </center>
    </form>
</body>
</html>
