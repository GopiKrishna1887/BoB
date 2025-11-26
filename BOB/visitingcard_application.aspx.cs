using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Business_Layer;
using Common_methods;
using System.Data;
using System.Data.SqlClient;

namespace Leave_Attendance
{
    public partial class visitingcard_application : System.Web.UI.Page
    {
        BLVisitingCardApplication BAL = new BLVisitingCardApplication();
        ErrorLog obj;

        private string strempno;
        public string _strempno
        {
            get { return strempno; }
            set { strempno = value; }
        }

        private string strName;
        public string _strName
        {
            get { return strName; }
            set { strName = value; }
        }

        private string strdesg;
        public string _strdesg
        {
            get { return strdesg; }
            set { strdesg = value; }
        }

        private string strVertical;
        public string _strVertical
        {
            get { return strVertical; }
            set { strVertical = value; }
        }

        private string stremail;
        public string _stremail
        {
            get { return stremail; }
            set { stremail = value; }
        }

        private string strdept;
        public string _strdept
        {
            get { return strdept; }
            set { strdept = value; }
        }

        private string strOfftelno;
        public string _strOfftelno
        {
            get { return strOfftelno; }
            set { strOfftelno = value; }
        }

        private string strDirectno;
        public string _strDirectno
        {
            get { return strDirectno; }
            set { strDirectno = value; }
        }

        private string strExtno;
        public string _strExtno
        {
            get { return strExtno; }
            set { strExtno = value; }
        }

        private string strmobile;
        public string _strmobile
        {
            get { return strmobile; }
            set { strmobile = value; }
        }

        private string strResno;
        public string _strResno
        {
            get { return strResno; }
            set { strResno = value; }
        }

        private string strFaxno;
        public string _strFaxno
        {
            get { return strFaxno; }
            set { strFaxno = value; }
        }

        private string strQty;
        public string _strQty
        {
            get { return strQty; }
            set { strQty = value; }
        }

        private string strVCidcode;
        public string _strVCidcode
        {
            get { return strVCidcode; }
            set { strVCidcode = value; }
        }

        private string strRemarks;
        public string _strRemarks
        {
            get { return strRemarks; }
            set { strRemarks = value; }
        }

        private string strAplldate;
        public string _strAplldate
        {
            get { return strAplldate; }
            set { strAplldate = value; }
        }

        private string strStas;
        public string _strStas
        {
            get { return strStas; }
            set { strStas = value; }
        }

        private string strActStatus;
        public string _strActStatus
        {
            get { return strActStatus; }
            set { strActStatus = value; }
        }

        private string strStatusdesc;
        public string _strStatusdesc
        {
            get { return strStatusdesc; }
            set { strStatusdesc = value; }
        }

        private string strMode;
        public string _strMode
        {
            get { return strMode; }
            set { strMode = value; }
        }

        private string strEmpno;
        public string _strEmpno
        {
            get { return strEmpno; }
            set { strEmpno = value; }
        }

