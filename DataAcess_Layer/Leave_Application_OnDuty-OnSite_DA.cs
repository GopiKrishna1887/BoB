#region NAMESPACES
using System;
using System.Collections.Generic;
using System.Text;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
#endregion

namespace DataAcess_Layer
{
    public class Leave_Application_OnDuty_OnSite_DA : IDisposable
    {
        #region PUBLIC DECLARATIONS
        public SqlDataAdapter daDbaseGateway;
        public SqlCommand cmdLvApplication;
        public SqlConnection connLeaveApp;
        #endregion

        #region DECLARATIONS
        DataTable dtLvApplication;
        DataSet dsLvApplication;
        #endregion

        //#region CREATING AN INSTANCE OF 'DATABASE GATEWAY' FOR ESTABLISHING CONNECTION WITH SQL SERVER 2005
        //Database_Gateway objGateway = new Database_Gateway();
        //#endregion

        public Leave_Application_OnDuty_OnSite_DA()
        {
            daDbaseGateway = new SqlDataAdapter();
            connLeaveApp = new SqlConnection(ConfigurationSettings.AppSettings["ConStrForm16"]);
            
        }

        #region RETRIEVING DROPDOWN VALUES
        public DataSet retvDropdownvaluesDA(string Mode, Int32 SessionId, string LeaveType,
                                            string FromDate, string ToDate, string Purpose,
                                            string Address,Int32 ReportTo,
                                            Int16 LeaveDays, string LeaveDatesXML)
        {
            dsLvApplication = new DataSet();
            
            cmdLvApplication = new SqlCommand("HR_SP_LEAVE_APPLICATION_ONDUTY_ONSITE", connLeaveApp);
            cmdLvApplication.CommandTimeout = 180;
            cmdLvApplication.CommandType = CommandType.StoredProcedure;
            cmdLvApplication.Parameters.Add(new SqlParameter("@Mode", SqlDbType.VarChar, 50));
            cmdLvApplication.Parameters["@Mode"].Value = Mode;
            cmdLvApplication.Parameters.Add(new SqlParameter("@SessionId", SqlDbType.Int, 7));
            cmdLvApplication.Parameters["@SessionId"].Value = SessionId;
            cmdLvApplication.Parameters.Add(new SqlParameter("@LeaveType", SqlDbType.Char, 1));
            cmdLvApplication.Parameters["@LeaveType"].Value = LeaveType;
            cmdLvApplication.Parameters.Add(new SqlParameter("@FromDate", SqlDbType.VarChar, 10));
            cmdLvApplication.Parameters["@FromDate"].Value = FromDate;
            cmdLvApplication.Parameters.Add(new SqlParameter("@ToDate", SqlDbType.VarChar, 10));
            cmdLvApplication.Parameters["@ToDate"].Value = ToDate;
            cmdLvApplication.Parameters.Add(new SqlParameter("@Purpose", SqlDbType.VarChar, 100));
            cmdLvApplication.Parameters["@Purpose"].Value = Purpose;
            cmdLvApplication.Parameters.Add(new SqlParameter("@Address", SqlDbType.VarChar, 100));
            cmdLvApplication.Parameters["@Address"].Value = Address;
            cmdLvApplication.Parameters.Add(new SqlParameter("@ReportTo", SqlDbType.Int, 7));
            cmdLvApplication.Parameters["@ReportTo"].Value = ReportTo;
            cmdLvApplication.Parameters.Add(new SqlParameter("@LeaveDays", SqlDbType.Float, 9));
            cmdLvApplication.Parameters["@LeaveDays"].Value = LeaveDays;
            cmdLvApplication.Parameters.Add(new SqlParameter("@LeaveDatesXML", SqlDbType.Text));
            cmdLvApplication.Parameters["@LeaveDatesXML"].Value = LeaveDatesXML;
            daDbaseGateway = new SqlDataAdapter();
            daDbaseGateway.SelectCommand = cmdLvApplication;
            daDbaseGateway.Fill(dsLvApplication);
            return dsLvApplication;
        }
        #endregion


