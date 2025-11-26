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
using System.Security.Principal;
using System.Web.UI.WebControls.WebParts;
using System.Web.UI.HtmlControls;
using System.Data.SqlClient;
using Common_methods;
using Business_Layer;

using System.Security.Principal;


namespace Leave_Attendance
{
    public partial class mBA : System.Web.UI.Page
    {

        #region DECLARATIONS

        public SqlConnection connIndex;
        public SqlDataAdapter daIndex;
        public SqlCommand cmdIndex;

        DataSet dsLoginDet;
        //LoginProcess_BF LPBFObj; 
        ErrorLog ErrLogObj;
        ErrorLog ErrLogObj1;
        bool isFirst_Login = true;
        bool IsExist = false;  //For checking Vertical & Location to enable first impression survey   
        string StrChkL = string.Empty;
        string strEmpStatus;
        string strEmpHoldStat;
        string errDesc;
        char[] charArrComa = { ',' };

        string strCorpID = string.Empty;
        string strEmpName = string.Empty;
        string struid = string.Empty;
        UserDetails_WebBridge udWeb = new UserDetails_WebBridge();

        #endregion

        protected void Page_Load(object sender, EventArgs e)
        {
            //For WIndows Authentication


            string strempNOs="";
            Session["LgnUserID"] = null;

            if (Request.QueryString["empno"] != null)
            {

                strempNOs = Request.QueryString["empno"].ToString();
                Session["LgnUserID"] = strempNOs;
                udWeb.checkuserAdmin();

            }
            else
            { 


            udWeb.checkuser();
            }

            // HttpContext.Current.Response.Redirect("Maintenance.aspx", false);
            //daIndex = new SqlDataAdapter();
            //connIndex = new SqlConnection(System.Configuration.ConfigurationSettings.AppSettings.Get("WDConStr"));

            //string strCorpID = WindowsIdentity.GetCurrent().Name;
            //string strName = Request.LogonUserIdentity.Name; // HttpContext.Current.User.Identity.Name.ToString();//

            //string[] strCorpIDArr = strName.Split('\\');

            //if (strCorpIDArr != null && strCorpIDArr.Length == 2)
            //{
            //    strCorpID = strCorpIDArr[1];
            //    strEmpName = GetEmpDetailsByADID(strCorpIDArr[1]);
            //    if (!string.IsNullOrEmpty(strEmpName))
            //        struid = strEmpName;
            //    else
            //    {
            //        WindowsIdentity.GetCurrent().Dispose();
            //        Response.StatusCode = 401;
            //        Response.StatusDescription = "Unauthorized";
            //        //Response.End();
            //        HttpContext.Current.ApplicationInstance.CompleteRequest();
            //    }
            //}
            //else if (strCorpIDArr != null && strCorpIDArr.Length == 1)
            //{
            //    strCorpID = strCorpIDArr[0];
            //    strEmpName = GetEmpDetailsByADID(strCorpIDArr[0]);
            //    if (!string.IsNullOrEmpty(strEmpName))
            //        struid = strEmpName;
            //    else
            //    {
            //        WindowsIdentity.GetCurrent().Dispose();
            //        Response.StatusCode = 401;
            //        Response.StatusDescription = "Unauthorized";
            //        //Response.End();
            //        HttpContext.Current.ApplicationInstance.CompleteRequest();
            //    }
            //}
            //else
            //{
            //    //
            //}

            if (!IsPostBack)

            {
                //THIS PAGE IS ADDED BECAUSE IN MY SYSTEM, THIS APPLICATION IS NOT RUNNING. 
                //IF I ADD THIS AND CHANGE IN LOGIN.ASP TO REDIRECT TO THIS PAGE INSTEAD OF CHECKLOGIN.ASP THEN 
                //APPLICATION IS RUNNING.
                //CheckLoginPage_Validations();
                CheckLoginPage_Validations_WD();
            }
        }