        public string ErrDesc;
        protected void Page_Load(object sender, EventArgs e)
        {
            //Session["UserID"] = "38739";
            //Session["LoginPrivilege"] = "VC1-212121";

            if (Session["UserID"].ToString() == "")
            {
                Response.Write("<script language=\"javascript\">window.parent.document.location ='showerr.asp?heading=Relogin &tag=Relogin&err=Sorry.<BR>Your session has been inactive beyond the permissible time<BR>and you have been logged out. Please login again.';</script>");
            }

            if (((Session["LoginPrivilege"].ToString().Trim().IndexOf("VC1-", 0) + 1)
                      <= 0))
            {
                Response.Redirect("showerr.asp?err=You are not authorized to view this page.&heading=Visiting Cards-Approval");
            }


            string strSqlS = string.Empty;
            bool blnErr;
            blnErr = false;
            string strMode = string.Empty;
            DataSet dsVisiting;
            DataTable dtVisiting;
            DataSet dsEmp;
            DataTable dtEmp;
            string strEmpno = string.Empty;
            ErrDesc = string.Empty;


            if (Request.QueryString.AllKeys.Contains("mode"))
            {
                if (Request.QueryString["mode"].ToString().Trim() != "")
                {
                    strMode = Request.QueryString["mode"].ToString().Trim();
                }
                else
                {
                    strMode = Request.Form["hdnmode"].ToString().Trim();
                }
            }

            if (Request.QueryString.AllKeys.Contains("VC_ID"))
            {
                if (Request.QueryString["VC_ID"].ToString() != "")
                {
                    strVCidcode = Request.QueryString["VC_ID"].ToString();
                }
                else
                {
                    strVCidcode = Request.Form["hdnVC"].ToString();
                }
            }
            else
            {
                if (Session["vc_Id"] != null)
                {
                    strVCidcode = Session["vc_Id"].ToString();
                }
            }

            try
            {
                if (strMode == "EDIT" && Request.QueryString["s"] == "y")
                {
                    Session["vc_Id"] = strVCidcode;

                    DataSet dsVisitingDetails;
                    dsVisitingDetails = new DataSet();
                    dsVisitingDetails.Clear();
                    DataTable visitingDtls = new DataTable();
                    visitingDtls.Columns.Add("vcid");
                    visitingDtls.Columns.Add("empNo");
                    visitingDtls.Columns.Add("vcStatus");
                    visitingDtls.Columns.Add("remarks");

                    dsVisitingDetails.Tables.Add(visitingDtls);

                    DataRow drRow = dsVisitingDetails.Tables[0].NewRow();

                    drRow["vcid"] = strVCidcode;
                    drRow["empNo"] = string.Empty;
                    drRow["vcStatus"] = string.Empty;
                    drRow["remarks"] = string.Empty;

                    dsVisitingDetails.Tables[0].Rows.Add(drRow);

                    dsVisiting = new DataSet();

                    dsVisiting = BAL.GetVisitingCardDetails(Convert.ToInt32(Session["UserID"]), "GetVisitingCardDtls", dsVisitingDetails.GetXml());
                    dtVisiting = dsVisiting.Tables[0];

                    if (dtVisiting.Rows.Count > 0 && dtVisiting != null)
                    {
                        foreach (DataRow dr in dtVisiting.Rows)
                        {
                            strRemarks = dr["VC_REMARKS"].ToString();
                            strQty = dr["VC_QTY"].ToString();
                            strAplldate = dr["VC_APPLIED_DATE"].ToString();
                            strStas = dr["VC_STATUS"].ToString();
                            strEmpno = dr["ASS_ID"].ToString();

                            Session["currentStatus"] = strStas;

                            if (strStas == "P")
                            {
                                strActStatus = "A";
                            }
                            else if (strStas == "A")
                            {
                                strActStatus = "I";
                            }
                            else if (strStas == "I")
                            {
                                strActStatus = "S";
                            }

                            if (strActStatus == "A")
                            {
                                strStatusdesc = "Sent For Printing";
                            }

                            else if (strActStatus == "I")
                            {
                                strStatusdesc = "Available for Issue";
                            }

                            else if (strActStatus == "S")
                            {
                                strStatusdesc = "Serviced";
                            }
                        }
                    }

                    DataSet dsEmpDtls;
                    dsEmpDtls = new DataSet();
                    dsEmpDtls.Clear();
                    DataTable employeeDtls = new DataTable();
                    employeeDtls.Columns.Add("vcid");
                    employeeDtls.Columns.Add("empNo");
                    employeeDtls.Columns.Add("vcStatus");
                    employeeDtls.Columns.Add("remarks");

                    dsEmpDtls.Tables.Add(employeeDtls);

                    DataRow drRows = dsEmpDtls.Tables[0].NewRow();

                    drRows["vcid"] = string.Empty;
                    drRows["empNo"] = strEmpno;
                    drRows["vcStatus"] = string.Empty;
                    drRows["remarks"] = string.Empty;

                    dsEmpDtls.Tables[0].Rows.Add(drRows);

                    dsEmp = new DataSet();

                    dsEmp = BAL.GetEmployeeDetails(Convert.ToInt32(Session["UserID"].ToString()), "GetEmpDtls", dsEmpDtls.GetXml());
                    dtEmp = dsEmp.Tables[0];

                    if (dtEmp.Rows.Count > 0 && dtEmp != null)
                    {
                        foreach (DataRow dr in dtEmp.Rows)
                        {
                            strempno = dr["empno"].ToString();
                            strName = dr["name"].ToString();
                            strdesg = dr["DesgDesc"].ToString();
                            stremail = dr["email"].ToString();
                            strVertical = dr["Func_Desc"].ToString();
                            strdept = dr["Dept_Desc"].ToString();
                            strExtno = dr["phone_extn"].ToString();
                            strDirectno = dr["phone_direct"].ToString();
                            strOfftelno = dr["office_telphno"].ToString();
                            strResno = dr["phone1"].ToString();
                            strmobile = dr["mobile"].ToString();
                            strFaxno = dr["faxno"].ToString();
                        }
                    }
                }
            }
            catch (SqlException sqlException)
            {
                ErrDesc = "Error occurred while getting Visiting card details or Employee details data in visitingcard_application page";
                obj = new ErrorLog();
                obj.WriteToErrorLog(ErrDesc + " Session Id involved: " + Session["UserID"].ToString(), "Message: " + sqlException.Message + "\n SP Name: " + sqlException.Procedure + "\n Line No.: " + sqlException.LineNumber, "SQL Exception");
                Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);
            }

