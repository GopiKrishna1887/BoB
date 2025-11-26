using System;
using System.Collections.Generic;
using System.Text;
using System.Data.SqlClient;
using System.Data;

namespace DataAcess_Layer
{
    public class Leave_Onduty_DtlsDA
    {

        public SqlDataAdapter daLvondty;
        public SqlConnection connLvondty;
        public SqlCommand cmdLvondty;
        public DataTable dtLvsts;
        public DataSet dsLvondty;

        #region CREATING AN INSTANCE OF 'DATABASE GATEWAY' FOR ESTABLISHING CONNECTION WITH SQL SERVER 2005
       // Database_Gateway objGateway = new Database_Gateway();
        #endregion


        public Leave_Onduty_DtlsDA()
        {
            daLvondty = new SqlDataAdapter();
            connLvondty = new SqlConnection(System.Configuration.ConfigurationSettings.AppSettings.Get("ConStrForm16"));

        }

        public DataSet GetLvTypeDA()
        {
            dsLvondty = new DataSet();
            cmdLvondty = new SqlCommand("HR_SP_GETLEAVETYPE", connLvondty);
            cmdLvondty.CommandTimeout = 120;
            cmdLvondty.CommandType = CommandType.StoredProcedure;
            daLvondty.SelectCommand = cmdLvondty;
            daLvondty.Fill(dsLvondty);
            return dsLvondty;
        }

        public DataSet GetVarLvdtlsDA(int empno, int year, char type)
        {
            dsLvondty = new DataSet();
            cmdLvondty = new SqlCommand("HR_SP_VIEW_LV_ONDUTY", connLvondty);// objGateway.connDbaseGateway);
            cmdLvondty.CommandTimeout = 120;
            cmdLvondty.CommandType = CommandType.StoredProcedure;

            cmdLvondty.Parameters.Add(new SqlParameter("@empno", SqlDbType.Int, 9));
            cmdLvondty.Parameters["@empno"].Value = empno;


            cmdLvondty.Parameters.Add(new SqlParameter("@year", SqlDbType.Int, 9));
            cmdLvondty.Parameters["@year"].Value = year;

            cmdLvondty.Parameters.Add(new SqlParameter("@type", SqlDbType.Char, 1));
            cmdLvondty.Parameters["@type"].Value = type;

            daLvondty.SelectCommand = cmdLvondty;
            daLvondty.Fill(dsLvondty);
            return dsLvondty;

        }

        /// <summary>
        ///     Dispose of this object's resources.
        /// </summary>
        public void Dispose()
        {
            Dispose(true);
            GC.SuppressFinalize(true); // as a service to those who might inherit from us
        }

        /// <summary>
        ///		Free the instance variables of this object.
        /// </summary>
        protected virtual void Dispose(bool disposing)
        {
            if (!disposing)
                return; // we're being collected, so let the GC take care of this object

            if (daLvondty != null)
            {
                if (daLvondty.SelectCommand != null)
                {
                    if (daLvondty.SelectCommand.Connection != null)
                        daLvondty.SelectCommand.Connection.Dispose();
                    daLvondty.SelectCommand.Dispose();
                }
                daLvondty.Dispose();
                daLvondty = null;
            }
        }





    }


}
