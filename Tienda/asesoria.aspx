<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="asesoria.aspx.cs" Inherits="Tienda.asesoria" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title></title>
    <link rel="stylesheet" href="asesorias.css">
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <header class="showcase">
        <center>
            <h1> ASESORÍA ONLINE </h1>
            <iframe width="560" height="315" src="https://www.youtube.com/embed/dW-5WOFu3_s" title="YouTube video player" frameborder="0" allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture" allowfullscreen></iframe>
        </center>
            <h2>
            <p>¿Cómo elegir máquina de coser? ¿Qué máquina debo comprar? ¿Entre estos modelos, cuál te parece mejor opción?</p>
            <p>Estas son unas de las preguntas que más recibo a través del correo y el formulario de contacto.</p>
            <p>Pero me resulta imposible ofrecer una respuesta personalizada sin tener datos sobre ti y lo que necesitas. Y no todas las máquinas sirven para todo el mundo.
            Coser está de moda, y quizá por eso mucha gente se decide a comprar una máquina de coser sin haber cosido nunca.</p>
            <p>Es un experimento que puede salir bien, o muy mal. Porque si nunca has cosido no sabes qué accesorios debe tener tu máquina, no sabes si te interesa que tenga muchas puntadas diferentes o pocas, si te interesa más que sea mecánica o electrónica…
            No quieres gastarte un dineral para tenerla luego aparcada. Pero tampoco quieres comprarte una muy básica por si se te queda corta enseguida y tienes que gastarte todavía más dinero en una nueva con más prestaciones.
            No importa que sea tu primera máquina o no.</p>
            <p>Si alguna vez has tenido estas dudas con respecto a comprar una máquina de coser, puedo ayudarte!</p>
            <p>Porque una máquina dura muchos años y sé que no quieres errar en el golpe.</p>
            <p>Qué te ofrezco?</p>
            <p>- Una valoración completa de tu situación y tus necesidades.</p>
            <p>- Una charla conmigo de 15 minutos a través de videoconferencia.</p>
            <p>- Una respuesta totalmente personalizada.</p>
            <p>- Y la garantía de más de 20 años de experiencia tratando con máquinas de coser.</p>
        </h2> 
    </header>
    <center>
    <h1>Deja un comentario</h1>
    </center> 
    <form method="get" name="Formulario de prueba">
        <textarea name="consulta" placeholder="Agrega un comentario" rows="6" required></textarea>
        <p><input type="text" name="nombre" placeholder="Nombre" maxlength="30" pattern="[a-zA-Z0-9]+" required autofocus/></p>
        <p><input type="text" name="CorreoElectronico" placeholder="Correo Electronico" maxlength="30" pattern="[a-zA-Z0-9]+" required autofocus/></p>
   
        <p> <input type="datetime-local" placeholder="Fecha de nacimiento" maxlength="30"></p><!--Fecha de nacimiento con una lista especificada-->
        <div >
            <asp:Button ID="enviar" runat="server" Text="ENVIAR"  CssClass="btn btn-dark" OnClick="btnEnviar" OnClientClick="return confirm('Respuesta enviada');" />

        </div>
    </form>  

        </div>
    </form>
</body>
</html>
