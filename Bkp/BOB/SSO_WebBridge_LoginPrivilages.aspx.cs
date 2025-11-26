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
using System.Text;
using System.Net;
using System.Xml;
using Common_methods;
using System.Data.SqlClient;

namespace Leave_Attendance
{
    public partial class SSO_WebBridge_LoginPrivilages : System.Web.UI.Page
    {

        DataSet dsLoginPrv;
        ApplicationBF objAppBF;
        string subCategories = "WEBBRIDGE";
        UserDetails_WebBridge udWeb = new UserDetails_WebBridge();

        #region Generic Class for SubCategories
        public class Category
        {
            private string _name;
            private string _SsoName;

            public string Name
            {
                get { return _name; }
                set { _name = value; }
            }

            public string SName
            {
                get { return _SsoName; }
                set { _SsoName = value; }
            }
        }
        #endregion

        public List<Category> _categories = new List<Category>();

        protected void Page_Load(object sender, EventArgs e)
        {
            //For WIndows Authentication
            udWeb.checkuser();

            Session["UID"] = Session["UserID"];


            #region Javascript Validation on Submit and Modify
            btnSubmit.Attributes.Add("Onclick", "return FnDataValidate()");
            btnModify.Attributes.Add("Onclick", "return FnDataValidate()");
            #endregion

        //    Session["UID"] = "9243";
            if (!IsPostBack)
            {
                //if (Session["UID"] == null)
                //{
                //    Response.Redirect(Common.SSO_SESSIONEXPIRE);
                //}
                txtEmpNo.Text = "";
                BindData();
                btnSub2.Enabled = false;
                btnSub.Enabled = false;
            }
        }

        public void BindData()
        {

            objAppBF = new ApplicationBF();
            char[] arr = new char[] { '0' };
            string EmpNumer = txtEmpNo.Text.TrimStart(arr);
            try
            {
                if ((string)ViewState["Empid"] == null)
                {
                    dsLoginPrv = objAppBF.GetPrivBF("", "", "", "", "", "", "", "", "", "", "", "USRACCESSDTLS");
                    gvSubCategory.DataSource = CreateTable();
                    gvSubCategory.DataBind();

                }
                else
                {
                    dsLoginPrv = objAppBF.GetPrivBF("", EmpNumer, "INTERNET", "", "", "", "", "", "", "", "", "USRACCESSDTLS");

                    if (dsLoginPrv.Tables["ELIGIBLESUBSERV"].Rows.Count > 0)
                    {

                        if (dsLoginPrv.Tables["ELIGIBLESUBSERV"].Rows[0][0].ToString().Trim() == "N")
                        {
                            Alert("User Doen't Exist", (string)ViewState["Empid"].ToString(), "G");
                            ViewState["Empid"] = null;
                            BindData();
                            txtEmpNo.Text = "";
                            txtName.Text = "";
                        }
                        else if (dsLoginPrv.Tables["ELIGIBLESUBSERV"].Rows[0][0].ToString().Trim() == "L")
                        {
                            Alert("User Left the organization", (string)ViewState["Empid"].ToString(), "G");
                            ViewState["Empid"] = null;
                            BindData();
                            txtEmpNo.Text = "";
                            txtName.Text = "";
                        }
                        else
                        {
                            #region Information Binding
                            DataRow[] drrows = dsLoginPrv.Tables["ELIGIBLESUBSERV"].Select("SSO_CATEGORY='WEBBRIDGE'");
                            foreach (GridViewRow gvrow in gvSubCategory.Rows)
                            {
                                RadioButton rbtnActive = (RadioButton)gvrow.FindControl("rbtnActive");
                                RadioButton rbtnInActive = (RadioButton)gvrow.FindControl("rbtnInActive");
                                Label lblSubServ = (Label)gvrow.FindControl("lblSubCat");
                                rbtnActive.Checked = false;
                                rbtnInActive.Checked = false;
                                for (int i = 0; i < drrows.Length; i++)
                                {
                                    if (lblSubServ.Text == drrows[i].ItemArray[7].ToString().Trim())
                                    {
                                        rbtnActive.Checked = true;
                                    }
                                }

                            }
                            Recheck();

                            #endregion
                            txtEmpNo.Text = (string)ViewState["Empid"];
                            btnSub2.Enabled = false;
                            btnSub.Enabled = false;
                            txtName.Text = dsLoginPrv.Tables["EMPNAME"].Rows[0][0].ToString().Trim();
                        }
                    }
                    else
                    {
                        foreach (GridViewRow gvrow in gvSubCategory.Rows)
                        {
                            RadioButton rbtnActive = (RadioButton)gvrow.FindControl("rbtnActive");
                            RadioButton rbtnInActive = (RadioButton)gvrow.FindControl("rbtnInActive");
                            Label lblSubServ = (Label)gvrow.FindControl("lblSubCat");
                            rbtnActive.Checked = false;
                            rbtnInActive.Checked = true;
                        }


                        txtName.Text = "";
                    }

                }
                //lblAct.Text = dsLoginPrv.Tables["ACTIVE"].Rows[0][0].ToString();
                //lblInact.Text = dsLoginPrv.Tables["ACTIVE"].Rows[0][1].ToString();
            }
            catch (SqlException sqlEx)
            {
                string errDesc;
                errDesc = "Error While Executing The Current Request";

                ErrorLog obj = new ErrorLog();
                obj.WriteToErrorLog(errDesc, "Message: " + sqlEx.Message + "\n SP Name: " + sqlEx.Procedure + "\n Line No.: " + sqlEx.LineNumber, "SQL Exception");
                Response.Redirect("SSO_ErrorMessage.aspx?Err=" + errDesc, false);
            }
            catch (Exception Ex)
            {
                string errDesc;
                errDesc = "Error While Executing The Current Request";

                ErrorLog obj = new ErrorLog();
                obj.WriteToErrorLog(errDesc, "Message: " + Ex.Message + "\n Method Name: " + Ex.TargetSite, "Application Exception");
                Response.Redirect("SSO_ErrorMessage.aspx?Err=" + errDesc, false);
            }
        }

