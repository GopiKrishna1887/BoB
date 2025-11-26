using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.IO;
using System.Data;
using Business_Layer;
using System.Data.SqlClient;
using Common_methods;

namespace Leave_Attendance
{
    public partial class indent_visitingcards_newindent : System.Web.UI.Page
    {
        BLIndentVisitingCardsNewIndent BAL = new BLIndentVisitingCardsNewIndent();
        ErrorLog obj;

        private string strRemarks;

        public string _strRemarks
        {
            get { return strRemarks; }
            set { strRemarks = value; }
        }

        private string strStatusGiven;
        public string _strStatusGiven
        {
            get { return strStatusGiven; }
            set { strStatusGiven = value; }
        }

        private string strQty;
        public string _strQty
        {
            get { return strQty; }
            set { strQty = value; }
        }

        private string strdesg;
        public string _strdesg
        {
            get { return strdesg; }
            set { strdesg = value; }
        }

        private string stremail;
        public string _stremail
        {
            get { return stremail; }
            set { stremail = value; }
        }


        private string strofftelno;
        public string _strofftelno
        {
            get { return strofftelno; }
            set { strofftelno = value; }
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

        private string strmobile;
        public string _strmobile
        {
            get { return strmobile; }
            set { strmobile = value; }
        }

        private string strRejRemarks;
        public string _strRejRemarks
        {
            get { return strRejRemarks; }
            set { strRejRemarks = value; }
        }

        private string strMode;
        public string _strMode
        {
            get { return strMode; }
            set { strMode = value; }
        }

        private string strVCidcode;
        public string _strVCidcode
        {
            get { return strVCidcode; }
            set { strVCidcode = value; }
        }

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

        private string strVertical;
        public string _strVertical
        {
            get { return strVertical; }
            set { strVertical = value; }
        }

        private string strdept;
        public string _strdept
        {
            get { return strdept; }
            set { strdept = value; }
        }

        private string strDisplayMobile;
        public string _strDisplayMobile
        {
            get { return strDisplayMobile; }
            set { strDisplayMobile = value; }
        }

        private string strVCid;
        public string _strVCid
        {
            get { return strVCid; }
            set { strVCid = value; }
        }

        private string strOfficeaddrs;
        public string _strOfficeaddrs
        {
            get { return strOfficeaddrs; }
            set { strOfficeaddrs = value; }
        }

        private bool blnErr;
        public bool _blnErr
        {
            get
            {
                return blnErr;
            }
            set
            {
                blnErr = value;
            }
        }

        private bool blnErrUpdate;
        public bool _blnErrUpdate
        {
            get
            {
                return blnErrUpdate;
            }
            set
            {
                blnErrUpdate = value;
            }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            //Session["UserID"] = "38739";
            //Session["loccode"] = "HYD";

            if ((Session["UserID"].ToString() == ""))
            {
                Response.Write("<script language=\"javascript\">window.parent.document.location =\'showerr.asp?heading=Relogin &tag=Relo" +
                "gin&err=Sorry.<BR>Your session has been inactive beyond the permissible time<BR>and you have been lo" +
                "gged out. Please login again.\';</script>");
            }
            blnErrUpdate = false;
            blnErr = false;
            DataSet ds;
            DataTable dtEmpMaster = new DataTable();
            DataTable dtLov = new DataTable();
            DataTable dtVistCard = new DataTable();
            DataTable dtVistCardDtls = new DataTable();
            DataTable dtEmpDtls = new DataTable();
            DataTable dtVDtls = new DataTable();
            DataTable dtofcAdd = new DataTable();
            string ErrDesc;

            bool mode = Request.QueryString.AllKeys.Contains("mode");
            if (mode)
            {
                if ((Request.QueryString["mode"].Trim() != ""))
                {
                    strMode = Request.QueryString["mode"].Trim();
                }
                else
                {
                    strMode = Request.Form["hdnmode"].Trim();
                }
            }


            bool vcid = Request.QueryString.AllKeys.Contains("VC_ID");
            if (vcid)
            {
                if ((Request.QueryString["VC_ID"] != ""))
                {
                    strVCidcode = Request.QueryString["VC_ID"];
                }
                else
                {
                    strVCidcode = Request.Form["hdnVC"];
                }
            }

            try
            {
                ds = new DataSet();
                ds = BAL.GetEmpMaster(Convert.ToInt32(Session["UserID"]), "EmpMasterDetails", null, "<Newdataset></Newdataset>");
                dtEmpMaster = ds.Tables[0];

                if (dtEmpMaster.Rows.Count > 0 && dtEmpMaster != null)
                {
                    foreach (DataRow dr in dtEmpMaster.Rows)
                    {
                        strempno = dr["empno"].ToString();
                        strName = dr["name"].ToString();
                        strdesg = dr["DesgDesc"].ToString();
                        stremail = dr["email"].ToString();
                        strVertical = dr["Func_Desc"].ToString();
                        strdept = dr["Dept_Desc"].ToString();
                        strExtno = dr["phone_extn"].ToString();
                        strDirectno = dr["phone_direct"].ToString();
                        strofftelno = dr["office_telphno"].ToString();
                        strResno = dr["phone1"].ToString();
                        strmobile = dr["mobile"].ToString();
                        strFaxno = dr["faxno"].ToString();
                        strDisplayMobile = dr["Displaymobile"].ToString();
                    }
                }
            }
            catch (SqlException sqlException)
            {
                ErrDesc = "Error occurred while getting Employee data in indent_visitingcards_newindent page";
                obj = new ErrorLog();
                obj.WriteToErrorLog(ErrDesc + " Session Id involved: " + Session["UserID"].ToString(), "Message: " + sqlException.Message + "\n SP Name: " + sqlException.Procedure + "\n Line No.: " + sqlException.LineNumber, "SQL Exception");
                Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);
            }

            catch (Exception objException)
            {
                ErrDesc = "Error occurred while getting Employee data  in indent_visitingcards_newindent page";
                obj = new ErrorLog();
                obj.WriteToErrorLog(ErrDesc + " Session Id involved: " + Session["UserID"].ToString(), "Message: " + objException.Message + "\n Method Name: " + objException.TargetSite, "Application Exception");
                Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);
            }

