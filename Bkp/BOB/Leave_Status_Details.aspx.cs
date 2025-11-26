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
    public partial class Leave_Status_Details : System.Web.UI.Page
    {

        string refNo;
        public DataSet dsLvstsdtl;
        int empNo;
        string Redirect;
        Int32 SessionId;
        Leave_Status_DetailsBF objLvStsDtl;

        protected void Page_Load(object sender, EventArgs e)
        {
            #region SESSION EXPIRE INTIMATION
            if (Session["UserID"] == null)
            {
                Response.Write("<script language='javascript'>window.parent.document.location ='showerr.asp?heading=Relogin &tag=Relogin&err=Sorry.<BR>Your session has been inactive beyond the permissible time<BR>and you have been logged out. Please login again.';</script>");
                Response.End();
            }
            #endregion

            if (Request.QueryString["CnclRefNo"] != null && Request.QueryString["CnclRefNo"] != string.Empty)
            {
                Redirect = Request.QueryString["Flag"];
                refNo = Request.QueryString["CnclRefNo"];
                empNo = Convert.ToInt32(Request.QueryString["CnclEmpNo"]);

            }
            else
            {
                empNo = Convert.ToInt32(Session["UserID"]);
                refNo = Request.QueryString["refNo"];
            }
            BindData(empNo, Convert.ToInt16(refNo));


        }
        public void BindData(int empNo, int refNo)
        {
            try
            {
                SessionId = Convert.ToInt32(Session["UserID"]);
                objLvStsDtl = new Leave_Status_DetailsBF();
                dsLvstsdtl = new DataSet();
                //Stored Procedure: HR_SP_LEAVE_STS_DTLS
                dsLvstsdtl = objLvStsDtl.GetLvStsdtlBF(empNo, refNo);
                if (dsLvstsdtl.Tables[0].Rows.Count > 0)
                {
                    lblLvtype.Text = dsLvstsdtl.Tables[0].Rows[0][0].ToString();
                    lblLvapldate.Text = dsLvstsdtl.Tables[0].Rows[0][1].ToString();
                    lblAprejdate.Text = dsLvstsdtl.Tables[0].Rows[0][2].ToString();
                    lblComremrks.Text = dsLvstsdtl.Tables[0].Rows[0][3].ToString();
                }
                if (dsLvstsdtl.Tables[1].Rows.Count > 0)
                {
                    rptLvstsdtl.DataSource = dsLvstsdtl.Tables[1];
                    rptLvstsdtl.DataBind();
                }
                if (dsLvstsdtl.Tables[2].Rows.Count > 0)
                {
                    lblAssocId.Text = dsLvstsdtl.Tables[2].Rows[0]["EMPNO"].ToString();
                    lblDesig.Text = dsLvstsdtl.Tables[2].Rows[0]["DESGDESC"].ToString();
                    lblFunc.Text = dsLvstsdtl.Tables[2].Rows[0]["FUNCDESC"].ToString();
                    lblDept.Text = dsLvstsdtl.Tables[2].Rows[0]["DEPT_DESC"].ToString();

                }

            }
            #region SQLEXCEPTION
            catch (SqlException sqlException)
            {
                string errDesc;
                errDesc = "Error in BindData() method of Leave Status Details.";

                ErrorLog obj = new ErrorLog();
                obj.WriteToErrorLog(errDesc + " Session Id involved: " + SessionId.ToString(), "Message: " + sqlException.Message + "\n SP Name: " + sqlException.Procedure + "\n Line No.: " + sqlException.LineNumber, "SQL Exception");
                Response.Redirect("ErrMsg.aspx?Err=" + errDesc, true);
            }
            #endregion
            #region OBJECTEXCEPTION
            catch (Exception objException)
            {
                string errDesc;
                errDesc = "Error in BindData() method of Leave Status Details.";

                ErrorLog obj = new ErrorLog();
                obj.WriteToErrorLog(errDesc + " Session Id involved: " + SessionId.ToString(), "Message: " + objException.Message + "\n Method Name: " + objException.TargetSite, "Application Exception");
                Response.Redirect("ErrMsg.aspx?Err=" + errDesc, true);
            }
            #endregion

        }
        protected void btnClose_Click(object sender, EventArgs e)
        {
            if (Redirect == "CNCLAPPR")
            {

                Response.Redirect("Leave_Cancellation_Approval.aspx");


            }

            Response.Redirect("Leave_Status.aspx");

        }
    }
}