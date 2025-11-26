using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Configuration;
using System.Collections;
using System.Data;
using System.Data.SqlClient;
using Business_Layer;
using Common_methods;

namespace Leave_Attendance
{
    public partial class visitingcards_process : System.Web.UI.Page
    {
        BLVisitingCardsProcess BAL = new BLVisitingCardsProcess();
        ErrorLog obj;

        private bool blnMsg;
        public bool _blnMsg
        {
            get { return blnMsg; }
            set { blnMsg = value; }
        }

        private bool blnFlag;
        public bool _blnFlag
        {
            get { return blnFlag; }
            set { blnFlag = value; }
        }

        private int sno;
        public int _sno
        {
            get { return sno; }
            set { sno = value; }
        }

        private int intRecnt;
        public int _intRecnt
        {
            get { return intRecnt; }
            set { intRecnt = value; }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            string ErrDesc;
            //Session["UserID"] = "38739";
            //Session["LoginPrivilege"] = "VC1-212121";


            if ((Session["UserID"].ToString() == ""))
            {
                Response.Write("<script language=\"javascript\">window.parent.document.location =\'showerr.asp?heading=Relogin &tag=Relo" +
                "gin&err=Sorry.<BR>Your session has been inactive beyond the permissible time<BR>and you have been lo" +
                "gged out. Please login again.\';</script>");
            }

            if (((Session["LoginPrivilege"].ToString().Trim().IndexOf("VC1-", 0) + 1)
                        <= 0))
            {
                Response.Redirect("showerr.asp?err=You are not authorized to view this page.&heading=Visiting Cards-Approval");
            }

            String sDate = DateTime.Now.ToString();
            DateTime datevalue = (Convert.ToDateTime(sDate.ToString()));

            int curDate = datevalue.Day;
            int curMonth = datevalue.Month;
            String intCYear = datevalue.Year.ToString();

            string intday;
            string intmnth;
            string strCurrDate;
            string strchkStatus = string.Empty;

            if (curDate < 10)
            {
                intday = ("0" + curDate);
            }
            else
            {
                intday = curDate.ToString();
            }

            if (curMonth < 10)
            {
                intmnth = ("0" + curMonth);
            }
            else
            {
                intmnth = curMonth.ToString();
            }

            strCurrDate = (intday + ("/"
                        + (intmnth + ("/" + intCYear))));

            string strVert = string.Empty;
            string strdept = string.Empty;
            string strloc = string.Empty;
            string strstas = string.Empty;
            DateTime? strFrmdate = null;
            DateTime? strTodate = null;
            string strstatus;
            blnMsg = false;
            blnFlag = false;

            string result;
            DataTable dtFunct;
            DataTable dtDept;
            DataTable dtLoc;
            string chkBoxvalue = string.Empty;
            DataSet ds;

            string strsql = string.Empty;
            DataTable dtVistg = new DataTable();

            formVisitingCards.FindControl("btnsent").Visible = false;
            formVisitingCards.FindControl("btnIssue").Visible = false;
            formVisitingCards.FindControl("btnserve").Visible = false;

            try
            {
                //Filling Vertical Dropdown
                dtFunct = new DataTable();

                ds = new DataSet();
                ds = BAL.GetFunctMaster(Convert.ToInt32(Session["UserID"]), "VisitProcFunct", null, "<Newdataset></Newdataset>");
                dtFunct = ds.Tables[0];

                if (cmbVert.Items.Count == 0)
                {
                    cmbVert.Items.Add(new ListItem("ALL", "ALL"));
                    foreach (DataRow dr in dtFunct.Rows)
                    {
                        cmbVert.Items.Add(new ListItem(dr["FUNC_DESC"].ToString(), dr["FUNC_CODE"].ToString()));
                    }
                }
                //End
            }
            catch (SqlException sqlException)
            {
                ErrDesc = "Error occurred while binding data to Vertical dropdown in visitingcards_process page";
                obj = new ErrorLog();
                obj.WriteToErrorLog(ErrDesc + " Session Id involved: " + Session["UserID"].ToString(), "Message: " + sqlException.Message + "\n SP Name: " + sqlException.Procedure + "\n Line No.: " + sqlException.LineNumber, "SQL Exception");
                Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);
            }

