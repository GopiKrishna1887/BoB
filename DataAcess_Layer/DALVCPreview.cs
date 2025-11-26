using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Data.SqlClient;
using System.Data;

namespace DataAcess_Layer
{
    public class DALVCPreview
    {
        DataSet ds;


        public DataSet GetOfcAddress(int userid, string reqIndent, string vcid)
        {
            using (SqlConnection conn = new SqlConnection(System.Configuration.ConfigurationSettings.AppSettings.Get("ConStrForm16")))
            {
                using (SqlDataAdapter da = new SqlDataAdapter("SP_VCPreview", conn))
                {
                    conn.Open();
                    da.SelectCommand.CommandType = CommandType.StoredProcedure;
                    da.SelectCommand.CommandTimeout = 0;

                    da.SelectCommand.Parameters.Add(new SqlParameter("@userid", SqlDbType.Int, 10));
                    da.SelectCommand.Parameters["@userid"].Value = userid;
                    da.SelectCommand.Parameters.Add(new SqlParameter("@requestIndent", SqlDbType.VarChar, 50));
                    da.SelectCommand.Parameters["@requestIndent"].Value = reqIndent;
                    da.SelectCommand.Parameters.Add(new SqlParameter("@vcid", SqlDbType.VarChar, 10));
                    da.SelectCommand.Parameters["@vcid"].Value = vcid;
                  
                    ds = new DataSet();
                    da.Fill(ds);
                    return ds;
                }
            }
        }

        public DataSet GetCardPreviewDetails(int userid, string reqIndent, string vcid)
        {
            using (SqlConnection conn = new SqlConnection(System.Configuration.ConfigurationSettings.AppSettings.Get("ConStrForm16")))
            {
                using (SqlDataAdapter da = new SqlDataAdapter("SP_VCPreview", conn))
                {
                    conn.Open();
                    da.SelectCommand.CommandType = CommandType.StoredProcedure;
                    da.SelectCommand.CommandTimeout = 0;
                   
                    da.SelectCommand.Parameters.Add(new SqlParameter("@userid", SqlDbType.Int, 10));
                    da.SelectCommand.Parameters["@userid"].Value = userid;
                    da.SelectCommand.Parameters.Add(new SqlParameter("@requestIndent", SqlDbType.VarChar, 50));
                    da.SelectCommand.Parameters["@requestIndent"].Value = reqIndent;
                    da.SelectCommand.Parameters.Add(new SqlParameter("@vcid", SqlDbType.VarChar, 10));
                    da.SelectCommand.Parameters["@vcid"].Value = string.Empty;
                   
                    ds = new DataSet();
                    da.Fill(ds);
                    return ds;
                }
            }
        }
    }
}
