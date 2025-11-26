#region NAMESPACES
using System;
using System.Data;
using System.Data.SqlClient;
using System.Collections.Generic;
using System.Text;
using DataAcess_Layer;
#endregion

namespace Business_Layer
{
   public class Appraisal_Home_BF
    {
       public DataSet getFormNamesAndLinksBF(long SessionId)
       {
           Appraisal_Home_DA objApprHome = new Appraisal_Home_DA();
           return objApprHome.getFormNamesAndLinksDA(SessionId);
       }
    }
}
