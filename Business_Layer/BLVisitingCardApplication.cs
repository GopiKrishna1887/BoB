using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Data;
using DataAcess_Layer;

namespace Business_Layer
{
    public class BLVisitingCardApplication
    {

        DALVisitingCardApplication objSQL = new DALVisitingCardApplication();

        public DataSet GetVisitingCardDetails(int userid, string reqIndent, string vcAppXML)
        {
            return objSQL.GetVisitingCardDetails(userid, reqIndent, vcAppXML);
        }
        public DataSet GetEmployeeDetails(int userid, string reqIndent, string vcAppXML)
        {
            return objSQL.GetEmployeeDetails(userid, reqIndent, vcAppXML);
        }

        public string UpdateVisitingDetails(int userid, string reqIndent, string vcAppXML)
        {
            return objSQL.UpdateVisitingDetails(userid, reqIndent, vcAppXML);
        }

       

    }
}