        public void Recheck()
        {

            foreach (GridViewRow gvrow in gvSubCategory.Rows)
            {
                RadioButton rbtnActive = (RadioButton)gvrow.FindControl("rbtnActive");
                RadioButton rbtnInActive = (RadioButton)gvrow.FindControl("rbtnInActive");
                Label lblSubServ = (Label)gvrow.FindControl("lblSubCat");
                if (rbtnActive.Checked == false)
                {
                    rbtnInActive.Checked = true;
                }

            }
        }

        public void Alert(string Msg, string Userid, string Mode)
        {
            string strScript;
            if (Mode == "G")
                strScript = "window.alert(" + "\"" + Userid + ": " + Msg + "\"" + ");";
            else
                strScript = "window.alert(" + "\"" + Msg + "\"" + ");";
            System.Web.UI.ScriptManager.RegisterClientScriptBlock(this, this.GetType(), "Alert", strScript, true);
            //ScriptManager.RegisterStartupScript(this, GetType(), "CloseWindow", strScript + "opener.document.location.href='SSO_LoginPrivilages.aspx';", true);

        }

        public void btnModify_Click(object sender, EventArgs e)
        {
            //pnlempdata.Enabled = true;
            DisablePanel("M");
            btnSub.Enabled = true;
            btnSub2.Enabled = true;
        }

        public List<Category> CreateTable()
        {
            _categories = new List<Category>();

            //DataView dview = dsLoginPrv.Tables["SUBSERVICES"];
            //dview.RowFilter = "SSO_CATEGORY= 'WEBBRIDGE'";
            DataRow[] drrows = dsLoginPrv.Tables["SUBSERVICES"].Select("SSO_CATEGORY='WEBBRIDGE'");

            for (int i = 0; i < drrows.Length; i++)
            {
                Category category = new Category();
                category.Name = drrows[i].ItemArray[0].ToString().Trim();
                category.SName = drrows[i].ItemArray[7].ToString().Trim();
                _categories.Add(category);
            }

            return _categories;
        }

        public void gvCategoryRowCrtd(object sender, GridViewRowEventArgs e)
        {

            if (e.Row.RowType == DataControlRowType.DataRow)
            {
                e.Row.BackColor = System.Drawing.ColorTranslator.FromHtml("#FFC54E");
            }
        }