        private string GetEmpDetailsByADID(string strCorpID)
        {
            cmdIndex = new SqlCommand("WD_GetEmpDetailsByADID", connIndex);
            cmdIndex.CommandType = CommandType.StoredProcedure;

            cmdIndex.Parameters.Add("@CORPID", SqlDbType.VarChar);
            cmdIndex.Parameters["@CORPID"].Value = strCorpID;

            connIndex.Open();
            string strName = cmdIndex.ExecuteScalar().ToString();
            connIndex.Close();

            cmdIndex.Connection.Close();
            return strName;
        }
        private DataSet Get_Login_Details(string loginId)
        {
            DataSet dsRes = new DataSet();
            string conStr = ConfigurationManager.AppSettings["ConStr"];
            SqlConnection con = new SqlConnection(conStr);
            SqlDataAdapter sqlDa = new SqlDataAdapter();

            SqlCommand sqlCmd = new SqlCommand("sp_LoginDetails", con);
            sqlCmd.CommandType = CommandType.StoredProcedure;

            sqlCmd.Parameters.Add(new SqlParameter("@CRUD", SqlDbType.Char, 1));
            sqlCmd.Parameters["@CRUD"].Value = 'R';

            sqlCmd.Parameters.Add(new SqlParameter("@UserID", SqlDbType.VarChar, 10));
            sqlCmd.Parameters["@UserID"].Value = loginId;

            sqlDa.SelectCommand = sqlCmd;
            sqlDa.Fill(dsRes);
            return dsRes;
        }
        private DataSet Get_Login_Details_WD(string loginId)
        {
            DataSet dsRes = new DataSet();
            string conStr = ConfigurationManager.AppSettings["WDConStr"];
            SqlConnection con = new SqlConnection(conStr);
            SqlDataAdapter sqlDa = new SqlDataAdapter();

            SqlCommand sqlCmd = new SqlCommand("WD_SP_GET_Worker_Details", con);
            sqlCmd.CommandType = CommandType.StoredProcedure;

            sqlCmd.Parameters.Add(new SqlParameter("@EMPID", SqlDbType.VarChar, 10));
            sqlCmd.Parameters["@EMPID"].Value = loginId;

            sqlDa.SelectCommand = sqlCmd;
            sqlDa.Fill(dsRes);
            return dsRes;
        }

