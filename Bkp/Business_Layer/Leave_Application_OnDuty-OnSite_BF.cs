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
   public class Leave_Application_OnDuty_OnSite_BF
    {
        #region CREATING AN INSTANCE OF DA CLASS
        Leave_Application_OnDuty_OnSite_DA objLvApplication;
        
        #endregion

        #region CONNECTING TO DA LAYER FOR RETREIVING DROPDOWN VALUES
        public DataSet retvDropdownvaluesBF(string Mode, Int32 SessionId, string LeaveType, string FromDate,
                                            string ToDate, string Purpose,string Address,
                                            Int32 ReportTo, Int16 LeaveDays, string LeaveDatesXML)
        {
            objLvApplication = new Leave_Application_OnDuty_OnSite_DA();
            return objLvApplication.retvDropdownvaluesDA(Mode, SessionId, LeaveType, FromDate, ToDate,
                                                         Purpose,Address,ReportTo,
                                                         LeaveDays, LeaveDatesXML);
        }
        #endregion

       #region CONNECTING TO DA LAYER FOR RETREIVING DROPDOWN VALUES_SELF
       public DataSet retvselfDropdownvaluesBF(string Mode, Int32 SessionId, string LeaveType, string FromDate,
                                           string ToDate, string Purpose, string Address,
                                           Int32 ReportTo, Int16 LeaveDays, string LeaveDatesXML)
       {
           objLvApplication = new Leave_Application_OnDuty_OnSite_DA();
           return objLvApplication.retvselfDropdownvaluesDA(Mode, SessionId, LeaveType, FromDate, ToDate,
                                                        Purpose, Address, ReportTo,
                                                        LeaveDays, LeaveDatesXML);
       }
       #endregion



        #region CONNECTING TO DA LAYER FOR INSERTING LEAVE APPLICATION
        public string insLeaveappBF(string Mode, Int32 SessionId, string LeaveType, string FromDate,
                                    string ToDate, string Purpose,string Address,
                                    Int32 ReportTo, double LeaveDays, string LeaveDatesXML)
        {
            objLvApplication = new Leave_Application_OnDuty_OnSite_DA();
            return objLvApplication.insLeaveappDA(Mode, SessionId, LeaveType, FromDate, ToDate,
                                                  Purpose,Address,
                                                  ReportTo, LeaveDays, LeaveDatesXML);
        }
        #endregion

       #region CONNECTING TO DA LAYER FOR INSERTING LEAVE APPLICATION_SELF
       public string insselfLeaveappBF(string Mode, Int32 SessionId, string LeaveType, string FromDate,
                                   string ToDate, string Purpose, string Address,
                                   Int32 ReportTo, double LeaveDays, string LeaveDatesXML)
       {
           objLvApplication = new Leave_Application_OnDuty_OnSite_DA();
           return objLvApplication.insselfLeaveappDA(Mode, SessionId, LeaveType, FromDate, ToDate,
                                                 Purpose, Address,
                                                 ReportTo, LeaveDays, LeaveDatesXML);
       }
       #endregion

        #region CONNECTING TO DA LAYER FOR RETRIEVING DURATION
        public DataSet retvDurationBF(string FromDate, string ToDate, Int32 SessionId,
                                      string LeaveType, string HalfDay)
        {
            objLvApplication = new Leave_Application_OnDuty_OnSite_DA();
            return objLvApplication.retvDurationDA(FromDate, ToDate, SessionId, LeaveType,
                                                   string.Empty);
        }
        #endregion

        #region CONNECTING TO DA LAYER FOR VALIDATING LEAVE DATES
        public DataSet validateLvDatesBF(string Mode, Int32 SessionId, string LeaveType, string FromDate,
                                         string ToDate, string Purpose, string Address,
                                         Int32 ReportTo, double LeaveDays, string LeaveDatesXML)
        {
            objLvApplication = new Leave_Application_OnDuty_OnSite_DA();
            return objLvApplication.validateLvDatesDA(Mode, SessionId, LeaveType, FromDate, ToDate,
                                                      Purpose,Address,ReportTo, LeaveDays, LeaveDatesXML);
        }
        #endregion

       #region CONNECTING TO DA LAYER FOR VALIDATING LEAVE DATES_SELF
       public DataSet validateselfLvDatesBF(string Mode, Int32 SessionId, string LeaveType, string FromDate,
                                        string ToDate, string Purpose, string Address,
                                        Int32 ReportTo, double LeaveDays, string LeaveDatesXML)
       {
           objLvApplication = new Leave_Application_OnDuty_OnSite_DA();
           return objLvApplication.validateselfLvDatesDA(Mode, SessionId, LeaveType, FromDate, ToDate,
                                                     Purpose, Address, ReportTo, LeaveDays, LeaveDatesXML);
       }
       #endregion
   }
}
