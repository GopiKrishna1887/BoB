using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Configuration;
using System.Collections;
using System.Web.Security;
using System.Web.UI.WebControls.WebParts;
using System.Web.UI.HtmlControls;
using Business_Layer;
using Common_methods;
using System.Data.SqlClient;

namespace Leave_Attendance
{
    public partial class Leave_Onduty_Dtls : System.Web.UI.Page
    {         
        Leave_Onduty_DtlsBF objLvondty;
        public DataTable dtLvondty;
        public DataSet dsLvondty;
        int Year, empNo;
        Int32 SessionId;
        string Privilege, Redirect;
        string Allow;
        char leavType;
        UserDetails ud = new UserDetails();

        protected void Page_Load(object sender, EventArgs e)
        {
            //For Getting Session Details
            ud.checkuser();

            #region SESSION EXPIRE INTIMATION
            if (Session["UserID"] == null)
            {
                Response.Write("<script language='javascript'>window.parent.document.location ='showerr.asp?heading=Relogin &tag=Relogin&err=Sorry.<BR>Your session has been inactive beyond the permissible time<BR>and you have been logged out. Please login again.';</script>");
                Response.End();
            }
            #endregion


            if (!IsPostBack)
            {
                btnOk.Visible = false;
                Privilege = "LV-";
                if (Session["LoginPrivilege"].ToString().Contains(Privilege))
                {
                    tdEmpDtls.Visible = false;
                    tdLvbal.Visible = false;
                    tdLvdtl.Visible = false;

                    FillDdlType();
                    if (Request.QueryString["FROMPAGE"] != null && Request.QueryString["FROMPAGE"] != string.Empty)
                    {
                        btnOk.Visible = true;

                        Redirect = Request.QueryString["FROMPAGE"];
                        hdnRedirect.Value = Request.QueryString["FROMPAGE"];


                    }
                    if (Request.QueryString["Empno"] != null && Request.QueryString["Empno"] != string.Empty)
                    {
                        btnOk.Visible = true;
                        txtEmpno.Text = Request.QueryString["Empno"];
                        BindDetails();

                    }

                    if (Request.QueryString["ASSOC"] != null && Request.QueryString["ASSOC"] != string.Empty)
                    {
                        txtEmpno.Text = Request.QueryString["ASSOC"];
                        //BindDetails();

                    }


                }
                else
                {
                    ScriptManager.RegisterStartupScript(this.Updt, typeof(string), "alertScript", "alert('This is not applicable for you\\n Please refer guidelines for further details');location.href='body.aspx';", true);

                }

            }

            btnGo.Attributes.Add("OnClick", "return fnGo();");
            ddlYear.Attributes.Add("Onclick", "return fnGo();");
            ddlLvtype.Attributes.Add("Onclick", "return fnGo();");

        }
        public void FillDdlType()
        {
            try
            {
                SessionId = Convert.ToInt32(Session["UserID"]);
                objLvondty = new Leave_Onduty_DtlsBF();
                dsLvondty = new DataSet();
                dsLvondty = objLvondty.GetLvTypeBF();

                ddlLvtype.DataSource = dsLvondty.Tables[0];
                ddlLvtype.DataTextField = dsLvondty.Tables[0].Columns["Leave_desc"].ColumnName;
                ddlLvtype.DataValueField = dsLvondty.Tables[0].Columns["Leave_code"].ColumnName;
                ddlLvtype.DataBind();
                ddlLvtype.Items.Insert(0, new ListItem("Select All", string.Empty));
                ddlLvtype.SelectedValue = "Select All";

                ddlYear.DataSource = dsLvondty.Tables[1];
                ddlYear.DataTextField = dsLvondty.Tables[1].Columns["Prsntyr"].ColumnName;
                ddlYear.DataValueField = dsLvondty.Tables[1].Columns["Prsntyr"].ColumnName;
                ddlYear.DataBind();
                ddlYear.Items.Insert(0, new ListItem("Select", string.Empty));
                ddlYear.SelectedValue = "Select";
            }
            #region SQLEXCEPTION
            catch (SqlException sqlException)
            {
                string errDesc;
                errDesc = "Error while Filling Dropdown Lists.";

                ErrorLog obj = new ErrorLog();
                obj.WriteToErrorLog(errDesc + " Session Id involved: " + SessionId.ToString(), "Message: " + sqlException.Message + "\n SP Name: " + sqlException.Procedure + "\n Line No.: " + sqlException.LineNumber, "SQL Exception");
                Response.Redirect("ErrMsg.aspx?Err=" + errDesc, true);
            }
            #endregion
            #region OBJECTEXCEPTION
            catch (Exception objException)
            {
                string errDesc;
                errDesc = "Error while Filling Dropdown Lists.";

                ErrorLog obj = new ErrorLog();
                obj.WriteToErrorLog(errDesc + " Session Id involved: " + SessionId.ToString(), "Message: " + objException.Message + "\n Method Name: " + objException.TargetSite, "Application Exception");
                Response.Redirect("ErrMsg.aspx?Err=" + errDesc, true);
            }
            #endregion

        }

