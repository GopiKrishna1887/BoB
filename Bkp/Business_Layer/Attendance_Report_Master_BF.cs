#region NAMESPACES
using System;
using System.Collections.Generic;
using System.Text;
using System.Data;
using System.Data.SqlClient;
using DataAcess_Layer;
#endregion

namespace Business_Layer
{
  public  class Attendance_Report_Master_BF
    {
        #region CREATING AN INSTANCE OF DA CLASS
        Attendance_Report_Master_DA objAttnRpt;
        #endregion

        #region CONNECTING TO DA LAYER FOR RETREIVING ATTENDANCE REPORT
        public DataSet retvRecordsBF(string Mode, Int32 SessionId, string SelectedMonth, Int16 SelectedYear,Int32 EmpNo)
        {
            objAttnRpt = new Attendance_Report_Master_DA();
            return objAttnRpt.retvRecordsDA(Mode, SessionId, SelectedMonth, SelectedYear,EmpNo);
        }
        #endregion

        #region CONNECTING TO DA LAYER FOR DESIG CHECK
      public DataSet desgCheckBF(string Mode, Int32 SessionId, string SelectedMonth, Int16 SelectedYear, Int32 EmpNo)
      {
          objAttnRpt = new Attendance_Report_Master_DA();
          return objAttnRpt.desgCheckDA(Mode, SessionId, SelectedMonth, SelectedYear, EmpNo);
      }
      #endregion
    }
}
