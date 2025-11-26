using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using System.Data;
using System.Data.SqlClient;

namespace DataAcess_Layer
{
    public class Super_AnnuationDA
    {
        public SqlDataAdapter daPfDetails;
        public DataSet dsPFDetails;
        public SqlCommand strCmd;
        public SqlConnection strConn;
        public Super_AnnuationDA()
        {

            daPfDetails = new SqlDataAdapter();
            strConn = new SqlConnection(System.Configuration.ConfigurationSettings.AppSettings.Get("ConStrSuperAnn"));
        }
        public DataSet GETEMPPFDetailsDA(string strEmpno)
        {
            DataSet dsPFDetails = new DataSet();
            strCmd = new SqlCommand("SP_EMPPFMNGDetails", strConn);
            strCmd.CommandType = CommandType.StoredProcedure;
            strCmd.Parameters.Add(new SqlParameter("@Empno", SqlDbType.VarChar));
            strCmd.Parameters["@Empno"].Value = strEmpno;

            daPfDetails.SelectCommand = strCmd;
            //daPfDetails.TableMappings.Add("Table", "Associate");
            daPfDetails.Fill(dsPFDetails);
            return dsPFDetails;
        }
    }
}
