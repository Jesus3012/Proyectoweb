<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="baja.aspx.cs" Inherits="Tienda.baja" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title></title>
 <link rel="stylesheet" href="Recursos/CSS/login.css ">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.2.0-beta1/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-0evHe/X+R7YkIZDRvuzKMRqM+OrBnVFBL6DOitfPri4tjfHxaWutUpFmBp4vmVor" crossorigin="anonymous">
    <link rel="stylesheet" href="formulario.css">
</head>
    <link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=Oswald:wght@400;500;600&display=swap" rel="stylesheet">
<!--Font-->
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.1.1/css/all.min.css">
<body>
 
    <form id="form1" runat="server">
           <div class="row1">
            <asp:Button ID="Button1" CssClass="btn btn-primary btn-dark" runat="server" Text="Regresar" OnClick="BtnRegresar_Click"/>
          </div>
        <div>
            <div class="mb-3">
  <label for="formGroupExampleInput" class="form-label">Nombre del Cliente :</label>
      <asp:TextBox ID="txbid2" runat="server" autocomplete="off" class="form-control" ></asp:TextBox>
</div>
    <br />
   <center><asp:Button ID="bajaU" runat="server" Text="BAJA" class="btn btn-dark" OnClick="bajaU_Click" OnClientClick="return confirm('Baja realizada');" /> </center>
        </div>
    </form>
</body>
</html>
