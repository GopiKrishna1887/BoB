using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Configuration;
using Business_Layer;
using Common_methods;
using System.Data.SqlClient;
using System.Data;

namespace Leave_Attendance
{
    public partial class vc_preview : System.Web.UI.Page
    {
        BLVCpreview BAL = new BLVCpreview();
        ErrorLog obj;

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


        private string strdept;
        public string _strdept
        {
            get { return strdept; }
            set { strdept = value; }
        }

        private string strofficeaddr;

        public string _strofficeaddr
        {
            get { return strofficeaddr; }
            set { strofficeaddr = value; }
        }
        private string strmobile;
        public string _strmobile
        {
            get { return strmobile; }
            set { strmobile = value; }
        }
        private string strDisplayMobile;
        public string _strDisplayMobile
        {
            get { return strDisplayMobile; }
            set { strDisplayMobile = value; }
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


        private string strCompanyCode;
        public string _strCompanyCode
        {
            get { return strCompanyCode; }
            set { strCompanyCode = value; }
        }

        private string stremail;
        public string _stremail
        {
            get { return stremail; }
            set { stremail = value; }
        }

        private string strVCidcode;
        public string _strVCidcode
        {
            get { return strVCidcode; }
            set { strVCidcode = value; }
        }

        private string strLoc;
        public string _strLoc
        {
            get { return strLoc; }
            set { strLoc = value; }
        }
        private string strDirectno;

        public string _strDirectno
        {
            get { return strDirectno; }
            set { strDirectno = value; }
        }

        private string strofftelno;

        public string _strofftelno
        {
            get { return strofftelno; }
            set { strofftelno = value; }
        }

        private string strExtno;
        public string _strExtno
        {
            get { return strExtno; }
            set { strExtno = value; }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            //Session["loccode"] = "HYD";
            //Session["UserID"] = "38739";
            strLoc = Session["loccode"].ToString();
            DataSet dsOfc, dsCard;
            DataTable dtOfc = null, dtCardPreview = null;
            string strVertical;
            string strempno;
            string ErrDesc;

            if (Session["UserID"].ToString() == "")
            {
                Response.Write("<script language=\"javascript\">window.parent.document.location ='showerr.asp?heading=Relogin &tag=Relogin&err=Sorry.<BR>Your session has been inactive beyond the permissible time<BR>and you have been logged out. Please login again.';</script>");
            }

            if (Request.QueryString["id"].ToString() != "")
            {
                strVCidcode = Request.QueryString["id"].ToString();
            }
            else
            {
                strVCidcode = Request.Form["hdnVC"].ToString();
            }

            try
            {
                dsOfc = BAL.GetOfcAddress(Convert.ToInt32(Session["UserID"]), "GetOfcAddress", strVCidcode);
                dtOfc = dsOfc.Tables[0];

                if (dtOfc.Rows.Count > 0 && dtOfc != null)
                {
                    foreach (DataRow dr in dtOfc.Rows)
                    {
                        strofficeaddr = dr["OFFICEADDRS"].ToString();
                    }
                    strofficeaddr = strofficeaddr.Replace("-", "<br>");
                }
            }
            catch (SqlException sqlException)
            {
                ErrDesc = "Error occurred while getting Office Address in VC_Preview page";
                obj = new ErrorLog();
                obj.WriteToErrorLog(ErrDesc + " Session Id involved: " + Session["UserID"].ToString(), "Message: " + sqlException.Message + "\n SP Name: " + sqlException.Procedure + "\n Line No.: " + sqlException.LineNumber, "SQL Exception");
                Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);
            }

            catch (Exception objException)
            {
                ErrDesc = "Error occurred while getting Office Address in VC_Preview page";
                obj = new ErrorLog();
                obj.WriteToErrorLog(ErrDesc + " Session Id involved: " + Session["UserID"].ToString(), "Message: " + objException.Message + "\n Method Name: " + objException.TargetSite, "Application Exception");
                Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);
            }


            try
            {
                dsCard = BAL.GetCardPreviewDetails(Convert.ToInt32(Session["UserID"]), "GetCardPreviewDet", null);
                dtCardPreview = dsCard.Tables[0];

                if (dtCardPreview.Rows.Count > 0 && dtCardPreview != null)
                {
                    foreach (DataRow dr in dtCardPreview.Rows)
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
                        strCompanyCode = dr["company_code"].ToString();
                    }
                }
            }
            catch (SqlException sqlException)
            {
                ErrDesc = "Error occurred while getting Card Preview details in VC_Preview page";
                obj = new ErrorLog();
                obj.WriteToErrorLog(ErrDesc + " Session Id involved: " + Session["UserID"].ToString(), "Message: " + sqlException.Message + "\n SP Name: " + sqlException.Procedure + "\n Line No.: " + sqlException.LineNumber, "SQL Exception");
                Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);
            }

            catch (Exception objException)
            {
                ErrDesc = "Error occurred while getting Card Preview details in VC_Preview page";
                obj = new ErrorLog();
                obj.WriteToErrorLog(ErrDesc + " Session Id involved: " + Session["UserID"].ToString(), "Message: " + objException.Message + "\n Method Name: " + objException.TargetSite, "Application Exception");
                Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);
            }
        }
    }
}