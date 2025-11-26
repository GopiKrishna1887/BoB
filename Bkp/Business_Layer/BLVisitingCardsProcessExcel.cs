using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using DataAcess_Layer;
using System.Data;

namespace Business_Layer
{
   public class BLVisitingCardsProcessExcel
    {
        DALVisitingCardsProcessExcel objSQL = new DALVisitingCardsProcessExcel();

        public DataSet GetExcelData(int userid, string excelXML)
        {
            return objSQL.GetExcelData(userid, excelXML);
        }

    }
}