        #region METHODS CALLED
        //Getting Associate details, checking working status, Creating session variables, 
        //Updating AccessedTimes count and Redirecting
        private void CheckLoginPage_Validations()
        {
            try
            {
                //string struid = Request.QueryString["UserId"].ToString();//Request.Form["UserId"].ToString();//"9243";//
                string struid = "9243"; //"26630";



                //LPBFObj = new LoginProcess_BF();
                dsLoginDet = Get_Login_Details(struid);

                if (dsLoginDet == null)
                {
                    Response.Redirect("Session_Expired.asp?Err=Login Failed. Contact Hronline Administrator", false);
                    return;
                }
                if (dsLoginDet.Tables[0].Rows.Count == 0)  // If Tampered UserID is Decrypted to NOT EXISTING UserID / Inconsistent Data because of Inner Join bet. Tables
                {
                    ErrLogObj1 = new ErrorLog();
                    ErrLogObj1.WriteToErrorLog(errDesc, "Message: Login Error1" + struid + "\n User Name: " + struid, "Application Exception");

                    Response.Redirect("Session_Expired.asp?Err=UserID has been Tampered (or) Inconsistent Data", false);
                    return;
                }

                #region CHECK FOR ASSOCIATE WORKING STATUS
                strEmpStatus = dsLoginDet.Tables[0].Rows[0]["status"].ToString().Trim();
                strEmpHoldStat = dsLoginDet.Tables[0].Rows[0]["holdstatus"].ToString();

                if (strEmpStatus.ToUpper() == "LEFT")
                {
                    Response.Redirect("Session_Expired.asp?Err=You are no more an employee of InfoTech Family. Thank You", false);
                    return;
                }
                if (strEmpStatus.ToUpper() == "HOLD")
                {
                    if (strEmpHoldStat == "1")
                    {
                        Response.Redirect("Session_Expired.asp?Err=Your Employment status is under Hold Since you are found to be a long abscentee. Thank You", false);
                        return;
                    }
                    if (strEmpHoldStat == "2")
                    {
                        Response.Redirect("Session_Expired.asp?Err=Your Employment status is under Hold Since you have Resigned but not settled dues. Thank You", false);
                        return;
                    }
                    if (strEmpHoldStat == "3")
                    {
                        Response.Redirect("Session_Expired.asp?Err=Your Employment status is under Hold Please contact HR. Thank You", false);
                        return;
                    }

                    Response.Redirect("Session_Expired.asp?Err=You are no more an employee of InfoTech Family. Thank You", false);
                    return;
                }
                #endregion

                #region STORING THE ASSOCIATE KEY DETAILS IN SESSIONS
                StoreDataToSessions();
                #endregion


                //LPBFObj.Update_AccessedTimes(dsLoginDet.Tables[0].Rows[0]["empno"].ToString());
                //Response.Redirect("Body.aspx",false);

                //Response.Redirect("Appraisal_Home.aspx", false);   //ACTUAL REDIRECTION

                Appraisal_Home_BF objApprHome = new Appraisal_Home_BF();
                // Stored Procedure used : SAF_APPRAISAL_HOMEPAGE_LINK_RETRIEVAL
                DataSet dsApprHome = objApprHome.getFormNamesAndLinksBF(long.Parse(Session["UserID"].ToString()));
                dsApprHome.Tables[0].DefaultView.RowFilter = "FORM_DESC = 'my Basket of Allowances'";
                DataTable dtApprHome = dsApprHome.Tables[0].DefaultView.ToTable();

                string strPage = dtApprHome.Rows[0]["FORM_NAME"].ToString();
                //string strPage = "my_Basket_Of_Allowance.aspx";
                //string strPage = "Appraisal_Home.aspx";

                Response.Redirect(strPage, false);

                #region TESTING NAVIGATIONS
                /*
                 * FOR TESTING 
                //Response.Redirect("SEP_Mgr_VHR_Approval.aspx", false);
                //Response.Redirect("SEP_Mgr_Home.aspx", false); //for first phase check (separation module)
                //Response.Redirect("SEP_No_Due_Home.aspx", false);

                //Response.Redirect("SEP_No_Due_VFM_VL.aspx?deptType=VL", false);
                //Response.Redirect("Sep_No_Due_Pd_Admin.aspx?deptType=PD&srlNo=2", false); //for prabhakar
                //Response.Redirect("SEP_NO_DUE_HRD_Lib_SysAdm.aspx?deptType=SAD&srlNo=2", false); //for suresh.m
                TESTING BLOCK ENDS
                 */
                #endregion

            }
            #region EXCEPTION HANDLING
            catch (SqlException sqlException)
            {
                errDesc = "Error while fetching Login details.";
                ErrLogObj = new ErrorLog();
                ErrLogObj.WriteToErrorLog(errDesc, "Message: " + sqlException.Message + "\n SP Name: " + sqlException.Procedure + "\n Line No.: " + sqlException.LineNumber, "SQL Exception");
                Response.Redirect("Session_Expired.asp?Err=" + errDesc, false);
            }
            catch (Exception ex)
            {
                errDesc = "Error during Login Process (or) UserID is Tampered";
                ErrLogObj = new ErrorLog();
                ErrLogObj.WriteToErrorLog(errDesc, "Message: " + ex.Message + "\n Method Name: " + ex.TargetSite, "Application Exception");
                Response.Redirect("Session_Expired.asp?Err=" + errDesc, false);
            }
            #endregion
        }

