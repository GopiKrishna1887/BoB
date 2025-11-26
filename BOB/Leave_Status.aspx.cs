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
    public partial class Leave_Status : System.Web.UI.Page
    {
        Leave_StatusBF objLvsts;
        public DataTable dtLvsts;
        public DataSet dsLvsts;
        int Month, Year, empNo;
        Int32 SessionId;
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
            empNo = Convert.ToInt32(Session["UserID"]);

            if (Request.QueryString["Lvtype"] != null && Request.QueryString["Lvtype"] != "")
            {
                leavType = Convert.ToChar(Request.QueryString["Lvtype"]);
            }
            else
            {
                leavType = '0';
            }
            if (!IsPostBack)
            {
                SessionId = Convert.ToInt32(Session["UserID"]);
                FillDdlType();
                BindRepeater(empNo, leavType);
            }
        }

        public void FillDdlType()
        {
            try
            {
                objLvsts = new Leave_StatusBF();
                dsLvsts = new DataSet();
                //Stored procedure: "HR_SP_GETLEAVETYPE"
                dsLvsts = objLvsts.GetLvTypeBF();

                ddlLvType.DataSource = dsLvsts.Tables[0];
                ddlLvType.DataTextField = dsLvsts.Tables[0].Columns["Leave_desc"].ColumnName;
                ddlLvType.DataValueField = dsLvsts.Tables[0].Columns["Leave_code"].ColumnName;
                ddlLvType.DataBind();
                ddlLvType.Items.Insert(0, new ListItem("Select All", string.Empty));
                ddlLvType.SelectedValue = "Select All";

                ddlYear.DataSource = dsLvsts.Tables[1];
                ddlYear.DataTextField = dsLvsts.Tables[1].Columns["Prsntyr"].ColumnName;
                ddlYear.DataValueField = dsLvsts.Tables[1].Columns["Prsntyr"].ColumnName;
                ddlYear.DataBind();
                ddlYear.SelectedIndex = 1;
                //ddlYear.Items.Insert(0, new ListItem("Select", string.Empty));
                //ddlYear.SelectedValue = "SELECT";
            }
            #region SQLEXCEPTION
            catch (SqlException sqlException)
            {
                string errDesc;
                errDesc = "Error while Filling Dropdown Lists in Leave Status";

                ErrorLog obj = new ErrorLog();
                obj.WriteToErrorLog(errDesc + " Session Id involved: " + SessionId.ToString(), "Message: " + sqlException.Message + "\n SP Name: " + sqlException.Procedure + "\n Line No.: " + sqlException.LineNumber, "SQL Exception");
                Response.Redirect("ErrMsg.aspx?Err=" + errDesc, true);
            }
            #endregion
            #region OBJECTEXCEPTION
            catch (Exception objException)
            {
                string errDesc;
                errDesc = "Error while Filling Dropdown Lists in Leave Status.";

                ErrorLog obj = new ErrorLog();
                obj.WriteToErrorLog(errDesc + " Session Id involved: " + SessionId.ToString(), "Message: " + objException.Message + "\n Method Name: " + objException.TargetSite, "Application Exception");
                Response.Redirect("ErrMsg.aspx?Err=" + errDesc, true);
            }
            #endregion


        }

        public void BindRepeater(int empNo, char lvType)
        {
            try
            {
                objLvsts = new Leave_StatusBF();
                // dtLvsts = new DataTable();
                dsLvsts = new DataSet();
                //Stored procedure:  HR_SP_LEAVE_STATUS
                dsLvsts = objLvsts.GetLvdtlsBF(empNo, lvType);
                if (dsLvsts.Tables[0].Rows.Count == 0)
                {
                    lblMsg.Visible = true;
                    lblMsg.Text = "No Leaves Applied Till Date";
                }

                rptLeavests.DataSource = dsLvsts.Tables[0];
                rptLeavests.DataBind();
                lblLeavesAppr.Text = dsLvsts.Tables[1].Rows[0][0].ToString();
            }
            #region SQLEXCEPTION
            catch (SqlException sqlException)
            {
                string errDesc;
                errDesc = "Error in BindRepeater method of Leave Status";

                ErrorLog obj = new ErrorLog();
                obj.WriteToErrorLog(errDesc + " Session Id involved: " + SessionId.ToString(), "Message: " + sqlException.Message + "\n SP Name: " + sqlException.Procedure + "\n Line No.: " + sqlException.LineNumber, "SQL Exception");
                Response.Redirect("ErrMsg.aspx?Err=" + errDesc, true);
            }
            #endregion
            #region OBJECTEXCEPTION
            catch (Exception objException)
            {
                string errDesc;
                errDesc = "Error in BindRepeater method of Leave Status.";

                ErrorLog obj = new ErrorLog();
                obj.WriteToErrorLog(errDesc + " Session Id involved: " + SessionId.ToString(), "Message: " + objException.Message + "\n Method Name: " + objException.TargetSite, "Application Exception");
                Response.Redirect("ErrMsg.aspx?Err=" + errDesc, true);
            }
            #endregion
        }
        protected void ddlMonth_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                SessionId = Convert.ToInt32(Session["UserID"]);
                objLvsts = new Leave_StatusBF();
                dsLvsts = new DataSet();
                if (ddlMonth.SelectedItem.Value != string.Empty)
                    Month = Convert.ToInt16(ddlMonth.SelectedItem.Value);
                else
                    Month = 0;
                if (ddlYear.SelectedItem.Value != string.Empty)
                    Year = Convert.ToInt16(ddlYear.SelectedItem.Text);
                else
                    Year = Convert.ToInt16(DateTime.Now.Year);
                if (ddlLvType.SelectedItem.Value != string.Empty)
                    leavType = Convert.ToChar(ddlLvType.SelectedItem.Value);
                else
                    leavType = '0';
                //Stored Procedure: HR_SP_LEAVESTS_FILTER
                dsLvsts = objLvsts.GetVarLvdtlsBF(empNo, Month, Year, leavType);
                if (dsLvsts.Tables[0].Rows.Count == 0)
                {
                    lblMsg.Visible = true;
                    lblMsg.Text = "No Leaves Applied";
                }
                else
                    lblMsg.Visible = false;


                rptLeavests.DataSource = dsLvsts.Tables[0];
                rptLeavests.DataBind();

                lblLeavesAppr.Text = dsLvsts.Tables[1].Rows[0][0].ToString();
            }
            #region SQLEXCEPTION
            catch (SqlException sqlException)
            {
                string errDesc;
                errDesc = "Error in Month Selected index Changed Event in Leave Status";

                ErrorLog obj = new ErrorLog();
                obj.WriteToErrorLog(errDesc + " Session Id involved: " + SessionId.ToString(), "Message: " + sqlException.Message + "\n SP Name: " + sqlException.Procedure + "\n Line No.: " + sqlException.LineNumber, "SQL Exception");
                Response.Redirect("ErrMsg.aspx?Err=" + errDesc, true);
            }
            #endregion
            #region OBJECTEXCEPTION
            catch (Exception objException)
            {
                string errDesc;
                errDesc = "Error in Month Selected index Changed Event in Leave Status";

                ErrorLog obj = new ErrorLog();
                obj.WriteToErrorLog(errDesc + " Session Id involved: " + SessionId.ToString(), "Message: " + objException.Message + "\n Method Name: " + objException.TargetSite, "Application Exception");
                Response.Redirect("ErrMsg.aspx?Err=" + errDesc, true);
            }
            #endregion

        }
        protected void ddlYear_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                SessionId = Convert.ToInt32(Session["UserID"]);
                objLvsts = new Leave_StatusBF();
                dsLvsts = new DataSet();
                if (ddlMonth.SelectedItem.Value != string.Empty)
                    Month = Convert.ToInt16(ddlMonth.SelectedItem.Value);
                else
                    Month = 0;
                if (ddlYear.SelectedItem.Value != string.Empty)
                    Year = Convert.ToInt16(ddlYear.SelectedItem.Text);
                else
                    Year = Convert.ToInt16(DateTime.Now.Year);
                if (ddlLvType.SelectedItem.Value != string.Empty)
                    leavType = Convert.ToChar(ddlLvType.SelectedItem.Value);
                else
                    leavType = '0';
                //Stored Procedure: HR_SP_LEAVESTS_FILTER
                dsLvsts = objLvsts.GetVarLvdtlsBF(empNo, Month, Year, leavType);
                if (dsLvsts.Tables[0].Rows.Count == 0)
                {
                    lblMsg.Visible = true;
                    lblMsg.Text = "No Leaves Applied";
                }
                else
                    lblMsg.Visible = false;
                rptLeavests.DataSource = dsLvsts.Tables[0];
                rptLeavests.DataBind();
                lblLeavesAppr.Text = dsLvsts.Tables[1].Rows[0][0].ToString();
            }
            #region SQLEXCEPTION
            catch (SqlException sqlException)
            {
                string errDesc;
                errDesc = "Error in Year Selected index Changed Event in Leave Status";

                ErrorLog obj = new ErrorLog();
                obj.WriteToErrorLog(errDesc + " Session Id involved: " + SessionId.ToString(), "Message: " + sqlException.Message + "\n SP Name: " + sqlException.Procedure + "\n Line No.: " + sqlException.LineNumber, "SQL Exception");
                Response.Redirect("ErrMsg.aspx?Err=" + errDesc, true);
            }
            #endregion
            #region OBJECTEXCEPTION
            catch (Exception objException)
            {
                string errDesc;
                errDesc = "Error in Year Selected index Changed Event in Leave Status";

                ErrorLog obj = new ErrorLog();
                obj.WriteToErrorLog(errDesc + " Session Id involved: " + SessionId.ToString(), "Message: " + objException.Message + "\n Method Name: " + objException.TargetSite, "Application Exception");
                Response.Redirect("ErrMsg.aspx?Err=" + errDesc, true);
            }
            #endregion

        }
        protected void ddlLvType_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                SessionId = Convert.ToInt32(Session["UserID"]);
                objLvsts = new Leave_StatusBF();
                dsLvsts = new DataSet();
                if (ddlMonth.SelectedItem.Value != string.Empty)
                    Month = Convert.ToInt16(ddlMonth.SelectedItem.Value);
                else
                    Month = 0;
                if (ddlYear.SelectedItem.Value != string.Empty)
                    Year = Convert.ToInt16(ddlYear.SelectedItem.Text);
                else
                    Year = Convert.ToInt16(DateTime.Now.Year);
                if (ddlLvType.SelectedItem.Value != string.Empty)
                    leavType = Convert.ToChar(ddlLvType.SelectedItem.Value);
                else
                    leavType = '0';
                //Stored Procedure: HR_SP_LEAVESTS_FILTER
                dsLvsts = objLvsts.GetVarLvdtlsBF(empNo, Month, Year, leavType);
                if (dsLvsts.Tables[0].Rows.Count == 0)
                {
                    lblMsg.Visible = true;
                    lblMsg.Text = "No Leaves Applied";
                }
                else
                    lblMsg.Visible = false;
                rptLeavests.DataSource = dsLvsts.Tables[0];
                rptLeavests.DataBind();
                lblLeavesAppr.Text = dsLvsts.Tables[1].Rows[0][0].ToString();
            }
            #region SQLEXCEPTION
            catch (SqlException sqlException)
            {
                string errDesc;
                errDesc = "Error in LeaveType Selected index Changed Event in Leave Status";

                ErrorLog obj = new ErrorLog();
                obj.WriteToErrorLog(errDesc + " Session Id involved: " + SessionId.ToString(), "Message: " + sqlException.Message + "\n SP Name: " + sqlException.Procedure + "\n Line No.: " + sqlException.LineNumber, "SQL Exception");
                Response.Redirect("ErrMsg.aspx?Err=" + errDesc, true);
            }
            #endregion
            #region OBJECTEXCEPTION
            catch (Exception objException)
            {
                string errDesc;
                errDesc = "Error in LeaveType Selected index Changed Event in Leave Status";

                ErrorLog obj = new ErrorLog();
                obj.WriteToErrorLog(errDesc + " Session Id involved: " + SessionId.ToString(), "Message: " + objException.Message + "\n Method Name: " + objException.TargetSite, "Application Exception");
                Response.Redirect("ErrMsg.aspx?Err=" + errDesc, true);
            }
            #endregion

        }


    }
}