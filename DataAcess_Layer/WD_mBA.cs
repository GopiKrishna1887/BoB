using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using System.Data.SqlClient;
using System.Data;

namespace DataAcess_Layer
{
    public class WD_mBA
    {
        SqlDataAdapter damBA;
        SqlConnection conmBA;
        SqlCommand cmdmBA;
        DataSet dsmBA;

        public WD_mBA()
        {
            damBA = new SqlDataAdapter();
            conmBA = new SqlConnection(System.Configuration.ConfigurationSettings.AppSettings.Get("WDConStr"));
        }



        public DataSet GetWorkersmBAComponents(string AscID)
        {
            dsmBA = new DataSet();
            cmdmBA = new SqlCommand("WD_SP_GET_Workers_mBA_Components", conmBA);
            cmdmBA.CommandType = CommandType.StoredProcedure;

            cmdmBA.Parameters.Add(new SqlParameter("@MODE", SqlDbType.VarChar, 1));
            cmdmBA.Parameters["@MODE"].Value = "R";

            cmdmBA.Parameters.Add(new SqlParameter("@ASS_ID", SqlDbType.VarChar, 10));
            cmdmBA.Parameters["@ASS_ID"].Value = AscID;

            damBA = new SqlDataAdapter();

            damBA.SelectCommand = cmdmBA;
            damBA.Fill(dsmBA);
            return dsmBA;
        }


        public DataSet GetWorkersmBAHistory(string AscID)
        {
            dsmBA = new DataSet();
            cmdmBA = new SqlCommand("GET_BOB_HISTORY", conmBA);
            cmdmBA.CommandType = CommandType.StoredProcedure;

            cmdmBA.Parameters.Add(new SqlParameter("@MODE", SqlDbType.VarChar, 1));
            cmdmBA.Parameters["@MODE"].Value = "R";

            cmdmBA.Parameters.Add(new SqlParameter("@ASS_ID", SqlDbType.VarChar, 10));
            cmdmBA.Parameters["@ASS_ID"].Value = AscID;

            damBA = new SqlDataAdapter();

            damBA.SelectCommand = cmdmBA;
            damBA.Fill(dsmBA);
            return dsmBA;
        }

        public string SetWorkersmBAComponents(string AscID, string salBrkUpDtls)
        {
            dsmBA = new DataSet();
            //cmdmBA = new SqlCommand("SAF_SP_EMP_SALARY_BREAKUP", conmBA);
            cmdmBA = new SqlCommand("WD_SP_GET_Workers_mBA_Components", conmBA);
            cmdmBA.CommandType = CommandType.StoredProcedure;

            cmdmBA.Parameters.Add(new SqlParameter("@MODE", SqlDbType.VarChar, 1));
            cmdmBA.Parameters["@MODE"].Value = "U";

            cmdmBA.Parameters.Add(new SqlParameter("@ASS_ID", SqlDbType.VarChar, 10));
            cmdmBA.Parameters["@ASS_ID"].Value = AscID;

            cmdmBA.Parameters.Add(new SqlParameter("@SXML", SqlDbType.Text));
            cmdmBA.Parameters["@SXML"].Value = salBrkUpDtls;

            damBA = new SqlDataAdapter();

            damBA.SelectCommand = cmdmBA;
            damBA.Fill(dsmBA);
            return dsmBA.Tables[0].Rows[0][0].ToString();
        }
    }
}
