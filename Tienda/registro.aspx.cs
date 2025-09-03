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
    public partial class registro : System.Web.UI.Page
    {
        //SqlConnection camino = new SqlConnection("Data Source =PCI1\\SQLEXPRESS2019; Initial Catalog=tienda; Integrated Security = true;");
        
        SqlConnection camino = new SqlConnection("Data Source=DESKTOP-L4B1V41\\SQLEXPRESS2017; Initial Catalog=tienda; Integrated Security=true;");

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["usuariologueado"] != null)
            {
                string usuariologueado = Session["usuariologueado"].ToString();
                lblBienvenida.Text = "Bienvenido " + usuariologueado;
            }
            else
            {
                Response.Redirect("registro.aspx");
            }
            SqlDataAdapter jefe = new SqlDataAdapter("select * from registro", camino);
            DataSet ayudante = new DataSet();
            jefe.Fill(ayudante);
            tbConsul.DataSource = ayudante.Tables[0];
            tbConsul.DataBind();
        }

        protected void BtnCerrar_Click(object sender, EventArgs e)
        {
            Session.Remove("usuariologueado");
            Response.Redirect("administrador.aspx");
        }

        protected void ConsultaU_Click(object sender, EventArgs e)
        {
            SqlDataAdapter jefe = new SqlDataAdapter("select * from registro", camino);
            DataSet ayudante = new DataSet();
            jefe.Fill(ayudante);
            tbConsul.DataSource = ayudante.Tables[0];
            tbConsul.DataBind();
        }

        protected void tbConsul_SelectedIndexChanged(object sender, EventArgs e)
        {
            int renglon;
            string Nombre;
            renglon = tbConsul.SelectedIndex;
            Nombre = tbConsul.SelectedRow.Cells[1].Text;
        }
    }
}