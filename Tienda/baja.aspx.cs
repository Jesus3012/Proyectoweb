using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;

namespace Tienda
{
    public partial class baja : System.Web.UI.Page
    {
        //SqlConnection camino = new SqlConnection("Data Source =PCI1\\SQLEXPRESS2019; Initial Catalog=tienda; Integrated Security = true;");
        SqlConnection camino = new SqlConnection("Data Source =DESKTOP-L4B1V41\\SQLEXPRESS2017; Initial Catalog=tienda; Integrated Security = true;");
        
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void bajaU_Click(object sender, EventArgs e)
        {
            string id = txbid2.Text;

            SqlCommand Jefe = new SqlCommand();
            Jefe.Connection = camino;
            Jefe.CommandText = "Delete registro where nombre = '" + id + "';";

            camino.Open();
            Jefe.ExecuteNonQuery();
            camino.Close();


            txbid2.Text = "";
        }

        protected void BtnRegresar_Click(object sender, EventArgs e)
        {
            Response.Redirect("registro.aspx");
        }
    }
}