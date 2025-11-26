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
   public class Attendance_Report_BF
    {
       #region CREATING AN INSTANCE OF DA CLASS
       Attendance_Report_DA objAttnRpt;
       #endregion

       #region CONNECTING TO DA LAYER FOR RETREIVING ATTENDANCE REPORT 
       public DataSet retvRecordsBF(string Mode, Int32 SessionId, string SelectedMonth, Int16 SelectedYear)
       {
           objAttnRpt = new Attendance_Report_DA();
           return objAttnRpt.retvRecordsDA(Mode, SessionId, SelectedMonth, SelectedYear);
       }
       #endregion
       //#region CONNECTING TO DA LAYER FOR RETREIVING ATTENDANCE REPORT WITH TIMESHEET HOURS AND SWIPE ELIGIBLE
       //public DataSet retvAttendanceWithTSMRecordsBF(string Mode, Int32 SessionId, string SelectedMonth, Int16 SelectedYear)
       //{
       //    objAttnRpt = new Attendance_Report_DA();
       //    return objAttnRpt.retvAttendanceWithTSMRecordsDA(Mode, SessionId, SelectedMonth, SelectedYear);
       //}
       //#endregion
    }
}