            catch (Exception objException)
            {
                ErrDesc = "Error occurred while Visiting card details or Employee details data in visitingcard_application page";
                obj = new ErrorLog();
                obj.WriteToErrorLog(ErrDesc + " Session Id involved: " + Session["UserID"].ToString(), "Message: " + objException.Message + "\n Method Name: " + objException.TargetSite, "Application Exception");
                Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);
            }

            try
            {
                bool tag2 = Request.QueryString.AllKeys.Contains("tag");
                if (tag2)
                {
                    if (strMode == "EDIT" && Request.QueryString["tag"].ToString() == "sub")
                    {
                        DataSet dsVisitingDetails;
                        dsVisitingDetails = new DataSet();
                        dsVisitingDetails.Clear();
                        DataTable visitingDtls = new DataTable();
                        visitingDtls.Columns.Add("vcid");
                        visitingDtls.Columns.Add("empNo");
                        visitingDtls.Columns.Add("vcStatus");
                        visitingDtls.Columns.Add("remarks");

                        dsVisitingDetails.Tables.Add(visitingDtls);

                        DataRow drRow = dsVisitingDetails.Tables[0].NewRow();

                        drRow["vcid"] = strVCidcode;
                        drRow["empNo"] = string.Empty;
                        drRow["vcStatus"] = string.Empty;
                        drRow["remarks"] = string.Empty;

                        dsVisitingDetails.Tables[0].Rows.Add(drRow);

                        dsVisiting = new DataSet();

                        dsVisiting = BAL.GetVisitingCardDetails(Convert.ToInt32(Session["UserID"]), "GetVisitingCardDtls", dsVisitingDetails.GetXml());
                        dtVisiting = dsVisiting.Tables[0];

                        if (dtVisiting.Rows.Count > 0 && dtVisiting != null)
                        {
                            foreach (DataRow dr in dtVisiting.Rows)
                            {
                                strRemarks = dr["VC_REMARKS"].ToString();
                                strQty = dr["VC_QTY"].ToString();
                                strAplldate = dr["VC_APPLIED_DATE"].ToString();
                                strStas = dr["VC_STATUS"].ToString();
                                strEmpno = dr["ASS_ID"].ToString();

                                Session["currentStatus"] = strStas;

                                if (strStas == "P")
                                {
                                    strActStatus = "A";
                                }
                                else if (strStas == "A")
                                {
                                    strActStatus = "I";
                                }
                                else if (strStas == "I")
                                {
                                    strActStatus = "S";
                                }

                                if (strActStatus == "A")
                                {
                                    strStatusdesc = "Sent For Printing";
                                }
                                else if (strActStatus == "I")
                                {
                                    strStatusdesc = "Available for Issue";
                                }
                                else if (strActStatus == "S")
                                {
                                    strStatusdesc = "Serviced";
                                }
                            }
                        }

                        DataSet dsEmpDtls;
                        dsEmpDtls = new DataSet();
                        dsEmpDtls.Clear();
                        DataTable employeeDtls = new DataTable();
                        employeeDtls.Columns.Add("vcid");
                        employeeDtls.Columns.Add("empNo");
                        employeeDtls.Columns.Add("vcStatus");
                        employeeDtls.Columns.Add("remarks");

                        dsEmpDtls.Tables.Add(employeeDtls);

                        DataRow drRows = dsEmpDtls.Tables[0].NewRow();

                        drRows["vcid"] = string.Empty;
                        drRows["empNo"] = strEmpno;
                        drRows["vcStatus"] = string.Empty;
                        drRows["remarks"] = string.Empty;

                        dsEmpDtls.Tables[0].Rows.Add(drRows);

                        dsEmp = BAL.GetEmployeeDetails(Convert.ToInt32(Session["UserID"].ToString()), "GetEmpDtls", dsEmpDtls.GetXml());
                        dtEmp = dsEmp.Tables[0];

                        if (dtEmp.Rows.Count > 0 && dtEmp != null)
                        {
                            foreach (DataRow dr in dtEmp.Rows)
                            {
                                strempno = dr["empno"].ToString();
                                strName = dr["name"].ToString();
                                strdesg = dr["DesgDesc"].ToString();
                                stremail = dr["email"].ToString();
                                strVertical = dr["Func_Desc"].ToString();
                                strdept = dr["Dept_Desc"].ToString();
                                strExtno = dr["phone_extn"].ToString();
                                strDirectno = dr["phone_direct"].ToString();
                                strOfftelno = dr["office_telphno"].ToString();
                                strResno = dr["phone1"].ToString();
                                strmobile = dr["mobile"].ToString();
                                strFaxno = dr["faxno"].ToString();
                            }
                        }
                    }
                }
            }
            catch (SqlException sqlException)
            {
                ErrDesc = "Error occurred while getting Visiting card details or Employee details data for editing in visitingcard_application page";
                obj = new ErrorLog();
                obj.WriteToErrorLog(ErrDesc + " Session Id involved: " + Session["UserID"].ToString(), "Message: " + sqlException.Message + "\n SP Name: " + sqlException.Procedure + "\n Line No.: " + sqlException.LineNumber, "SQL Exception");
                Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);
            }

            catch (Exception objException)
            {
                ErrDesc = "Error occurred while getting Visiting card details or Employee details data for editing in visitingcard_application page";
                obj = new ErrorLog();
                obj.WriteToErrorLog(ErrDesc + " Session Id involved: " + Session["UserID"].ToString(), "Message: " + objException.Message + "\n Method Name: " + objException.TargetSite, "Application Exception");
                Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);
            }


            try
            {
                bool tagSubmit = Request.QueryString.AllKeys.Contains("tag");
                if (tagSubmit)
                {
                    string result = string.Empty;

                    DataSet dsVisitingDetails;
                    dsVisitingDetails = new DataSet();
                    dsVisitingDetails.Clear();
                    DataTable visitingDtls = new DataTable();
                    visitingDtls.Columns.Add("vcid");
                    visitingDtls.Columns.Add("empNo");
                    visitingDtls.Columns.Add("vcStatus");
                    visitingDtls.Columns.Add("remarks");

                    dsVisitingDetails.Tables.Add(visitingDtls);

                    DataRow drRow = dsVisitingDetails.Tables[0].NewRow();

                    drRow["vcid"] = strVCidcode;
                    drRow["empNo"] = string.Empty;
                    drRow["vcStatus"] = Request.Form["cmdStatus"].ToString();
                    drRow["remarks"] = Request.Form["txtApprRemks"].ToString();

                    dsVisitingDetails.Tables[0].Rows.Add(drRow);

                    result = BAL.UpdateVisitingDetails(Convert.ToInt32(Session["UserID"]), "UpdateVisitingDtls", dsVisitingDetails.GetXml());


                    strActStatus = Request.Form["cmdStatus"].ToString();

                    if (strActStatus == "A")
                    {
                        strStatusdesc = "Sent For Printing";
                    }
                    else if (strActStatus == "I")
                    {
                        strStatusdesc = "Available for Issue";
                    }
                    else if (strActStatus == "S")
                    {
                        strStatusdesc = "Serviced";
                    }

                    if (result != null)
                    {
                        blnErr = true;

                        // DataSet dsVisitingDetails;
                        dsVisitingDetails = new DataSet();
                        dsVisitingDetails.Clear();
                        visitingDtls = new DataTable();
                        visitingDtls.Columns.Add("vcid");
                        visitingDtls.Columns.Add("empNo");
                        visitingDtls.Columns.Add("vcStatus");
                        visitingDtls.Columns.Add("remarks");

                        dsVisitingDetails.Tables.Add(visitingDtls);

                        drRow = dsVisitingDetails.Tables[0].NewRow();

                        drRow["vcid"] = strVCidcode;
                        drRow["empNo"] = string.Empty;
                        drRow["vcStatus"] = string.Empty;
                        drRow["remarks"] = string.Empty;

                        dsVisitingDetails.Tables[0].Rows.Add(drRow);

                        dsVisiting = new DataSet();

                        dsVisiting = BAL.GetVisitingCardDetails(Convert.ToInt32(Session["UserID"]), "GetVisitingCardDtls", dsVisitingDetails.GetXml());
                        dtVisiting = dsVisiting.Tables[0];

                        if (dtVisiting.Rows.Count > 0 && dtVisiting != null)
                        {
                            foreach (DataRow dr in dtVisiting.Rows)
                            {
                                strRemarks = dr["VC_REMARKS"].ToString();
                                strQty = dr["VC_QTY"].ToString();
                                strAplldate = dr["VC_APPLIED_DATE"].ToString();
                                strStas = dr["VC_STATUS"].ToString();
                                strEmpno = dr["ASS_ID"].ToString();

                                Session["currentStatus"] = strStas;

                                if (strStas == "P")
                                {
                                    strActStatus = "A";
                                }
                                else if (strStas == "A")
                                {
                                    strActStatus = "I";
                                }
                                else if (strStas == "I")
                                {
                                    strActStatus = "S";
                                }


                                if (strActStatus == "A")
                                {
                                    strStatusdesc = "Sent For Printing";
                                }
                                else if (strActStatus == "I")
                                {
                                    strStatusdesc = "Available for Issue";
                                }
                                else if (strActStatus == "S")
                                {
                                    strStatusdesc = "Serviced";
                                }
                            }
                        }

                        DataSet dsEmpDtls;
                        dsEmpDtls = new DataSet();
                        dsEmpDtls.Clear();
                        DataTable employeeDtls = new DataTable();
                        employeeDtls.Columns.Add("vcid");
                        employeeDtls.Columns.Add("empNo");
                        employeeDtls.Columns.Add("vcStatus");
                        employeeDtls.Columns.Add("remarks");

                        dsEmpDtls.Tables.Add(employeeDtls);

                        DataRow drRows = dsEmpDtls.Tables[0].NewRow();

                        drRows["vcid"] = string.Empty;
                        drRows["empNo"] = strEmpno;
                        drRows["vcStatus"] = string.Empty;
                        drRows["remarks"] = string.Empty;

                        dsEmpDtls.Tables[0].Rows.Add(drRows);

                        dsEmp = BAL.GetEmployeeDetails(Convert.ToInt32(Session["UserID"].ToString()), "GetEmpDtls", dsEmpDtls.GetXml());
                        dtEmp = dsEmp.Tables[0];

                        if (dtEmp.Rows.Count > 0 && dtEmp != null)
                        {
                            foreach (DataRow dr in dtEmp.Rows)
                            {
                                strempno = dr["empno"].ToString();
                                strName = dr["name"].ToString();
                                strdesg = dr["DesgDesc"].ToString();
                                stremail = dr["email"].ToString();
                                strVertical = dr["Func_Desc"].ToString();
                                strdept = dr["Dept_Desc"].ToString();
                                strExtno = dr["phone_extn"].ToString();
                                strDirectno = dr["phone_direct"].ToString();
                                strOfftelno = dr["office_telphno"].ToString();
                                strResno = dr["phone1"].ToString();
                                strmobile = dr["mobile"].ToString();
                                strFaxno = dr["faxno"].ToString();

                            }
                        }
                    }
                }
            }
            catch (SqlException sqlException)
            {
                ErrDesc = "Error occurred while Updating Visiting card details in visitingcard_application page";
                obj = new ErrorLog();
                obj.WriteToErrorLog(ErrDesc + " Session Id involved: " + Session["UserID"].ToString(), "Message: " + sqlException.Message + "\n SP Name: " + sqlException.Procedure + "\n Line No.: " + sqlException.LineNumber, "SQL Exception");
                Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);
            }

            catch (Exception objException)
            {
                ErrDesc = "Error occurred while Updating Visiting card details in visitingcard_application page";
                obj = new ErrorLog();
                obj.WriteToErrorLog(ErrDesc + " Session Id involved: " + Session["UserID"].ToString(), "Message: " + objException.Message + "\n Method Name: " + objException.TargetSite, "Application Exception");
                Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);
            }

        }

        protected void btnCancel_Click(object sender, EventArgs e)
        {
            if (strStas == null || strStas == string.Empty)
            {
                Session["vcStatus"] = Session["currentStatus"].ToString();
            }
            else
            {
                Session["vcStatus"] = strStas;
            }

            Response.Redirect("visitingcards_Process.aspx?tag=GO", false);
        }
    }
}