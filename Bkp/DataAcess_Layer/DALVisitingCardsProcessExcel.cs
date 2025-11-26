using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Data.SqlClient;
using System.Data;

namespace DataAcess_Layer
{
    public class DALVisitingCardsProcessExcel
    {
        DataSet ds;

        public DataSet GetExcelData(int userid, string excelXML)
        {
            using (SqlConnection conn = new SqlConnection(System.Configuration.ConfigurationSettings.AppSettings.Get("ConStrForm16")))
            {
                using (SqlDataAdapter da = new SqlDataAdapter("SP_VCExcel", conn))
                {
                    conn.Open();
                    da.SelectCommand.CommandType = CommandType.StoredProcedure;
                    da.SelectCommand.CommandTimeout = 0;

                    da.SelectCommand.Parameters.Add(new SqlParameter("@userid", SqlDbType.Int, 10));
                    da.SelectCommand.Parameters["@userid"].Value = userid;
                   
                    da.SelectCommand.Parameters.Add(new SqlParameter("@vcExcelXML", SqlDbType.Text));
                    da.SelectCommand.Parameters["@vcExcelXML"].Value = excelXML;
                    ds = new DataSet();
                    da.Fill(ds);
                    return ds;
                }
            }
        }
    }
}
