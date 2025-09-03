using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Windows.Forms;
using Entidades;
using LogicaNegocios;
using System.Configuration;


namespace Tienda
{
    public partial class RegistroProd : System.Web.UI.Page
    {
        LogicaNegocioRegistro logReg = null;
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {

                logReg = new LogicaNegocioRegistro(ConfigurationManager.ConnectionStrings["cnlocal1"].ConnectionString);

                Session["logReg"] = logReg;
            }
            else
            {

                logReg = (LogicaNegocioRegistro)Session["logReg"];
            }
        }

        protected void btnEnviar_Click(object sender, EventArgs e)
        {
            EntidadRegistro nuevoR
                 = new EntidadRegistro()
                 {
                     nombre = txtNombre.Text,
                     apellido = txtApellidos.Text,
                     email = txtEmail.Text,
                     asunto = txtAsunto.Text,
                     comentario = txtComentarios.Text,
                 };

            string cad = "";
            logReg.InsertarRegistro(nuevoR, ref cad);
            MessageBox.Show(cad);
            txtNombre.Text = "";
            txtApellidos.Text = "";
            txtEmail.Text = "";
            txtAsunto.Text = "";
            txtComentarios.Text = "";
        }
    }
}