        //STORING THE ASSOCIATE KEY DETAILS IN SESSIONS
        private void StoreDataToSessions()
        {
            Session["UserID"] = dsLoginDet.Tables[0].Rows[0]["empno"].ToString();
            Session["UserName"] = dsLoginDet.Tables[0].Rows[0]["name"].ToString();
            Session["LoginPrivilege"] = dsLoginDet.Tables[0].Rows[0]["login_type"].ToString();
            Session["DesgGrade"] = dsLoginDet.Tables[0].Rows[0]["desggrade"].ToString();
            Session["Email"] = dsLoginDet.Tables[0].Rows[0]["Email"].ToString();
            Session["FuncCode"] = dsLoginDet.Tables[0].Rows[0]["Function_Code"].ToString().Trim();
            Session["PresentStatus"] = dsLoginDet.Tables[0].Rows[0]["status"].ToString();
            Session["DateOfJoining"] = dsLoginDet.Tables[0].Rows[0]["doj"].ToString();

            if (!string.IsNullOrEmpty(dsLoginDet.Tables[0].Rows[0]["First_Login"].ToString())) { isFirst_Login = false; }
            if (!string.IsNullOrEmpty(dsLoginDet.Tables[0].Rows[0]["sex"].ToString())) { Session["Gender"] = dsLoginDet.Tables[0].Rows[0]["sex"].ToString(); }
            if (!string.IsNullOrEmpty(dsLoginDet.Tables[0].Rows[0]["maritalstatus"].ToString())) { Session["MaritalStatus"] = dsLoginDet.Tables[0].Rows[0]["maritalstatus"].ToString(); }

            Session["Dept"] = dsLoginDet.Tables[0].Rows[0]["Dept"].ToString().Trim();
            Session["DeptCode"] = dsLoginDet.Tables[0].Rows[0]["Dept_Code"].ToString().Trim();
            Session["Designation"] = dsLoginDet.Tables[0].Rows[0]["desg"].ToString().Trim();
            Session["CCNO"] = dsLoginDet.Tables[0].Rows[0]["CCNO"].ToString().Trim();
            Session["LOC"] = dsLoginDet.Tables[0].Rows[0]["location"].ToString().Trim();
            Session["LocCode"] = dsLoginDet.Tables[0].Rows[0]["location_Code"].ToString();
            Session["DIV"] = dsLoginDet.Tables[0].Rows[0]["division"].ToString().Trim();
            Session["FuncDesc"] = dsLoginDet.Tables[0].Rows[0]["Func_Desc"].ToString().Trim();
            Session["UnitDesc"] = dsLoginDet.Tables[0].Rows[0]["Unit_Desc"].ToString();
            Session["DeptDesc"] = dsLoginDet.Tables[0].Rows[0]["Dept_Desc"].ToString();
            Session["LocDesc"] = dsLoginDet.Tables[0].Rows[0]["LOC_Desc"].ToString();
            Session["holdstatus"] = dsLoginDet.Tables[0].Rows[0]["holdstatus"].ToString();
            Session["HDAYCATE"] = dsLoginDet.Tables[0].Rows[0]["holiday_categ"].ToString();
            Session["DesgLevel"] = dsLoginDet.Tables[0].Rows[0]["Desg_Level"].ToString();
            Session["Last_Working_Dt"] = dsLoginDet.Tables[0].Rows[0]["Last_Working_Dt"].ToString();
            Session["Muster_Eff_Mnth"] = dsLoginDet.Tables[0].Rows[0]["Muster_Eff_Mnth"].ToString();

            Session["FIMPReq"] = dsLoginDet.Tables[0].Rows[0]["FIMPReq"].ToString();
            Session["FIMPName"] = dsLoginDet.Tables[0].Rows[0]["FIMPName"].ToString();
            Session["DesgDesc"] = dsLoginDet.Tables[0].Rows[0]["Description"].ToString();
            Session["PF"] = dsLoginDet.Tables[0].Rows[0]["PF"].ToString();

            //Check for vertical to enable first impression survey
            if (Session["FIMPReq"].ToString().ToUpper() == "YES")
            {
                if (dsLoginDet.Tables[0].Rows[0]["FIMPVertical"].ToString().ToUpper() != "ALL")
                {
                    foreach (string vertical in dsLoginDet.Tables[0].Rows[0]["FIMPVertical"].ToString().Split(charArrComa))
                    {
                        if (Session["FuncCode"].ToString() == vertical)
                        {
                            IsExist = true;
                        }
                    }

                    if (IsExist == false) { Session["FIMPReq"] = "No"; }
                }

                //Check for loation to enable first impression survey
                if (dsLoginDet.Tables[0].Rows[0]["FIMPLocations"].ToString().ToUpper() != "ALL")
                {
                    IsExist = false;
                    foreach (string location in dsLoginDet.Tables[0].Rows[0]["FIMPLocations"].ToString().Split(charArrComa))
                    {
                        if (Session["LocCode"].ToString() == location)
                        {
                            IsExist = true;
                        }
                    }

                    if (IsExist == false) { Session["FIMPReq"] = "No"; }
                }
            }
        }
        #endregion

