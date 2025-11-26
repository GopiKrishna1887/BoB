using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using DataAcess_Layer;
using System.Data;

namespace Business_Layer
{
    public class BLIndentVisitingCards
    {
        DALIndentVisitingCards objSQL = new DALIndentVisitingCards();
        public DataSet GetVisitCardsDetails(int userid, string reqIndent, string vcid, string indentXML)
        {
            return objSQL.GetVisitCardsDetails(userid, reqIndent,vcid, indentXML);
        }
    }
}
