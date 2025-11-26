using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Data.SqlClient;
using System.Data;

namespace DataAcess_Layer
{

    public class DALVisitingCardApplication
    {
        DataSet ds;
        
        public DataSet GetVisitingCardDetails(int userid, string reqIndent, string vcAppXML)
        {
            using (SqlConnection conn = new SqlConnection(System.Configuration.ConfigurationSettings.AppSettings.Get("ConStrForm16")))
            {
                using (SqlDataAdapter da = new SqlDataAdapter("SP_VCApplication", conn))
                {
                    conn.Open();
                    da.SelectCommand.CommandType = CommandType.StoredProcedure;
                    da.SelectCommand.CommandTimeout = 0;

                    da.SelectCommand.Parameters.Add(new SqlParameter("@userid", SqlDbType.Int, 10));
                    da.SelectCommand.Parameters["@userid"].Value = userid;
                    da.SelectCommand.Parameters.Add(new SqlParameter("@requestIndent", SqlDbType.VarChar, 50));
                    da.SelectCommand.Parameters["@requestIndent"].Value = reqIndent;
                    da.SelectCommand.Parameters.Add(new SqlParameter("@vcApplicationXML", SqlDbType.Text));
                    da.SelectCommand.Parameters["@vcApplicationXML"].Value = vcAppXML;

                    ds = new DataSet();
                    da.Fill(ds);
                    return ds;
                }
            }
        }

        public DataSet GetEmployeeDetails(int userid, string reqIndent, string vcAppXML)
        {
            using (SqlConnection conn = new SqlConnection(System.Configuration.ConfigurationSettings.AppSettings.Get("ConStrForm16")))
            {
                using (SqlDataAdapter da = new SqlDataAdapter("SP_VCApplication", conn))
                {
                    conn.Open();
                    da.SelectCommand.CommandType = CommandType.StoredProcedure;
                    da.SelectCommand.CommandTimeout = 0;

                    da.SelectCommand.Parameters.Add(new SqlParameter("@userid", SqlDbType.Int, 10));
                    da.SelectCommand.Parameters["@userid"].Value = userid;
                    da.SelectCommand.Parameters.Add(new SqlParameter("@requestIndent", SqlDbType.VarChar, 50));
                    da.SelectCommand.Parameters["@requestIndent"].Value = reqIndent;
                    da.SelectCommand.Parameters.Add(new SqlParameter("@vcApplicationXML", SqlDbType.Text));
                    da.SelectCommand.Parameters["@vcApplicationXML"].Value = vcAppXML;

                    ds = new DataSet();
                    da.Fill(ds);
                    return ds;
                }
            }
        }

        public string UpdateVisitingDetails(int userid, string reqIndent, string vcAppXML)
        {
            string result = string.Empty;
            using (SqlConnection conn = new SqlConnection(System.Configuration.ConfigurationSettings.AppSettings.Get("ConStrForm16")))
            {
                using (SqlCommand cmd = new SqlCommand("SP_VCApplication", conn))
                {
                    conn.Open();
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.CommandTimeout = 0;

                    cmd.Parameters.Add(new SqlParameter("@userid", SqlDbType.Int, 10));
                    cmd.Parameters["@userid"].Value = userid;
                    cmd.Parameters.Add(new SqlParameter("@requestIndent", SqlDbType.VarChar, 50));
                    cmd.Parameters["@requestIndent"].Value = reqIndent;
                    cmd.Parameters.Add(new SqlParameter("@vcApplicationXML", SqlDbType.Text));
                    cmd.Parameters["@vcApplicationXML"].Value = vcAppXML;
                    result = Convert.ToString(cmd.ExecuteScalar());
                    return result;
                }
            }
        }
    }
}
