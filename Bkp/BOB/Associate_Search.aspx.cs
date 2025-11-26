using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Collections;
using System.Web.Security;
using System.Web.UI.WebControls.WebParts;
using System.Web.UI.HtmlControls;
using Business_Layer;
using Common_methods;

namespace Leave_Attendance
{
    public partial class Associate_Search : System.Web.UI.Page
    {
        DataSet dsAssocSearch;
        ErrorLog obj;
        string ErrDesc;
        int SessionId;
        Associate_SearchBF objAssocSearch = new Associate_SearchBF();

        protected void Page_Load(object sender, EventArgs e)
        {
            SessionId = Convert.ToInt32(Session["UserId"]);
            if (!IsPostBack)
            {
                btnSelect.Visible = false;
                btnSelTop.Visible = false;
                if (Request.QueryString["FROMPAGE"] != string.Empty && Request.QueryString["FROMPAGE"] != null)
                {
                    hdnQueryStrng.Value = Request.QueryString["FROMPAGE"].ToString();

                }

                BindDropdowns();


            }

            btnGo.Attributes.Add("onclick", "return fnGo()");
            btnSelect.Attributes.Add("onclick", "return fnSubmit()");
            btnSelTop.Attributes.Add("onclick", "return fnSubmit()");
            btnClose.Attributes.Add("onclick", "javascript:window.close();");


        }

        public void BindDropdowns()
        {
            try
            {
                dsAssocSearch = new DataSet();
                dsAssocSearch = objAssocSearch.GetAssociatesBF("DEFAULT", string.Empty, string.Empty, string.Empty, string.Empty);

                ddlLoc.DataSource = dsAssocSearch.Tables[0];
                ddlLoc.DataValueField = dsAssocSearch.Tables[0].Columns["LOC_CODE"].ColumnName;
                ddlLoc.DataTextField = dsAssocSearch.Tables[0].Columns["LOC_DESC"].ColumnName;
                ddlLoc.DataBind();
                ddlLoc.Items.Insert(0, new ListItem("Select", string.Empty));

                ddlVert.DataSource = dsAssocSearch.Tables[1];
                ddlVert.DataValueField = dsAssocSearch.Tables[1].Columns["Func_Code"].ColumnName;
                ddlVert.DataTextField = dsAssocSearch.Tables[1].Columns["Func_Desc"].ColumnName;
                ddlVert.DataBind();
                ddlVert.Items.Insert(0, new ListItem("Select", string.Empty));

                ddlDept.Items.Insert(0, new ListItem("Select", string.Empty));
                //ddlDept.SelectedValue = "All";
            }

            #region SQL EXCEPTION
            catch (SqlException sqlException)
            {
                ErrDesc = "Error occurred while binding dropdowns in Associate search";
                obj = new ErrorLog();
                obj.WriteToErrorLog(ErrDesc + " Session Id involved: " + SessionId.ToString(), "Message: " + sqlException.Message + "\n SP Name: " + sqlException.Procedure + "\n Line No.: " + sqlException.LineNumber, "SQL Exception");
                Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);
            }
            #endregion
            #region OBJECT EXCEPTION
            catch (Exception objException)
            {
                ErrDesc = "Error occurred while binding dropdowns in Associate search";
                obj = new ErrorLog();
                obj.WriteToErrorLog(ErrDesc + " Session Id involved: " + SessionId.ToString(), "Message: " + objException.Message + "\n Method Name: " + objException.TargetSite, "Application Exception");
                Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);
            }
            #endregion


        }

        private void BindData()
        {
            try
            {
                dsAssocSearch = new DataSet();

                dsAssocSearch = objAssocSearch.GetAssociatesBF("SEARCH", ddlVert.SelectedValue, ddlLoc.SelectedValue, ddlDept.SelectedValue, txtAssoc.Text);

                if (dsAssocSearch.Tables[0].Rows.Count > 0)
                {
                    trRow.Visible = false;
                    lblMsg.Visible = false;
                    rptAssList.DataSource = dsAssocSearch.Tables[0];// dtRequest.Rows[I].ToString();
                    rptAssList.DataBind();
                    btnSelect.Visible = true;
                    btnSelTop.Visible = true;
                }
                else
                {
                    rptAssList.DataSource = string.Empty;
                    rptAssList.DataBind();
                    trRow.Visible = true;
                    btnSelect.Visible = false;
                    btnSelTop.Visible = false;
                    lblMsg.Visible = true;
                    lblMsg.Text = "No Records";
                    lblMsg.Font.Bold = true;
                }
            }
            #region SQL EXCEPTION
            catch (SqlException sqlException)
            {
                ErrDesc = "Error occurred while binding data in Associate search";
                obj = new ErrorLog();
                obj.WriteToErrorLog(ErrDesc + " Session Id involved: " + SessionId.ToString(), "Message: " + sqlException.Message + "\n SP Name: " + sqlException.Procedure + "\n Line No.: " + sqlException.LineNumber, "SQL Exception");
                Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);
            }
            #endregion
            #region OBJECT EXCEPTION
            catch (Exception objException)
            {
                ErrDesc = "Error occurred while binding data in Associate search";
                obj = new ErrorLog();
                obj.WriteToErrorLog(ErrDesc + " Session Id involved: " + SessionId.ToString(), "Message: " + objException.Message + "\n Method Name: " + objException.TargetSite, "Application Exception");
                Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);
            }
            #endregion


        }


        protected void btnGo_Click(object sender, EventArgs e)
        {

            BindData();


        }

        protected void ddlVert_SelectedIndexChanged(object sender, EventArgs e)
        {

            Departments(ddlVert.SelectedValue);

        }

        public void Departments(string strVert)
        {
            try
            {

                if (ddlVert.SelectedValue == string.Empty)
                {
                    ddlDept.Items.Clear();
                    ddlDept.Items.Insert(0, new ListItem("Select", string.Empty));
                }
                else
                {
                    dsAssocSearch = new DataSet();
                    dsAssocSearch = objAssocSearch.GetAssociatesBF("DEPT", strVert, string.Empty, string.Empty, string.Empty);
                    ddlDept.DataSource = dsAssocSearch.Tables[0];
                    ddlDept.DataValueField = dsAssocSearch.Tables[0].Columns["Dept_Code"].ColumnName;
                    ddlDept.DataTextField = dsAssocSearch.Tables[0].Columns["Dept_Desc"].ColumnName;
                    ddlDept.DataBind();
                    ddlDept.Items.Insert(0, new ListItem("Select", string.Empty));
                }
            }

            #region SQL EXCEPTION
            catch (SqlException sqlException)
            {
                ErrDesc = "Error occurred while binding dept in Associate search";
                obj = new ErrorLog();
                obj.WriteToErrorLog(ErrDesc + " Session Id involved: " + SessionId.ToString(), "Message: " + sqlException.Message + "\n SP Name: " + sqlException.Procedure + "\n Line No.: " + sqlException.LineNumber, "SQL Exception");
                Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);
            }
            #endregion
            #region OBJECT EXCEPTION
            catch (Exception objException)
            {
                ErrDesc = "Error occurred while binding dept in Associate search";
                obj = new ErrorLog();
                obj.WriteToErrorLog(ErrDesc + " Session Id involved: " + SessionId.ToString(), "Message: " + objException.Message + "\n Method Name: " + objException.TargetSite, "Application Exception");
                Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);
            }
            #endregion

        }

    }
}