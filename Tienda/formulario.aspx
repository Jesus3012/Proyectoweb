<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="formulario.aspx.cs" Inherits="Tienda.formulario" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
  <meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title>Inicio</title>
    <link rel="stylesheet" href="Recursos/CSS/login.css " />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.2.0-beta1/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-0evHe/X+R7YkIZDRvuzKMRqM+OrBnVFBL6DOitfPri4tjfHxaWutUpFmBp4vmVor" crossorigin="anonymous"/>
    <link rel="stylesheet" href="formulario.css"/>
</head>
    <link rel="preconnect" href="https://fonts.googleapis.com"/>
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin/>
<link href="https://fonts.googleapis.com/css2?family=Oswald:wght@400;500;600&display=swap" rel="stylesheet"/>
<!--Font-->
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.1.1/css/all.min.css"/>

<body>
    <div class="menu-btn">
        <i class="fas fa-bars fa-2x"></i>
    </div>
    <div class="container">
        <nav class="nav-main">
            <img src="imagnes/Logo1.PNG" alt="Mi silueta logo" class="new-brand"/>
            <ul class="nav-menu show">
                <li>
                    <a href="Composturas.aspx">Composturas</a>
                </li>
                <li>
                    <a href="confeccion.aspx">Confeccion</a>
                </li>
                <li>
                    <a href="cortes.aspx">Cortes</a>
                </li>
                <li>
                    <a href="asesoria.aspx">Asesoria</a>
                </li>
                 <li>
                    <a href="administrador.aspx">Administrador</a>
                </li>
            </ul>
            <ul class="nav-menu-right">
                <li>
                    <a href="asesoria.aspx">
                        <i class="fas fa-search"></i>
                    </a>
                </li>
            </ul>
        </nav>
        <hr>
        <header class="showcase">
            <h2>Algunas novedades</h2>
            <h4>El taller al cual decidimos realizar su propio sitio web es “A tu silueta” un taller de composturas con varios años de
                trabajo y reconocimiento de sus clientes, la dueña del lugar Carolina Marín Castillo nos mencionó que ya había
                pensado en implementar una forma solicitar y agendar citas para contar con un orden con sus clientes, además de
                distribuir el conocimiento del taller con el fin de ampliar su repertorio de clientes.</h4>
            <a href="https://www.google.com/maps/place/Universidad+Tecnol%C3%B3gica+de+Puebla/@19.058392,-98.1541396,17z/data=!3m1!4b1!4m5!3m4!1s0x85cfc1c9a30530ab:0xefd33e2f1a6ca5a2!8m2!3d19.0583869!4d-98.1519509?hl=es-419" class="btn">Ubicación <li class="fas fa-angle-double-right"></li></a>
        </header>
        <div class="news-cards">
            <div>
                <img src="imagnes/f.elconfidencial.com_original_a73_a24_665_a73a24665be335f4970c952daa62d926.jpg" alt="News 1"/>
                <h3>Misión</h3>
                <p>Misión: Brindar un trabajo de calidad, así como elaborar productos textiles e innovadores de alta calidad que 
                    satisfagan las necesidades de nuestros clientes, brindando siempre un servicio de excelencia, desarrollando las 
                    competencias de nuestro equipo de trabajo orientando la mejora continua en nuestros procesos para así lograr la 
                    rentabilidad que permita el crecimiento de nuestra empresa como el de nuestros colaboradores
                </p>
                    <a href="https://www.sanfcotextil.com/mision-vision-y-valores/#:~:text=Misi%C3%B3n%3A%20Elaborar%20productos%20textiles%20e,para%20as%C3%AD%20lograr%20la%20rentabilidad"> Saber mas...</a>
            </div>
            <div>
            <img src="imagnes/GABRIEL-LAGE-ATELIER-6.jpg" alt="News 1"/>
            <h3>Visión</h3>
            <p>Visión: Ser reconocida por su innovación, calidad y servicio a nivel nacional, promoviéndose siempre como una 
                oportunidad para asociarse con cualquier industria y describiéndose como un lugar extraordinario para trabajar.</p>
                <a href="https://www.sanfcotextil.com/mision-vision-y-valores/#:~:text=Misi%C3%B3n%3A%20Elaborar%20productos%20textiles%20e,para%20as%C3%AD%20lograr%20la%20rentabilidad"> Saber mas... </a>
            </div>
        </div>
            <body>
                <h1>¡Acude con nosotros!</h1>
                <h3>Agenda tu cita aqui ↓</h3>
                <br />
                <form id="formulario_index" class="form-control" runat="server">
                <asp:Button ID="BtnFormulario" runat="server" Text="Formulario" CssClass="btn btn-dark" OnClick="BtnFormularior_Click"/>
                </form>
        <section class="social">
            <p>Nuestras redes sociales :)</p>
            <div class="links">
                <a href="https://es-la.facebook.com/">
                    <i class="fab fa-facebook-f"></i>
                </a>
                <a href="https://twitter.com/">
                    <i class="fab fa-twitter"></i>
                </a>
                <a href="https://www.instagram.com/">
                    <i class="fab fa-instagram"></i>
                </a>
            </div>
        </section>
    </div>
    <div class="footer-links">
        <div class="footer-container">
            <ul>
                <li>
                    <a href="#">
                        <h3>Cita</h3>
                    </a>
                </li>
                <li>
                    <a href="#">Nombre del cliente</a>
                </li>
                <li>
                    <a href="#">Contactos</a>
                </li>
                <li>
                    <a href="#">Direccion</a>
                </li>
                <li>
                    <a href="#">Razon</a>
                </li>
                <li>
                    <a href="#">Medios de contacto</a>
                </li>
            </ul>
            <ul>
                <li>
                    <a href="#">
                        <h3>Estructura del sitio</h3>
                    </a>
                </li>
                <li>
                    <a href="#">Presentacion del taller</a>
                </li>
                <li>
                    <a href="#">Logos</a>
                </li>
                <li>
                    <a href="#">Misión</a>
                </li>
                <li>
                    <a href="#">Vision</a>
                </li>
                <li>
                    <a href="#">Enlaces</a>
                </li>
            </ul>
            <ul>
                <li>
                    <a href="#">
                        <h3>Medios de comunicación</h3>
                    </a>
                </li>
                <li>
                    <a href="#">Facebook</a>
                </li>
                <li>
                    <a href="#">Twitter</a>
                </li>
                <li>
                    <a href="#">Instagram</a>
                </li>
            </ul>
        </div>
    </div>
    <div class="news-cards1">
        <div>
            <center><img src="imagnes/Logo1.PNG" alt="News"></center>
        </div>
    </div>
    <footer class="footer">
        <h4> © 2022 Derechos Reservados</h4>
    </footer>
    <script src="https://unpkg.com/scrollreveal"></script>
    <script src="formulario.js"></script>
</body>
</html>
