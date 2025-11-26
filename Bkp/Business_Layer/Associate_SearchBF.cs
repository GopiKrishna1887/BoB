using System;
using System.Collections.Generic;
using System.Text;
using System.Data;
using System.Data.SqlClient;
using DataAcess_Layer;

namespace Business_Layer
{      
    public class Associate_SearchBF
    {
        Associate_SearchDA objAssocSearchBF;

        public DataSet GetAssociatesBF(string Mode,string Vert,string Loc,string Dept,string Assoc)
        {
            objAssocSearchBF = new Associate_SearchDA();
            return objAssocSearchBF.GetAssociatesDA(Mode, Vert, Loc, Dept, Assoc);      
        
        }
        public DataSet GetWAssociatesBF(string Mode, string Vert, string Loc, string Dept, string Assoc,int SessionId)
        {
            objAssocSearchBF = new Associate_SearchDA();
            return objAssocSearchBF.GetWAssociatesDA(Mode, Vert, Loc, Dept, Assoc, SessionId);

        }
        //Implemented by Kuppaiah 25th Jan 2011
        //RETRIVING VERTICALS,DEPARTMENTS AND LOCATIONS
        public DataSet retriveAssociatesBF(string strMode, string strVert, string strLoc, string strDept, string strAssoc)
        {
            objAssocSearchBF = new Associate_SearchDA();
            return objAssocSearchBF.retriveAssociatesDA(strMode, strVert, strLoc, strDept, strAssoc);

        }
        //Implemented by Kuppaiah 23th May 2011
        //RETRIVING Company Details
        public DataSet retriveCompanyDtlsBF(string strLoc, string strBank)
        {
            objAssocSearchBF = new Associate_SearchDA();
            return objAssocSearchBF.retriveCompanyDtlsDA(strLoc,strBank);

        }
    }
}