            catch (Exception objException)
            {
                ErrDesc = "Error occurred while binding data to Vertical dropdown in visitingcards_process page";
                obj = new ErrorLog();
                obj.WriteToErrorLog(ErrDesc + " Session Id involved: " + Session["UserID"].ToString(), "Message: " + objException.Message + "\n Method Name: " + objException.TargetSite, "Application Exception");
                Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);
            }


            try
            {
                ds = new DataSet();
                ds = BAL.GetLocationDetails(Convert.ToInt32(Session["UserID"]), "VisitProcLoc", null, "<Newdataset></Newdataset>");
                dtLoc = new DataTable();
                dtLoc = ds.Tables[0];

                //Filling Location Dropdown
                cmbLoc.Items.Add(new ListItem("ALL", "ALL"));
                foreach (DataRow dr in dtLoc.Rows)
                {
                    cmbLoc.Items.Add(new ListItem(dr["LOC_DESC"].ToString(), dr["loc_code"].ToString()));
                }
                //End

            }
            catch (SqlException sqlException)
            {
                ErrDesc = "Error occurred while binding data to Location dropdown in visitingcards_process page";
                obj = new ErrorLog();
                obj.WriteToErrorLog(ErrDesc + " Session Id involved: " + Session["UserID"].ToString(), "Message: " + sqlException.Message + "\n SP Name: " + sqlException.Procedure + "\n Line No.: " + sqlException.LineNumber, "SQL Exception");
                Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);
            }

            catch (Exception objException)
            {
                ErrDesc = "Error occurred while binding data to Location dropdown in visitingcards_process page";
                obj = new ErrorLog();
                obj.WriteToErrorLog(ErrDesc + " Session Id involved: " + Session["UserID"].ToString(), "Message: " + objException.Message + "\n Method Name: " + objException.TargetSite, "Application Exception");
                Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);
            }

            if (cmbDept.Items.Count == 0)
            {
                cmbDept.Items.Add(new ListItem("ALL", "ALL"));
            }

            try
            {
                //Filling Department DropDown
                bool vert = Request.QueryString.AllKeys.Contains("vert");
                if ((Request.QueryString["vert"] == "vert"))
                {

                    DataSet dsIndentDetails;
                    dsIndentDetails = new DataSet();
                    dsIndentDetails.Clear();
                    DataTable IndentDetails = new DataTable();
                    IndentDetails.Columns.Add("location");
                    IndentDetails.Columns.Add("offTelNo");
                    IndentDetails.Columns.Add("phnDirct");
                    IndentDetails.Columns.Add("phnExtn");
                    IndentDetails.Columns.Add("phone");
                    IndentDetails.Columns.Add("faxNo");
                    IndentDetails.Columns.Add("mobile");
                    IndentDetails.Columns.Add("disMobile");
                    IndentDetails.Columns.Add("remarks");
                    IndentDetails.Columns.Add("quantity");
                    IndentDetails.Columns.Add("addrs");
                    IndentDetails.Columns.Add("vert");
                    IndentDetails.Columns.Add("chkstatus");
                    IndentDetails.Columns.Add("VisitingcardQuery");

                    dsIndentDetails.Tables.Add(IndentDetails);

                    DataRow drRow = dsIndentDetails.Tables[0].NewRow();

                    drRow["location"] = string.Empty;
                    drRow["offTelNo"] = string.Empty;
                    drRow["phnDirct"] = string.Empty;
                    drRow["phnExtn"] = string.Empty;
                    drRow["phone"] = string.Empty;
                    drRow["faxNo"] = string.Empty;
                    drRow["mobile"] = string.Empty;
                    drRow["disMobile"] = string.Empty;
                    drRow["remarks"] = string.Empty;
                    drRow["quantity"] = string.Empty;
                    drRow["addrs"] = string.Empty;
                    drRow["vert"] = Request.Form["cmbVert"].ToString().Trim();
                    drRow["chkstatus"] = string.Empty;
                    drRow["VisitingcardQuery"] = string.Empty;

                    dsIndentDetails.Tables[0].Rows.Add(drRow);

                    ds = new DataSet();
                    ds = BAL.GetDepartmentDetails(Convert.ToInt32(Session["UserID"]), "VisitProcDept", null, dsIndentDetails.GetXml());
                    dtDept = new DataTable();
                    dtDept = ds.Tables[0];

                    cmbDept.Items.Clear();
                    cmbDept.Items.Add(new ListItem("ALL", "ALL"));

                    foreach (DataRow dr in dtDept.Rows)
                    {
                        cmbDept.Items.Add(new ListItem(dr["dept_desc"].ToString(), dr["dept_code"].ToString()));
                    }

                    return;

                }
                //End
            }
            catch (SqlException sqlException)
            {
                ErrDesc = "Error occurred while binding data to Department dropdown in visitingcards_process page";
                obj = new ErrorLog();
                obj.WriteToErrorLog(ErrDesc + " Session Id involved: " + Session["UserID"].ToString(), "Message: " + sqlException.Message + "\n SP Name: " + sqlException.Procedure + "\n Line No.: " + sqlException.LineNumber, "SQL Exception");
                Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);
            }

            catch (Exception objException)
            {
                ErrDesc = "Error occurred while binding data to Department dropdown in visitingcards_process page";
                obj = new ErrorLog();
                obj.WriteToErrorLog(ErrDesc + " Session Id involved: " + Session["UserID"].ToString(), "Message: " + objException.Message + "\n Method Name: " + objException.TargetSite, "Application Exception");
                Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);
            }

            if ((Request.QueryString["sel"] == "issue"))
            {
                strchkStatus = "I";
                List<string> listValues = new List<string>();

                try
                {
                    foreach (GridViewRow row in gvVCProcess.Rows)
                    {
                        if (row.RowType == DataControlRowType.DataRow)
                        {
                            string chbValue = row.Cells[4].Text.ToString();
                            CheckBox chkRow = (row.Cells[0].FindControl("chbVcProcess") as CheckBox);

                            if (chkRow.Checked)
                            {
                                listValues.Add(chbValue);
                            }
                        }
                    }

                    foreach (string strChk in listValues)
                    {

                        chkBoxvalue = strChk;

                        DataSet dsIndentDetails;
                        dsIndentDetails = new DataSet();
                        dsIndentDetails.Clear();
                        DataTable IndentDetails = new DataTable();
                        IndentDetails.Columns.Add("location");
                        IndentDetails.Columns.Add("offTelNo");
                        IndentDetails.Columns.Add("phnDirct");
                        IndentDetails.Columns.Add("phnExtn");
                        IndentDetails.Columns.Add("phone");
                        IndentDetails.Columns.Add("faxNo");
                        IndentDetails.Columns.Add("mobile");
                        IndentDetails.Columns.Add("disMobile");
                        IndentDetails.Columns.Add("remarks");
                        IndentDetails.Columns.Add("quantity");
                        IndentDetails.Columns.Add("addrs");
                        IndentDetails.Columns.Add("vert");
                        IndentDetails.Columns.Add("chkstatus");
                        IndentDetails.Columns.Add("VisitingcardQuery");

                        dsIndentDetails.Tables.Add(IndentDetails);

                        DataRow drRow = dsIndentDetails.Tables[0].NewRow();

                        drRow["location"] = string.Empty;
                        drRow["offTelNo"] = string.Empty;
                        drRow["phnDirct"] = string.Empty;
                        drRow["phnExtn"] = string.Empty;
                        drRow["phone"] = string.Empty;
                        drRow["faxNo"] = string.Empty;
                        drRow["mobile"] = string.Empty;
                        drRow["disMobile"] = string.Empty;
                        drRow["remarks"] = string.Empty;
                        drRow["quantity"] = string.Empty;
                        drRow["addrs"] = string.Empty;
                        drRow["vert"] = string.Empty;
                        drRow["chkstatus"] = strchkStatus;
                        drRow["VisitingcardQuery"] = string.Empty;

                        dsIndentDetails.Tables[0].Rows.Add(drRow);

                        result = BAL.UpdateVisitIssueServPrint(Convert.ToInt32(Session["UserID"]), "VisitProcUpdVisitIssue", chkBoxvalue.ToString(), dsIndentDetails.GetXml());

                        if (result != null)
                        {
                            blnMsg = true;
                        }
                    }
                }
                catch (SqlException sqlException)
                {
                    ErrDesc = "Error occurred while doing Issue operation in visitingcards_process page";
                    obj = new ErrorLog();
                    obj.WriteToErrorLog(ErrDesc + " Session Id involved: " + Session["UserID"].ToString(), "Message: " + sqlException.Message + "\n SP Name: " + sqlException.Procedure + "\n Line No.: " + sqlException.LineNumber, "SQL Exception");
                    Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);
                }

                catch (Exception objException)
                {
                    ErrDesc = "Error occurred while doing Issue operation in visitingcards_process page";
                    obj = new ErrorLog();
                    obj.WriteToErrorLog(ErrDesc + " Session Id involved: " + Session["UserID"].ToString(), "Message: " + objException.Message + "\n Method Name: " + objException.TargetSite, "Application Exception");
                    Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);
                }
            }

            if ((Request.QueryString["sel"] == "Serv"))
            {
                strchkStatus = "S";

                List<string> listValues = new List<string>();
                try
                {
                    foreach (GridViewRow row in gvVCProcess.Rows)
                    {
                        if (row.RowType == DataControlRowType.DataRow)
                        {
                            string chbValue = row.Cells[4].Text.ToString();
                            CheckBox chkRow = (row.Cells[0].FindControl("chbVcProcess") as CheckBox);

                            if (chkRow.Checked)
                            {
                                listValues.Add(chbValue);
                            }
                        }
                    }

                    foreach (string strChk in listValues)
                    {
                        chkBoxvalue = strChk;

                        DataSet dsIndentDetails;
                        dsIndentDetails = new DataSet();
                        dsIndentDetails.Clear();
                        DataTable IndentDetails = new DataTable();
                        IndentDetails.Columns.Add("location");
                        IndentDetails.Columns.Add("offTelNo");
                        IndentDetails.Columns.Add("phnDirct");
                        IndentDetails.Columns.Add("phnExtn");
                        IndentDetails.Columns.Add("phone");
                        IndentDetails.Columns.Add("faxNo");
                        IndentDetails.Columns.Add("mobile");
                        IndentDetails.Columns.Add("disMobile");
                        IndentDetails.Columns.Add("remarks");
                        IndentDetails.Columns.Add("quantity");
                        IndentDetails.Columns.Add("addrs");
                        IndentDetails.Columns.Add("vert");
                        IndentDetails.Columns.Add("chkstatus");
                        IndentDetails.Columns.Add("VisitingcardQuery");

                        dsIndentDetails.Tables.Add(IndentDetails);

                        DataRow drRow = dsIndentDetails.Tables[0].NewRow();

                        drRow["location"] = string.Empty;
                        drRow["offTelNo"] = string.Empty;
                        drRow["phnDirct"] = string.Empty;
                        drRow["phnExtn"] = string.Empty;
                        drRow["phone"] = string.Empty;
                        drRow["faxNo"] = string.Empty;
                        drRow["mobile"] = string.Empty;
                        drRow["disMobile"] = string.Empty;
                        drRow["remarks"] = string.Empty;
                        drRow["quantity"] = string.Empty;
                        drRow["addrs"] = string.Empty;
                        drRow["vert"] = string.Empty;
                        drRow["chkstatus"] = strchkStatus;
                        drRow["VisitingcardQuery"] = string.Empty;

                        dsIndentDetails.Tables[0].Rows.Add(drRow);

                        result = BAL.UpdateVisitIssueServPrint(Convert.ToInt32(Session["UserID"]), "VisitProcUpdVisitServ", chkBoxvalue, dsIndentDetails.GetXml());

                        if (result != null)
                        {
                            blnMsg = true;
                        }
                    }
                }
                catch (SqlException sqlException)
                {
                    ErrDesc = "Error occurred while doing Serviced operation in visitingcards_process page";
                    obj = new ErrorLog();
                    obj.WriteToErrorLog(ErrDesc + " Session Id involved: " + Session["UserID"].ToString(), "Message: " + sqlException.Message + "\n SP Name: " + sqlException.Procedure + "\n Line No.: " + sqlException.LineNumber, "SQL Exception");
                    Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);
                }

                catch (Exception objException)
                {
                    ErrDesc = "Error occurred while doing Serviced operation in visitingcards_process page";
                    obj = new ErrorLog();
                    obj.WriteToErrorLog(ErrDesc + " Session Id involved: " + Session["UserID"].ToString(), "Message: " + objException.Message + "\n Method Name: " + objException.TargetSite, "Application Exception");
                    Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);
                }
            }

            if ((Request.QueryString["sel"] == "Print"))
            {
                strchkStatus = "A";
                List<string> listValues = new List<string>();
                try
                {
                    foreach (GridViewRow row in gvVCProcess.Rows)
                    {
                        if (row.RowType == DataControlRowType.DataRow)
                        {
                            string chbValue = row.Cells[4].Text.ToString();
                            CheckBox chkRow = (row.Cells[0].FindControl("chbVcProcess") as CheckBox);

                            if (chkRow.Checked)
                            {
                                listValues.Add(chbValue);
                            }
                        }
                    }

                    foreach (string strChk in listValues)
                    {
                        chkBoxvalue = strChk;

                        DataSet dsIndentDetails;
                        dsIndentDetails = new DataSet();
                        dsIndentDetails.Clear();
                        DataTable IndentDetails = new DataTable();
                        IndentDetails.Columns.Add("location");
                        IndentDetails.Columns.Add("offTelNo");
                        IndentDetails.Columns.Add("phnDirct");
                        IndentDetails.Columns.Add("phnExtn");
                        IndentDetails.Columns.Add("phone");
                        IndentDetails.Columns.Add("faxNo");
                        IndentDetails.Columns.Add("mobile");
                        IndentDetails.Columns.Add("disMobile");
                        IndentDetails.Columns.Add("remarks");
                        IndentDetails.Columns.Add("quantity");
                        IndentDetails.Columns.Add("addrs");
                        IndentDetails.Columns.Add("vert");
                        IndentDetails.Columns.Add("chkstatus");
                        IndentDetails.Columns.Add("VisitingcardQuery");

                        dsIndentDetails.Tables.Add(IndentDetails);

                        DataRow drRow = dsIndentDetails.Tables[0].NewRow();

                        drRow["location"] = string.Empty;
                        drRow["offTelNo"] = string.Empty;
                        drRow["phnDirct"] = string.Empty;
                        drRow["phnExtn"] = string.Empty;
                        drRow["phone"] = string.Empty;
                        drRow["faxNo"] = string.Empty;
                        drRow["mobile"] = string.Empty;
                        drRow["disMobile"] = string.Empty;
                        drRow["remarks"] = string.Empty;
                        drRow["quantity"] = string.Empty;
                        drRow["addrs"] = string.Empty;
                        drRow["vert"] = string.Empty;
                        drRow["chkstatus"] = strchkStatus;
                        drRow["VisitingcardQuery"] = string.Empty;

                        dsIndentDetails.Tables[0].Rows.Add(drRow);

                        result = BAL.UpdateVisitIssueServPrint(Convert.ToInt32(Session["UserID"]), "VisitProcUpdVisitPrint", chkBoxvalue, dsIndentDetails.GetXml());

                        if (result != null)
                        {
                            blnMsg = true;
                        }
                    }
                }
                catch (SqlException sqlException)
                {
                    ErrDesc = "Error occurred while doing Print operation in visitingcards_process page";
                    obj = new ErrorLog();
                    obj.WriteToErrorLog(ErrDesc + " Session Id involved: " + Session["UserID"].ToString(), "Message: " + sqlException.Message + "\n SP Name: " + sqlException.Procedure + "\n Line No.: " + sqlException.LineNumber, "SQL Exception");
                    Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);
                }

                catch (Exception objException)
                {
                    ErrDesc = "Error occurred while doing Print operation in visitingcards_process page";
                    obj = new ErrorLog();
                    obj.WriteToErrorLog(ErrDesc + " Session Id involved: " + Session["UserID"].ToString(), "Message: " + objException.Message + "\n Method Name: " + objException.TargetSite, "Application Exception");
                    Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);
                }
            }


            try
            {
                bool tag = Request.QueryString.AllKeys.Contains("tag");
                if (tag)
                {
                    string vcStatusApplication = string.Empty;


                    if (Session["vcStatus"] != null)
                    {
                        vcStatusApplication = Session["vcStatus"].ToString();
                    }

                    if (Request.QueryString["tag"].ToString().Trim() == "GO")
                    {
                        if (Request.Form.AllKeys.Contains("cmbVert"))
                        {
                            if (Request.Form["cmbVert"].ToString() != "")
                            {
                                strVert = Request.Form["cmbVert"].ToString().Trim();
                            }
                        }
                        if (Request.Form.AllKeys.Contains("cmbDept"))
                        {
                            if (Request.Form["cmbDept"].ToString() != "")
                            {
                                strdept = Request.Form["cmbDept"].ToString().Trim();
                            }
                        }

                        if (Request.Form.AllKeys.Contains("cmbLoc"))
                        {
                            if (Request.Form["cmbLoc"].ToString() != "")
                            {
                                strloc = Request.Form["cmbLoc"].ToString().Trim();
                            }
                        }

                        if (Request.Form.AllKeys.Contains("cmbstatus"))
                        {
                            if (Request.Form["cmbstatus"].ToString() != "")
                            {
                                strstas = Request.Form["cmbstatus"].ToString().Trim();
                            }
                        }
                        else if (cmbstatus.Value != null && cmbstatus.Value != string.Empty && cmbstatus.Value != "")
                        {
                            strstas = cmbstatus.Value.ToString().Trim();
                        }

                        if (Request.Form.AllKeys.Contains("txtfromdate"))
                        {
                            if (Request.Form["txtfromdate"].ToString() != "")
                            {
                                strFrmdate = DateTime.ParseExact(Request.Form["txtfromdate"].ToString().Trim(), "dd/MM/yyyy", System.Globalization.CultureInfo.InvariantCulture);
                            }
                        }

                        if (Request.Form.AllKeys.Contains("txttodate"))
                        {
                            if (Request.Form["txttodate"].ToString() != "")
                            {
                                strTodate = DateTime.ParseExact(Request.Form["txttodate"].ToString().Trim(), "dd/MM/yyyy", System.Globalization.CultureInfo.InvariantCulture);
                            }
                        }

                        strsql = null;

                        if (strVert != "" && strVert.Trim() != "ALL")
                        {
                            strsql = strsql + " e.function_code = '" + strVert + "' and ";
                        }

                        if (strdept != "" && strdept != "ALL")
                        {
                            strsql = strsql + " e.dept_code = '" + strdept + "' and ";
                        }

                        if (strloc != "" && strloc != "ALL")
                        {
                            strsql = strsql + " e.location_code = '" + strloc + "' and ";
                        }

                        if (vcStatusApplication != null && vcStatusApplication != string.Empty && vcStatusApplication != "")
                        {
                            strsql = strsql + " v.VC_STATUS = '" + vcStatusApplication + "' and ";

                            ListItem liSelect = cmbstatus.Items.FindByText("select");
                            liSelect.Selected = false;
                            ListItem li = cmbstatus.Items.FindByValue(vcStatusApplication);
                            li.Selected = true;

                            Session["vcStatus"] = null;
                        }
                        else
                        {
                            if (strstas != "" && strstas != "select")
                            {
                                strsql = strsql + " v.VC_STATUS = '" + strstas + "' and ";
                            }
                            //else if (strchkStatus != "" && strchkStatus != null)
                            //{
                            //    strsql = strsql + " v.VC_STATUS = '" + strchkStatus + "' and ";
                            //}
                        }

                        if (strFrmdate != null && strTodate != null)
                        {
                            strsql = strsql + " vc_applied_date between '" + strFrmdate + "'   and '" + strTodate + "' and  ";
                        }

                        strsql = strsql + "2=2 order by v.vc_id";


                        DataSet dsIndentDetails;
                        dsIndentDetails = new DataSet();
                        dsIndentDetails.Clear();
                        DataTable IndentDetails = new DataTable();
                        IndentDetails.Columns.Add("location");
                        IndentDetails.Columns.Add("offTelNo");
                        IndentDetails.Columns.Add("phnDirct");
                        IndentDetails.Columns.Add("phnExtn");
                        IndentDetails.Columns.Add("phone");
                        IndentDetails.Columns.Add("faxNo");
                        IndentDetails.Columns.Add("mobile");
                        IndentDetails.Columns.Add("disMobile");
                        IndentDetails.Columns.Add("remarks");
                        IndentDetails.Columns.Add("quantity");
                        IndentDetails.Columns.Add("addrs");
                        IndentDetails.Columns.Add("vert");
                        IndentDetails.Columns.Add("chkstatus");
                        IndentDetails.Columns.Add("VisitingcardQuery");

                        dsIndentDetails.Tables.Add(IndentDetails);

                        DataRow drRow = dsIndentDetails.Tables[0].NewRow();

                        drRow["location"] = string.Empty;
                        drRow["offTelNo"] = string.Empty;
                        drRow["phnDirct"] = string.Empty;
                        drRow["phnExtn"] = string.Empty;
                        drRow["phone"] = string.Empty;
                        drRow["faxNo"] = string.Empty;
                        drRow["mobile"] = string.Empty;
                        drRow["disMobile"] = string.Empty;
                        drRow["remarks"] = string.Empty;
                        drRow["quantity"] = string.Empty;
                        drRow["addrs"] = string.Empty;
                        drRow["vert"] = string.Empty;
                        drRow["chkstatus"] = strchkStatus;
                        drRow["VisitingcardQuery"] = strsql;

                        dsIndentDetails.Tables[0].Rows.Add(drRow);

                        ds = new DataSet();
                        ds = BAL.GetVisitingCard(Convert.ToInt32(Session["UserID"]), "visitProcVisitingCard", null, dsIndentDetails.GetXml());
                        dtVistg = new DataTable();
                        dtVistg = ds.Tables[0];

                        gvVCProcess.DataSource = dtVistg;
                        gvVCProcess.DataBind();
                        blnFlag = true;

                        if (gvVCProcess.Rows.Count > 0)
                        {
                            if (strchkStatus != null && strchkStatus != string.Empty)
                            {
                                if (strchkStatus == "P")
                                {
                                    formVisitingCards.FindControl("btnsent").Visible = true;
                                    formVisitingCards.FindControl("btnIssue").Visible = false;
                                    formVisitingCards.FindControl("btnserve").Visible = false;
                                }

                                if (strchkStatus == "A")
                                {
                                    formVisitingCards.FindControl("btnIssue").Visible = true;
                                    formVisitingCards.FindControl("btnsent").Visible = false;
                                    formVisitingCards.FindControl("btnserve").Visible = false;
                                }
                                if (strchkStatus == "I")
                                {
                                    formVisitingCards.FindControl("btnserve").Visible = true;
                                    formVisitingCards.FindControl("btnsent").Visible = false;
                                    formVisitingCards.FindControl("btnIssue").Visible = false;
                                }
                            }

                            if (strstas != null && strstas != string.Empty)
                            {
                                if (strstas == "P")
                                {
                                    formVisitingCards.FindControl("btnsent").Visible = true;
                                    formVisitingCards.FindControl("btnIssue").Visible = false;
                                    formVisitingCards.FindControl("btnserve").Visible = false;
                                }

                                if (strstas == "A")
                                {
                                    formVisitingCards.FindControl("btnIssue").Visible = true;
                                    formVisitingCards.FindControl("btnsent").Visible = false;
                                    formVisitingCards.FindControl("btnserve").Visible = false;
                                }
                                if (strstas == "I")
                                {
                                    formVisitingCards.FindControl("btnserve").Visible = true;
                                    formVisitingCards.FindControl("btnsent").Visible = false;
                                    formVisitingCards.FindControl("btnIssue").Visible = false;
                                }
                            }
                        }
                    }
                }
            }
            catch (SqlException sqlException)
            {
                ErrDesc = "Error occurred while getting data for Indents created in given status in visitingcards_process page";
                obj = new ErrorLog();
                obj.WriteToErrorLog(ErrDesc + " Session Id involved: " + Session["UserID"].ToString(), "Message: " + sqlException.Message + "\n SP Name: " + sqlException.Procedure + "\n Line No.: " + sqlException.LineNumber, "SQL Exception");
                Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);
            }

            catch (Exception objException)
            {
                ErrDesc = "Error occurred while getting data for Indents created in given status in visitingcards_process page";
                obj = new ErrorLog();
                obj.WriteToErrorLog(ErrDesc + " Session Id involved: " + Session["UserID"].ToString(), "Message: " + objException.Message + "\n Method Name: " + objException.TargetSite, "Application Exception");
                Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);
            }
        }

        protected void gvVCProcess_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            if (e.Row.RowType == DataControlRowType.DataRow)
            {
                HyperLink hp = new HyperLink();
                hp.Text = e.Row.Cells[4].Text.ToString();
                hp.NavigateUrl = "visitingcard_application.aspx?mode=EDIT&s=y&VC_ID=" + e.Row.Cells[4].Text.ToString();
                hp.CssClass = "dd";

                e.Row.Cells[4].Controls.Add(hp);
            }

            if (e.Row.RowType == DataControlRowType.Header)
            {
                e.Row.Cells[2].Width = 80;
                e.Row.Cells[3].Width = 130;
                e.Row.Cells[4].Width = 80;
                e.Row.Cells[5].Width = 150;
                e.Row.Cells[6].Width = 150;
                e.Row.Cells[7].Width = 100;
                e.Row.Cells[8].Width = 100;
                e.Row.Cells[9].Width = 100;
                e.Row.Cells[10].Width = 200;
                e.Row.Cells[11].Width = 100;
            }
        }
    }
}