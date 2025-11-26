using System;
using System.Collections.Generic;
using System.Text;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

namespace DataAcess_Layer
{
    public class Associate_SearchDA
    {
         #region PUBLIC DECLARATIONS
        public SqlDataAdapter daAssocSearch;
        public SqlCommand cmdAssocSearch;
        public SqlConnection connAssocSearch;
        #endregion

        #region DECLARATIONS        
        DataSet dsAssocSearch;
        #endregion

        public Associate_SearchDA()
        {
            daAssocSearch = new SqlDataAdapter();
            connAssocSearch = new SqlConnection(ConfigurationSettings.AppSettings["ConStrForm16"]);
         
        }


        public DataSet GetAssociatesDA(string Mode,string Vert,string Loc,
                                       string Dept,string Assoc)
        
        {
            dsAssocSearch = new DataSet();
            cmdAssocSearch = new SqlCommand("HR_SP_ASSOC_SEARCH", connAssocSearch);
            cmdAssocSearch.CommandTimeout = 90;
            cmdAssocSearch.CommandType = CommandType.StoredProcedure;

            cmdAssocSearch.Parameters.Add(new SqlParameter("@MODE", SqlDbType.VarChar, 50));
            cmdAssocSearch.Parameters["@MODE"].Value = Mode;

            cmdAssocSearch.Parameters.Add(new SqlParameter("@VERT", SqlDbType.VarChar, 50));
            cmdAssocSearch.Parameters["@VERT"].Value = Vert;

            cmdAssocSearch.Parameters.Add(new SqlParameter("@LOC", SqlDbType.VarChar, 50));
            cmdAssocSearch.Parameters["@LOC"].Value = Loc;

            cmdAssocSearch.Parameters.Add(new SqlParameter("@DEPT", SqlDbType.VarChar, 50));
            cmdAssocSearch.Parameters["@DEPT"].Value = Dept;


            cmdAssocSearch.Parameters.Add(new SqlParameter("@ASSOC", SqlDbType.VarChar, 50));
            cmdAssocSearch.Parameters["@ASSOC"].Value = Assoc;

            daAssocSearch = new SqlDataAdapter();
            daAssocSearch.SelectCommand = cmdAssocSearch;
            daAssocSearch.Fill(dsAssocSearch);
            return dsAssocSearch;        
        
        }
        public DataSet GetWAssociatesDA(string Mode, string Vert, string Loc,
                                       string Dept, string Assoc,int SessionId)
        {
            dsAssocSearch = new DataSet();
            cmdAssocSearch = new SqlCommand("HR_SP_WASSOC_SEARCH", connAssocSearch);
            cmdAssocSearch.CommandTimeout = 90;
            cmdAssocSearch.CommandType = CommandType.StoredProcedure;

            cmdAssocSearch.Parameters.Add(new SqlParameter("@MODE", SqlDbType.VarChar, 50));
            cmdAssocSearch.Parameters["@MODE"].Value = Mode;

            cmdAssocSearch.Parameters.Add(new SqlParameter("@VERT", SqlDbType.VarChar, 50));
            cmdAssocSearch.Parameters["@VERT"].Value = Vert;

            cmdAssocSearch.Parameters.Add(new SqlParameter("@LOC", SqlDbType.VarChar, 50));
            cmdAssocSearch.Parameters["@LOC"].Value = Loc;

            cmdAssocSearch.Parameters.Add(new SqlParameter("@DEPT", SqlDbType.VarChar, 50));
            cmdAssocSearch.Parameters["@DEPT"].Value = Dept;


            cmdAssocSearch.Parameters.Add(new SqlParameter("@ASSOC", SqlDbType.VarChar, 50));
            cmdAssocSearch.Parameters["@ASSOC"].Value = Assoc;

            cmdAssocSearch.Parameters.Add(new SqlParameter("@Session", SqlDbType.Int, 50));
            cmdAssocSearch.Parameters["@Session"].Value = SessionId;

            daAssocSearch = new SqlDataAdapter();
            daAssocSearch.SelectCommand = cmdAssocSearch;
            daAssocSearch.Fill(dsAssocSearch);
            return dsAssocSearch;

        }
        //Implemented by Kuppaiah 25th on Jan 2011
        //RETRIVING VERTICALS,DEPARTMENTS AND LOCATIONS
        public DataSet retriveAssociatesDA(string strMode, string strVert, string strLoc,
                                       string strDept, string strAssoc)
        {
            dsAssocSearch = new DataSet();
            cmdAssocSearch = new SqlCommand("HR_SP_ASSOC_SEARCH_MR", connAssocSearch);
            cmdAssocSearch.CommandTimeout = 90;
            cmdAssocSearch.CommandType = CommandType.StoredProcedure;

            cmdAssocSearch.Parameters.Add(new SqlParameter("@MODE", SqlDbType.VarChar, 50));
            cmdAssocSearch.Parameters["@MODE"].Value = strMode;

            cmdAssocSearch.Parameters.Add(new SqlParameter("@VERT", SqlDbType.VarChar, 50));
            cmdAssocSearch.Parameters["@VERT"].Value = strVert;

            cmdAssocSearch.Parameters.Add(new SqlParameter("@LOC", SqlDbType.VarChar, 50));
            cmdAssocSearch.Parameters["@LOC"].Value = strLoc;

            cmdAssocSearch.Parameters.Add(new SqlParameter("@DEPT", SqlDbType.VarChar, 50));
            cmdAssocSearch.Parameters["@DEPT"].Value = strDept;


            cmdAssocSearch.Parameters.Add(new SqlParameter("@ASSOC", SqlDbType.VarChar, 50));
            cmdAssocSearch.Parameters["@ASSOC"].Value = strAssoc;

            daAssocSearch = new SqlDataAdapter();
            daAssocSearch.SelectCommand = cmdAssocSearch;
            daAssocSearch.Fill(dsAssocSearch);
            return dsAssocSearch;

        }
        //Implemented by Kuppaiah 23th on May 2011
        //RETRIVING Company Details
        public DataSet retriveCompanyDtlsDA(string strLoc,string strBank)
        {
            dsAssocSearch  = new DataSet();
            cmdAssocSearch = new SqlCommand("HR_SP_MED_BA_DDL", connAssocSearch);
            cmdAssocSearch.CommandTimeout = 180;
            cmdAssocSearch.CommandType = CommandType.StoredProcedure;
            cmdAssocSearch.Parameters.Add(new SqlParameter("@LOC", SqlDbType.VarChar));
            cmdAssocSearch.Parameters["@LOC"].Value = strLoc;
            cmdAssocSearch.Parameters.Add(new SqlParameter("@BANK", SqlDbType.VarChar));
            cmdAssocSearch.Parameters["@BANK"].Value = strBank;
            daAssocSearch = new SqlDataAdapter();
            daAssocSearch.SelectCommand = cmdAssocSearch;
            daAssocSearch.Fill(dsAssocSearch );
            return dsAssocSearch ;
        }

    }
}
