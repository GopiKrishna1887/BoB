using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Data;
using System.Data.SqlClient;

namespace DataAcess_Layer
{
    public class DALIndentVisitingCards
    {
        DataSet ds;

        public DataSet GetVisitCardsDetails(int userid, string reqIndent, string vcid, string indentXML)
        {
            using (SqlConnection conn = new SqlConnection(System.Configuration.ConfigurationSettings.AppSettings.Get("ConStrForm16")))
            {
                using (SqlDataAdapter da = new SqlDataAdapter("SP_Indent_VisitingCards", conn))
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
                    da.SelectCommand.Parameters.Add(new SqlParameter("@indentXML", SqlDbType.Text));
                    da.SelectCommand.Parameters["@indentXML"].Value = indentXML;

                    ds = new DataSet();
                    da.Fill(ds);
                    return ds;
                }
            }
        }
    }
}
