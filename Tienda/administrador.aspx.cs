using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Data;

namespace Tienda
{
    public partial class administrador : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        string Patron = "InfoToolsSV";

        protected void BtnRegresar_Click(object sender, EventArgs e)
        {
            Response.Redirect("formulario.aspx");
        }

        protected void BtnIngresar_Click(object sender, EventArgs e)
        {
            string conectar = ConfigurationManager.ConnectionStrings["conexion"].ConnectionString;
            SqlConnection sqlConnection = new SqlConnection(conectar);
            SqlConnection sqlConectar = sqlConnection;
            SqlCommand cmd = new SqlCommand("Sp_ValidarUsuario", sqlConectar)
            {
                CommandType = CommandType.StoredProcedure
            };
            cmd.Connection.Open();
            cmd.Parameters.Add("@Usuario", SqlDbType.VarChar, 50).Value = tbUsuario.Text;
            cmd.Parameters.Add("@Contraseña", SqlDbType.VarChar, 50).Value = tbPassword.Text;
            cmd.Parameters.Add("@Patron", SqlDbType.VarChar, 50).Value = Patron;
            SqlDataReader dr = cmd.ExecuteReader();
            if (dr.Read())
            {
                Session["usuariologueado"] = tbUsuario.Text;
                Response.Redirect("registro.aspx");
            }
            else
            {
                lblError.Text = "Usuario o contraseña incorrecta";
            }
            cmd.Connection.Close();
        }
    }
}