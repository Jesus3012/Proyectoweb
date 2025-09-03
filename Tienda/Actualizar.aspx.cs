using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;


namespace Tienda
{
    public partial class Actualizar : System.Web.UI.Page
    {
        SqlConnection camino = new SqlConnection("Data Source=DESKTOP-L4B1V41\\SQLEXPRESS2017; Initial Catalog=tienda; Integrated Security=true;");
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnActu_Click1(object sender, EventArgs e)
        {
            string id = txbid3.Text;
            string nombre = txbnom2.Text;
            string usr = txbusr2.Text;
            string psw = txbpswd2.Text;
            string rol = txbrol2.Text;
            string tel = txbtel2.Text;
            string idcambiar = txbid4.Text;


            SqlCommand Jefe = new SqlCommand();
            Jefe.Connection = camino;
            Jefe.CommandText = "update registro set  estado = '" + psw + "' where idUsu = " + idcambiar + ";";
            camino.Open();
            Jefe.ExecuteNonQuery();
            camino.Close();

            txbid3.Text = "";
            txbnom2.Text = "";
            txbusr2.Text = "";
            txbpswd2.Text = "";
            txbrol2.Text = "";
            txbtel2.Text = "";

        }

        protected void btnBus_Click(object sender, EventArgs e)
        {
            SqlCommand comando = new SqlCommand("select * from registro where idUsu = @idUsu ;", camino);
            comando.Parameters.AddWithValue("@idUsu", txbid4.Text);
            camino.Open();
            SqlDataReader Usuario = comando.ExecuteReader();
            if (Usuario.Read())
            {
                txbid3.Text = Usuario["idUsu"].ToString();
                txbnom2.Text = Usuario["nombre"].ToString();
                txbusr2.Text = Usuario["apellido"].ToString();
                txbpswd2.Text = Usuario["estado"].ToString();
                txbrol2.Text = Usuario["email"].ToString();
                txbtel2.Text = Usuario["comentario"].ToString();


            }
            camino.Close();
        }

        protected void BtnRegresar_Click(object sender, EventArgs e)
        {
            Response.Redirect("registro.aspx");
        }
    }
}