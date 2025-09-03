using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using System.Data;
using System.Data.SqlClient;
using ClassLibrary1;
using Entidades;

namespace LogicaNegocios
{
    public class LogicaNegocioUsuario
    {
        private AccesoSQL operaciones = null;

        public LogicaNegocioUsuario(string cadconex)
        {
            operaciones = new AccesoSQL(cadconex);
        }

        public Boolean InsertarUsuario(EntidadUsuario ob_nuevo,
            ref string mensaje)
        {
            string sentencia = "insert into usuarios (usuario, contrasena)" +
                "values (@usuario,@contrasena);";
            Boolean salida = false;

            SqlParameter[] arregloPars = new SqlParameter[]
            {
                new SqlParameter("usuario", SqlDbType.VarChar, 30),
                new SqlParameter("contrasena", SqlDbType.VarChar, 30),
            };

            arregloPars[0].Value = ob_nuevo.usuario;
            arregloPars[1].Value = ob_nuevo.contrasena;

            salida = operaciones.OperacionMasSeguraModificacionBD(sentencia, operaciones.abrirConexion(ref mensaje), ref mensaje, arregloPars);

            return salida;
        }

        public List<EntidadUsuario> informacionUsuario(ref string mensaje, ref string usr, ref string cont)
        {
            string consulta = "select idCliente, usuario, contrasena from usuarios where usuario= '" + usr + "' and contrasena = '" + cont + "'";
            SqlDataReader contenedor = null;
            SqlConnection cntemp = null;
            List<EntidadUsuario> misobj = new List<EntidadUsuario>();

            cntemp = operaciones.abrirConexion(ref mensaje);
            contenedor = operaciones.ConsultaReader(consulta, cntemp, ref mensaje);

            if (contenedor != null)
            {
                while (contenedor.Read())
                {
                    misobj.Add(
                        new EntidadUsuario
                        {
                            idCliente = (int)contenedor[0],
                            usuario = (string)contenedor[1],
                            contrasena = (string)contenedor[2]
                        }
                        );
                }
            }
            return misobj;
        }

        public EntidadUsuario informacionContraseña(ref string mensaje, ref string name)
        {
            string consulta = "select contrasena from usuarios where usuario= '" + name + "'";
            SqlDataReader contenedor = null;
            SqlConnection cntemp = null;
            EntidadUsuario misobj = new EntidadUsuario();

            cntemp = operaciones.abrirConexion(ref mensaje);
            contenedor = operaciones.ConsultaReader(consulta, cntemp, ref mensaje);

            if (contenedor != null)
            {
                while (contenedor.Read())
                {
                    misobj.contrasena = (string)contenedor[0];

                }
            }
            return misobj;
        }
    }
}
