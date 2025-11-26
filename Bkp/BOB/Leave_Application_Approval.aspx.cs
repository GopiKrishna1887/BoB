#region NAMESPACES

using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Text;
using System.Configuration;
using System.Collections;
using System.Web.Security;
using System.Web.UI.WebControls.WebParts;
using System.Web.UI.HtmlControls;
using System.Net.Mail;
using System.Data.SqlClient;
using Business_Layer;
using Common_methods;
using System.Drawing.Printing;

#endregion

/// <SUMMARY OF THE MODULE>
/// The Leave application approval screen enables the managers to approve the 'Leave Application'
/// </summary>


namespace Leave_Attendance
{
    public partial class Leave_Application_Approval : System.Web.UI.Page
    {
        #region VARIABLES DECLARATION(PASCAL CASING USED)
        Int32 SessionId;
        Int32 Empno;
        string Mode;
        string ErrDesc;
        string LeaveCode;
        Int32 RefNo;
        Int32? FrwdAuthority;
        Int16 LeaveYear;
        string LeaveDate;
        string DirectLvAppr;
        string LvStartDate;
        string Remarks;
        string FrwdAuthName;
        string strMailTo;
        UserDetails ud = new UserDetails();
        #endregion

        #region DECLARATIONS

        DataTable dtFrwdingAuthorityList;
        DataSet dsLeaveApproval;
        Leave_Application_Approval_BF objLeaveApproval;
        Common objComm;
        ErrorLog obj;
        CheckBox chk;


        #endregion
        protected void Page_Load(object sender, EventArgs e)
        {
            //For Getting Session Details
            ud.checkuser();

            #region SESSION HANDLING
            if (Session["UserID"] == null)
            {
                ScriptManager1.Page.Response.Redirect("Session_Expired.aspx", true);
            }
            #endregion

            #region VALIDATIONS
            btnApprove.Attributes.Add("onclick", "return checkBoxselectedornot();");
            btnForward.Attributes.Add("onclick", "return Check();");
            btnDetails.Attributes.Add("onclick", "return checkBoxselectedornot();");
            btnReject.Attributes.Add("onclick", "return checkBoxselectedornot();");
            //txtEmpno.Attributes.Add("onkeydown", "return IsNumberKey(event);");
            #endregion

            if (!IsPostBack)
            {
                #region RETRIEVING LEAVE APPLICATION RECORDS  AND FORWARDING AUTHORITY LIST
                GetRecords();
                #endregion

                #region FUNCTION TO SEE THAT ONLY ONE CHECKBOX TO BE SELECTED AT A TIME
                //ChkVal();
                #endregion


                // Validations - For ITES dept, if manager is not having H-(2nd Level) privilege, then he/she cannot approve

                if (hdnAttnDept.Value.Trim() == "ITES")
                {
                    if ((hdnLoginType.Value.Contains("LE-")) && (hdnLoginType.Value.Contains("LH-")))
                    {
                        btnApprove.Visible = true;
                    }
                    else if (hdnLoginType.Value.Contains("LH-"))
                    {
                        btnApprove.Visible = true;
                    }
                    else if (hdnLoginType.Value.Contains("LE-"))
                    {
                        btnApprove.Visible = false;
                    }
                }
                // Validations - For SWD dept, if manager is having any of the privilege(i.e. LE- and LH-), then he/she can approve.
                else if (hdnAttnDept.Value.Trim() == "SWD")
                {
                    if ((hdnLoginType.Value.Contains("LE-")) || (hdnLoginType.Value.Contains("LH-")))
                    {
                        btnApprove.Visible = true;
                    }
                    else
                    {
                        btnApprove.Visible = false;
                    }
                }
            }
        }
        public void ChkVal() // Adding Attribute of calling Javascript function to checkbox in gridview 
        {
            foreach (GridViewRow rowItem in gridLeaveApproval.Rows)
            {
                chk = (CheckBox)(rowItem.Cells[0].FindControl("chkSel"));
                chk.Attributes.Add("onclick", "chkCount(this)");
            }
        }
        #region VIEWSTATE INITIALIZATION & DECLARATION
        protected override void LoadViewState(object savedState)
        {
            base.LoadViewState(savedState);
            if (Page.IsPostBack)
            {
                dtFrwdingAuthorityList = (DataTable)ViewState["vdtFrwdingAuthorityList"];
            }
        }
        #endregion