        #region RETRIEVING DROPDOWN VALUES_SELF
        public DataSet retvselfDropdownvaluesDA(string Mode, Int32 SessionId, string LeaveType,
                                            string FromDate, string ToDate, string Purpose,
                                            string Address, Int32 ReportTo,
                                            Int16 LeaveDays, string LeaveDatesXML)
        {
            dsLvApplication = new DataSet();

            cmdLvApplication = new SqlCommand("HR_SP_LEAVE_APPLICATION_ONDUTY_ONSITE_SELF", connLeaveApp);
            cmdLvApplication.CommandTimeout = 180;
            cmdLvApplication.CommandType = CommandType.StoredProcedure;
            cmdLvApplication.Parameters.Add(new SqlParameter("@Mode", SqlDbType.VarChar, 50));
            cmdLvApplication.Parameters["@Mode"].Value = Mode;
            cmdLvApplication.Parameters.Add(new SqlParameter("@SessionId", SqlDbType.Int, 7));
            cmdLvApplication.Parameters["@SessionId"].Value = SessionId;
            cmdLvApplication.Parameters.Add(new SqlParameter("@LeaveType", SqlDbType.Char, 1));
            cmdLvApplication.Parameters["@LeaveType"].Value = LeaveType;
            cmdLvApplication.Parameters.Add(new SqlParameter("@FromDate", SqlDbType.VarChar, 10));
            cmdLvApplication.Parameters["@FromDate"].Value = FromDate;
            cmdLvApplication.Parameters.Add(new SqlParameter("@ToDate", SqlDbType.VarChar, 10));
            cmdLvApplication.Parameters["@ToDate"].Value = ToDate;
            cmdLvApplication.Parameters.Add(new SqlParameter("@Purpose", SqlDbType.VarChar, 100));
            cmdLvApplication.Parameters["@Purpose"].Value = Purpose;
            cmdLvApplication.Parameters.Add(new SqlParameter("@Address", SqlDbType.VarChar, 100));
            cmdLvApplication.Parameters["@Address"].Value = Address;
            cmdLvApplication.Parameters.Add(new SqlParameter("@ReportTo", SqlDbType.Int, 7));
            cmdLvApplication.Parameters["@ReportTo"].Value = ReportTo;
            cmdLvApplication.Parameters.Add(new SqlParameter("@LeaveDays", SqlDbType.Float, 9));
            cmdLvApplication.Parameters["@LeaveDays"].Value = LeaveDays;
            cmdLvApplication.Parameters.Add(new SqlParameter("@LeaveDatesXML", SqlDbType.Text));
            cmdLvApplication.Parameters["@LeaveDatesXML"].Value = LeaveDatesXML;
            daDbaseGateway = new SqlDataAdapter();
            daDbaseGateway.SelectCommand = cmdLvApplication;
            daDbaseGateway.Fill(dsLvApplication);
            return dsLvApplication;
        }
        #endregion


