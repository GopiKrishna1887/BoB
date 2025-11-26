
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

#endregion


namespace Leave_Attendance
{
    public partial class Leave_Application_Approval_Details : System.Web.UI.Page
    {
        #region VARIABLES DECLARATION(PASCAL CASING USED)
        Int32 SessionId;
        string Mode;
        string ErrDesc;
        Int32 FrwdAuthority;
        string FrwdAuthName;
        string Forward;
        string Approve;
        string DetailXml;

        string strMailTo;
        #endregion

        #region DECLARATIONS

        DataTable dtFrwdingAuthorityList;
        DataSet dsLeaveApproval;
        DataTable dtLeaveApproval;
        Leave_Application_Approval_BF objLeaveApproval;
        Common objComm;
        ErrorLog obj;



        #endregion
        protected void Page_Load(object sender, EventArgs e)
        {

            #region SESSION HANDLING
            if (Session["UserID"] == null)
            {
                Response.Write("<script language='javascript'>window.parent.document.location ='showerr.asp?heading=Relogin &tag=Relogin&err=Sorry.<BR>Your session has been inactive beyond the permissible time<BR>and you have been logged out. Please login again.';</script>");
                Response.End();
            }
            #endregion

            #region VALIDATIONS
            btnApprove.Attributes.Add("onclick", "return Check();");
            btnForward.Attributes.Add("onclick", "return FrwdAuthChk();");
            #endregion

            if (!IsPostBack)
            {
                if (Request.QueryString["Flag"] == "APPR")
                {
                    try
                    {
                        objLeaveApproval = new Leave_Application_Approval_BF();
                        dsLeaveApproval = new DataSet();
                        Mode = "RETRIEVEDETAIL";

                        SessionId = Convert.ToInt32(Session["UserID"]);
                        hdnRefNo.Value = Request.QueryString["ApprRefNo"].ToString();
                        hdnEmpNo.Value = Request.QueryString["ApprEmpNo"].ToString();
                        hdnLeaveType.Value = Request.QueryString["ApprLeaveType"].ToString();
                        hdnAppliedDate.Value = Request.QueryString["ApprAppliedDate"].ToString();
                        hdnLeaveYear.Value = Request.QueryString["ApprLeaveYear"].ToString();
                        dsLeaveApproval = objLeaveApproval.getGridValsBF(Mode, SessionId, Int32.Parse(hdnRefNo.Value), string.Empty,
                                                                         Int16.Parse(hdnLeaveYear.Value.Trim()), string.Empty, string.Empty, string.Empty, Int32.Parse(hdnEmpNo.Value),
                                                                         string.Empty, 0);
                        if (dsLeaveApproval.Tables[0].Rows.Count > 0)
                        {
                            gridLeaveApprDtls.DataSource = dsLeaveApproval.Tables[0];
                            gridLeaveApprDtls.DataBind();
                            //tdHide.Visible = false;

                            //lblMesg.Text = string.Empty;
                        }
                        else
                        {
                            //tdHide.Visible = true;

                        }
                        if (dsLeaveApproval.Tables[1].Rows.Count > 0)
                        {
                            lblEmpNo.Text = dsLeaveApproval.Tables[1].Rows[0]["EMPNO"].ToString();
                            lblDept.Text = dsLeaveApproval.Tables[1].Rows[0]["DEPARTMENT"].ToString();
                            lblDesg.Text = dsLeaveApproval.Tables[1].Rows[0]["DESIGNATION"].ToString();
                            lblVert.Text = dsLeaveApproval.Tables[1].Rows[0]["VERTICAL"].ToString();
                            lblType.Text = hdnLeaveType.Value;
                        }

                        lblAppDate.Text = hdnAppliedDate.Value;
                        ViewState["vdtFrwdingAuthorityList"] = dsLeaveApproval.Tables[2];
                        if (dsLeaveApproval.Tables[2].Rows.Count > 0)
                        {
                            ddlForwardTo.DataSource = dsLeaveApproval.Tables[2];
                            ddlForwardTo.DataTextField = dsLeaveApproval.Tables[2].Columns["REPORTING_AUTHORITY"].ColumnName;
                            ddlForwardTo.DataValueField = dsLeaveApproval.Tables[2].Columns["EMPNO"].ColumnName;
                            ddlForwardTo.DataBind();
                            if (dsLeaveApproval.Tables[2].Rows.Count == 0)
                            {
                                ddlForwardTo.Items.Add("Select");
                            }
                            ddlForwardTo.Items.Insert(0, new ListItem("Select", string.Empty));
                        }


                        // Validations - For ITES dept, if manager is not having H-(2nd Level) privilege, then he/she cannot approve

                        if (Request.QueryString["ApprAttnType"] == "ITES")
                        {
                            if ((Request.QueryString["ApprLoginType"].Contains("LE-")) && (Request.QueryString["ApprLoginType"].Contains("LH-")))
                            {
                                btnApprove.Visible = true;
                            }
                            else if (Request.QueryString["ApprLoginType"].Contains("LH-"))
                            {
                                btnApprove.Visible = true;
                            }
                            else if (Request.QueryString["ApprLoginType"].Contains("LE-"))
                            {
                                btnApprove.Visible = false;
                            }
                        }
                        // Validations - For SWD dept, if manager is having any of the privilege(i.e. LE- and LH-), then he/she can approve.
                        else if (Request.QueryString["ApprAttnType"] == "SWD")
                        {
                            if ((Request.QueryString["ApprLoginType"].Contains("LE-")) || (Request.QueryString["ApprLoginType"].Contains("LH-")))
                            {
                                btnApprove.Visible = true;
                            }
                            else
                            {
                                btnApprove.Visible = false;
                            }
                        }


                    }
                    #region SQL EXCEPTION
                    catch (SqlException sqlException)
                    {
                        ErrDesc = "Error occurred while retrieving details in Leave Application.";
                        obj = new ErrorLog();
                        obj.WriteToErrorLog(ErrDesc + " Session Id involved: " + SessionId.ToString(), "Message: " + sqlException.Message + "\n SP Name: " + sqlException.Procedure + "\n Line No.: " + sqlException.LineNumber, "SQL Exception");
                        Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);
                    }
                    #endregion
                    #region OBJECT EXCEPTION
                    catch (Exception objException)
                    {
                        ErrDesc = "Error occurred while retrieving details in Leave Application.";
                        obj = new ErrorLog();
                        obj.WriteToErrorLog(ErrDesc + " Session Id involved: " + SessionId.ToString(), "Message: " + objException.Message + "\n Method Name: " + objException.TargetSite, "Application Exception");
                        Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);
                    }
                    #endregion
                }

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
            strBodyText = strBodyText + "<tr><td align='left'><font face='arial' size='2px'><font color='black'>Do check and process the same at the earliest.</font> <br></font></td></tr><tr><td align='left'><font face='arial' size='2px'>&nbsp; </font></td></tr><tr><td align='left'><font face='arial' size='2px'><strong>Navigation: </strong><a href='http://www.infotech4all.com'>www.infotech4all.com</a></font></td></tr><tr><td>&nbsp;</td></tr><tr><td align='left' valign='top'><font face='arial' size='2px' color='#ff6600'><strong>Administrator,<br>HR Online </strong></font></td></tr></table></td></tr><tr><td>&nbsp;</td></tr><tr><td>&nbsp;</td></tr><tr><td height='22' align='center' bgcolor='#94C4DF'><font face='arial' size='1px'>&copy; Copyright 2014 Cyient Ltd.</font></td></tr></table></td></tr></table></td></tr><tr><td align='center' valign='top'>&nbsp;</td></tr></table>";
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
        public void gridLeaveApprDtls_DataBound(Object sender, GridViewRowEventArgs e)
        {
            if (e.Row.RowType == DataControlRowType.DataRow)
            {
                objComm = new Common();
                HiddenField hdnStatus = (HiddenField)e.Row.FindControl("hdnStatus");
                CheckBox chkSel = (CheckBox)e.Row.FindControl("chkSel");
                if ((hdnStatus.Value == "RR") || (hdnStatus.Value == "PR") || (hdnStatus.Value == "HR") || (hdnStatus.Value == "CC"))
                {
                    chkSel.Enabled = false;
                    chkSel.Visible = false;
                }
                else
                {
                    chkSel.Enabled = true;
                    chkSel.Visible = true;
                }

            }
        }
        protected void btnForward_Click(object sender, EventArgs e)
        {
            try
            {
                objComm = new Common();
                SessionId = Convert.ToInt32(Session["UserID"]);
                objLeaveApproval = new Leave_Application_Approval_BF();
                dtLeaveApproval = new DataTable();
                Mode = "GETDUMMY";
                dtLeaveApproval = objLeaveApproval.getDummyBF(Mode, SessionId, 0, string.Empty, 0, string.Empty, string.Empty, string.Empty,
                                                              0, string.Empty, 0);
                DataRow drRow;

                foreach (GridViewRow row in gridLeaveApprDtls.Rows)
                {
                    CheckBox chkSel = (CheckBox)row.FindControl("chkSel");
                    Label lblRefNo = (Label)row.FindControl("lblRefNo");
                    Label lblLeaveDate = (Label)row.FindControl("lblLeaveDate");
                    Label lblLeaveType = (Label)row.FindControl("lblLeaveType");

                    if (chkSel.Checked == true)
                    {
                        drRow = dtLeaveApproval.NewRow();
                        drRow["EMPNO"] = Convert.ToInt32(hdnEmpNo.Value);
                        drRow["REFNO"] = Convert.ToInt32(lblRefNo.Text.Trim());
                        drRow["LEAVETYPE"] = hdnLeaveType.Value.Trim();
                        drRow["LEAVEDATE"] = objComm.DateFormat(lblLeaveDate.Text.Trim(), "DD/MM/YYYY");
                        drRow["STATUS"] = "P1";
                        dtLeaveApproval.Rows.Add(drRow);
                    }
                    else
                    {
                        drRow = dtLeaveApproval.NewRow();
                        drRow["EMPNO"] = Convert.ToInt32(hdnEmpNo.Value);
                        drRow["REFNO"] = Convert.ToInt32(lblRefNo.Text.Trim());
                        drRow["LEAVETYPE"] = hdnLeaveType.Value.Trim();
                        drRow["LEAVEDATE"] = objComm.DateFormat(lblLeaveDate.Text.Trim(), "DD/MM/YYYY");
                        drRow["STATUS"] = "RR";
                        dtLeaveApproval.Rows.Add(drRow);
                    }
                }
                //dtLeaveApproval.TableName = "FORWARD";
                dsLeaveApproval = new DataSet();
                dsLeaveApproval.Tables.Add(dtLeaveApproval);
                DetailXml = dsLeaveApproval.GetXml();
                Mode = "DETAILFORWARD";

                FrwdAuthority = Int32.Parse(ddlForwardTo.SelectedValue.Trim());
                Forward = objLeaveApproval.ProcessLeaveBF(Mode, SessionId, Int32.Parse(hdnRefNo.Value), hdnLeaveType.Value,
                                                          Int16.Parse(hdnLeaveYear.Value.Trim()), string.Empty, DetailXml,
                                                          string.Empty, Int32.Parse(hdnEmpNo.Value), txtRemarks.Text.Trim(), FrwdAuthority);

                // sending mail informing to manager about leave forward
               // Mail();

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
                objComm = new Common();
                SessionId = Convert.ToInt32(Session["UserID"]);
                objLeaveApproval = new Leave_Application_Approval_BF();
                dtLeaveApproval = new DataTable();
                Mode = "GETDUMMY";
                dtLeaveApproval = objLeaveApproval.getDummyBF(Mode, SessionId, 0, string.Empty, 0, string.Empty, string.Empty, string.Empty,
                                                              0, string.Empty, 0);
                DataRow drRow;

                foreach (GridViewRow row in gridLeaveApprDtls.Rows)
                {
                    CheckBox chkSel = (CheckBox)row.FindControl("chkSel");
                    Label lblRefNo = (Label)row.FindControl("lblRefNo");
                    Label lblLeaveDate = (Label)row.FindControl("lblLeaveDate");
                    Label lblLeaveType = (Label)row.FindControl("lblLeaveType");

                    if (chkSel.Checked == true)
                    {
                        drRow = dtLeaveApproval.NewRow();
                        drRow["EMPNO"] = Convert.ToInt32(hdnEmpNo.Value);
                        drRow["REFNO"] = Convert.ToInt32(lblRefNo.Text.Trim());
                        drRow["LEAVETYPE"] = hdnLeaveType.Value.Trim();
                        drRow["LEAVEDATE"] = objComm.DateFormat(lblLeaveDate.Text.Trim(), "DD/MM/YYYY");
                        drRow["STATUS"] = "AA";
                        dtLeaveApproval.Rows.Add(drRow);
                    }
                    else
                    {
                        drRow = dtLeaveApproval.NewRow();
                        drRow["EMPNO"] = Convert.ToInt32(hdnEmpNo.Value);
                        drRow["REFNO"] = Convert.ToInt32(lblRefNo.Text.Trim());
                        drRow["LEAVETYPE"] = hdnLeaveType.Value.Trim();
                        drRow["LEAVEDATE"] = objComm.DateFormat(lblLeaveDate.Text.Trim(), "DD/MM/YYYY");
                        drRow["STATUS"] = "RR";
                        dtLeaveApproval.Rows.Add(drRow);
                    }
                }
                //dtLeaveApproval.TableName = "APPROVE";
                dsLeaveApproval = new DataSet();
                dsLeaveApproval.Tables.Add(dtLeaveApproval);
                DetailXml = dsLeaveApproval.GetXml();
                Mode = "DETAILAPPROVE";

                Approve = objLeaveApproval.ProcessLeaveBF(Mode, SessionId, Int32.Parse(hdnRefNo.Value),
                                                          hdnLeaveType.Value, Int16.Parse(hdnLeaveYear.Value.Trim()),
                                                          string.Empty, DetailXml, string.Empty,
                                                          Int32.Parse(hdnEmpNo.Value), txtRemarks.Text.Trim(), 0);
                ScriptManager.RegisterClientScriptBlock(UpdatePanel1, UpdatePanel1.GetType(), "clientScript", "alert('Leave(s) approved successfully');document.location.href='Leave_Application_Approval.aspx';", true);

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
    }
}