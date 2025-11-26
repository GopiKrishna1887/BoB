using System;
using System.Data;
using System.Data.SqlClient;
using System.Collections.Generic;
using System.Text;
using System.IO;
using System.Configuration;

namespace DataAcess_Layer
{
    public class Leave_StatusDA
    {
        public SqlDataAdapter daLvsts;
        public SqlCommand cmdLvsts;
        public DataTable dtLvsts;
        public DataSet dsLvsts;
        public SqlConnection connLvsts;

        #region CREATING AN INSTANCE OF 'DATABASE GATEWAY' FOR ESTABLISHING CONNECTION WITH SQL SERVER 2005
        //  Database_Gateway objGateway = new Database_Gateway();
        #endregion


        public Leave_StatusDA()
        {
            daLvsts = new SqlDataAdapter();
            connLvsts = new SqlConnection(ConfigurationSettings.AppSettings["ConStrForm16"]);
        }

        public DataSet GetLvTypeDA()
        {
            dsLvsts = new DataSet();
            cmdLvsts = new SqlCommand("HR_SP_GETLEAVETYPE", connLvsts);
            cmdLvsts.CommandTimeout = 120;
            cmdLvsts.CommandType = CommandType.StoredProcedure;
            daLvsts.SelectCommand = cmdLvsts;
            daLvsts.Fill(dsLvsts);
            return dsLvsts;
        }
        public DataSet GetLvdtlsDA(int empno, char lvType)
        {
            //dtLvsts = new DataTable();
            dsLvsts = new DataSet();
            cmdLvsts = new SqlCommand("Hr_sp_Leave_Status", connLvsts);
            cmdLvsts.CommandTimeout = 120;
            cmdLvsts.CommandType = CommandType.StoredProcedure;

            cmdLvsts.Parameters.Add(new SqlParameter("@Empno", SqlDbType.Int, 9));
            cmdLvsts.Parameters["@Empno"].Value = empno;

            cmdLvsts.Parameters.Add(new SqlParameter("@LvType", SqlDbType.Char, 1));
            cmdLvsts.Parameters["@LvType"].Value = lvType;

            daLvsts.SelectCommand = cmdLvsts;
            daLvsts.Fill(dsLvsts);
            return dsLvsts;

        }
        public DataSet GetVarLvdtlsDA(int EmpNo, int Month, int Year, char Type)
        {
            dsLvsts = new DataSet();
            cmdLvsts = new SqlCommand("Hr_sp_LeaveSts_Filter", connLvsts);
            cmdLvsts.CommandTimeout = 120;
            cmdLvsts.CommandType = CommandType.StoredProcedure;

            cmdLvsts.Parameters.Add(new SqlParameter("@empno", SqlDbType.Int, 9));
            cmdLvsts.Parameters["@empno"].Value = EmpNo;

            cmdLvsts.Parameters.Add(new SqlParameter("@month", SqlDbType.Int, 9));
            cmdLvsts.Parameters["@month"].Value = Month;

            cmdLvsts.Parameters.Add(new SqlParameter("@year", SqlDbType.Int, 9));
            cmdLvsts.Parameters["@year"].Value = Year;

            cmdLvsts.Parameters.Add(new SqlParameter("@type", SqlDbType.Char, 1));
            cmdLvsts.Parameters["@type"].Value = Type;

            daLvsts.SelectCommand = cmdLvsts;
            daLvsts.Fill(dsLvsts);
            return dsLvsts;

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

            if (daLvsts != null)
            {
                if (daLvsts.SelectCommand != null)
                {
                    if (daLvsts.SelectCommand.Connection != null)
                        daLvsts.SelectCommand.Connection.Dispose();
                    daLvsts.SelectCommand.Dispose();
                }
                daLvsts.Dispose();
                daLvsts = null;
            }
        }



    }
}