        #region SUBMISSION OF LEAVE APPLICATION
        public string insLeaveappDA(string Mode, Int32 SessionId, string LeaveType, string FromDate,
                                    string ToDate, string Purpose,string Address,
                                    Int32 ReportTo, double LeaveDays, string LeaveDatesXML)
        {
            cmdLvApplication = new SqlCommand("HR_SP_LEAVE_APPLICATION_ONDUTY_TRANSACTION", connLeaveApp);
            cmdLvApplication.CommandTimeout = 180;
            cmdLvApplication.CommandType = CommandType.StoredProcedure;
            cmdLvApplication.Parameters.Add(new SqlParameter("@Mode", SqlDbType.VarChar, 50));
            cmdLvApplication.Parameters["@Mode"].Value = Mode;
            cmdLvApplication.Parameters.Add(new SqlParameter("@SessionId", SqlDbType.Int, 10));
            cmdLvApplication.Parameters["@SessionId"].Value = SessionId;
            cmdLvApplication.Parameters.Add(new SqlParameter("@LeaveType", SqlDbType.Char, 1));
            cmdLvApplication.Parameters["@LeaveType"].Value = LeaveType;
            cmdLvApplication.Parameters.Add(new SqlParameter("@FromDate", SqlDbType.VarChar, 10));
            cmdLvApplication.Parameters["@FromDate"].Value = FromDate;
            cmdLvApplication.Parameters.Add(new SqlParameter("@ToDate", SqlDbType.VarChar, 10));
            cmdLvApplication.Parameters["@ToDate"].Value = ToDate;
            cmdLvApplication.Parameters.Add(new SqlParameter("@Purpose", SqlDbType.VarChar, 100));
            cmdLvApplication.Parameters["@Purpose"].Value = Purpose;
            cmdLvApplication.Parameters.Add(new SqlParameter("@Address", SqlDbType.VarChar, 100));
            cmdLvApplication.Parameters["@Address"].Value = Address;
            cmdLvApplication.Parameters.Add(new SqlParameter("@ReportTo", SqlDbType.Int, 10));
            cmdLvApplication.Parameters["@ReportTo"].Value = ReportTo;
            cmdLvApplication.Parameters.Add(new SqlParameter("@LeaveDays", SqlDbType.Float, 9));
            cmdLvApplication.Parameters["@LeaveDays"].Value = LeaveDays;
            cmdLvApplication.Parameters.Add(new SqlParameter("@LeaveDatesXML", SqlDbType.Text));
            cmdLvApplication.Parameters["@LeaveDatesXML"].Value = LeaveDatesXML;
            cmdLvApplication.Connection.Open();
            cmdLvApplication.ExecuteNonQuery();
            return cmdLvApplication.ToString();
        }

        #endregion


        #region SUBMISSION OF LEAVE APPLICATION_SELF
        public string insselfLeaveappDA(string Mode, Int32 SessionId, string LeaveType, string FromDate,
                                    string ToDate, string Purpose, string Address,
                                    Int32 ReportTo, double LeaveDays, string LeaveDatesXML)
        {
            cmdLvApplication = new SqlCommand("HR_SP_LEAVE_APPLICATION_ONDUTY_TRANSACTION_SELF", connLeaveApp);
            cmdLvApplication.CommandTimeout = 180;
            cmdLvApplication.CommandType = CommandType.StoredProcedure;
            cmdLvApplication.Parameters.Add(new SqlParameter("@Mode", SqlDbType.VarChar, 50));
            cmdLvApplication.Parameters["@Mode"].Value = Mode;
            cmdLvApplication.Parameters.Add(new SqlParameter("@SessionId", SqlDbType.Int, 10));
            cmdLvApplication.Parameters["@SessionId"].Value = SessionId;
            cmdLvApplication.Parameters.Add(new SqlParameter("@LeaveType", SqlDbType.Char, 1));
            cmdLvApplication.Parameters["@LeaveType"].Value = LeaveType;
            cmdLvApplication.Parameters.Add(new SqlParameter("@FromDate", SqlDbType.VarChar, 10));
            cmdLvApplication.Parameters["@FromDate"].Value = FromDate;
            cmdLvApplication.Parameters.Add(new SqlParameter("@ToDate", SqlDbType.VarChar, 10));
            cmdLvApplication.Parameters["@ToDate"].Value = ToDate;
            cmdLvApplication.Parameters.Add(new SqlParameter("@Purpose", SqlDbType.VarChar, 100));
            cmdLvApplication.Parameters["@Purpose"].Value = Purpose;
            cmdLvApplication.Parameters.Add(new SqlParameter("@Address", SqlDbType.VarChar, 100));
            cmdLvApplication.Parameters["@Address"].Value = Address;
            cmdLvApplication.Parameters.Add(new SqlParameter("@ReportTo", SqlDbType.Int, 10));
            cmdLvApplication.Parameters["@ReportTo"].Value = ReportTo;
            cmdLvApplication.Parameters.Add(new SqlParameter("@LeaveDays", SqlDbType.Float, 9));
            cmdLvApplication.Parameters["@LeaveDays"].Value = LeaveDays;
            cmdLvApplication.Parameters.Add(new SqlParameter("@LeaveDatesXML", SqlDbType.Text));
            cmdLvApplication.Parameters["@LeaveDatesXML"].Value = LeaveDatesXML;
            cmdLvApplication.Connection.Open();
            cmdLvApplication.ExecuteNonQuery();
            return cmdLvApplication.ToString();
        }

