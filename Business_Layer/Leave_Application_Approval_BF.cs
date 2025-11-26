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
   public class Leave_Application_Approval_BF
    {
        #region CREATING AN INSTANCE OF DA CLASS
        Leave_Application_Approval_DA objLeaveApproval;
        #endregion

        #region CONNECTING TO DA LAYER FOR RETREIVING RECORDS
        public DataSet getGridValsBF(string Mode, Int32 SessionId, Int32 RefNo, string LeaveCode, 
                                     Int16 LeaveYear,string LeaveDate, string DetailXml,
                                     string LvStartDate, Int32 Empno, string Remarks, Int32 FrwdAuthority)
        {
            objLeaveApproval = new Leave_Application_Approval_DA();
            return objLeaveApproval.getGridValsDA(Mode, SessionId, RefNo, LeaveCode, LeaveYear, LeaveDate,
                                                  DetailXml, LvStartDate, Empno, Remarks,FrwdAuthority);
        }
        #endregion

        #region CONNECTING TO DA LAYER FOR DIRECT LEAVE APPROVAL
       public string ProcessLeaveBF(string Mode, Int32 SessionId, Int32 RefNo, string LeaveCode, 
                                      Int16 LeaveYear,string LeaveDate, string DetailXml, 
                                      string LvStartDate, Int32 Empno, string Remarks,Int32? FrwdAuthority)
        {
            objLeaveApproval = new Leave_Application_Approval_DA();
            return objLeaveApproval.ProcessLeaveDA(Mode, SessionId, RefNo, LeaveCode, LeaveYear, LeaveDate,
                                                    DetailXml, LvStartDate, Empno, Remarks,FrwdAuthority);
        }
        #endregion

       #region CONNECTING TO DA LAYER FOR RETREIVING DUMMY RECORDS FOR SENDING XML
       public DataTable getDummyBF(string Mode, Int32 SessionId, Int32 RefNo, string LeaveCode,
                                   Int16 LeaveYear, string LeaveDate, string DetailXml,
                                   string LvStartDate, Int32 Empno, string Remarks, Int32 FrwdAuthority)
       {
           objLeaveApproval = new Leave_Application_Approval_DA();
           return objLeaveApproval.getDummyDA(Mode, SessionId, RefNo, LeaveCode, LeaveYear, LeaveDate,
                                              DetailXml, LvStartDate, Empno, Remarks, FrwdAuthority);
       }
       #endregion
    }
}
