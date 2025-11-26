using System;
using System.Collections.Generic;
using System.Text;
using System.Data.SqlClient;
using System.Data;

namespace DataAcess_Layer
{
    public class SAF_Med_LTA_Prefer_DA
    {
        SqlDataAdapter DaMedLTA;
        SqlConnection connMedLTA;
        SqlCommand cmdMedLTA;
        DataSet dsRes;

        public SAF_Med_LTA_Prefer_DA()
        {
            DaMedLTA = new SqlDataAdapter();
            connMedLTA = new SqlConnection(System.Configuration.ConfigurationSettings.AppSettings.Get("ConStr"));
        }
       
        public DataSet GetAscSalDtlsDA(string AscID)
        {
            dsRes = new DataSet();
            //cmdMedLTA = new SqlCommand("SAF_SP_EMP_SALARY_BREAKUP", connMedLTA);
            cmdMedLTA = new SqlCommand("SAF_SP_EMP_SALARY_BREAKUP", connMedLTA);
            cmdMedLTA.CommandType = CommandType.StoredProcedure;

            cmdMedLTA.Parameters.Add(new SqlParameter("@MODE", SqlDbType.VarChar, 1));
            cmdMedLTA.Parameters["@MODE"].Value = "R";

            cmdMedLTA.Parameters.Add(new SqlParameter("@ASS_ID", SqlDbType.VarChar, 10));
            cmdMedLTA.Parameters["@ASS_ID"].Value = AscID;

            DaMedLTA = new SqlDataAdapter();

            DaMedLTA.SelectCommand = cmdMedLTA;
            DaMedLTA.Fill(dsRes);
            return dsRes;
        }

        public string UpdateSalBrkUpDtlsDA(string AscID,string salBrkUpDtls)
        {
            dsRes = new DataSet();
            //cmdMedLTA = new SqlCommand("SAF_SP_EMP_SALARY_BREAKUP", connMedLTA);
            cmdMedLTA = new SqlCommand("SAF_SP_EMP_SALARY_BREAKUP", connMedLTA);
            cmdMedLTA.CommandType = CommandType.StoredProcedure;

            cmdMedLTA.Parameters.Add(new SqlParameter("@MODE", SqlDbType.VarChar, 1));
            cmdMedLTA.Parameters["@MODE"].Value = "U";

            cmdMedLTA.Parameters.Add(new SqlParameter("@ASS_ID", SqlDbType.VarChar, 10));
            cmdMedLTA.Parameters["@ASS_ID"].Value = AscID;

            cmdMedLTA.Parameters.Add(new SqlParameter("@SXML", SqlDbType.Text));
            cmdMedLTA.Parameters["@SXML"].Value = salBrkUpDtls;

            DaMedLTA = new SqlDataAdapter();

            DaMedLTA.SelectCommand = cmdMedLTA;
            DaMedLTA.Fill(dsRes);
            return dsRes.Tables[0].Rows[0][0].ToString();            
        }

    }
}