        #region METHODS CALLED FOR WORKDAY
        //Getting Associate details, checking working status, Creating session variables, 
        //Updating AccessedTimes count and Redirecting
        private void CheckLoginPage_Validations_WD()
        {
            try
            {
                //string struid = Request.QueryString["UserId"].ToString();//Request.Form["UserId"].ToString();//"9243";//
                struid = Session["UserID"].ToString(); //"26630";27538;15676;49445
                //test

                //LPBFObj = new LoginProcess_BF();
                dsLoginDet = Get_Login_Details_WD(struid);

                if (dsLoginDet == null)
                {
                    Response.Redirect("Session_Expired.asp?Err=Login Failed. Contact Hronline Administrator", false);
                    return;
                }
                if (dsLoginDet.Tables[0].Rows.Count == 0)  // If Tampered UserID is Decrypted to NOT EXISTING UserID / Inconsistent Data because of Inner Join bet. Tables
                {
                    ErrLogObj1 = new ErrorLog();
                    ErrLogObj1.WriteToErrorLog(errDesc, "Message: Login Error 2" + struid + "\n User Name: " + struid, "Application Exception");


                    Response.Redirect("Session_Expired.asp?Err=UserID has been Tampered (or) Inconsistent Data", false);
                    return;
                }

                #region CHECK FOR ASSOCIATE WORKING STATUS
                //strEmpStatus = dsLoginDet.Tables[0].Rows[0]["status"].ToString().Trim();
                //strEmpHoldStat = dsLoginDet.Tables[0].Rows[0]["holdstatus"].ToString();
                strEmpStatus = dsLoginDet.Tables[0].Rows[0]["Employee_Status"].ToString().Trim();
                //strEmpHoldStat = dsLoginDet.Tables[0].Rows[0]["holdstatus"].ToString();

                if (strEmpStatus.ToUpper() == "Terminated")//Need to check in Workday and update accordingly
                {
                    Response.Redirect("Session_Expired.asp?Err=You are no more an employee of InfoTech Family. Thank You", false);
                    return;
                }
                if (strEmpStatus.ToUpper() == "HOLD")//Need to check in Workday and update accordingly
                {
                    if (strEmpHoldStat == "1")
                    {
                        Response.Redirect("Session_Expired.asp?Err=Your Employment status is under Hold Since you are found to be a long abscentee. Thank You", false);
                        return;
                    }
                    if (strEmpHoldStat == "2")
                    {
                        Response.Redirect("Session_Expired.asp?Err=Your Employment status is under Hold Since you have Resigned but not settled dues. Thank You", false);
                        return;
                    }
                    if (strEmpHoldStat == "3")
                    {
                        Response.Redirect("Session_Expired.asp?Err=Your Employment status is under Hold Please contact HR. Thank You", false);
                        return;
                    }

                    Response.Redirect("Session_Expired.asp?Err=You are no more an employee of InfoTech Family. Thank You", false);
                    return;
                }
                #endregion

                #region STORING THE ASSOCIATE KEY DETAILS IN SESSIONS
                StoreDataToSessions_WD();
                #endregion


                //LPBFObj.Update_AccessedTimes(dsLoginDet.Tables[0].Rows[0]["empno"].ToString());
                //Response.Redirect("Body.aspx",false);

                //Response.Redirect("Appraisal_Home.aspx", false);   //ACTUAL REDIRECTION

                //Appraisal_Home_BF objApprHome = new Appraisal_Home_BF();
                // Stored Procedure used : SAF_APPRAISAL_HOMEPAGE_LINK_RETRIEVAL
                //DataSet dsApprHome = objApprHome.getFormNamesAndLinksBF(long.Parse(Session["UserID"].ToString()));
                //dsApprHome.Tables[0].DefaultView.RowFilter = "FORM_DESC = 'my Basket of Allowances'";
                //DataTable dtApprHome = dsApprHome.Tables[0].DefaultView.ToTable();

                //string strPage = dtApprHome.Rows[0]["FORM_NAME"].ToString();
                //int mgmtLevel = int.Parse(Session["DesgLevel"].ToString().Replace("Level ", "").Replace("14A", "14").Trim());//01/11/19

                   string strBnd =  Session["EmpBand"].ToString();
                string strPage;
                strPage = "";
                if (strBnd != "")
                {
                    if (strBnd == "Band A" || strBnd == "Band B" || strBnd == "Band C")
                        //strPage = "my_Basket_Of_Allowance.aspx";
                        strPage = "BouquetofBenefits.aspx";
                    else
                        //strPage = "my_Basket_Of_Allowances_SMs.aspx";
                        strPage = "BouquetofBenefits_SMs.aspx";
                }


                //if (mgmtLevel <= 10) //01/11/19
                //    strPage = "my_Basket_Of_Allowance.aspx";
                //else
                //    strPage = "my_Basket_Of_Allowances_SMs.aspx";
                ////string strPage = "Appraisal_Home.aspx";

                HttpContext.Current.Response.Redirect(strPage, false);

                #region TESTING NAVIGATIONS
                /*
                 * FOR TESTING 
                //Response.Redirect("SEP_Mgr_VHR_Approval.aspx", false);
                //Response.Redirect("SEP_Mgr_Home.aspx", false); //for first phase check (separation module)
                //Response.Redirect("SEP_No_Due_Home.aspx", false);

                //Response.Redirect("SEP_No_Due_VFM_VL.aspx?deptType=VL", false);
                //Response.Redirect("Sep_No_Due_Pd_Admin.aspx?deptType=PD&srlNo=2", false); //for prabhakar
                //Response.Redirect("SEP_NO_DUE_HRD_Lib_SysAdm.aspx?deptType=SAD&srlNo=2", false); //for suresh.m
                TESTING BLOCK ENDS
                 */
                #endregion

            }
            #region EXCEPTION HANDLING
            catch (SqlException sqlException)
            {
                errDesc = "Error while fetching Login details.";
                ErrLogObj = new ErrorLog();
                ErrLogObj.WriteToErrorLog(errDesc, "Message: " + sqlException.Message + "\n SP Name: " + sqlException.Procedure + "\n Line No.: " + sqlException.LineNumber, "SQL Exception");
                Response.Redirect("Session_Expired.asp?Err=" + errDesc, false);
            }
            catch (Exception ex)
            {
                errDesc = "Error during Login Process (or) UserID is Tampered";
                ErrLogObj = new ErrorLog();
                ErrLogObj.WriteToErrorLog(errDesc, "Message: " + ex.Message + "\n Method Name: " + ex.TargetSite, "Application Exception");
                Response.Redirect("Session_Expired.asp?Err=" + errDesc, false);
            }
            #endregion
        }

