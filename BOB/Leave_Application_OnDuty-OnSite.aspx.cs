#region NAMESPACES

using System;
using System.Data;
using System.Text;
using System.Text.RegularExpressions;
using System.Configuration;
using System.Collections;
using System.Collections.Generic;
using System.Web;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.UI.WebControls.WebParts;
using System.Web.UI.HtmlControls;
using System.Net.Mail;
using System.Data.SqlClient;
using Business_Layer;
using System.Globalization;
using Common_methods;
using System.Drawing.Printing;

#endregion

namespace Leave_Attendance
{
    public partial class Leave_Application_OnDuty_OnSite : System.Web.UI.Page
    {
        //protected void Page_Load(object sender, EventArgs e)
        //{

        //}

        #region DECLARATIONS
        DataSet dsLvApplication;
        DataTable dtReportingAuthList;
        Leave_Application_OnDuty_OnSite_BF objLvApplication;
        Common objComm;
        ErrorLog obj;
        UserDetails ud = new UserDetails();
        #endregion

        #region VARIABLE DECLARATION
        string Insert;
        string Mode;
        string LeaveType;
        string FromDate;
        string ToDate;
        string Purpose;
        string Address;
        Int32 ReportTo;
        Int32 SessionId;
        double LeaveDays;
        string ErrDesc;
        string Script;
        string LeaveDatesXML;
        int ValidCount;
        string ReportingAuthName;
        string strMailTo;
        #endregion

        protected void Page_Load(object sender, EventArgs e)
        {
            //For Getting Session Details
            ud.checkuser();

            #region SESSION HANDLING
            if (Session["UserID"] == null)
            {
                ScriptManager1.Page.Response.Redirect("Session_Expired.aspx", true);
                //Server.Transfer("Session_Expired.aspx");
            }
            #endregion

            #region MUSTER ROLL CHECK FOR TRANSFERRED ASSOCIATE

            if (Session["STATUS"].ToString().ToUpper() == "TRANS")
            {
                try
                {
                    objComm = new Common();
                    string MusterMnth = Session["Muster_Eff_Mnth"].ToString();
                    string[] MusterMnthSplit = MusterMnth.Split('-');
                    string MusterDate = MusterMnthSplit[0].ToString() + "/" + "20" + "/" + MusterMnthSplit[1].ToString();
                    DateTime dt = DateTime.Parse(MusterDate);

                    if (dt <= System.DateTime.Now)
                    {
                        string custMsg = "This is not applicable for you\\n Please refer guidelines for further details.";
                        Page.ClientScript.RegisterStartupScript(this.GetType(), "CloseWindow", "<script language='javascript'>window.alert(" + "\"" + custMsg + "\"" + ");document.location.href ='body.aspx';</script>");
                    }
                    else
                    {
                        hdnLastWorkingDt.Value = objComm.DateFormat(Session["Last_Working_Dt"].ToString(), "DD/MM/YYYY");
                    }
                }
                catch (Exception)
                {
                    string custMsg = "Your status is transferred but your muster effective month is not updated. Please contact HR Online administrator.";
                    Page.ClientScript.RegisterStartupScript(this.GetType(), "CloseWindow", "<script language='javascript'>window.alert(" + "\"" + custMsg + "\"" + ");document.location.href ='body.aspx';</script>");
                }
            }

            #endregion

            if (!IsPostBack)
            {
                bindDropdowns();
            }
        }

        #region VIEWSTATE INITIALIZATION & DECLARATION
        protected override void LoadViewState(object savedState)
        {
            base.LoadViewState(savedState);
            if (Page.IsPostBack)
            {
                dtReportingAuthList = (DataTable)ViewState["vdtReportingAuthList"];
            }
        }
        #endregion

