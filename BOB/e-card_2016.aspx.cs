using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Business_Layer;
using System.Globalization;
using Common_methods;
using System.Data;
using System.Data.SqlClient;

namespace Leave_Attendance
{
    public partial class e_card_2016 : System.Web.UI.Page
    {
        #region DECLARATIONS

        public string SumInsured;
        public string strPSWD;
        public string strPWD;
        public string strCorpId;
        string ErrDesc;

        DataSet dsEcard;
        DataTable dtEcard;
        e_card_2016_BF objEcard;
        Common objComm;
        ErrorLog obj;
        UserDetails ud = new UserDetails();
        #endregion

        protected void Page_Load(object sender, EventArgs e)
        {
            //For Getting Session Details
            ud.checkuser();

            strPWD = "";

            #region SESSION HANDLING
            if (Session["UserID"] == null)
            {
                ScriptManager1.Page.Response.Redirect("Session_Expired.aspx", true);
            }
            #endregion

            getEmpMediclaimData();
            updateMedInsAccesData();
        }

        public void getEmpMediclaimData()
        {
            try
            {
                objEcard = new e_card_2016_BF();
                dsEcard = objEcard.getEmpMedData(Session["UserID"].ToString(), "getEmpMedDet");
                dtEcard = dsEcard.Tables[0];

                foreach (DataRow dr in dtEcard.Rows)
                {
                    strPWD = dr["ASS_PWD"].ToString();
                    //  SumInsured = dr("SUM_INSURED")
                    strCorpId = dr["CORPORATE_ID"].ToString();
                    strPSWD = dr["PWD"].ToString();
                }
            }
            #region SQL EXCEPTION
            catch (SqlException sqlException)
            {
                ErrDesc = "Error occurred while retrieving Mediclaim details in e_card_2016 page.";
                obj = new ErrorLog();
                obj.WriteToErrorLog(ErrDesc + " Session Id involved: " + Session["UserID"].ToString(), "Message: " + sqlException.Message + "\n SP Name: " + sqlException.Procedure + "\n Line No.: " + sqlException.LineNumber, "SQL Exception");
                Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);
            }
            #endregion
            #region OBJECT EXCEPTION
            catch (Exception objException)
            {
                ErrDesc = "Error occurred while retrieving Mediclaim details in e_card_2016 page.";
                obj = new ErrorLog();
                obj.WriteToErrorLog(ErrDesc + " Session Id involved: " + Session["UserID"].ToString(), "Message: " + objException.Message + "\n Method Name: " + objException.TargetSite, "Application Exception");
                Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);
            }
            #endregion
        }
        public void updateMedInsAccesData()
        {
            try
            {
                objEcard = new e_card_2016_BF();
                string result;
                result = objEcard.updateMedAccessData(Session["UserID"].ToString(), "updateMedIns");
            }

            #region SQL EXCEPTION
            catch (SqlException sqlException)
            {
                ErrDesc = "Error occurred while updating Medical Insurance Access Details in e_card_2016 page.";
                obj = new ErrorLog();
                obj.WriteToErrorLog(ErrDesc + " Session Id involved: " + Session["UserID"].ToString(), "Message: " + sqlException.Message + "\n SP Name: " + sqlException.Procedure + "\n Line No.: " + sqlException.LineNumber, "SQL Exception");
                Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);
            }
            #endregion
            #region OBJECT EXCEPTION
            catch (Exception objException)
            {
                ErrDesc = "Error occurred while updating Medical Insurance Access Details in e_card_2016 page.";
                obj = new ErrorLog();
                obj.WriteToErrorLog(ErrDesc + " Session Id involved: " + Session["UserID"].ToString(), "Message: " + objException.Message + "\n Method Name: " + objException.TargetSite, "Application Exception");
                Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);
            }
            #endregion
        }
    }
}