        public void gridLeaveApproval_DataBound(Object sender, GridViewRowEventArgs e)
        {
            if (e.Row.RowType == DataControlRowType.DataRow)
            {
                objComm = new Common();
                HiddenField hdnEligiblity = (HiddenField)e.Row.FindControl("hdnEligiblity");
                CheckBox chkSel = (CheckBox)e.Row.FindControl("chkSel");
            }
        }
        protected override void OnInit(EventArgs e)
        {
            base.OnInit(e);
            btnGo.Click += new EventHandler(btnGo_Click);
        }

        void btnGo_Click(object sender, EventArgs e)
        {
            try
            {
                getFilteredData();
                //ChkVal();
            }

            #region SQL EXCEPTION
            catch (SqlException sqlException)
            {
                ErrDesc = "Error occurred while retrieving record for leave approval.";
                obj = new ErrorLog();
                obj.WriteToErrorLog(ErrDesc + " Session Id involved: " + SessionId.ToString(), "Message: " + sqlException.Message + "\n SP Name: " + sqlException.Procedure + "\n Line No.: " + sqlException.LineNumber, "SQL Exception");
                Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);
            }
            #endregion
            #region OBJECT EXCEPTION
            catch (Exception objException)
            {
                ErrDesc = "Error occurred while retrieving record for leave approval.";
                obj = new ErrorLog();
                obj.WriteToErrorLog(ErrDesc + " Session Id involved: " + SessionId.ToString(), "Message: " + objException.Message + "\n Method Name: " + objException.TargetSite, "Application Exception");
                Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);
            }
            #endregion

        }

        private void getFilteredData()
        {
            objLeaveApproval = new Leave_Application_Approval_BF();
            SessionId = Convert.ToInt32(Session["UserID"]);
            dsLeaveApproval = new DataSet();
            if (ddlLeaveType.SelectedValue.Equals("A") && txtEmpno.Text.Equals(string.Empty))
            {
                Mode = "RETRIEVE";
                dsLeaveApproval = objLeaveApproval.getGridValsBF(Mode, SessionId, 0, ddlLeaveType.SelectedValue, 0, txtEmpno.Text, string.Empty, string.Empty, 0, string.Empty, 0);
            }
            else
            {
                Mode = "FILTER";
                dsLeaveApproval = objLeaveApproval.getGridValsBF(Mode, SessionId, 0, ddlLeaveType.SelectedValue, 0, txtEmpno.Text, string.Empty,
                                                                   string.Empty, 0, string.Empty, 0);
            }
            if (dsLeaveApproval.Tables[0].Rows.Count > 0)
            {
                tdHide.Visible = false;
                lblMesg.Text = string.Empty;
                btnApprove.Enabled = true;
                btnDetails.Enabled = true;
                btnForward.Enabled = true;
                btnReject.Enabled = true;
                tdDtls.Visible = true;
                hdnAppliedDate.Value = dsLeaveApproval.Tables[0].Rows[0]["APPLIEDDATE"].ToString();
            }
            else
            {
                tdHide.Visible = true;
                lblMesg.Text = "No Records";
                btnApprove.Enabled = false;
                btnDetails.Enabled = false;
                btnForward.Enabled = false;
                btnReject.Enabled = false;
                tdDtls.Visible = false;
            }
            gridLeaveApproval.DataSource = dsLeaveApproval.Tables[0];
            gridLeaveApproval.DataBind();
        }
        public void GetRecords()
        {
            try
            {
                objLeaveApproval = new Leave_Application_Approval_BF();
                SessionId = Convert.ToInt32(Session["UserID"]);
                Mode = "RETRIEVE";
                dsLeaveApproval = new DataSet();
                dsLeaveApproval = objLeaveApproval.getGridValsBF(Mode, SessionId, 0, string.Empty, 0, string.Empty, string.Empty,
                                                                 string.Empty, 0, string.Empty, 0);
                if (dsLeaveApproval.Tables[0].Rows.Count > 0)
                {
                    gridLeaveApproval.DataSource = dsLeaveApproval.Tables[0];
                    gridLeaveApproval.DataBind();
                    tdHide.Visible = false;
                    lblMesg.Text = string.Empty;
                    btnApprove.Enabled = true;
                    btnDetails.Enabled = true;
                    btnForward.Enabled = true;
                    btnReject.Enabled = true;
                    tdDtls.Visible = true;
                    hdnAppliedDate.Value = dsLeaveApproval.Tables[0].Rows[0]["APPLIEDDATE"].ToString();
                }
                else
                {
                    tdHide.Visible = true;
                    lblMesg.Text = "No Records";
                    btnApprove.Enabled = false;
                    btnDetails.Enabled = false;
                    btnForward.Enabled = false;
                    btnReject.Enabled = false;
                    tdDtls.Visible = false;
                }
                ViewState["vdtFrwdingAuthorityList"] = dsLeaveApproval.Tables[1];
                if (dsLeaveApproval.Tables[1].Rows.Count > 0)
                {
                    ddlForwardTo.DataSource = dsLeaveApproval.Tables[1];
                    ddlForwardTo.DataTextField = dsLeaveApproval.Tables[1].Columns["REPORTING_AUTHORITY"].ColumnName;
                    ddlForwardTo.DataValueField = dsLeaveApproval.Tables[1].Columns["EMPNO"].ColumnName;
                    ddlForwardTo.DataBind();
                    if (dsLeaveApproval.Tables[1].Rows.Count == 0)
                    {
                        ddlForwardTo.Items.Add("Select");
                    }
                    ddlForwardTo.Items.Insert(0, new ListItem("Select", string.Empty));
                }
                if (dsLeaveApproval.Tables[2] != null)
                {
                    if (dsLeaveApproval.Tables[2].Rows.Count > 0)
                    {
                        hdnHCateg.Value = dsLeaveApproval.Tables[2].Rows[0]["HOLIDAY_CATEG"].ToString();
                        hdnAttnDept.Value = dsLeaveApproval.Tables[2].Rows[0]["ATTENDANCE_DEPT"].ToString();
                        hdnLoginType.Value = dsLeaveApproval.Tables[2].Rows[0]["LOGIN_TYPE"].ToString();
                    }
                    else
                    {
                        hdnHCateg.Value = string.Empty;
                        hdnAttnDept.Value = string.Empty;
                        hdnLoginType.Value = string.Empty;
                    }
                }
                else
                {
                    hdnHCateg.Value = string.Empty;
                    hdnAttnDept.Value = string.Empty;
                    hdnLoginType.Value = string.Empty;
                }
                if (dsLeaveApproval.Tables[3] != null && dsLeaveApproval.Tables[3].Rows.Count > 0)
                {
                    ddlLeaveType.DataSource = dsLeaveApproval.Tables[3];
                    ddlLeaveType.DataTextField = "LEAVE_DESCRIPTION";
                    ddlLeaveType.DataValueField = "LEAVE_CODE";
                    ddlLeaveType.DataBind();
                    ddlLeaveType.Items.Insert(0, new ListItem("A-All", "A"));
                }
            }
            #region SQL EXCEPTION
            catch (SqlException sqlException)
            {
                ErrDesc = "Error occurred while retrieving record for leave approval.";
                obj = new ErrorLog();
                obj.WriteToErrorLog(ErrDesc + " Session Id involved: " + SessionId.ToString(), "Message: " + sqlException.Message + "\n SP Name: " + sqlException.Procedure + "\n Line No.: " + sqlException.LineNumber, "SQL Exception");
                Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);
            }
            #endregion
            #region OBJECT EXCEPTION
            catch (Exception objException)
            {
                ErrDesc = "Error occurred while retrieving record for leave approval.";
                obj = new ErrorLog();
                obj.WriteToErrorLog(ErrDesc + " Session Id involved: " + SessionId.ToString(), "Message: " + objException.Message + "\n Method Name: " + objException.TargetSite, "Application Exception");
                Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);
            }
            #endregion
        }
        public void CommonCode()
        {
            objComm = new Common();
            SessionId = Convert.ToInt32(Session["UserID"]);
            objLeaveApproval = new Leave_Application_Approval_BF();
            foreach (GridViewRow row in gridLeaveApproval.Rows)
            {
                CheckBox chkSel = (CheckBox)row.FindControl("chkSel");
                Label lblRefno = (Label)row.FindControl("lblRefno");
                Label lblType = (Label)row.FindControl("lblType");
                Label lblLeaveYear = (Label)row.FindControl("lblLeaveYear");
                Label lblStrtDt = (Label)row.FindControl("lblStrtDt");
                HiddenField hdnEmpno = (HiddenField)row.FindControl("hdnEmpno");
                TextBox txtRemarks = (TextBox)row.FindControl("txtRemarks");

                if (chkSel.Checked == true)
                {
                    LeaveCode = lblType.Text.Trim();
                    RefNo = Convert.ToInt32(lblRefno.Text.Trim());
                    LeaveYear = Convert.ToInt16(lblLeaveYear.Text.Trim());
                    LvStartDate = objComm.DateFormat(lblStrtDt.Text.Trim(), "DD/MM/YYYY");
                    Empno = Convert.ToInt32(hdnEmpno.Value);
                    Remarks = txtRemarks.Text.Trim();
                }
            }
        }

        #region MAIL CODE

        // mail code
        private void Mail()
        {
            // Preparing to send email to respective reporting authority

            dtFrwdingAuthorityList = (DataTable)ViewState["vdtFrwdingAuthorityList"];
            if (dtFrwdingAuthorityList != null)
            {
                if (dtFrwdingAuthorityList.Rows.Count > 0)
                {
                    foreach (DataRow dRow9 in dtFrwdingAuthorityList.Rows)
                    {
                        if (string.Equals(dRow9["EMPNO"].ToString(), ddlForwardTo.SelectedValue.Trim()))
                        {
                            strMailTo = dRow9["EMAIL"].ToString().Trim();
                            FrwdAuthName = dRow9["NAME"].ToString().Trim();
                        }
                    }
                }
            }
            if (strMailTo != null)
            {
                if (strMailTo != string.Empty)
                {
                    SendMail(FrwdAuthName, strMailTo, string.Empty);
                }
            }
        }
        // Sending mail to the forwarding authority

        private void SendMail(string ToName, string ToEmail, string CCEmail)
        {
            objComm = new Common();
            string Body = MailBody1();

            StringBuilder MailBodySend = new StringBuilder();


            MailBodySend.Append(Body);

            objComm.SAFmailSend(MailBodySend.ToString(), "Leave application forwarded", string.Empty, ToEmail, CCEmail);
        }


        private string MailBody1()
        {
            string strBodyText = string.Empty;
            strBodyText = strBodyText + "<table width='100%'  border='0' cellspacing='0' cellpadding='0'><tr><td align='center' valign='top'>&nbsp;</td></tr><tr><td align='center' valign='top'><table width='900'  border='0' cellpadding='0' cellspacing='1' bgcolor='#528CAD'><tr><td align='center' valign='top' bgcolor='#FFFFFF'><table width='900'  border='0' cellspacing='0' cellpadding='0'><tr><td height='64' valign='top'><img src=http://hronline.infotech-enterprises.com/hronline/images/hr_banner.jpg width='900' height='64'></td></tr><tr><td>&nbsp;</td></tr><tr><td align='center' valign='top'><table width='95%'  border='0' cellspacing='0' cellpadding='0'>";
            strBodyText = strBodyText + "<tr><td align='left' valign='top'><font face='arial' size='2px'><strong>Dear " + FrwdAuthName + "</strong><br><br>Kindly make a note that";
            strBodyText = strBodyText + "<font color='#ff6600'><strong>" + string.Empty + "</strong></font> " + Session["UserName"] + " with Employee No <strong>" + Session["UserID"] + "</strong> has forwarded a leave. ";
            strBodyText = strBodyText + "<tr><td align='left'><font face='arial' size='2px'><font color='black'>Do check and process the same at the earliest.</font> <br></font></td></tr><tr><td align='left'><font face='arial' size='2px'>&nbsp; </font></td></tr><tr><td align='left'><font face='arial' size='2px'><strong>Navigation: </strong>Please login to www.infotech4all.com</font></td></tr><tr><td>&nbsp;</td></tr><tr><td align='left' valign='top'><font face='arial' size='2px' color='#ff6600'><strong>Administrator,<br>HR Online </strong></font></td></tr></table></td></tr><tr><td>&nbsp;</td></tr><tr><td>&nbsp;</td></tr><tr><td height='22' align='center' bgcolor='#94C4DF'><font face='arial' size='1px'>&copy; Copyright 2014 Cyient Ltd.</font></td></tr></table></td></tr></table></td></tr><tr><td align='center' valign='top'>&nbsp;</td></tr></table>";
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
        #endregion

        protected void btnDetails_Click(object sender, EventArgs e)
        {
            foreach (GridViewRow row in gridLeaveApproval.Rows)
            {
                CheckBox chkSel = (CheckBox)row.FindControl("chkSel");
                Label lblRefno = (Label)row.FindControl("lblRefno");
                Label lblType = (Label)row.FindControl("lblType");
                Label lblLeaveYear = (Label)row.FindControl("lblLeaveYear");
                Label lblStrtDt = (Label)row.FindControl("lblStrtDt");
                HiddenField hdnEmpno = (HiddenField)row.FindControl("hdnEmpno");
                TextBox txtRemarks = (TextBox)row.FindControl("txtRemarks");
                if (chkSel.Checked == true)
                {
                    RefNo = Convert.ToInt32(lblRefno.Text.Trim());
                    Empno = Convert.ToInt32(hdnEmpno.Value);
                    LeaveCode = lblType.Text.Trim();
                    LeaveYear = Int16.Parse(lblLeaveYear.Text.Trim());
                }
            }

            Response.Redirect("Leave_Application_Approval_Details.aspx?Flag=" + "APPR" + "&ApprRefNo=" + RefNo + "&ApprEmpNo=" + Empno + "&ApprLeaveType=" + LeaveCode + "&ApprAppliedDate=" + hdnAppliedDate.Value + "&ApprLeaveYear=" + LeaveYear + "&ApprAttnType=" + hdnAttnDept.Value + "&ApprLoginType=" + Server.UrlEncode(hdnLoginType.Value));
        }
        protected void btnForward_Click(object sender, EventArgs e)
        {
            try
            {
                CommonCode();
                Mode = "TOTALFORWARD";
                LeaveDate = string.Empty;
                if (ddlForwardTo.SelectedValue != "" || ddlForwardTo.SelectedValue != string.Empty
                    || ddlForwardTo.SelectedValue != null)
                {
                    FrwdAuthority = Int32.Parse(ddlForwardTo.SelectedValue.Trim());
                }
                else
                {
                    FrwdAuthority = null;
                }

                DirectLvAppr = objLeaveApproval.ProcessLeaveBF(Mode, SessionId, RefNo, LeaveCode, LeaveYear,
                                                               LeaveDate, string.Empty, LvStartDate, Empno,
                                                               Remarks, FrwdAuthority);

                //   Mail();
                ScriptManager.RegisterClientScriptBlock(UpdatePanel1, UpdatePanel1.GetType(), "clientScript", "alert('Leave(s) forwarded successfully');document.location.href='Leave_Application_Approval.aspx';", true);
            }
            #region SQL EXCEPTION
            catch (SqlException sqlException)
            {
                ErrDesc = "Error occurred while forwarding leave application.";
                obj = new ErrorLog();
                obj.WriteToErrorLog(ErrDesc + " Session Id involved: " + SessionId.ToString(), "Message: " + sqlException.Message + "\n SP Name: " + sqlException.Procedure + "\n Line No.: " + sqlException.LineNumber, "SQL Exception");
                Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);
            }
            #endregion
            #region OBJECT EXCEPTION
            catch (Exception objException)
            {
                ErrDesc = "Error occurred while forwarding leave application.";
                obj = new ErrorLog();
                obj.WriteToErrorLog(ErrDesc + " Session Id involved: " + SessionId.ToString(), "Message: " + objException.Message + "\n Method Name: " + objException.TargetSite, "Application Exception");
                Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);
            }
            #endregion
        }
        protected void btnApprove_Click(object sender, EventArgs e)
        {
            try
            {
                CommonCode();
                Mode = "TOTALAPPROVAL";
                LeaveDate = string.Empty;
                DirectLvAppr = objLeaveApproval.ProcessLeaveBF(Mode, SessionId, RefNo, LeaveCode, LeaveYear,
                                                               LeaveDate, string.Empty, LvStartDate, Empno,
                                                               Remarks, 0);
                ScriptManager.RegisterClientScriptBlock(UpdatePanel1, UpdatePanel1.GetType(), "clientScript", "alert('Leave(s) approved successfully');", true);
                getFilteredData();
            }
            #region SQL EXCEPTION
            catch (SqlException sqlException)
            {
                ErrDesc = "Error occurred while approving leave application.";
                obj = new ErrorLog();
                obj.WriteToErrorLog(ErrDesc + " Session Id involved: " + SessionId.ToString(), "Message: " + sqlException.Message + "\n SP Name: " + sqlException.Procedure + "\n Line No.: " + sqlException.LineNumber, "SQL Exception");
                Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);
            }
            #endregion
            #region OBJECT EXCEPTION
            catch (Exception objException)
            {
                ErrDesc = "Error occurred while approving leave application.";
                obj = new ErrorLog();
                obj.WriteToErrorLog(ErrDesc + " Session Id involved: " + SessionId.ToString(), "Message: " + objException.Message + "\n Method Name: " + objException.TargetSite, "Application Exception");
                Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);
            }
            #endregion

        }

        protected void btnReject_Click(object sender, EventArgs e)
        {
            try
            {
                CommonCode();
                Mode = "TOTALREJECTION";
                LeaveDate = string.Empty;
                DirectLvAppr = objLeaveApproval.ProcessLeaveBF(Mode, SessionId, RefNo, LeaveCode, LeaveYear,
                                                               LeaveDate, string.Empty, LvStartDate, Empno,
                                                               Remarks, 0);
                ScriptManager.RegisterClientScriptBlock(UpdatePanel1, UpdatePanel1.GetType(), "clientScript", "alert('Leave(s) rejected successfully');document.location.href='Leave_Application_Approval.aspx';", true);
            }
            #region SQL EXCEPTION
            catch (SqlException sqlException)
            {
                ErrDesc = "Error occurred while rejecting leave application.";
                obj = new ErrorLog();
                obj.WriteToErrorLog(ErrDesc + " Session Id involved: " + SessionId.ToString(), "Message: " + sqlException.Message + "\n SP Name: " + sqlException.Procedure + "\n Line No.: " + sqlException.LineNumber, "SQL Exception");
                Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);
            }
            #endregion
            #region OBJECT EXCEPTION
            catch (Exception objException)
            {
                ErrDesc = "Error occurred while rejecting leave application.";
                obj = new ErrorLog();
                obj.WriteToErrorLog(ErrDesc + " Session Id involved: " + SessionId.ToString(), "Message: " + objException.Message + "\n Method Name: " + objException.TargetSite, "Application Exception");
                Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);
            }
            #endregion
        }
    }
}