        protected void ddlYear_SelectedIndexChanged(object sender, EventArgs e)
        {
            BindDetails();

        }
        protected void ddlLvtype_SelectedIndexChanged(object sender, EventArgs e)
        {
            BindDetails();
        }
        protected void btnGo_Click(object sender, EventArgs e)
        {
            BindDetails();
        }
        public void BindDetails()
        {
            try
            {
                SessionId = Convert.ToInt32(Session["UserID"]);
                btnOk.Visible = true;
                objLvondty = new Leave_Onduty_DtlsBF();
                dsLvondty = new DataSet();
                if (txtEmpno.Text != string.Empty)
                    empNo = Convert.ToInt32(txtEmpno.Text);

                if (ddlYear.SelectedItem.Value != string.Empty)
                    Year = Convert.ToInt16(ddlYear.SelectedItem.Text);
                else
                    Year = 0;
                if (ddlLvtype.SelectedItem.Value != string.Empty)
                    leavType = Convert.ToChar(ddlLvtype.SelectedItem.Value);
                else
                    leavType = '0';
                dsLvondty = objLvondty.GetVarLvdtlsBF(empNo, Year, leavType);
                if (dsLvondty.Tables[2].Rows.Count != 0)
                {

                    if (Convert.ToInt16(Session["DesgLevel"]) < Convert.ToInt16(dsLvondty.Tables[2].Rows[0]["emp_desg_level_num"]))
                    {
                        if ((Session["LoginPrivilege"].ToString().Contains("LA-")) && (Session["LoginPrivilege"].ToString().Contains("LM-")) && (Session["LoginPrivilege"].ToString().Contains("LD-")))
                        {


                        }
                        else
                        {
                            Allow = "NO";
                            ScriptManager.RegisterStartupScript(this.Updt, typeof(string), "alertScript", "alert('You are not authorised to view Leave details of this Employee.');location.href='Leave_Onduty_Dtls.aspx';", true);
                        }
                    }

                }
                else
                {
                    ScriptManager.RegisterStartupScript(this.Updt, typeof(string), "alertScript", "alert('Enter valid Emp No.');location.href='Leave_Onduty_Dtls.aspx';", true);

                }
                if (dsLvondty.Tables[2].Rows.Count != 0 && Allow != "NO")
                {
                    tdEmpDtls.Visible = true;
                    tdLvbal.Visible = true;
                    tdLvdtl.Visible = true;

                    lblAssName.Text = dsLvondty.Tables[2].Rows[0]["NAME"].ToString();
                    lblDesig.Text = dsLvondty.Tables[2].Rows[0]["DESIGNATION"].ToString();
                    lblFunc.Text = dsLvondty.Tables[2].Rows[0]["VERTICAL"].ToString();
                    lblDept.Text = dsLvondty.Tables[2].Rows[0]["DEPARTMENT"].ToString();

                    if (dsLvondty.Tables[0].Rows.Count == 0)
                    {

                        lblMsglvbal.Visible = true;
                        lblMsglvbal.Text = "Records not available";
                    }
                    else
                    {
                        lblMsglvbal.Visible = false;
                    }
                    if (Allow != "NO")
                    {
                        rptLvbal.DataSource = dsLvondty.Tables[0];
                        rptLvbal.DataBind();
                    }


                    if (dsLvondty.Tables[1].Rows.Count == 0)
                    {
                        lblMsglvdtl.Visible = true;
                        lblMsglvdtl.Text = "Records not available";
                    }
                    else
                    {
                        lblMsglvdtl.Visible = false;
                    }

                    rptLvdtls.DataSource = dsLvondty.Tables[1];
                    rptLvdtls.DataBind();

                }
            }
            #region SQLEXCEPTION
            catch (SqlException sqlException)
            {
                string errDesc;
                errDesc = "Error in Bind Details method.";

                ErrorLog obj = new ErrorLog();
                obj.WriteToErrorLog(errDesc + " Session Id involved: " + SessionId.ToString(), "Message: " + sqlException.Message + "\n SP Name: " + sqlException.Procedure + "\n Line No.: " + sqlException.LineNumber, "SQL Exception");
                Response.Redirect("ErrMsg.aspx?Err=" + errDesc, true);
            }
            #endregion
            #region OBJECTEXCEPTION
            catch (Exception objException)
            {
                string errDesc;
                errDesc = "Error in Bind Details method.";

                ErrorLog obj = new ErrorLog();
                obj.WriteToErrorLog(errDesc + " Session Id involved: " + SessionId.ToString(), "Message: " + objException.Message + "\n Method Name: " + objException.TargetSite, "Application Exception");
                Response.Redirect("ErrMsg.aspx?Err=" + errDesc, true);
            }
            #endregion

        }

        protected void btnOk_Click(object sender, EventArgs e)
        {
            if (hdnRedirect.Value == "CANCEL")
            {

                Response.Redirect("Leave_Application_Approval.aspx");
            }


            if (hdnRedirect.Value == "CANCELAPPR")
            {

                Response.Redirect("Leave_Cancellation_Approval.aspx");

            }
            if (hdnRedirect.Value == string.Empty)
            {

                Response.Redirect("Leave_Onduty_Dtls.aspx");


            }


        }

        protected void lnkAssList_Click(object sender, EventArgs e)
        {

            ScriptManager.RegisterStartupScript(this, GetType(), "open", "window.open('Associate_Search.aspx?FROMPAGE=LvstsbalFrm', 'ProjectsList', 'width=720,height=400,left=100,top=100, scrollbars=yes,status');", true);


        }
    }
}