        #endregion

        #region RETRIEVING DURATION
        public DataSet retvDurationDA(string FromDate, string ToDate, Int32 SessionId,
                                      string LeaveType, string HalfDay)
        {
            dsLvApplication = new DataSet();
            cmdLvApplication = new SqlCommand("HR_SP_LEAVE_DURATION_CALCULATION", connLeaveApp);
            cmdLvApplication.CommandTimeout = 180;
            cmdLvApplication.CommandType = CommandType.StoredProcedure;
            cmdLvApplication.Parameters.Add(new SqlParameter("@StartDate", SqlDbType.VarChar, 10));
            cmdLvApplication.Parameters["@StartDate"].Value = FromDate;
            cmdLvApplication.Parameters.Add(new SqlParameter("@EndDate", SqlDbType.VarChar, 10));
            cmdLvApplication.Parameters["@EndDate"].Value = ToDate;
            cmdLvApplication.Parameters.Add(new SqlParameter("@SessionId", SqlDbType.Int, 7));
            cmdLvApplication.Parameters["@SessionId"].Value = SessionId;
            cmdLvApplication.Parameters.Add(new SqlParameter("@LeaveType", SqlDbType.Char, 1));
            cmdLvApplication.Parameters["@LeaveType"].Value = LeaveType;
            cmdLvApplication.Parameters.Add(new SqlParameter("@HalfDay", SqlDbType.Char, 1));
            cmdLvApplication.Parameters["@HalfDay"].Value = string.Empty;
            daDbaseGateway = new SqlDataAdapter();
            daDbaseGateway.SelectCommand = cmdLvApplication;
            daDbaseGateway.Fill(dsLvApplication);
            return dsLvApplication;
        }
        #endregion

        #region VALIDATING LEAVE DATES
        public DataSet validateLvDatesDA(string Mode, Int32 SessionId, string LeaveType, string FromDate,
                                         string ToDate, string Purpose,string Address,
                                         Int32 ReportTo, double LeaveDays, string LeaveDatesXML)
        {
            dsLvApplication = new DataSet();
            cmdLvApplication = new SqlCommand("HR_SP_LEAVE_APPLICATION_ONDUTY_ONSITE", connLeaveApp);
            cmdLvApplication.CommandTimeout = 180;
            cmdLvApplication.CommandType = CommandType.StoredProcedure;
            cmdLvApplication.Parameters.Add(new SqlParameter("@Mode", SqlDbType.VarChar, 50));
            cmdLvApplication.Parameters["@Mode"].Value = Mode;
            cmdLvApplication.Parameters.Add(new SqlParameter("@SessionId", SqlDbType.Int, 7));
            cmdLvApplication.Parameters["@SessionId"].Value = SessionId;
            cmdLvApplication.Parameters.Add(new SqlParameter("@LeaveType", SqlDbType.Char, 1));
            cmdLvApplication.Parameters["@LeaveType"].Value = LeaveType;
            cmdLvApplication.Parameters.Add(new SqlParameter("@FromDate", SqlDbType.VarChar, 10));
            cmdLvApplication.Parameters["@FromDate"].Value = FromDate;
            cmdLvApplication.Parameters.Add(new SqlParameter("@ToDate", SqlDbType.VarChar, 10));
            cmdLvApplication.Parameters["@ToDate"].Value = ToDate;
            cmdLvApplication.Parameters.Add(new SqlParameter("@Purpose", SqlDbType.VarChar, 100));
            cmdLvApplication.Parameters["@Purpose"].Value = Purpose;
            cmdLvApplication.Parameters.Add(new SqlParameter("@Address", SqlDbType.VarChar, 100));
            cmdLvApplication.Parameters["@Address"].Value = Address;
            cmdLvApplication.Parameters.Add(new SqlParameter("@ReportTo", SqlDbType.Int, 9));
            cmdLvApplication.Parameters["@ReportTo"].Value = ReportTo;
            cmdLvApplication.Parameters.Add(new SqlParameter("@LeaveDays", SqlDbType.Float, 9));
            cmdLvApplication.Parameters["@LeaveDays"].Value = LeaveDays;
            cmdLvApplication.Parameters.Add(new SqlParameter("@LeaveDatesXML", SqlDbType.Text));
            cmdLvApplication.Parameters["@LeaveDatesXML"].Value = LeaveDatesXML;
            daDbaseGateway = new SqlDataAdapter();
            daDbaseGateway.SelectCommand = cmdLvApplication;
            daDbaseGateway.Fill(dsLvApplication);
            return dsLvApplication;
        }
        #endregion