        private void StoreDataToSessions_WD()
        {
           // Session["Emp_Band"] = dsLoginDet.Tables[0].Rows[0]["Band"].ToString();
            Session["UserID"] = dsLoginDet.Tables[0].Rows[0]["Employee_ID"].ToString();
            Session["UserName"] = dsLoginDet.Tables[0].Rows[0]["Preferred_Full_Name"].ToString();
            //Session["LoginPrivilege"] = dsLoginDet.Tables[0].Rows[0]["login_type"].ToString();
            //Session["DesgGrade"] = dsLoginDet.Tables[0].Rows[0]["desggrade"].ToString();
            //Session["Email"] = dsLoginDet.Tables[0].Rows[0]["Email"].ToString();
            //Session["FuncCode"] = dsLoginDet.Tables[0].Rows[0]["Function_Code"].ToString().Trim();
            //Session["PresentStatus"] = dsLoginDet.Tables[0].Rows[0]["status"].ToString();
            //Session["DateOfJoining"] = dsLoginDet.Tables[0].Rows[0]["doj"].ToString();

            //if (!string.IsNullOrEmpty(dsLoginDet.Tables[0].Rows[0]["First_Login"].ToString())) { isFirst_Login = false; }
            //if (!string.IsNullOrEmpty(dsLoginDet.Tables[0].Rows[0]["sex"].ToString())) { Session["Gender"] = dsLoginDet.Tables[0].Rows[0]["sex"].ToString(); }
            //if (!string.IsNullOrEmpty(dsLoginDet.Tables[0].Rows[0]["maritalstatus"].ToString())) { Session["MaritalStatus"] = dsLoginDet.Tables[0].Rows[0]["maritalstatus"].ToString(); }

            //Session["Dept"] = dsLoginDet.Tables[0].Rows[0]["Dept"].ToString().Trim();
            //Session["DeptCode"] = dsLoginDet.Tables[0].Rows[0]["Dept_Code"].ToString().Trim();
            //Session["Designation"] = dsLoginDet.Tables[0].Rows[0]["desg"].ToString().Trim();
            //Session["CCNO"] = dsLoginDet.Tables[0].Rows[0]["CCNO"].ToString().Trim();
            //Session["LOC"] = dsLoginDet.Tables[0].Rows[0]["location"].ToString().Trim();
            //Session["LocCode"] = dsLoginDet.Tables[0].Rows[0]["location_Code"].ToString();
            //Session["DIV"] = dsLoginDet.Tables[0].Rows[0]["division"].ToString().Trim();
            //Session["FuncDesc"] = dsLoginDet.Tables[0].Rows[0]["Func_Desc"].ToString().Trim();
            //Session["UnitDesc"] = dsLoginDet.Tables[0].Rows[0]["Unit_Desc"].ToString();
            //Session["DeptDesc"] = dsLoginDet.Tables[0].Rows[0]["Dept_Desc"].ToString();
            //Session["LocDesc"] = dsLoginDet.Tables[0].Rows[0]["LOC_Desc"].ToString();
            //Session["holdstatus"] = dsLoginDet.Tables[0].Rows[0]["holdstatus"].ToString();
            //Session["HDAYCATE"] = dsLoginDet.Tables[0].Rows[0]["holiday_categ"].ToString();
            Session["DesgLevel"] = dsLoginDet.Tables[0].Rows[0]["Management_Level"].ToString();
            Session["EmpBand"] = dsLoginDet.Tables[0].Rows[0]["EmpBand"].ToString();
            //Session["Last_Working_Dt"] = dsLoginDet.Tables[0].Rows[0]["Last_Working_Dt"].ToString();
            //Session["Muster_Eff_Mnth"] = dsLoginDet.Tables[0].Rows[0]["Muster_Eff_Mnth"].ToString();

            //Session["FIMPReq"] = dsLoginDet.Tables[0].Rows[0]["FIMPReq"].ToString();
            //Session["FIMPName"] = dsLoginDet.Tables[0].Rows[0]["FIMPName"].ToString();
            //Session["DesgDesc"] = dsLoginDet.Tables[0].Rows[0]["Description"].ToString();
            //Session["PF"] = dsLoginDet.Tables[0].Rows[0]["PF"].ToString();

            ////Check for vertical to enable first impression survey
            //if (Session["FIMPReq"].ToString().ToUpper() == "YES")
            //{
            //    if (dsLoginDet.Tables[0].Rows[0]["FIMPVertical"].ToString().ToUpper() != "ALL")
            //    {
            //        foreach (string vertical in dsLoginDet.Tables[0].Rows[0]["FIMPVertical"].ToString().Split(charArrComa))
            //        {
            //            if (Session["FuncCode"].ToString() == vertical)
            //            {
            //                IsExist = true;
            //            }
            //        }

            //        if (IsExist == false) { Session["FIMPReq"] = "No"; }
            //    }

            //    //Check for loation to enable first impression survey
            //    if (dsLoginDet.Tables[0].Rows[0]["FIMPLocations"].ToString().ToUpper() != "ALL")
            //    {
            //        IsExist = false;
            //        foreach (string location in dsLoginDet.Tables[0].Rows[0]["FIMPLocations"].ToString().Split(charArrComa))
            //        {
            //            if (Session["LocCode"].ToString() == location)
            //            {
            //                IsExist = true;
            //            }
            //        }

            //        if (IsExist == false) { Session["FIMPReq"] = "No"; }
            //    }
            //}
        }
        #endregion
    }
}