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
using System.Data.SqlClient;
using Business_Layer;
using Common_methods;

namespace Leave_Attendance
{
    public partial class Super_Annuation : System.Web.UI.Page
    {
        public string strLoginPrev, strEmpCode, strAdmin;
        public DataSet dsPfDetails;
        public double dClosingBal;
        public string strWidth;
        int SessionId;
        string ErrDesc;
        Common objCommon;
        ErrorLog obj;
        public Super_AnnuationBF objPFDetailsBF = new Super_AnnuationBF();

        protected void Page_Load(object sender, EventArgs e)
        {

            if (Session["UserID"] == null)
            {
                Response.Write("<script language='javascript'>window.parent.document.location ='showerr.asp?heading=Relogin &tag=Relogin&err=Sorry.<BR>Your session has been inactive beyond the permissible time<BR>and you have been logged out. Please login again.';</script>");
                Response.End();
            }
            SessionId = Convert.ToInt32(Session["UserId"]);
            strLoginPrev = Session["LoginPrivilege"].ToString().Trim();
            strEmpCode = Session["UserID"].ToString();
            if (strLoginPrev.Contains("SS-"))
            {
                txtEmpno.Visible = true;
                btGo.Visible = true;
                lblEmpno.Visible = true;
            }
            else
            {
                strAdmin = "N";
                lblEmpno.Visible = false;
                txtEmpno.Visible = false;
                btGo.Visible = false;
            }
            btGo.Attributes.Add("OnClick", "return onGo();");
            txtEmpno.Attributes.Add("Onblur", "return OnCheck();");

            if (!Page.IsPostBack)
            {
                FillPFDetails(strEmpCode);
            }

        }
        public void FillPFDetails(string empno)
        {
            try
            {

                dsPfDetails = objPFDetailsBF.GetEMPPFDetailsBF(empno);
                if (dsPfDetails.Tables.Count >= 0)
                {

                    if (dsPfDetails.Tables[0].Rows.Count > 0)
                    {
                        lblPolcyno.Text = "510113";
                        lblLicid.Text = dsPfDetails.Tables[0].Rows[0]["LIC_ID"].ToString();
                        lblEmpName.Text = dsPfDetails.Tables[0].Rows[0]["NAME"].ToString();
                        lblEmpid.Text = dsPfDetails.Tables[0].Rows[0]["EMPNO"].ToString();
                        lblDesg.Text = dsPfDetails.Tables[0].Rows[0]["DesgDesc"].ToString();
                        lblDOB.Text = dsPfDetails.Tables[0].Rows[0]["dateofbirth"].ToString();
                        lblDOJ.Text = dsPfDetails.Tables[0].Rows[0]["doj"].ToString();
                        lblDOE.Text = dsPfDetails.Tables[0].Rows[0]["dateofentry"].ToString();
                    }
                    if (dsPfDetails.Tables[1].Rows.Count > 0)
                    {
                        rptOB.DataSource = dsPfDetails.Tables[1];
                        rptOB.DataBind();
                        lblrptOB.Text = "";
                    }
                    else
                    {
                        rptOB.DataSource = "";
                        rptOB.DataBind();
                        lblrptOB.Text = "No Records";
                    }

                }
            }

            #region SQL EXCEPTION
            catch (SqlException sqlException)
            {
                ErrDesc = "Error occurred in FillPFDetails() of Super Annuation";
                obj = new ErrorLog();
                obj.WriteToErrorLog(ErrDesc + " Session Id involved: " + SessionId.ToString(), "Message: " + sqlException.Message + "\n SP Name: " + sqlException.Procedure + "\n Line No.: " + sqlException.LineNumber, "SQL Exception");
                Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);
            }
            #endregion
            #region OBJECT EXCEPTION
            catch (Exception objException)
            {
                ErrDesc = "Error occurred in FillPFDetails() of Super Annuation";
                obj = new ErrorLog();
                obj.WriteToErrorLog(ErrDesc + " Session Id involved: " + SessionId.ToString(), "Message: " + objException.Message + "\n Method Name: " + objException.TargetSite, "Application Exception");
                Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);
            }
            #endregion
        }

        protected void btnOk_Click(object sender, EventArgs e)
        {

            Response.Redirect("body.aspx");


        }
        protected void btGo_Click(object sender, EventArgs e)
        {
            try
            {
                dsPfDetails = objPFDetailsBF.GetEMPPFDetailsBF(txtEmpno.Text);
                if (dsPfDetails.Tables.Count >= 0)
                {
                    if (dsPfDetails.Tables[0].Rows.Count == 0)
                    {
                        Alert("No Super Annuation details available for this associate");

                    }
                    else
                    {
                        lblPolcyno.Text = "510113";
                        lblLicid.Text = dsPfDetails.Tables[0].Rows[0]["LIC_ID"].ToString();
                        lblEmpName.Text = dsPfDetails.Tables[0].Rows[0]["NAME"].ToString();
                        lblEmpid.Text = dsPfDetails.Tables[0].Rows[0]["EMPNO"].ToString();
                        lblDesg.Text = dsPfDetails.Tables[0].Rows[0]["DesgDesc"].ToString();
                        lblDOB.Text = dsPfDetails.Tables[0].Rows[0]["dateofbirth"].ToString();
                        lblDOJ.Text = dsPfDetails.Tables[0].Rows[0]["doj"].ToString();
                        lblDOE.Text = dsPfDetails.Tables[0].Rows[0]["dateofentry"].ToString();

                        if (dsPfDetails.Tables[1].Rows.Count > 0)
                        {
                            rptOB.DataSource = dsPfDetails.Tables[1];
                            rptOB.DataBind();
                            lblrptOB.Text = "";
                        }
                        else
                        {
                            lblrptOB.Text = "No Records";
                        }
                    }

                }

            }
            #region SQL EXCEPTION
            catch (SqlException sqlException)
            {
                ErrDesc = "Error occurred in btnGo_Click of Super Annuation";
                obj = new ErrorLog();
                obj.WriteToErrorLog(ErrDesc + " Session Id involved: " + SessionId.ToString(), "Message: " + sqlException.Message + "\n SP Name: " + sqlException.Procedure + "\n Line No.: " + sqlException.LineNumber, "SQL Exception");
                Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);
            }
            #endregion
            #region OBJECT EXCEPTION
            catch (Exception objException)
            {
                ErrDesc = "Error occurred in btnGo_Click of Super Annuation";
                obj = new ErrorLog();
                obj.WriteToErrorLog(ErrDesc + " Session Id involved: " + SessionId.ToString(), "Message: " + objException.Message + "\n Method Name: " + objException.TargetSite, "Application Exception");
                Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);
            }
            #endregion


        }

        public void Alert(string strMsg)
        {

            string strScript = "<script language=JavaScript>";
            strScript = "<script language=javascript> window.alert(" + "\"" + strMsg + "\"" + ") </script>";

            ClientScript.RegisterStartupScript(this.GetType(), "Alert", strScript);

        }


    }
}