using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

namespace DataAcess_Layer
{
   public class Login_DA
    {
        #region PUBLIC DECLARATIONS
        public SqlDataAdapter daDbaseGateway;
        public SqlConnection conn;
        public SqlCommand cmdAttnRpt;
        #endregion

        #region DECLARATIONS
        DataSet dsLogin;
        #endregion


        public DataSet GetSessionDetails(string Empno, string reqQuery)
        {
            using (SqlConnection conn = new SqlConnection(System.Configuration.ConfigurationSettings.AppSettings.Get("ConStrForm16")))
            {
                using (SqlDataAdapter da = new SqlDataAdapter("SAF_Sp_Login_AssDtls1", conn))
                {
                    conn.Open();
                    da.SelectCommand.CommandType = CommandType.StoredProcedure;
                    da.SelectCommand.CommandTimeout = 0;

                    da.SelectCommand.Parameters.Add(new SqlParameter("@Empno", SqlDbType.VarChar, 50));
                    da.SelectCommand.Parameters["@Empno"].Value = Empno;

                    da.SelectCommand.Parameters.Add(new SqlParameter("@requestQuery", SqlDbType.VarChar, 50));
                    da.SelectCommand.Parameters["@requestQuery"].Value = reqQuery;

                    dsLogin = new DataSet();
                    da.Fill(dsLogin);
                    return dsLogin;
                }
            }
        }

        public DataSet GetSessionDetailsWebBridge(string Empno, string reqQuery)
        {
            using (SqlConnection conn = new SqlConnection(System.Configuration.ConfigurationSettings.AppSettings.Get("ConStrForm16")))
            {
                using (SqlDataAdapter da = new SqlDataAdapter("SAF_Sp_Login_AssDtls_WebBridge", conn))
                {
                    conn.Open();
                    da.SelectCommand.CommandType = CommandType.StoredProcedure;
                    da.SelectCommand.CommandTimeout = 0;

                    da.SelectCommand.Parameters.Add(new SqlParameter("@Empno", SqlDbType.VarChar, 50));
                    da.SelectCommand.Parameters["@Empno"].Value = Empno;

                    da.SelectCommand.Parameters.Add(new SqlParameter("@requestQuery", SqlDbType.VarChar, 50));
                    da.SelectCommand.Parameters["@requestQuery"].Value = reqQuery;

                    dsLogin = new DataSet();
                    da.Fill(dsLogin);
                    return dsLogin;
                }
            }
        }


        public DataSet ValidateCompUsers(string Empno, string CompUser,string strpass)
        {
            using (SqlConnection conn = new SqlConnection(System.Configuration.ConfigurationSettings.AppSettings.Get("WDConStr")))
            {
                using (SqlDataAdapter da = new SqlDataAdapter("WD_SP_Validate_BoB_user", conn))
                {
                    conn.Open();
                    da.SelectCommand.CommandType = CommandType.StoredProcedure;
                    da.SelectCommand.CommandTimeout = 0;

                    da.SelectCommand.Parameters.Add(new SqlParameter("@EMPID", SqlDbType.VarChar, 50));
                    da.SelectCommand.Parameters["@EMPID"].Value = Empno;

                    da.SelectCommand.Parameters.Add(new SqlParameter("@COMPUSER", SqlDbType.VarChar, 50));
                    da.SelectCommand.Parameters["@COMPUSER"].Value = CompUser;

                    da.SelectCommand.Parameters.Add(new SqlParameter("@PASSCODE", SqlDbType.VarChar, 50));
                    da.SelectCommand.Parameters["@PASSCODE"].Value = strpass;

                    dsLogin = new DataSet();
                    da.Fill(dsLogin);
                    return dsLogin;
                }
            }
        }
    }
}
