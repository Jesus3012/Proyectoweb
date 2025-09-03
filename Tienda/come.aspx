<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="come.aspx.cs" Inherits="Tienda.come" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
     <link rel="stylesheet" href="Recursos/CSS/login.css ">
</head>
<body  class=bg-light>
    
    <form id="form1" runat="server">
        <div class="row1">
            <asp:Button ID="Button1" CssClass="btn btn-primary btn-dark" runat="server" Text="Regresar" OnClick="BtnRegresar_Click"/>
          </div>
        <div >
            <br />
            <br />
    <div >
        Ingrese correo<label for="formGroupExampleInput" class="form-label">:</label>
  <asp:TextBox ID="txbid" runat="server" autocomplete="off" class="form-control" Width="548px" ></asp:TextBox>
</div>
    <center><asp:Button ID="btnBus" runat="server" Text="BUSCAR" class="btn btn-dark" OnClick="btnBus_Click" /></center>
    <br />
  <div >
  <label for="formGroupExampleInput" class="form-label">Comentarios hechos:</label>
  <asp:TextBox ID="txbcome" runat="server" autocomplete="off" class="form-control" Width="1130px" ></asp:TextBox>
</div>
        </div>
    </form>
</body>
</html>
