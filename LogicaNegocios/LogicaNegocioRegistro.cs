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
    public class LogicaNegocioRegistro
    {
        private AccesoSQL operaciones = null;

        public LogicaNegocioRegistro(string cadconex)
        {
            operaciones = new AccesoSQL(cadconex);
        }

        public Boolean InsertarRegistro(EntidadRegistro ob_nuevo,
            ref string mensaje)
        {
            string sentencia = "insert into registro (nombre, apellido, email, asunto, comentario, estado)" +
                "values (@nombre,@apellido,@email,@asunto,@comentario,'Pendiente');";
            Boolean salida = false;
           
            SqlParameter[] arregloPars = new SqlParameter[]
            {
                new SqlParameter("nombre", SqlDbType.VarChar, 30),
                new SqlParameter("apellido", SqlDbType.VarChar, 30),
                new SqlParameter("email", SqlDbType.VarChar, 50),
                new SqlParameter("asunto", SqlDbType.VarChar, 30),
                new SqlParameter("comentario", SqlDbType.VarChar, 300),
            };

            arregloPars[0].Value = ob_nuevo.nombre;
            arregloPars[1].Value = ob_nuevo.apellido;
            arregloPars[2].Value = ob_nuevo.email;
            arregloPars[3].Value = ob_nuevo.asunto;
            arregloPars[4].Value = ob_nuevo.comentario;

            salida = operaciones.OperacionMasSeguraModificacionBD(sentencia, operaciones.abrirConexion(ref mensaje), ref mensaje, arregloPars);

            return salida;
        }

    }
}
