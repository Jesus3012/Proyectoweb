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
    public partial class come : System.Web.UI.Page
    {
        //SqlConnection camino = new SqlConnection("Data Source=PCI1\\SQLEXPRESS2019; Initial Catalog=tienda; Integrated Security=true;");
        SqlConnection camino = new SqlConnection(@"Data Source=DESKTOP-L4B1V41\SQLEXPRESS2017; Initial Catalog=tienda; Integrated Security=true;");
        
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnBus_Click(object sender, EventArgs e)
        {
            SqlCommand comando = new SqlCommand("select * from registro where email = @email ;", camino);
            comando.Parameters.AddWithValue("@email", txbid.Text);
            camino.Open();
            SqlDataReader Usuario = comando.ExecuteReader();
            if (Usuario.Read())
            {
                txbcome.Text = Usuario["comentario"].ToString();


            }
            camino.Close();
        }

        protected void BtnRegresar_Click(object sender, EventArgs e)
        {
            Response.Redirect("registro.aspx");
        }
    }
}