        // binding dropdowns
        public void bindDropdowns()
        {
            try
            {
                objLvApplication = new Leave_Application_OnDuty_OnSite_BF();
                objComm = new Common();
                Mode = "RETRIEVEDROPDOWNVALUES";
                SessionId = Convert.ToInt32(Session["UserID"]);
                dsLvApplication = new DataSet();




                dsLvApplication = objLvApplication.retvDropdownvaluesBF(Mode, SessionId, string.Empty, string.Empty,
                                                                        string.Empty, string.Empty, string.Empty,
                                                                        0, 0, string.Empty);
                if (dsLvApplication.Tables[4] != null)
                {
                    if (dsLvApplication.Tables[4].Rows.Count > 0)
                    {

                        if (Convert.ToInt32(dsLvApplication.Tables[4].Rows[0]["SWIPE_ELIGIBLE"]) > 0)
                        {

                            string EffDate = dsLvApplication.Tables[4].Rows[0]["EFF_DATE"].ToString();

                            Response.Redirect("Time_Sheet_Message.aspx?date=" + EffDate, false);


                            // string custMsg = "You dont have access to swipe regularization as you have NOT entered timesheets in e-3";
                            //Page.ClientScript.RegisterStartupScript(this.GetType(), "CloseWindow", "<script language='javascript'>window.alert(" + "\"" + custMsg + "\"" + ");document.location.href ='body.aspx';</script>");
                        }
                    }
                }

                ViewState["vdtReportingAuthList"] = dsLvApplication.Tables[2];

                if (dsLvApplication.Tables[0].Rows.Count > 0)
                {
                    lblEmpno.Text = dsLvApplication.Tables[0].Rows[0]["EMPNO"].ToString();
                    lblDesg.Text = dsLvApplication.Tables[0].Rows[0]["DESIGNATION"].ToString();
                    //   lblVert.Text = dsLvApplication.Tables[0].Rows[0]["VERTICAL"].ToString().Trim();
                    //  lblDept.Text = dsLvApplication.Tables[0].Rows[0]["DEPARTMENT"].ToString();
                }

                if (dsLvApplication.Tables[1].Rows.Count > 0)
                {
                    ddlLeaveType.DataSource = dsLvApplication.Tables[1];
                    ddlLeaveType.DataTextField = dsLvApplication.Tables[1].Columns["LEAVE_DESCRIPTION"].ColumnName;
                    ddlLeaveType.DataValueField = dsLvApplication.Tables[1].Columns["LEAVE_CODE"].ColumnName;
                    ddlLeaveType.DataBind();
                    if (dsLvApplication.Tables[1].Rows.Count == 0)
                    {
                        ddlLeaveType.Items.Add("Select");
                    }
                    ddlLeaveType.Items.Insert(0, new ListItem("Select", string.Empty));
                }

                if (dsLvApplication.Tables[2].Rows.Count > 0)
                {
                    ddlReportTo.DataSource = dsLvApplication.Tables[2];
                    ddlReportTo.DataTextField = dsLvApplication.Tables[2].Columns["REPORTING_AUTHORITY"].ColumnName;
                    ddlReportTo.DataValueField = dsLvApplication.Tables[2].Columns["EMPNO"].ColumnName;
                    ddlReportTo.DataBind();
                    if (dsLvApplication.Tables[2].Rows.Count == 0)
                    {
                        ddlReportTo.Items.Add("Select");
                    }
                    ddlReportTo.Items.Insert(0, new ListItem("Select", string.Empty));
                }
                // Keeping the last reporting authority selected if available
                if (dsLvApplication.Tables[3] != null)
                {
                    if (dsLvApplication.Tables[3].Rows.Count > 0)
                    {
                        hdnReportTo.Value = dsLvApplication.Tables[3].Rows[0]["REPORT_TO"].ToString();

                        foreach (DataRow dRow1 in dsLvApplication.Tables[2].Rows)
                        {
                            if (string.Equals(dRow1["EMPNO"].ToString().Trim(), hdnReportTo.Value.Trim()))
                            {
                                ddlReportTo.SelectedValue = hdnReportTo.Value.Trim();
                            }
                        }
                    }
                }

            }
            #region SQL EXCEPTION
            catch (SqlException sqlException)
            {
                ErrDesc = "Error occurred while binding dropdowns in leave application onduty/onsite.";
                obj = new ErrorLog();
                obj.WriteToErrorLog(ErrDesc + " Session Id involved: " + SessionId.ToString(), "Message: " + sqlException.Message + "\n SP Name: " + sqlException.Procedure + "\n Line No.: " + sqlException.LineNumber, "SQL Exception");
                Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);
            }
            #endregion
            #region OBJECT EXCEPTION
            catch (Exception objException)
            {
                ErrDesc = "Error occurred while binding dropdowns in leave application onduty/onsite.";
                obj = new ErrorLog();
                obj.WriteToErrorLog(ErrDesc + " Session Id involved: " + SessionId.ToString(), "Message: " + objException.Message + "\n Method Name: " + objException.TargetSite, "Application Exception");
                Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);
            }
            #endregion
        }

        // mail code
        private void Mail()
        {
            // Preparing to send email to respective reporting authority

            dtReportingAuthList = (DataTable)ViewState["vdtReportingAuthList"];
            if (dtReportingAuthList != null)
            {
                if (dtReportingAuthList.Rows.Count > 0)
                {
                    foreach (DataRow dRow9 in dtReportingAuthList.Rows)
                    {
                        if (string.Equals(dRow9["EMPNO"].ToString(), ddlReportTo.SelectedValue.Trim()))
                        {
                            strMailTo = dRow9["EMAIL"].ToString().Trim();
                            ReportingAuthName = dRow9["NAME"].ToString().Trim();
                        }
                    }
                }
            }
            if (strMailTo != null)
            {
                if (strMailTo != string.Empty)
                {
                    SendMail(ReportingAuthName, strMailTo, string.Empty);
                }
            }
        }

        // Validations are all carried out in Asynchronously. Optimised and works fastly.
        private int AjaxValidations()
        {
            ValidCount = 0;
            if (ddlLeaveType.SelectedValue == string.Empty)
            {
                ScriptManager.RegisterClientScriptBlock(UpLvAppOnDutyOnSite, UpLvAppOnDutyOnSite.GetType(), "clientScript", "alert('Please select leave type.');", true);
                ddlLeaveType.Focus();
                ValidCount++;
            }
            else if ((txtFromDate.Text.Trim() == string.Empty) || (txtFromDate.Text.Trim() == null))
            {
                ScriptManager.RegisterClientScriptBlock(UpLvAppOnDutyOnSite, UpLvAppOnDutyOnSite.GetType(), "clientScript", "alert('Please enter from date.');", true);
                txtFromDate.Text = string.Empty;
                txtFromDate.Focus();
                ValidCount++;
            }
            else if ((txtToDate.Text.Trim() == string.Empty) || (txtToDate.Text.Trim() == null))
            {
                ScriptManager.RegisterClientScriptBlock(UpLvAppOnDutyOnSite, UpLvAppOnDutyOnSite.GetType(), "clientScript", "alert('Please enter to date.');", true);
                txtToDate.Text = string.Empty;
                txtToDate.Focus();
                ValidCount++;
            }
            else if ((txtPurpose.Text.Trim() == string.Empty) || (txtPurpose.Text.Trim() == null))
            {
                ScriptManager.RegisterClientScriptBlock(UpLvAppOnDutyOnSite, UpLvAppOnDutyOnSite.GetType(), "clientScript", "alert('Please enter purpose.');", true);
                txtPurpose.Text = string.Empty;
                txtPurpose.Focus();
                ValidCount++;
            }
            else if ((txtLeaveDays.Text.Trim() == string.Empty) || (txtLeaveDays.Text.Trim() == null))
            {
                ScriptManager.RegisterClientScriptBlock(UpLvAppOnDutyOnSite, UpLvAppOnDutyOnSite.GetType(), "clientScript", "alert('Duration is not getting calculated,please select leave type and enter from and to date carefully.');", true);
                ValidCount++;
            }
            else if (ddlReportTo.SelectedValue == string.Empty)
            {
                ScriptManager.RegisterClientScriptBlock(UpLvAppOnDutyOnSite, UpLvAppOnDutyOnSite.GetType(), "clientScript", "alert('Please select your reporting authority.');", true);
                ddlReportTo.Focus();
                ValidCount++;
            }
            return ValidCount;
        }

        // Method to submit leave application, validations are also checked here.
        // stored procedure used for validations and getting general details: HR_SP_LEAVE_APPLICATION
        // stored procedure used for transactions: HR_SP_LEAVE_APPLICATION_TRANSACTION
        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            try
            {
                AjaxValidations();
                if (ValidCount == 0)
                {
                    Mode = "CHECKEXISTINGLEAVEDATE";
                    CommonMethod();

                    // Checking for Leave and Swipe Records
                    if (double.Parse(dsLvApplication.Tables[0].Rows[0][0].ToString()) > 0) //|| (double.Parse(dsLvApplication.Tables[1].Rows[0][0].ToString()) > 0))
                    {
                        ScriptManager.RegisterClientScriptBlock(UpLvAppOnDutyOnSite, UpLvAppOnDutyOnSite.GetType(), "clientScript", "alert('There is an already applied/approved Leave available between " + txtFromDate.Text + " and " + txtToDate.Text + ". Please check and apply accordingly');", true);

                        /*
                        else if (double.Parse(dsLvApplication.Tables[1].Rows[0][0].ToString()) > 0)
                        {
                            ScriptManager.RegisterClientScriptBlock(UpLvAppOnDutyOnSite, UpLvAppOnDutyOnSite.GetType(), "clientScript", "alert('There is/are swipe records available between " + txtFromDate.Text + " and " + txtToDate.Text + ". Please check and apply accordingly');", true);
                        }*/
                    }

                    // Inserting records
                    else
                    {
                        Mode = "INSERT";
                        CommonMethod();
                        //Mail();
                        if (ddlLeaveType.SelectedValue.Trim() == "D")
                        {
                            ScriptManager.RegisterClientScriptBlock(UpLvAppOnDutyOnSite, UpLvAppOnDutyOnSite.GetType(), "clientScript", "alert('On Duty leave application submitted successfully');document.location.href='Leave_Status.aspx';", true);
                        }
                        else
                        {
                            ScriptManager.RegisterClientScriptBlock(UpLvAppOnDutyOnSite, UpLvAppOnDutyOnSite.GetType(), "clientScript", "alert('On Site leave application submitted successfully');document.location.href='Leave_Status.aspx';", true);
                        }
                    }
                }

            }
            #region SQL EXCEPTION
            catch (SqlException sqlException)
            {
                ErrDesc = "Error occurred while submitting onduty/onsite Leave Application.";
                obj = new ErrorLog();
                obj.WriteToErrorLog(ErrDesc + " Session Id involved: " + SessionId.ToString(), "Message: " + sqlException.Message + "\n SP Name: " + sqlException.Procedure + "\n Line No.: " + sqlException.LineNumber, "SQL Exception");
                Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);
            }
            #endregion
            #region OBJECT EXCEPTION
            catch (Exception objException)
            {
                ErrDesc = "Error occurred while submitting onduty/onsite Leave Application.";
                obj = new ErrorLog();
                obj.WriteToErrorLog(ErrDesc + " Session Id involved: " + SessionId.ToString(), "Message: " + objException.Message + "\n Method Name: " + objException.TargetSite, "Application Exception");
                Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);
            }
            #endregion
        }
        private void CommonMethod()
        {
            objLvApplication = new Leave_Application_OnDuty_OnSite_BF();
            objComm = new Common();
            dsLvApplication = new DataSet();
            SessionId = Convert.ToInt32(Session["UserID"]);
            LeaveType = ddlLeaveType.SelectedValue.Trim();
            FromDate = objComm.DateFormat(txtFromDate.Text.Trim(), "DD/MM/YYYY");
            ToDate = objComm.DateFormat(txtToDate.Text.Trim(), "DD/MM/YYYY");
            Purpose = txtPurpose.Text.Trim();
            if (txtAddress.Text == null)
            {
                Address = string.Empty;
            }
            else
            {
                Address = txtAddress.Text.Trim();
            }
            LeaveDays = double.Parse(txtLeaveDays.Text.Trim());
            ReportTo = Convert.ToInt32(ddlReportTo.SelectedValue.Trim());

            LeaveDatesXML = hdnLeaveDatesXML.Value;
            if (Mode.Trim() == "INSERT")
            {
                Insert = objLvApplication.insLeaveappBF(Mode, SessionId, LeaveType, FromDate, ToDate, Purpose,
                                                        Address, ReportTo, LeaveDays, LeaveDatesXML);
            }

            else if (Mode.Trim() == "CHECKEXISTINGLEAVEDATE")
            {
                dsLvApplication = objLvApplication.validateLvDatesBF(Mode, SessionId, LeaveType, FromDate, ToDate,
                                                                     Purpose, Address, ReportTo, LeaveDays, LeaveDatesXML);
            }

        }
        protected void btnCancel_Click(object sender, EventArgs e)
        {
            Response.Redirect("body.aspx");
        }

        // Sending mail to the approving authority

        private void SendMail(string ToName, string ToEmail, string CCEmail)
        {
            objComm = new Common();
            string Body = MailBody1();
            StringBuilder MailBodySend = new StringBuilder();
            MailBodySend.Append(Body);
            if (ddlLeaveType.SelectedValue.Trim() == "D")
            {
                objComm.SAFmailSend(MailBodySend.ToString(), "On Duty Leave Application", string.Empty, ToEmail, CCEmail);
            }
            else
            {
                objComm.SAFmailSend(MailBodySend.ToString(), "On Site Leave Application", string.Empty, ToEmail, CCEmail);
            }
        }


        private string MailBody1()
        {
            string strBodyText = string.Empty;
            strBodyText = strBodyText + "<table width='100%'  border='0' cellspacing='0' cellpadding='0'><tr><td align='center' valign='top'>&nbsp;</td></tr><tr><td align='center' valign='top'><table width='900'  border='0' cellpadding='0' cellspacing='1' bgcolor='#528CAD'><tr><td align='center' valign='top' bgcolor='#FFFFFF'><table width='900'  border='0' cellspacing='0' cellpadding='0'><tr><td height='64' valign='top'><img src=http://hronline.infotech-enterprises.com/hronline/images/hr_banner.jpg width='900' height='64'></td></tr><tr><td>&nbsp;</td></tr><tr><td align='center' valign='top'><table width='95%'  border='0' cellspacing='0' cellpadding='0'>";
            strBodyText = strBodyText + "<tr><td align='left' valign='top'><font face='arial' size='2px'><strong>Dear " + ReportingAuthName + "</strong><br><br>Kindly make a note that";
            strBodyText = strBodyText + "<font color='#ff6600'><strong>" + string.Empty + "</strong></font> " + Session["UserName"] + " with Employee No <strong>" + Session["UserID"] + "</strong> has applied for leave OnDuty/OnSite. ";
            strBodyText = strBodyText + "<tr><td align='left'><font face='arial' size='2px'><font color='black'>Do check and process the same at the earliest.</font> <br></font></td></tr><tr><td align='left'><font face='arial' size='2px'>&nbsp; </font></td></tr><tr><td align='left'><font face='arial' size='2px'><strong>Navigation: </strong>Please login to https://mysite.cyient.com </font></td></tr><tr><td>&nbsp;</td></tr><tr><td align='left' valign='top'><font face='arial' size='2px' color='#ff6600'><strong>Administrator,<br>Cyient HR</strong></font></td></tr></table></td></tr><tr><td>&nbsp;</td></tr><tr><td>&nbsp;</td></tr><tr><td height='22' align='center' bgcolor='#94C4DF'><font face='arial' size='1px'>&copy; Copyright 2016 Cyient Ltd.</font></td></tr></table></td></tr></table></td></tr><tr><td align='center' valign='top'>&nbsp;</td></tr></table>";
            objComm = new Common();
            return MailBodySend(string.Empty, strBodyText.ToString());
        }

        public string MailBodySend(string strMailReceiver, string strBodyText)
        {
            StringBuilder strBody = new StringBuilder();
            strBody.Append(strMailReceiver);
            strBody.Append(strBodyText);
            return strBody.ToString();
        }
        // Resetting the entire page
        protected void btnReset_Click(object sender, EventArgs e)
        {
            txtFromDate.Text = string.Empty;
            txtToDate.Text = string.Empty;
            ddlLeaveType.SelectedValue = string.Empty;
            txtLeaveDays.Text = string.Empty;
            txtPurpose.Text = string.Empty;
            txtAddress.Text = string.Empty;
            ddlReportTo.SelectedValue = string.Empty;
        }
        // on text change event retrieving duration
        protected void txtFromDate_TextChanged(object sender, EventArgs e)
        {
            if ((txtFromDate.Text.Trim() != null) && (txtToDate.Text.Trim() != null))
            {
                if ((txtFromDate.Text.Trim() != string.Empty) && (txtToDate.Text.Trim() != string.Empty))
                {
                    CalculateDuration();
                }
            }
        }

        // on text change event retrieving duration
        protected void txtToDate_TextChanged(object sender, EventArgs e)
        {
            if ((txtFromDate.Text.Trim() != null) && (txtToDate.Text.Trim() != null))
            {
                if ((txtFromDate.Text.Trim() != string.Empty) && (txtToDate.Text.Trim() != string.Empty))
                {
                    CalculateDuration();
                }
            }
        }
        // Handling ajax error
        protected void ScriptManager1_AsyncPostBackError(object sender, AsyncPostBackErrorEventArgs e)
        {
            ScriptManager1.Page.Response.Redirect("Session_Expired.aspx", true);
            //Server.Transfer("Session_Expired.aspx");
        }
        /*
        internal List<string> FindDates(DateTime start, DateTime end)
        {
            DateTime StartInitialize = start;
            List<string> dateList = new List<string>();
            while (end.CompareTo(StartInitialize) >= 0)
            {
                string s = StartInitialize.ToShortDateString();

                dateList.Add(s);
                StartInitialize = StartInitialize.AddDays(1.0);
            }
            return dateList;
            string a = dateList.ConvertAll<Xml>;
        }*/

        private void FindDates(DateTime start, DateTime end)
        {
            DateTime StartInitialize = start;
            DataTable dt = new DataTable();
            dt.Columns.Add(new DataColumn("LEAVE_DATE"));
            DataRow dr;
            while (end.CompareTo(StartInitialize) >= 0)
            {
                string s = StartInitialize.ToShortDateString();
                dr = dt.NewRow();
                dr["LEAVE_DATE"] = s;
                StartInitialize = StartInitialize.AddDays(1.0);
                dt.Rows.Add(dr);
            }
            DataSet dsLeave = new DataSet();
            dt.TableName = "LEAVE_DATES";
            dsLeave.Tables.Add(dt);
            hdnLeaveDatesXML.Value = dsLeave.GetXml();
        }


        // Caculating duration, no validations required

        private void CalculateDuration()
        {
            objComm = new Common();
            if (ddlLeaveType.SelectedValue.Trim() == string.Empty)
            {
                ScriptManager.RegisterClientScriptBlock(UpLvAppOnDutyOnSite, UpLvAppOnDutyOnSite.GetType(), "clientScript", "alert('Please select the leave type first and then enter From and To date.Page will reset automatically.');", true);
                btnReset_Click(null, null);
            }
            else
            {
                try
                {
                    string cnvFromDate = objComm.DateFormat(txtFromDate.Text.Trim(), "DD/MM/YYYY");
                    string cnvToDate = objComm.DateFormat(txtToDate.Text.Trim(), "DD/MM/YYYY");
                    DateTime dt;
                    if ((DateTime.TryParseExact(cnvFromDate, "MM/dd/yyyy", null, DateTimeStyles.None, out dt) == true) && (DateTime.TryParseExact(cnvToDate, "MM/dd/yyyy", null, DateTimeStyles.None, out dt) == true))
                    {
                        DateTime FromDateEntered = DateTime.Parse(cnvFromDate);
                        DateTime ToDateEntered = DateTime.Parse(cnvToDate);

                        if ((FromDateEntered >= System.DateTime.Now) || (ToDateEntered >= System.DateTime.Now))
                        {
                            ScriptManager.RegisterClientScriptBlock(UpLvAppOnDutyOnSite, UpLvAppOnDutyOnSite.GetType(), "clientScript", "alert('From and To date should be less than current date');", true);
                            txtFromDate.Text = string.Empty;
                            txtToDate.Text = string.Empty;
                            txtLeaveDays.Text = string.Empty;
                            txtFromDate.Focus();
                        }

                        // Checking the condition whether 'To Date' is greater than or equal to 'From Date' or not!
                        else if (ToDateEntered < FromDateEntered)
                        {
                            ScriptManager.RegisterClientScriptBlock(UpLvAppOnDutyOnSite, UpLvAppOnDutyOnSite.GetType(), "clientScript", "alert('To Date should be greater than or equal to From Date');", true);
                            txtFromDate.Text = string.Empty;
                            txtToDate.Text = string.Empty;
                            txtLeaveDays.Text = string.Empty;
                            txtFromDate.Focus();
                        }
                        else if ((hdnLastWorkingDt.Value != null) && (hdnLastWorkingDt.Value != string.Empty))
                        {
                            objComm = new Common();
                            DateTime dt1 = DateTime.Parse(objComm.DateFormat(txtFromDate.Text.Trim(), "DD/MM/YYYY"));
                            DateTime dt2 = DateTime.Parse(objComm.DateFormat(txtToDate.Text.Trim(), "DD/MM/YYYY"));

                            if ((dt1 > DateTime.Parse(hdnLastWorkingDt.Value)) || (dt2 > DateTime.Parse(hdnLastWorkingDt.Value)))
                            {
                                ScriptManager.RegisterClientScriptBlock(UpLvAppOnDutyOnSite, UpLvAppOnDutyOnSite.GetType(), "clientScript", "alert('Your status is transferred, and your From Date/To Date should not be greater than transfer date.Try entering the dates again.');", true);
                                txtFromDate.Text = string.Empty;
                                txtToDate.Text = string.Empty;
                                txtFromDate.Focus();
                                txtLeaveDays.Text = string.Empty;
                            }
                            else
                            {
                                objComm = new Common();
                                DateTime StartDate = Convert.ToDateTime(objComm.DateFormat(txtFromDate.Text.Trim(), "DD/MM/YYYY"));
                                DateTime EndDate = Convert.ToDateTime(objComm.DateFormat(txtToDate.Text.Trim(), "DD/MM/YYYY"));
                                TimeSpan tsSpan = EndDate - StartDate;
                                int Duration = int.Parse(tsSpan.TotalDays.ToString());
                                txtLeaveDays.Text = (Duration + 1).ToString();

                                FindDates(StartDate, EndDate);
                            }
                        }
                        else
                        {
                            objComm = new Common();
                            DateTime StartDate = Convert.ToDateTime(objComm.DateFormat(txtFromDate.Text.Trim(), "DD/MM/YYYY"));
                            DateTime EndDate = Convert.ToDateTime(objComm.DateFormat(txtToDate.Text.Trim(), "DD/MM/YYYY"));
                            TimeSpan tsSpan = EndDate - StartDate;
                            int Duration = int.Parse(tsSpan.TotalDays.ToString());
                            txtLeaveDays.Text = (Duration + 1).ToString();

                            FindDates(StartDate, EndDate);


                        }
                    }
                    else
                    {
                        ScriptManager.RegisterClientScriptBlock(UpLvAppOnDutyOnSite, UpLvAppOnDutyOnSite.GetType(), "clientScript", "alert('Invalid date encountered! Please enter date in dd/MM/YYYY format,e.g. 27/05/1983 ');", true);
                        txtFromDate.Text = string.Empty;
                        txtToDate.Text = string.Empty;
                        txtLeaveDays.Text = string.Empty;
                        txtFromDate.Focus();
                    }
                }
                catch (Exception)
                {
                    ScriptManager.RegisterClientScriptBlock(UpLvAppOnDutyOnSite, UpLvAppOnDutyOnSite.GetType(), "clientScript", "alert('Please enter date in dd/MM/YYYY format,e.g. 27/05/1983');", true);
                    txtFromDate.Text = string.Empty;
                    txtToDate.Text = string.Empty;
                    txtLeaveDays.Text = string.Empty;
                    txtFromDate.Focus();
                }
            }
        }
    }
}