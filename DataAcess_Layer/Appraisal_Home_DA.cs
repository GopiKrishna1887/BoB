#region NAMESPACES
using System;
using System.Data;
using System.Data.SqlClient;
using System.Collections.Generic;
using System.Text;
#endregion

namespace DataAcess_Layer
{
   public class Appraisal_Home_DA
    {
       private SqlCommand cmdApprHome;
       private SqlConnection connApprHome;
       private SqlDataAdapter daApprHome;

       public Appraisal_Home_DA()
       {
           daApprHome = new SqlDataAdapter();
           connApprHome = new SqlConnection(System.Configuration.ConfigurationSettings.AppSettings.Get("ConStr"));
       }
       #region GETTING FORM NAMES & LINKS BASED ON LOGIN PREVILEGE
       public DataSet getFormNamesAndLinksDA(long SessionId)
       {
           DataSet dsApprHome = new DataSet();
           cmdApprHome = new SqlCommand("SAF_APPRAISAL_HOMEPAGE_LINK_RETRIEVAL", connApprHome);
           cmdApprHome.CommandType = CommandType.StoredProcedure;
           cmdApprHome.Parameters.Add(new SqlParameter("@SessionId", SqlDbType.BigInt));
           cmdApprHome.Parameters["@SessionId"].Value = SessionId;
           daApprHome = new SqlDataAdapter();
           daApprHome.SelectCommand = cmdApprHome;
           daApprHome.Fill(dsApprHome);
           return dsApprHome;
       }
       #endregion

       
    }
}
