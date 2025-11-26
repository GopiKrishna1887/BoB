using System;
using System.Collections.Generic;
using System.Text;
using System.Data;
using System.Data.SqlClient;

namespace DataAcess_Layer
{
    public class Leave_Status_DetailsDA
    {
        public SqlDataAdapter daLvstsdtl;
        public SqlConnection connLvstsdtl;
        public SqlCommand cmdLvstsdtl;
        public DataSet dsLvstsdtl;

        #region CREATING AN INSTANCE OF 'DATABASE GATEWAY' FOR ESTABLISHING CONNECTION WITH SQL SERVER 2005
      //  Database_Gateway objGateway = new Database_Gateway();
        #endregion

        public Leave_Status_DetailsDA()
        {
            daLvstsdtl = new SqlDataAdapter();
            connLvstsdtl = new SqlConnection(System.Configuration.ConfigurationSettings.AppSettings.Get("ConStrForm16"));
        }

        public DataSet GetLvStsdtlDA(int empNo, int refNo)
        {

            dsLvstsdtl = new DataSet();
            cmdLvstsdtl = new SqlCommand("HR_SP_LEAVE_STS_DTLS", connLvstsdtl);
            cmdLvstsdtl.CommandTimeout = 120;
            cmdLvstsdtl.CommandType = CommandType.StoredProcedure;

            cmdLvstsdtl.Parameters.Add(new SqlParameter("@empno", SqlDbType.Int, 9));
            cmdLvstsdtl.Parameters["@empno"].Value = empNo;

            cmdLvstsdtl.Parameters.Add(new SqlParameter("@refNo", SqlDbType.Int, 9));
            cmdLvstsdtl.Parameters["@refno"].Value = refNo;

            daLvstsdtl.SelectCommand = cmdLvstsdtl;
            daLvstsdtl.Fill(dsLvstsdtl);
            return dsLvstsdtl;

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

            if (daLvstsdtl != null)
            {
                if (daLvstsdtl.SelectCommand != null)
                {
                    if (daLvstsdtl.SelectCommand.Connection != null)
                        daLvstsdtl.SelectCommand.Connection.Dispose();
                    daLvstsdtl.SelectCommand.Dispose();
                }
                daLvstsdtl.Dispose();
                daLvstsdtl = null;
            }
        }



    }
}
