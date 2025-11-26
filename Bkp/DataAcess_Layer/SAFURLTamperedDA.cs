using System;
using System.Collections.Generic;
using System.Text;
using System.Data.SqlClient;
using System.Data;

namespace DataAcess_Layer
{
     
   public class SAFURLTamperedDA
    {
       SqlCommand cmdURLTamp;
       SqlConnection connURLTamp;
       SqlDataAdapter daURLTamp;
       DataTable dtTemp;

       public SAFURLTamperedDA()
       {
           connURLTamp = new SqlConnection(System.Configuration.ConfigurationSettings.AppSettings.Get("ConStr"));
       }

       public DataTable InsertURLTamprdDtlsDA( string mode,string ascID, string URLBrowsed)
       {
           dtTemp = new DataTable();
           daURLTamp = new SqlDataAdapter();

           cmdURLTamp = new SqlCommand("SAF_SP_URL_TAMPERED_DTLS", connURLTamp);
           cmdURLTamp.CommandType = CommandType.StoredProcedure;

           cmdURLTamp.Parameters.Add(new SqlParameter("@MODE", SqlDbType.VarChar, 1));
           cmdURLTamp.Parameters["@MODE"].Value = mode;

           cmdURLTamp.Parameters.Add(new SqlParameter("@UID", SqlDbType.VarChar));
           cmdURLTamp.Parameters["@UID"].Value = ascID;
         
           cmdURLTamp.Parameters.Add(new SqlParameter("@URL_BROWSED", SqlDbType.NVarChar));
           cmdURLTamp.Parameters["@URL_BROWSED"].Value = URLBrowsed;

           daURLTamp.SelectCommand = cmdURLTamp;
           daURLTamp.Fill(dtTemp);
           return dtTemp;
       }
    }
}
