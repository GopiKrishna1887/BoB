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
    public class e_card_2016_DA
    {
        #region  DECLARATIONS
        public SqlDataAdapter daDbaseGateway;
        public SqlCommand cmdEcard;
        public SqlConnection connEcard;
        DataSet dsEcard;
        #endregion

        public e_card_2016_DA()
        {
            daDbaseGateway = new SqlDataAdapter();
            connEcard = new SqlConnection(ConfigurationSettings.AppSettings["ConStrForm16"]);
        }

        #region RETRIEVING Mediclaim Ecard Data
        public DataSet getEmpMedData(string userid, string requestQuery)
        {
            dsEcard = new DataSet();
            cmdEcard = new SqlCommand("SP_Mediclaim_Ecard", connEcard);
            cmdEcard.CommandTimeout = 180;
            cmdEcard.CommandType = CommandType.StoredProcedure;
            cmdEcard.Parameters.Add(new SqlParameter("@userid", SqlDbType.VarChar, 50));
            cmdEcard.Parameters["@userid"].Value = userid;
            cmdEcard.Parameters.Add(new SqlParameter("@requestQuery", SqlDbType.VarChar, 50));
            cmdEcard.Parameters["@requestQuery"].Value = requestQuery;

            daDbaseGateway = new SqlDataAdapter();
            daDbaseGateway.SelectCommand = cmdEcard;
            daDbaseGateway.Fill(dsEcard);
            return dsEcard;
        }
        #endregion


        #region Updating MEDICAL_INSURANCE Accessed Date
        public string updateMedAccessData(string userid, string requestQuery)
        {
            cmdEcard = new SqlCommand("SP_Mediclaim_Ecard", connEcard);
            cmdEcard.CommandTimeout = 180;
            cmdEcard.CommandType = CommandType.StoredProcedure;
            cmdEcard.Parameters.Add(new SqlParameter("@userid", SqlDbType.VarChar, 50));
            cmdEcard.Parameters["@userid"].Value = userid;
            cmdEcard.Parameters.Add(new SqlParameter("@requestQuery", SqlDbType.VarChar, 50));
            cmdEcard.Parameters["@requestQuery"].Value = requestQuery;
            cmdEcard.Connection.Open();
            cmdEcard.ExecuteNonQuery();
            return cmdEcard.ToString();
        }

        #endregion
    }
}
