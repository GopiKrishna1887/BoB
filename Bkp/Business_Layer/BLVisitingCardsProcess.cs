using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using DataAcess_Layer;
using System.Data;

namespace Business_Layer
{
    public class BLVisitingCardsProcess
    {
        DALVisitingCardsProcess objSQL = new DALVisitingCardsProcess();

        public DataSet GetFunctMaster(int userid, string reqIndent, string vcid, string indentXML)
        {
            return objSQL.GetFunctMaster(userid, reqIndent, vcid, indentXML);
        }

        public DataSet GetLocationDetails(int userid, string reqIndent, string vcid, string indentXML)
        {
            return objSQL.GetLocationDetails(userid, reqIndent, vcid, indentXML);
        }

        public DataSet GetDepartmentDetails(int userid, string reqIndent, string vcid, string indentXML)
        {
            return objSQL.GetDepartmentDetails(userid, reqIndent, vcid, indentXML);
        }

        public string UpdateVisitIssueServPrint(int userid, string reqIndent, string vcid, string indentXML)
        {
            return objSQL.UpdateVisitIssueServPrint(userid, reqIndent, vcid, indentXML);
        }
        public DataSet GetVisitingCard(int userid, string reqIndent, string vcid, string indentXML)
        {
            return objSQL.GetVisitingCard(userid, reqIndent, vcid, indentXML);
        }
    }
}
