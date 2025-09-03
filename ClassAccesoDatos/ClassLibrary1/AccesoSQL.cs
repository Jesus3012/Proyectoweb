using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using System.Data.SqlClient;
using System.Data;


namespace ClassLibrary1
{
    public class AccesoSQL
    {
        private string cadConexion;
        public AccesoSQL(string cadenaBD)
        {
            cadConexion = cadenaBD;
        }
        public SqlConnection abrirConexion(ref string mensaje)
        {

            SqlConnection conexion1 = new SqlConnection();
            conexion1.ConnectionString = cadConexion;
            try
            {
                conexion1.Open();
                mensaje = "La conexion ya esta abierta correctamente";
            }
            catch (Exception r)
            {
                conexion1 = null;
                mensaje = "error:" + r.Message;
            }
            return conexion1;
        }
        public Boolean OperacionModificacionBD(string sentenciasql,SqlConnection cnAbierta,ref string msj)
        {
            Boolean salida = false;
            SqlCommand carrito = null;
           
            if (cnAbierta != null)
            {
          
                carrito = new SqlCommand();
                //SE CARGA LA OPERACION SQL AL CARRITO
                carrito.CommandText = sentenciasql;
                carrito.Connection = cnAbierta;
                try
                {
                    carrito.ExecuteNonQuery();
                   msj = "Modificacion a la BD correcta";
                    salida = true;
                }
                catch (Exception s)
                {
                    msj = "Error: " + s.Message;
                    salida = false;
                }
                cnAbierta.Close();
                cnAbierta.Dispose();
            }
            else
            {
                msj = "Noooo hay conecion abierta a la BD";
                salida = false;
            }
            return salida;
        }
        public Boolean OperacionMasSeguraModificacionBD(string sentenciasql, SqlConnection cnAbierta, ref string msj,SqlParameter[] parametros)
        {
            Boolean salida = false;
            SqlCommand carrito = null;

            if (cnAbierta != null)
            {

                carrito = new SqlCommand();
                //SE CARGA LA OPERACION SQL AL CARRITO
                carrito.CommandText = sentenciasql;
                carrito.Connection = cnAbierta;
                //Asignar los parametros SQL al command

                foreach(SqlParameter w in parametros)
                {
                    carrito.Parameters.Add(w);
                }
                try
                {
                    carrito.ExecuteNonQuery();
                    msj = "Modificacion a la BD correcta";
                    salida = true;
                }
                catch (Exception s)
                {
                    msj = "Error: " + s.Message;
                    salida = false;
                }
                cnAbierta.Close();
                cnAbierta.Dispose();
            }
            else
            {
                msj = "Noooo hay conecion abierta a la BD";
                salida = false;
            }
            return salida;
        }
        public DataSet ConsultaDS(string querysql, SqlConnection cnAbierta, ref string msj)
        {
            
            SqlCommand carrito = null;
            SqlDataAdapter trailer = null;
            DataSet consultaSalida = new DataSet();
            if (cnAbierta == null)
            {
                msj = "No hay conexion a la BD";
                consultaSalida = null;

            }
            else
            {
                carrito = new SqlCommand();
                carrito.CommandText = querysql;
                carrito.Connection = cnAbierta;
                //Se va a subir el carrito al trailer
                trailer = new SqlDataAdapter();
                trailer.SelectCommand = carrito;
                //ahora si se manda el trailer al servidor
                try
                {
                    trailer.Fill(consultaSalida, "consulta1");
                    msj = "Consulta correcta dataset";
                }
                catch (Exception a)
                {
                    consultaSalida = null;
                    msj = "Error" + a.Message;
                }
                cnAbierta.Close();
                cnAbierta.Dispose();
            }
            return consultaSalida;

        }
        public SqlDataReader ConsultaReader(string querysql,SqlConnection cnAb , ref string msj)
        {

            SqlCommand carrito = null;
            SqlDataReader contenedor = null;

            if (cnAb == null)
            {
                msj = "No hay conexion a la BD";
                contenedor = null;

            }
            else
            {
                carrito = new SqlCommand();
                carrito.CommandText = querysql;
                carrito.Connection = cnAb;
                
                try
                {
                    contenedor = carrito.ExecuteReader();
                    msj = "Consulta correcta con dataReader";
                }
                catch (Exception a)
                {
                    contenedor = null;
                    msj = "Error" + a.Message;
                }
              
            }
            return contenedor; ;
        }
        public Boolean MultiplesConsultasEnDS(string querysql, SqlConnection cnAb, ref string msj, ref DataSet ds1,string nombreConsulta)
        {
            SqlCommand carrito = null;
            SqlDataAdapter trailer = null;
            Boolean salida = false;
           
            if (cnAb == null)
            {
                msj = "No hay conexion a la BD";
                salida = false;
                

            }
            else
            {
              using(  carrito = new SqlCommand())
              {
                    carrito.CommandText = querysql;
                    carrito.Connection = cnAb;
                    //Se va a subir el carrito al trailer
                    using (trailer = new SqlDataAdapter())
                    {
                        trailer.SelectCommand = carrito;
                        //ahora si se manda el trailer al servidor
                        try
                        {
                            trailer.Fill(ds1, nombreConsulta);
                            msj = "Consulta correcta en eldataset";
                            salida = true;
                        }
                        catch (Exception a)
                        {

                            msj = "Error" + a.Message;
                        }
                        cnAb.Close();
                        cnAb.Dispose();
                    }
              } 
            }
            return salida;
        }
 

        
    }
}
