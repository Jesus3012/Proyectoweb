<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="registro.aspx.cs" Inherits="Tienda.registro" %>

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
    <script type="text/javascript">
        fuction checkOne(objRef)
        {
            var row = objRef.parentNode.parentNode;
            if (objRef.checked) {
                row.style.backgroundColor = "aqua";
            }
            else
            {
                
                if (row.rowIndex % 2 == 0) {
                    row.style.backgroundColor = "#C2D69B";
                }
                else {
                    row.style.backgroundColor = "white";
                }
            }
            var gridview = row.parentNode;
            headerRow = gridview.getElementsBytagName("input")[0];
            for (var i = 0; i < inputList.length; i++) {
                var headerInput = inputList[0];
                var checked = true;
                if (inputList[i].type = "checkbox" && inputList[i] != headerInput) {
                    if (inputList[i].checked) {
                        checked = false;
                        break;
                    }
                }
            }
            headerInput = checked;
        }
    </script>
<body>
   
    <form runat="server">
        <div id="formulario_index" class="form-control">
            <asp:Label ID="lblBienvenida" runat="server" Text="" CssClass="h3"></asp:Label>
       <br/>
            <asp:Button ID="BtnCerrar" runat="server" Text="Cerrar Sesion" CssClass="btn btn-dark" OnClick="BtnCerrar_Click"/>
        </div>
        <br/>
        <br/>
        <div class="form-control">
                <ul >
                    <li ><a href="baja.aspx">Baja</a></li>
                </ul>
            <ul >
                    <li ><a href="come.aspx">Consultas</a></li>
                </ul>
            <ul >
                    <li ><a href="Actualizar.aspx">Actualizar</a></li>
                </ul>
            </div>
        
        
        <br/>
         <br/>
    <div class="form-control"> 
               
           <asp:GridView ID="tbConsul" runat="server" class="table table-striped table-hover" AutoGenerateColumns="False" OnSelectedIndexChanged="tbConsul_SelectedIndexChanged" >
               <Columns>
                   <asp:BoundField DataField="estado" HeaderText="Estado" />
                   <asp:BoundField DataField="idUsu" HeaderText="ID"></asp:BoundField>
                   <asp:BoundField DataField="nombre" HeaderText="Nombre" />
                   <asp:BoundField DataField="email" HeaderText="Correo" />
                   <asp:BoundField DataField="asunto" HeaderText="Asunto" />
                   <asp:BoundField DataField="comentario" HeaderText="Comentario" />
               </Columns>
           </asp:GridView>
           <br />
     
           <asp:Button ID="Button1" runat="server" Text="Consulta" class="btn btn-dark" OnClick="ConsultaU_Click" Visible="False" />
       </div>
        </form>
</body>
