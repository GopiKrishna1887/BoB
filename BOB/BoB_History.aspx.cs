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
using System.Data.SqlClient;
using Common_methods;
using System.Web.Services;
using System.Text;
using System.Net;
using System.IO;

namespace Leave_Attendance
{
    public partial class BoB_History : System.Web.UI.Page
    {
        #region DECLARATIONS
        string updStat = string.Empty;
        string funcCode = string.Empty;
        string hasSubmitted = string.Empty;
        double newCTC;
        //bool isEligible = true;
        //bool isEligibleCTC = true;

        DataSet dsTemp;

        SAF_Med_LTA_Prefer_BF MedLTABFObj;
        WD_BF_mBA objmBA;

        ErrorLog objErrLog;
        SAFURLTamperedBF objURLTamprd;

        DataTable dtEmployeeDetails = new DataTable();
        DataTable dtComponentsAssigned = new DataTable();
        DataTable dtComponentsAssignedCalc = new DataTable();

        DataTable dtVP = new DataTable();
        UserDetails_WebBridge udWeb = new UserDetails_WebBridge();
        //UserDetails udWeb = new UserDetails();

        #endregion

        #region PAGE LIFE CYCLE EVENTS
        protected void Page_Load(object sender, EventArgs e)
        {
            //For WIndows Authentication
            //udWeb.checkuser();
            #region RESTRICTING WHEN URL IS COPIED AND TRYING TO ACCESS THE PAGE
         
            //System.Net.ServicePointManager.SecurityProtocol = System.Net.SecurityProtocolType.Tls12;
            #region CHECK FOR SESSION EXPIRATION
            if (Session["UserID"] == null)
            {
                Response.Write("<script language='javascript'>window.parent.document.location ='SAF_Session_Time_Out.asp?heading=Relogin &tag=Relogin&err=Sorry.<BR>Your session has been inactive beyond the permissible time<BR>and you have been logged out. Please login again.';</script>");
                Response.End();
            }
            //HttpContext.Current.Response.Redirect("Maintenance.aspx", false);
            Page.MaintainScrollPositionOnPostBack = true;
            

            if (!IsPostBack)
            {
                #region FILL ASSOCIATE DETAILS


                

                     lblAscID.Text = Session["UserID"].ToString();
                lblAscName.Text = Session["UserID"].ToString();

                #endregion

                FillHistoryDetails(lblAscID.Text);

                


            }
        }
        #endregion

        private void FillHistoryDetails(string AscID)
        {
            try
            {
                if (AscID != string.Empty)
                {


                    objmBA = new WD_BF_mBA();
                    //SP USED : GET_BOB_HISTORY  (MODE = 'R')
                    dsTemp = objmBA.GetWorkersmBAHistoryBF(AscID);

                    if (dsTemp.Tables.Count >= 0)
                    {

                        if (dsTemp.Tables[0].Rows.Count > 0)
                        {
                            rptOB.DataSource = dsTemp.Tables[0];
                            rptOB.DataBind();
                            lblrptOB.Text = "";

                            //lblAscID.Text = dtEmployeeDetails.Rows[0]["ASS_ID"].ToString();
                            //lblAscName.Text = dtEmployeeDetails.Rows[0]["ASS_ID"].ToString();

                        }

                        else
                        {
                            rptOB.DataSource = "";
                            rptOB.DataBind();
                            lblrptOB.Text = "No Records";
                        }

                    }
                }
                
            }
            catch (SqlException sqlException)
            {
                RegisterSQLException("Error while fetching Associate History Details.", sqlException);
            }
            catch (Exception objException)
            {
                RegisterAppException("Error while fetching Associate History Details.", objException);
            }
           
            
        }

        #endregion

       


        #region ERROR HANDLING METHODS
        private void RegisterAppException(string errDesc, Exception objException)
        {
            objErrLog = new ErrorLog();
            objErrLog.WriteToErrorLog(errDesc, "Session Id involved : " + Session["UserID"].ToString() + ". Message : " + objException.Message + "\n Method Name : " + objException.TargetSite, "Application Exception");
            Response.Redirect("SAF_Error_Message.aspx?Err=" + errDesc, true);
        }

        private void RegisterSQLException(string errDesc, SqlException sqlException)
        {
            objErrLog = new ErrorLog();
            objErrLog.WriteToErrorLog(errDesc, "Session Id involved : " + Session["UserID"].ToString() + ". Message : " + sqlException.Message + "\n SP Name : " + sqlException.Procedure + "\n Line No. : " + sqlException.LineNumber, "SQL Exception");
            Response.Redirect("SAF_Error_Message.aspx?Err=" + errDesc, true);
        }
        #endregion


        private string RoundTo5(double dVal)
        {
            double dAddVal, dRoundTo5;
            dVal = Math.Round(dVal, 2);
            dAddVal = (dVal - (Math.Truncate(dVal / 5) * 5));
            if (dAddVal > 0)
                dRoundTo5 = dVal + (5 - dAddVal);
            else
                dRoundTo5 = dVal;
            return dRoundTo5.ToString();
        }

        private double RupeeRound(double iAmt)
        {
            double dAmt, dRound;
            dAmt = Convert.ToInt32(iAmt);
            if (iAmt - dAmt > 0.49)
                dRound = dAmt + 1;
            else
                dRound = dAmt;
            return dRound;
        }

       
      
       

        
        #endregion

        
       
    }
}