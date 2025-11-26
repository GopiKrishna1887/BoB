using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using DataAcess_Layer;
using System.Data;

namespace Business_Layer
{
    public class BLIndentVisitingCardsNewIndent
    {
        DALIndentVisitingCardsNewIndent objSQL = new DALIndentVisitingCardsNewIndent();

        public DataSet GetEmpMaster(int userid, string reqIndent, string vcid, string indentXML)
        {
            return objSQL.GetEmpMaster(userid, reqIndent, vcid, indentXML);
        }

        public string UpdateLocationDetails(int userid, string reqIndent, string vcid, string indentXML)
        {
            return objSQL.UpdateLocationDetails(userid, reqIndent, vcid, indentXML);
        }

        public DataSet GetLocationDetails(int userid, string reqIndent, string vcid, string indentXML)
        {
            return objSQL.GetLocationDetails(userid, reqIndent, vcid, indentXML);
        }

        public string UpdateEmpDetails(int userid, string reqIndent, string vcid, string indentXML)//string offTelNo, string phnDirect, string phnExtn, string phone, string faxNo, string mobile, string disMobile)
        {
            return objSQL.UpdateEmpDetails(userid, reqIndent, vcid, indentXML);
        }

        public string insertVisitCardDetails(int userid, string reqIndent, string vcid, string indentXML)// string remarks, string quantity, string address)
        {
            return objSQL.insertVisitCardDetails(userid, reqIndent, vcid, indentXML);
        }

        public DataSet GetVistCardforVCID(int userid, string reqIndent, string vcid, string indentXML)
        {
            return objSQL.GetVistCardforVCID(userid, reqIndent, vcid, indentXML);
        }

        public string updateVisitingCardDtls(int userid, string reqIndent, string vcid, string indentXML)
        {
            return objSQL.updateVisitingCardDtls(userid, reqIndent, vcid, indentXML);
        }

        public DataSet GetOfcAddDetails(int userid, string reqIndent, string vcid, string indentXML)//string location)
        {
            return objSQL.GetOfcAddDetails(userid, reqIndent, vcid, indentXML);
        }

        public string UpdateCancelStatus(int userid, string reqIndent, string vcid, string indentXML)
        {
            return objSQL.UpdateCancelStatus(userid, reqIndent, vcid, indentXML);
        }

    }
}