        #region VALIDATING LEAVE DATES_SELF
        public DataSet validateselfLvDatesDA(string Mode, Int32 SessionId, string LeaveType, string FromDate,
                                         string ToDate, string Purpose, string Address,
                                         Int32 ReportTo, double LeaveDays, string LeaveDatesXML)
        {
            dsLvApplication = new DataSet();
            cmdLvApplication = new SqlCommand("HR_SP_LEAVE_APPLICATION_ONDUTY_ONSITE_SELF", connLeaveApp);
            cmdLvApplication.CommandTimeout = 180;
            cmdLvApplication.CommandType = CommandType.StoredProcedure;
            cmdLvApplication.Parameters.Add(new SqlParameter("@Mode", SqlDbType.VarChar, 50));
            cmdLvApplication.Parameters["@Mode"].Value = Mode;
            cmdLvApplication.Parameters.Add(new SqlParameter("@SessionId", SqlDbType.Int, 7));
            cmdLvApplication.Parameters["@SessionId"].Value = SessionId;
            cmdLvApplication.Parameters.Add(new SqlParameter("@LeaveType", SqlDbType.Char, 1));
            cmdLvApplication.Parameters["@LeaveType"].Value = LeaveType;
            cmdLvApplication.Parameters.Add(new SqlParameter("@FromDate", SqlDbType.VarChar, 10));
            cmdLvApplication.Parameters["@FromDate"].Value = FromDate;
            cmdLvApplication.Parameters.Add(new SqlParameter("@ToDate", SqlDbType.VarChar, 10));
            cmdLvApplication.Parameters["@ToDate"].Value = ToDate;
            cmdLvApplication.Parameters.Add(new SqlParameter("@Purpose", SqlDbType.VarChar, 100));
            cmdLvApplication.Parameters["@Purpose"].Value = Purpose;
            cmdLvApplication.Parameters.Add(new SqlParameter("@Address", SqlDbType.VarChar, 100));
            cmdLvApplication.Parameters["@Address"].Value = Address;
            cmdLvApplication.Parameters.Add(new SqlParameter("@ReportTo", SqlDbType.Int, 9));
            cmdLvApplication.Parameters["@ReportTo"].Value = ReportTo;
            cmdLvApplication.Parameters.Add(new SqlParameter("@LeaveDays", SqlDbType.Float, 9));
            cmdLvApplication.Parameters["@LeaveDays"].Value = LeaveDays;
            cmdLvApplication.Parameters.Add(new SqlParameter("@LeaveDatesXML", SqlDbType.Text));
            cmdLvApplication.Parameters["@LeaveDatesXML"].Value = LeaveDatesXML;
            daDbaseGateway = new SqlDataAdapter();
            daDbaseGateway.SelectCommand = cmdLvApplication;
            daDbaseGateway.Fill(dsLvApplication);
            return dsLvApplication;
        }
        #endregion

        /// <summary>
        ///     Dispose of this object's resources.
        /// </summary>
        public void Dispose()
        {
            Dispose(true);
            GC.SuppressFinalize(true); // as a service to those who might inherit from us
        }

        /// <summary>
        ///		Free the instance variables of this object.
        /// </summary>
        protected virtual void Dispose(bool disposing)
        {
            if (!disposing)
                return; // we're being collected, so let the GC take care of this object

            if (daDbaseGateway != null)
            {
                if (daDbaseGateway.SelectCommand != null)
                {
                    if (daDbaseGateway.SelectCommand.Connection != null)
                        daDbaseGateway.SelectCommand.Connection.Dispose();
                    daDbaseGateway.SelectCommand.Dispose();
                }
                daDbaseGateway.Dispose();
                daDbaseGateway = null;
            }
        }
    }
}