        public void btnSubmit_Click(object sender, EventArgs e)
        {
            //objAppBF = new ApplicationBF();
            char[] arr = new char[] { '0' };
            string EmpNumer = txtEmpNo.Text.TrimStart(arr);
            txtEmpNo.Text = EmpNumer;

            #region Submit
            if (sender.Equals(btnSubmit))
            {
                try
                {
                    ViewState["Empid"] = EmpNumer;
                    BindData();
                    DisablePanel("G");
                    btnSub.Enabled = false;
                    btnSub2.Enabled = false;
                }
                catch (SqlException sqlEx)
                {
                    string errDesc;
                    errDesc = "Error While Executing The Current Request";

                    ErrorLog obj = new ErrorLog();
                    obj.WriteToErrorLog(errDesc, "Message: " + sqlEx.Message + "\n SP Name: " + sqlEx.Procedure + "\n Line No.: " + sqlEx.LineNumber, "SQL Exception");
                    Response.Redirect("SSO_ErrorMessage.aspx?Err=" + errDesc, false);
                }
                catch (Exception Ex)
                {
                    string errDesc;
                    errDesc = "Error While Executing The Current Request";

                    ErrorLog obj = new ErrorLog();
                    obj.WriteToErrorLog(errDesc, "Message: " + Ex.Message + "\n Method Name: " + Ex.TargetSite, "Application Exception");
                    Response.Redirect("SSO_ErrorMessage.aspx?Err=" + errDesc, false);
                }
            }
            #endregion

            else if (sender.Equals(btnSub) || sender.Equals(btnSub2))
            {
                string Active = string.Empty;
                objAppBF = new ApplicationBF();
                DataTable dtTable = new DataTable();
                DataSet dsTable = new DataSet();
                dtTable.Clear();
                dtTable.TableName = "SSOPERM";

                dtTable.Columns.Add("EMPLOYEE_NO", typeof(string));
                dtTable.Columns.Add("APPLICATION_CODE", typeof(string));
                dtTable.Columns.Add("ACTIVE", typeof(string));
                dtTable.Columns.Add("Sno", typeof(string));
                int i = 0;
                int flag = 0;

                dtTable.Rows.Clear();
                ViewState["Empid"] = EmpNumer;

                try
                {
                    foreach (GridViewRow gcrow in gvSubCategory.Rows)
                    {
                        Label lblSubServ = (Label)gcrow.FindControl("lblSubCat");
                        RadioButton rbtnActive = (RadioButton)gcrow.FindControl("rbtnActive");
                        if (rbtnActive.Checked)
                            Active = "Y";
                        else
                            Active = "N";
                        DataRow drSSOApp = dtTable.NewRow();
                        drSSOApp["EMPLOYEE_NO"] = EmpNumer; //"9243";
                        drSSOApp["APPLICATION_CODE"] = lblSubServ.Text;
                        drSSOApp["ACTIVE"] = Active;
                        drSSOApp["Sno"] = i.ToString();
                        dtTable.Rows.Add(drSSOApp);
                        i = i + 1;

                    }
                    for (int J = 0; J < dtTable.Rows.Count; J++)
                    {
                        if (dtTable.Rows[J]["ACTIVE"].ToString() == "Y")
                        {
                            DataRow drSSOApp = dtTable.NewRow();
                            drSSOApp["EMPLOYEE_NO"] = EmpNumer; //"9243";
                            drSSOApp["APPLICATION_CODE"] = "WEBBRIDGE";
                            drSSOApp["ACTIVE"] = "Y";
                            drSSOApp["Sno"] = dtTable.Rows.Count;
                            dtTable.Rows.Add(drSSOApp);
                            flag = 0;
                            break;
                        }
                        else
                        {
                            flag = 1;

                        }
                    }
                    if (flag == 1)
                    {
                        DataRow drSSOApp = dtTable.NewRow();
                        drSSOApp["EMPLOYEE_NO"] = EmpNumer; //"9243";
                        drSSOApp["APPLICATION_CODE"] = "WEBBRIDGE";
                        drSSOApp["ACTIVE"] = "N";
                        drSSOApp["Sno"] = dtTable.Rows.Count;
                        dtTable.Rows.Add(drSSOApp);
                    }



                    dsTable.Tables.Add(dtTable);
                    //txtEmpNo.Text = "9243";//Session["UID"].ToString()
                    //BindData();
                    int result = objAppBF.InsertPrivBF(dsTable.GetXml(), EmpNumer, Session["UID"].ToString(), dtTable.Rows.Count.ToString());// Session["UID"].ToString().Trim()
                    Alert("User Privilages for Empid" + " " + EmpNumer + " " + "Updated Successfully", EmpNumer, "I");

                    BindData();
                    DisablePanel("G");
                    ViewState["Empid"] = null;

                }
                catch (SqlException sqlEx)
                {
                    string errDesc;
                    errDesc = "Error While Executing The Current Request";

                    ErrorLog obj = new ErrorLog();
                    obj.WriteToErrorLog(errDesc, "Message: " + sqlEx.Message + "\n SP Name: " + sqlEx.Procedure + "\n Line No.: " + sqlEx.LineNumber, "SQL Exception");
                    Response.Redirect("SSO_ErrorMessage.aspx?Err=" + errDesc, false);
                }
                catch (Exception Ex)
                {
                    string errDesc;
                    errDesc = "Error While Executing The Current Request";

                    ErrorLog obj = new ErrorLog();
                    obj.WriteToErrorLog(errDesc, "Message: " + Ex.Message + "\n Method Name: " + Ex.TargetSite, "Application Exception");
                    Response.Redirect("SSO_ErrorMessage.aspx?Err=" + errDesc, false);
                }
            }
        }

