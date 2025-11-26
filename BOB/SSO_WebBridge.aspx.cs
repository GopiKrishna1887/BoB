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
using System.Text;
using Business_Layer;
using Common_methods;

namespace Leave_Attendance
{
    public partial class SSO_WebBridge : System.Web.UI.Page
    {
        IndexBF objLogin = new IndexBF();
        DataSet dsTemp = default(DataSet);
        DataRow[] dsEmpRows;
        StringBuilder IBridgeName = new StringBuilder();
        UserDetails_WebBridge udWeb = new UserDetails_WebBridge();

        protected void Page_Load(object sender, EventArgs e)
        {
            //For WIndows Authentication
            udWeb.checkuser();

            Session["UID"] = Session["UserID"];

            //if (Request.QueryString["ID"] != null)
            //{
            //    double encryptedId;
            //    encryptedId = double.Parse(Request.QueryString["ID"]);
            //    Session["UID"] = encryptedId / (double.Parse(DateTime.Now.Year.ToString()) * double.Parse(DateTime.Now.Month.ToString()) * double.Parse(DateTime.Now.Day.ToString()));
            //}
            //Session["UID"]="9243";

            //if (Session["UID"] == null)
            //{
            //    Response.Write("UID Session Expiry");
            //    Response.Redirect(Common.SSO_SESSIONEXPIRE);
            //}
            //if (Session["UNAME"] == null)
            //{
            //    Response.Write("UNAME Session Expiry");
            //    Response.Redirect(Common.SSO_SESSIONEXPIRE);
            //}
            BindURL();
        }

        private void BindURL()
        {
            dsTemp = objLogin.LoginCheckBF("", Session["UID"].ToString(), "INTERNET", "", "", "", "", "", "", "", "", "USRACCESSDTLS");
            dsEmpRows = null;
            dsEmpRows = dsTemp.Tables["USERDTL"].Select(string.Format("SSO_CATEGORY='WEBBRIDGE'"));
            if ((dsEmpRows.Length > 0))
            {
                foreach (DataRow drRow in dsEmpRows)
                {
                    //IBridgeName = IBridgeName.AppendFormat("{0},{1},", drRow["SSO_NAME"].ToString().Replace(" ", "&nbsp;"), AddUrlParameters(drRow));
                    string ctrlId = drRow["APP_CODE"].ToString();
                    Control ctrl = FindControl(ctrlId);
                    if (ctrl != null)
                    {
                        ((HtmlAnchor)this.FindControl(ctrlId)).HRef = AddUrlParameters(drRow);
                        ((HtmlAnchor)this.FindControl(ctrlId)).Target = "_blank";
                        ((HtmlAnchor)this.FindControl(ctrlId)).Attributes.Add("class", "redlink");
                    }
                }
            }
        }

        private string AddUrlParameters(DataRow Row)
        {
            string UserID = string.Empty;
            string Link = string.Empty;
            //string Parameters = string.Empty;
            //string[] LinkParameters;
            //LinkParameters = ConfigurationManager.AppSettings.Get("PARAMETERS").Split(',');

            UserID = CalcuateUID();

            Link = string.Format("{0}?ID={1}", Row["URL"].ToString().Trim(), UserID);
            return Link;
        }

        private string CalcuateUID()
        {
            double UID;
            int ParsedUserID = 0;
            bool IsValidUserID = false;
            string UserID = string.Empty;
            UserID = Session["UID"].ToString();
            IsValidUserID = int.TryParse(UserID, out ParsedUserID);
            if (IsValidUserID)
            {
                //UID = double.Parse(Session["UID"].ToString()) * double.Parse(DateTime.Now.Year.ToString()) * double.Parse(DateTime.Now.Month.ToString()) * double.Parse(DateTime.Now.Day.ToString());

                UID = Convert.ToInt32(UserID) * 1234;
                UserID = UID.ToString();
            }
            else
                UserID = Session["UID"].ToString();
            return UserID;
        }
    }
}