            if (strMode == "ADD")
            {
                strVCidcode = strVCid;
            }

            #region Location
            try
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

                drRow["location"] = Session["loccode"].ToString();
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
                drRow["chkstatus"] = string.Empty;
                drRow["VisitingcardQuery"] = string.Empty;

                dsIndentDetails.Tables[0].Rows.Add(drRow);

                ds = new DataSet();
                ds = BAL.GetOfcAddDetails(Convert.ToInt32(Session["UserID"]), "OfcAddDetails", null, dsIndentDetails.GetXml());
                dtofcAdd = ds.Tables[0];

                cbmAddrs.Items.Add(new ListItem("Select", ""));
                if (dtofcAdd.Rows.Count > 0 && dtofcAdd != null)
                {
                    foreach (DataRow dr in dtofcAdd.Rows)
                    {
                        cbmAddrs.Items.Add(new ListItem(dr["lov_value"].ToString(), dr["lov_code"].ToString()));
                    }
                }
            }
            catch (SqlException sqlException)
            {
                ErrDesc = "Error occurred while binding data to location dropdown in indent_visitingcards_newindent page";
                obj = new ErrorLog();
                obj.WriteToErrorLog(ErrDesc + " Session Id involved: " + Session["UserID"].ToString(), "Message: " + sqlException.Message + "\n SP Name: " + sqlException.Procedure + "\n Line No.: " + sqlException.LineNumber, "SQL Exception");
                Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);
            }

            catch (Exception objException)
            {
                ErrDesc = "Error occurred while binding data to location dropdown in indent_visitingcards_newindent page";
                obj = new ErrorLog();
                obj.WriteToErrorLog(ErrDesc + " Session Id involved: " + Session["UserID"].ToString(), "Message: " + objException.Message + "\n Method Name: " + objException.TargetSite, "Application Exception");
                Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);
            }
            #endregion

            #region Submitting
            // while submiting 

            bool modeAdd = Request.QueryString.AllKeys.Contains("mode");
            bool tag = Request.QueryString.AllKeys.Contains("tag");
            if (modeAdd && tag)
            {
                if (strMode == "ADD" && Request.QueryString["tag"].ToString().Trim() == "sub")
                {

                    string resultLov = BAL.UpdateLocationDetails(Convert.ToInt32(Session["UserID"].ToString()), "UpdLovDet", null, "<Newdataset></Newdataset>");
                    Console.Write("lov_details table is updated. Updated rows count is " + resultLov);

                    try
                    {
                        ds = new DataSet();
                        ds = BAL.GetLocationDetails(Convert.ToInt32(Session["UserID"]), "SelLovDet", null, "<Newdataset></Newdataset>");
                        dtLov = ds.Tables[0];

                        if (dtLov.Rows.Count > 0 && dtLov != null)
                        {
                            foreach (DataRow dr in dtLov.Rows)
                            {
                                strVCid = dr["field1_value"].ToString();
                            }
                        }
                    }
                    catch (SqlException sqlException)
                    {
                        ErrDesc = "Error occurred while updating vcid in  data in lov_details in indent_visitingcards_newindent page";
                        obj = new ErrorLog();
                        obj.WriteToErrorLog(ErrDesc + " Session Id involved: " + Session["UserID"].ToString(), "Message: " + sqlException.Message + "\n SP Name: " + sqlException.Procedure + "\n Line No.: " + sqlException.LineNumber, "SQL Exception");
                        Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);
                    }

                    catch (Exception objException)
                    {
                        ErrDesc = "Error occurred while updating vcid in  data in lov_details in indent_visitingcards_newindent page";
                        obj = new ErrorLog();
                        obj.WriteToErrorLog(ErrDesc + " Session Id involved: " + Session["UserID"].ToString(), "Message: " + objException.Message + "\n Method Name: " + objException.TargetSite, "Application Exception");
                        Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);
                    }


                    try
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
                        drRow["offTelNo"] = Request.Form["txtOfftelno"].ToString();
                        drRow["phnDirct"] = Request.Form["txtDirectno"].ToString();
                        drRow["phnExtn"] = Request.Form["txtExtno"].ToString();
                        drRow["phone"] = Request.Form["txtResno"].ToString();
                        drRow["faxNo"] = Request.Form["txtFaxno"].ToString();
                        drRow["mobile"] = Request.Form["txtmoble"].ToString();
                        drRow["disMobile"] = Request.Form["cbmMobile"].ToString();
                        drRow["remarks"] = string.Empty;
                        drRow["quantity"] = string.Empty;
                        drRow["addrs"] = string.Empty;
                        drRow["vert"] = string.Empty;
                        drRow["chkstatus"] = string.Empty;
                        drRow["VisitingcardQuery"] = string.Empty;

                        dsIndentDetails.Tables[0].Rows.Add(drRow);


                        //while updating employee details
                        string resultEmp = BAL.UpdateEmpDetails(Convert.ToInt32(Session["UserID"]), "UpdEmp", null, dsIndentDetails.GetXml());//Request.Form["txtOfftelno"].ToString(), Request.Form["txtDirectno"].ToString(), Request.Form["txtExtno"].ToString(), Request.Form["txtResno"].ToString(), Request.Form["txtFaxno"].ToString(), Request.Form["txtmoble"].ToString(), Request.Form["cbmMobile"].ToString());
                        Console.Write("employee_master table is updated. Updated rows count is " + resultEmp);

                    }
                    catch (SqlException sqlException)
                    {
                        ErrDesc = "Error occurred while updating data in employee_master in indent_visitingcards_newindent page";
                        obj = new ErrorLog();
                        obj.WriteToErrorLog(ErrDesc + " Session Id involved: " + Session["UserID"].ToString(), "Message: " + sqlException.Message + "\n SP Name: " + sqlException.Procedure + "\n Line No.: " + sqlException.LineNumber, "SQL Exception");
                        Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);
                    }

                    catch (Exception objException)
                    {
                        ErrDesc = "Error occurred while updating data in employee_master in indent_visitingcards_newindent page";
                        obj = new ErrorLog();
                        obj.WriteToErrorLog(ErrDesc + " Session Id involved: " + Session["UserID"].ToString(), "Message: " + objException.Message + "\n Method Name: " + objException.TargetSite, "Application Exception");
                        Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);
                    }

                    try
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
                        drRow["remarks"] = Request.Form["txtRemarks"].ToString();
                        drRow["quantity"] = Request.Form["cbmQntity"].ToString();
                        drRow["addrs"] = Request.Form["cbmAddrs"].ToString();
                        drRow["vert"] = string.Empty;
                        drRow["chkstatus"] = string.Empty;
                        drRow["VisitingcardQuery"] = string.Empty;

                        dsIndentDetails.Tables[0].Rows.Add(drRow);

                        // while inserting in visiting cards 
                        string resultVis = BAL.insertVisitCardDetails(Convert.ToInt32(Session["UserID"]), "insrtVisitCardDet", strVCid, dsIndentDetails.GetXml());
                        Console.Write("Records are inserted into VISITING_CARDS_DTLS table. inserted rows count is " + resultVis);

                    }
                    catch (SqlException sqlException)
                    {
                        ErrDesc = "Error occurred while inserting data into VISITING_CARDS_DTLS in indent_visitingcards_newindent page";
                        obj = new ErrorLog();
                        obj.WriteToErrorLog(ErrDesc + " Session Id involved: " + Session["UserID"].ToString(), "Message: " + sqlException.Message + "\n SP Name: " + sqlException.Procedure + "\n Line No.: " + sqlException.LineNumber, "SQL Exception");
                        Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);
                    }

                    catch (Exception objException)
                    {
                        ErrDesc = "Error occurred while inserting data into VISITING_CARDS_DTLS in indent_visitingcards_newindent page";
                        obj = new ErrorLog();
                        obj.WriteToErrorLog(ErrDesc + " Session Id involved: " + Session["UserID"].ToString(), "Message: " + objException.Message + "\n Method Name: " + objException.TargetSite, "Application Exception");
                        Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);
                    }

                    strVCidcode = strVCid;

                    strMode = "EDIT";
                    blnErr = true;

                    try
                    {
                        ds = new DataSet();
                        ds = BAL.GetVistCardforVCID(Convert.ToInt32(Session["UserID"]), "VistCardforVCID", strVCidcode, "<Newdataset></Newdataset>");
                        dtVistCard = ds.Tables[0];

                        if (dtVistCard.Rows.Count > 0 && dtVistCard != null)
                        {
                            foreach (DataRow dr in dtVistCard.Rows)
                            {
                                strRemarks = dr["VC_REMARKS"].ToString();

                                strQty = dr["VC_QTY"].ToString();

                                strOfficeaddrs = dr["OFFICE_ADDRS"].ToString();

                                strStatusGiven = dr["VC_STATUS"].ToString();

                                strRejRemarks = dr["VC_APPRV_REMARKS"].ToString();
                            }
                        }
                    }
                    catch (SqlException sqlException)
                    {
                        ErrDesc = "Error occurred while getting data from VISITING_CARDS_DTLS in indent_visitingcards_newindent page";
                        obj = new ErrorLog();
                        obj.WriteToErrorLog(ErrDesc + " Session Id involved: " + Session["UserID"].ToString(), "Message: " + sqlException.Message + "\n SP Name: " + sqlException.Procedure + "\n Line No.: " + sqlException.LineNumber, "SQL Exception");
                        Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);
                    }

                    catch (Exception objException)
                    {
                        ErrDesc = "Error occurred while getting data from VISITING_CARDS_DTLS in indent_visitingcards_newindent page";
                        obj = new ErrorLog();
                        obj.WriteToErrorLog(ErrDesc + " Session Id involved: " + Session["UserID"].ToString(), "Message: " + objException.Message + "\n Method Name: " + objException.TargetSite, "Application Exception");
                        Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);
                    }
                }
            }
            #endregion

            #region Edit
            bool modeAdd1 = Request.QueryString.AllKeys.Contains("mode");
            bool tag1 = Request.QueryString.AllKeys.Contains("tag");
            bool vcidEdit = Request.QueryString.AllKeys.Contains("vcidEdit");
            if (modeAdd1 && tag1 && vcidEdit)
            {
                if (Request.QueryString["mode"].ToString().Trim() == "EDIT" && Request.QueryString["tag"].ToString().Trim() == "sub")
                {
                    try
                    {
                        strVCidcode = Request.QueryString["vcidEdit"].ToString().Trim();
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
                        drRow["remarks"] = Request.Form["txtRemarks"].ToString();
                        drRow["quantity"] = Request.Form["cbmQntity"].ToString();
                        drRow["addrs"] = Request.Form["cbmAddrs"].ToString();
                        drRow["vert"] = string.Empty;
                        drRow["chkstatus"] = string.Empty;
                        drRow["VisitingcardQuery"] = string.Empty;

                        dsIndentDetails.Tables[0].Rows.Add(drRow);

                        // Update data and retrieve again	
                        string resultVist = BAL.updateVisitingCardDtls(Convert.ToInt32(Session["UserID"]), "UpdVisitingCardDtls", strVCidcode, dsIndentDetails.GetXml());
                        Console.Write("VISITING_CARDS_DTLS table is updated. Updated rows count is " + resultVist);

                    }
                    catch (SqlException sqlException)
                    {
                        ErrDesc = "Error occurred while updating data in VISITING_CARDS_DTLS table in indent_visitingcards_newindent page";
                        obj = new ErrorLog();
                        obj.WriteToErrorLog(ErrDesc + " Session Id involved: " + Session["UserID"].ToString(), "Message: " + sqlException.Message + "\n SP Name: " + sqlException.Procedure + "\n Line No.: " + sqlException.LineNumber, "SQL Exception");
                        Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);
                    }

                    catch (Exception objException)
                    {
                        ErrDesc = "Error occurred while updating data in VISITING_CARDS_DTLS table in indent_visitingcards_newindent page";
                        obj = new ErrorLog();
                        obj.WriteToErrorLog(ErrDesc + " Session Id involved: " + Session["UserID"].ToString(), "Message: " + objException.Message + "\n Method Name: " + objException.TargetSite, "Application Exception");
                        Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);
                    }

                    try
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
                        drRow["offTelNo"] = Request.Form["txtOfftelno"].ToString();
                        drRow["phnDirct"] = Request.Form["txtDirectno"].ToString();
                        drRow["phnExtn"] = Request.Form["txtExtno"].ToString();
                        drRow["phone"] = Request.Form["txtResno"].ToString();
                        drRow["faxNo"] = Request.Form["txtFaxno"].ToString();
                        drRow["mobile"] = Request.Form["txtmoble"].ToString();
                        drRow["disMobile"] = Request.Form["cbmMobile"].ToString();
                        drRow["remarks"] = string.Empty;
                        drRow["quantity"] = string.Empty;
                        drRow["addrs"] = string.Empty;
                        drRow["vert"] = string.Empty;
                        drRow["chkstatus"] = string.Empty;
                        drRow["VisitingcardQuery"] = string.Empty;

                        dsIndentDetails.Tables[0].Rows.Add(drRow);


                        string resultEmpMas = BAL.UpdateEmpDetails(Convert.ToInt32(Session["UserID"]), "UpdEmp", null, dsIndentDetails.GetXml());
                        Console.Write("employee_master table is updated. Updated rows count is " + resultEmpMas);

                    }
                    catch (SqlException sqlException)
                    {
                        ErrDesc = "Error occurred while updating data in employee_master table in indent_visitingcards_newindent page";
                        obj = new ErrorLog();
                        obj.WriteToErrorLog(ErrDesc + " Session Id involved: " + Session["UserID"].ToString(), "Message: " + sqlException.Message + "\n SP Name: " + sqlException.Procedure + "\n Line No.: " + sqlException.LineNumber, "SQL Exception");
                        Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);
                    }

                    catch (Exception objException)
                    {
                        ErrDesc = "Error occurred while updating data in employee_master table in indent_visitingcards_newindent page";
                        obj = new ErrorLog();
                        obj.WriteToErrorLog(ErrDesc + " Session Id involved: " + Session["UserID"].ToString(), "Message: " + objException.Message + "\n Method Name: " + objException.TargetSite, "Application Exception");
                        Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);
                    }

                    blnErrUpdate = true;

                    //-- Retreive Data 
                    try
                    {
                        ds = new DataSet();
                        ds = BAL.GetVistCardforVCID(Convert.ToInt32(Session["UserID"]), "VistCardforVCID", strVCidcode, "<Newdataset></Newdataset>");
                        dtVistCardDtls = ds.Tables[0];

                        if (dtVistCardDtls.Rows.Count > 0 && dtVistCardDtls != null)
                        {
                            foreach (DataRow dr in dtVistCardDtls.Rows)
                            {
                                strRemarks = dr["VC_REMARKS"].ToString();

                                strQty = dr["VC_QTY"].ToString();

                                strStatusGiven = dr["VC_STATUS"].ToString();

                                strOfficeaddrs = dr["OFFICE_ADDRS"].ToString();

                                strRejRemarks = dr["VC_APPRV_REMARKS"].ToString();
                            }
                        }
                    }
                    catch (SqlException sqlException)
                    {
                        ErrDesc = "Error occurred while getting data from VISITING_CARDS_DTLS table in indent_visitingcards_newindent page";
                        obj = new ErrorLog();
                        obj.WriteToErrorLog(ErrDesc + " Session Id involved: " + Session["UserID"].ToString(), "Message: " + sqlException.Message + "\n SP Name: " + sqlException.Procedure + "\n Line No.: " + sqlException.LineNumber, "SQL Exception");
                        Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);
                    }

                    catch (Exception objException)
                    {
                        ErrDesc = "Error occurred while getting data from VISITING_CARDS_DTLS table in indent_visitingcards_newindent page";
                        obj = new ErrorLog();
                        obj.WriteToErrorLog(ErrDesc + " Session Id involved: " + Session["UserID"].ToString(), "Message: " + objException.Message + "\n Method Name: " + objException.TargetSite, "Application Exception");
                        Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);
                    }

                    try
                    {
                        ds = new DataSet();
                        ds = BAL.GetEmpMaster(Convert.ToInt32(Session["UserID"]), "EmpMasterDetails", null, "<Newdataset></Newdataset>");
                        dtEmpDtls = ds.Tables[0];

                        if (dtEmpDtls.Rows.Count > 0 && dtEmpDtls != null)
                        {
                            foreach (DataRow dr in dtEmpDtls.Rows)
                            {
                                strempno = dr["empno"].ToString();

                                strName = dr["name"].ToString();

                                strdesg = dr["DesgDesc"].ToString();

                                stremail = dr["email"].ToString();

                                strVertical = dr["Func_Desc"].ToString();

                                strdept = dr["Dept_Desc"].ToString();

                                strExtno = dr["phone_extn"].ToString();

                                strDirectno = dr["phone_direct"].ToString();

                                strofftelno = dr["office_telphno"].ToString();

                                strResno = dr["phone1"].ToString();

                                strmobile = dr["mobile"].ToString();

                                strFaxno = dr["faxno"].ToString();

                                strDisplayMobile = dr["Displaymobile"].ToString();
                            }
                        }
                    }
                    catch (SqlException sqlException)
                    {
                        ErrDesc = "Error occurred while geting data from employee master table in indent_visitingcards_newindent page";
                        obj = new ErrorLog();
                        obj.WriteToErrorLog(ErrDesc + " Session Id involved: " + Session["UserID"].ToString(), "Message: " + sqlException.Message + "\n SP Name: " + sqlException.Procedure + "\n Line No.: " + sqlException.LineNumber, "SQL Exception");
                        Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);
                    }

                    catch (Exception objException)
                    {
                        ErrDesc = "Error occurred while getting data from employee master table in indent_visitingcards_newindent page";
                        obj = new ErrorLog();
                        obj.WriteToErrorLog(ErrDesc + " Session Id involved: " + Session["UserID"].ToString(), "Message: " + objException.Message + "\n Method Name: " + objException.TargetSite, "Application Exception");
                        Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);
                    }
                }
            }
            #endregion

            #region Editing
            bool modeAdd2 = Request.QueryString.AllKeys.Contains("mode");
            bool tag2 = Request.QueryString.AllKeys.Contains("s");
            if (modeAdd2 && tag2)
            {
                if (strMode == "EDIT" && Request.QueryString["s"].ToString() == "y")
                {

                    try
                    {
                        ds = new DataSet();
                        ds = BAL.GetVistCardforVCID(Convert.ToInt32(Session["UserID"]), "VistCardforVCID", strVCidcode, "<Newdataset></Newdataset>");
                        dtVDtls = ds.Tables[0];

                        if (dtVDtls.Rows.Count > 0 && dtVDtls != null)
                        {
                            foreach (DataRow dr in dtVDtls.Rows)
                            {
                                strRemarks = dr["VC_REMARKS"].ToString();
                                strQty = dr["VC_QTY"].ToString();
                                //cbmAddrs.Value = dr["OFFICE_ADDRS"].ToString();
                                string a = dr["OFFICE_ADDRS"].ToString();
                                ListItem li = cbmAddrs.Items.FindByValue(a);
                                li.Selected = true;
                                strOfficeaddrs = dr["OFFICE_ADDRS"].ToString();
                                strStatusGiven = dr["VC_STATUS"].ToString();
                                strRejRemarks = dr["VC_APPRV_REMARKS"].ToString();
                            }
                        }
                    }
                    catch (SqlException sqlException)
                    {
                        ErrDesc = "Error occurred while geting data from VISITING_CARDS_DTLS for EDITING in indent_visitingcards_newindent page";
                        obj = new ErrorLog();
                        obj.WriteToErrorLog(ErrDesc + " Session Id involved: " + Session["UserID"].ToString(), "Message: " + sqlException.Message + "\n SP Name: " + sqlException.Procedure + "\n Line No.: " + sqlException.LineNumber, "SQL Exception");
                        Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);
                    }

                    catch (Exception objException)
                    {
                        ErrDesc = "Error occurred while getting data from VISITING_CARDS_DTLS for EDITING in indent_visitingcards_newindent page";
                        obj = new ErrorLog();
                        obj.WriteToErrorLog(ErrDesc + " Session Id involved: " + Session["UserID"].ToString(), "Message: " + objException.Message + "\n Method Name: " + objException.TargetSite, "Application Exception");
                        Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);
                    }
                }
            }
            #endregion

            #region Cancel
            bool can = Request.QueryString.AllKeys.Contains("ind");
            if (can)
            {
                if (Request.QueryString["ind"].ToString() == "canl")
                {
                    try
                    {
                        strVCidcode = Request.Form["hdnVC"].ToString();
                        string resVist = BAL.UpdateCancelStatus(Convert.ToInt32(Session["UserID"]), "UpdCancelStatus", strVCidcode, "<Newdataset></Newdataset>");
                        Console.Write("VISITING_CARDS_DTLS table is updated. Updated rows count is " + resVist);

                        Response.Redirect("indent_visitingcards_list.aspx", false);
                    }
                    catch (SqlException sqlException)
                    {
                        ErrDesc = "Error occurred while updating data in VISITING_CARDS_DTLS in indent_visitingcards_newindent page";
                        obj = new ErrorLog();
                        obj.WriteToErrorLog(ErrDesc + " Session Id involved: " + Session["UserID"].ToString(), "Message: " + sqlException.Message + "\n SP Name: " + sqlException.Procedure + "\n Line No.: " + sqlException.LineNumber, "SQL Exception");
                        Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);
                    }

                    catch (Exception objException)
                    {
                        ErrDesc = "Error occurred while updating data in VISITING_CARDS_DTLS in indent_visitingcards_newindent page";
                        obj = new ErrorLog();
                        obj.WriteToErrorLog(ErrDesc + " Session Id involved: " + Session["UserID"].ToString(), "Message: " + objException.Message + "\n Method Name: " + objException.TargetSite, "Application Exception");
                        Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);
                    }
                }
            }
            #endregion


        }
    }
}