        public void DisablePanel(string PMode)
        {
            foreach (GridViewRow gvrow in gvSubCategory.Rows)
            {
                Label lblSubServ = (Label)gvrow.FindControl("lblSubCat");
                RadioButton rbtnActive = (RadioButton)gvrow.FindControl("rbtnActive");
                RadioButton rbtnInActive = (RadioButton)gvrow.FindControl("rbtnInActive");
                DropDownList ddlUsergroup = (DropDownList)gvrow.FindControl("ddlUserGroup");

                if (PMode == "M")
                {
                    //if (subCategories.Contains(lblSubServ.Text.Trim()))
                    //{
                    //    rbtnActive.Enabled = false;
                    //    rbtnInActive.Enabled = false;
                    //    ddlUsergroup.Enabled = false;
                    //}
                    //else
                    //{
                    rbtnActive.Enabled = true;
                    rbtnInActive.Enabled = true;
                    ddlUsergroup.Enabled = true;
                    //}

                    //}
                }
                else if (PMode == "G")
                {
                    rbtnActive.Enabled = false;
                    rbtnInActive.Enabled = false;
                    ddlUsergroup.Enabled = false;
                }
                else
                {
                    rbtnActive.Enabled = true;
                    rbtnInActive.Enabled = true;
                    ddlUsergroup.Enabled = true;
                }
            }
        }

        public void btnCancel_Click(object sender, EventArgs e)
        {
            ScriptManager.RegisterStartupScript(this, GetType(), "CloseWindow", "window.close();", true);
        }

        public void btnReset_Click(object sender, EventArgs e)
        {
            try
            {
                ViewState["Empid"] = null;
                BindData();
                btnSub.Enabled = false;
                btnSub2.Enabled = false;
                txtEmpNo.Text = "";
                txtName.Text = "";
            }
            catch (SqlException sqlEx)
            {
                string errDesc;
                errDesc = "Error While Executing The Current Request";

                ErrorLog obj = new ErrorLog();
                obj.WriteToErrorLog(errDesc, "Message: " + sqlEx.Message + "\n SP Name: " + sqlEx.Procedure + "\n Line No.: " + sqlEx.LineNumber, "SQL Exception");
                Response.Redirect("SSO_ErrorMessage.aspx?Err=" + errDesc, false);
            }
            catch (Exception Ex)
            {
                string errDesc;
                errDesc = "Error While Executing The Current Request";

                ErrorLog obj = new ErrorLog();
                obj.WriteToErrorLog(errDesc, "Message: " + Ex.Message + "\n Method Name: " + Ex.TargetSite, "Application Exception");
                Response.Redirect("SSO_ErrorMessage.aspx?Err=" + errDesc, false);
            }

        }
    }
}