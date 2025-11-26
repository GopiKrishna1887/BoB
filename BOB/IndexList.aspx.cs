using System;
using System.Collections.Generic;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Security.Principal;
using System.Data;
using Business_Layer;
using Common_methods;
using System.Data.SqlClient;
using System.IO;
using System.Text;
using System.Linq;



namespace Leave_Attendance
{
    public partial class IndexList : System.Web.UI.Page
    {
        public string strMonthName;
        Login_BF BALLeaveAtt = new Login_BF();
        ErrorLog objError = new ErrorLog();
        public string ErrDesc;
        string strCorpID = "";
        string strName = "";
        string logintype = "";
        protected void Page_Load(object sender, EventArgs e)
        {
            checkuser();
            lbl_error.Text = "";

          //  logintype = Session["LoginPrivilege"].ToString();
        }


        public void checkuser()
        {
            try
            {
                strCorpID = WindowsIdentity.GetCurrent().Name;

                strName = HttpContext.Current.User.Identity.Name.ToString();

                string[] strCorpIDArr = strName.Split('\\');

                string strEmpId = string.Empty;

                string strAss = string.Empty;

                string str = System.Net.Dns.GetHostName(), strIPAddress = string.Empty;

                if (str != null)
                {
                    if (System.Net.Dns.GetHostAddresses(str).GetValue(1).ToString() != null)
                    {
                        strIPAddress = Convert.ToString(System.Net.Dns.GetHostAddresses(str).GetValue(1));
                    }
                }

                strIPAddress = HttpContext.Current.Request.ServerVariables["REMOTE_ADDR"];

                if (strCorpIDArr != null && strCorpIDArr.Length == 2)
                {
                   //strEmpId = strCorpID.Substring(5); //strCorpIDArr[1];// dsEmpId.Tables[0].Rows[0]["AssociateID"].ToString();

                     strEmpId = strName.Substring(5);

                    Session["ValidCorpIP"] = strEmpId;// dsEmpId.Tables[0].Rows[0]["ValidCorp"].ToString();

                    if (!string.IsNullOrEmpty(strEmpId))
                    {
                        getEmpDetails(strEmpId);
                    }
                }

                else if (strCorpIDArr != null && strCorpIDArr.Length == 1)
                {
                    //strEmpId = strCorpID.Substring(5); //strCorpIDArr[1];// Convert.ToString(dsEmpId.Tables[0].Rows[0]["AssociateID"]);

                   strEmpId = strName.Substring(5);

                    Session["ValidCorpIP"] = strEmpId;// Convert.ToString(dsEmpId.Tables[0].Rows[0]["ValidCorp"]);

                    if (!string.IsNullOrEmpty(strEmpId))
                    {
                        getEmpDetails(strEmpId);
                    }
                }

                else
                {
                    lbl_error.Text = "You are not a valid user. Please contact administrator.";
                }
            }

            catch (SqlException sqlException)
            {
                ErrDesc = "Error occurred in checkuser Method in IndexList page";
                objError = new ErrorLog();
                objError.WriteToErrorLog(ErrDesc + " Session Id involved: " + strCorpID.ToString() + "," + strName.ToString(), "Message: " + sqlException.Message + "\n SP Name: " + sqlException.Procedure + "\n Line No.: " + sqlException.LineNumber, "SQL Exception");
                Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);
            }
            catch (Exception objException)
            {
                ErrDesc = "Error occurred in checkuser Method in IndexList page";
                objError = new ErrorLog();
                objError.WriteToErrorLog(ErrDesc + " Session Id involved: " + strCorpID.ToString() + "," + strName.ToString(), "Message: " + objException.Message + "\n Method Name: " + objException.TargetSite, "Application Exception");
                Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);
            }
        }

        public void getEmpDetails(string EmployeeID)
        {
            try
            {
                DataTable dtTemp = new DataTable();
                DataSet dsTemp = new DataSet();
                //dsTemp = BALLeaveAtt.GetSessionDetails(Convert.ToInt32(EmployeeID));
                //dtTemp = dsTemp.Tables[0];

                DataSet dsDomain = new DataSet();
                DataTable dtDomain = new DataTable();

                //For Checking aaa.bbb login type
                bool flgDomain = false;

                if (EmployeeID.Any(Char.IsDigit))
                {
                    flgDomain = true;
                }


                if (flgDomain == false)
                {
                    dsDomain = BALLeaveAtt.GetSessionDetails(EmployeeID, "getEmpNo");
                    dtDomain = dsDomain.Tables[0];
                    EmployeeID = dtDomain.Rows[0][0].ToString();
                }



                //For Checking aa1234 login type
                int result;
                if (int.TryParse(EmployeeID, out result))
                {
                    result = 1;
                }
                else
                {
                    result = 100000;
                }

                if (result == 100000)
                {
                    dsDomain = BALLeaveAtt.GetSessionDetails(EmployeeID, "getEmpNo");
                    dtDomain = dsDomain.Tables[0];
                    EmployeeID = dtDomain.Rows[0][0].ToString();
                }



                dsTemp = BALLeaveAtt.GetSessionDetails(EmployeeID, "getSessionDetails");
                dtTemp = dsTemp.Tables[0];

                if (dtTemp.Rows.Count > 0)
                {
                    Session["UserID"] = dtTemp.Rows[0]["empno"].ToString();
                    Session["UserId"] = dtTemp.Rows[0]["empno"].ToString();
                    Session["UserName"] = dtTemp.Rows[0]["name"];
                    Session["LoginPrivilege"] = dtTemp.Rows[0]["login_type"].ToString(); //objHrOnlineL.LoginPrivilege
                    Session["DesgGrade"] = dtTemp.Rows[0]["desggrade"].ToString().Trim();
                    Session["Email"] = dtTemp.Rows[0]["Email"].ToString().Trim();
                    Session["FuncCode"] = dtTemp.Rows[0]["Function_Code"].ToString().Trim();

                    Session["Dept"] = dtTemp.Rows[0]["Dept"].ToString().Trim();
                    Session["DeptCode"] = dtTemp.Rows[0]["Dept_Code"].ToString().Trim();
                    Session["Designation"] = dtTemp.Rows[0]["desg"].ToString().Trim();
                    //  Session["CCNO"] = dtTemp.Rows[0]["CCNO"].ToString().Trim();
                    Session["LocCode"] = dtTemp.Rows[0]["location_Code"].ToString().Trim();
                    Session["DIV"] = dtTemp.Rows[0]["division"].ToString().Trim();
                    Session["FuncDesc"] = dtTemp.Rows[0]["Func_Desc"].ToString().Trim();
                    Session["UnitDesc"] = dtTemp.Rows[0]["Unit_Desc"].ToString().Trim();
                    Session["DeptDesc"] = dtTemp.Rows[0]["Dept_Desc"].ToString().Trim();
                    Session["LocDesc"] = dtTemp.Rows[0]["LOC_Desc"].ToString().Trim();
                    Session["holdstatus"] = dtTemp.Rows[0]["holdstatus"].ToString().Trim();
                    Session["HDAYCATE"] = dtTemp.Rows[0]["holiday_categ"].ToString().Trim();
                    Session["DesgLevel"] = dtTemp.Rows[0]["Desg_Level"].ToString().Trim();
                    //Session["PF"] = dtTemp.Rows[0]["PF"].ToString().Trim();
                    Session["STATUS"] = dtTemp.Rows[0]["status"].ToString().Trim();

                    Session["DesgDesc"] = dtTemp.Rows[0]["description"].ToString().Trim();
                }

                #region Comments
                //    Session["headerstate"] = "2";
                //    Session["leftmenustate"] = "2";

                //    Session["Menu_Home"] = "<ul id='nav'><table cellspacing='0' style='width:100%;'><tr><td align='Left' ><li class='menuActive'><a href='Home.aspx' style='color:#ffffff;' >Home</a></li><li class=''><a href='Timesheet_single.aspx'>Time Sheets</a></li><li class=''><a href='LeaveStatus.aspx'>Leave Status</a></li><li class=''><a href='ProjectStatus.aspx'>Project Status</a></li><li class=''><a href='TimeSheet_missings.aspx'>Reports & Analysis</a></li><li class=''><a href='SpeedCouncellingForm.aspx'>Counseling</a></li><li class='' style='display:block'><a href='Dashboard.aspx'>PMO</a></li><li class=''><a href='CreateProject.aspx'>Administration</a></li></td><td align='Right' ><li><a style='cursor:hand' target='_blank' href='./ItrackHelp/iTrack User Manual.pdf' >Help</a></li></td></tr></table></ul>";
                //    Session["Menu_ts"] = "<ul id='nav'><table cellspacing='0' style='width:100%;'><tr><td align='Left'><li class=''><a href='Home.aspx' >Home</a></li><li class='menuActive'><a href='Timesheet_single.aspx' style='color:#ffffff;'>Time Sheets</a></li><li class=''><a href='LeaveStatus.aspx'>Leave Status</a></li><li class=''><a href='ProjectStatus.aspx'>Project Status</a></li><li class=''><a href='TimeSheet_missings.aspx'>Reports & Analysis</a></li><li class=''><a href='SpeedCouncellingForm.aspx'>Counseling</a></li><li class='' style='display:block'><a href='Dashboard.aspx'>PMO</a></li><li class=''><a href='CreateProject.aspx'>Administration</a></li></td><td align='Right'><li><a style='cursor:hand' target='_blank' href='./ItrackHelp/iTrack User Manual.pdf' >Help</a></li> </td></tr></table></ul>";
                //    Session["Menu_lp"] = "<ul id='nav'><table cellspacing='0' style='width:100%;'><tr><td align='Left'><li class=''><a href='Home.aspx' >Home</a></li><li class=''><a href='Timesheet_single.aspx'>Time Sheets</a></li><li class='menuActive'><a href='LeaveStatus.aspx' style='color:#ffffff;'>Leave Status</a></li><li class=''><a href='ProjectStatus.aspx'>Project Status</a></li><li class=''><a href='TimeSheet_missings.aspx'>Reports & Analysis</a></li><li class=''><a href='SpeedCouncellingForm.aspx'>Counseling</a></li><li class='' style='display:block''><a href='Dashboard.aspx'>PMO</a></li><li class=''><a href='CreateProject.aspx'>Administration</a></li></td><td align='Right'><li><a style='cursor:hand' target='_blank' href='./ItrackHelp/iTrack User Manual.pdf' >Help</a> </li></td></tr></table></ul>";
                //    Session["Menu_ps"] = "<ul id='nav'><table cellspacing='0' style='width:100%;'><tr><td align='Left'><li class=''><a href='Home.aspx' >Home</a></li><li class=''><a href='Timesheet_single.aspx'>Time Sheets</a></li><li class=''><a href='LeaveStatus.aspx'>Leave Status</a></li><li class='menuActive'><a href='ProjectStatus.aspx' style='color:#ffffff;'>Project Status</a></li><li class=''><a href='TimeSheet_missings.aspx'>Reports & Analysis</a></li><li class=''><a href='SpeedCouncellingForm.aspx'>Counseling</a></li><li class='' style='display:block'><a href='Dashboard.aspx'>PMO</a></li><li class=''><a href='CreateProject.aspx'>Administration</a></li></td><td align='Right'><li><a style='cursor:hand' target='_blank' href='./ItrackHelp/iTrack User Manual.pdf' >Help</a></li> </td></tr></table></ul>";
                //    Session["Menu_ra"] = "<ul id='nav'><table cellspacing='0' style='width:100%;'><tr><td align='Left'><li class=''><a href='Home.aspx' >Home</a></li><li class=''><a href='Timesheet_single.aspx'>Time Sheets</a></li><li class=''><a href='LeaveStatus.aspx'>Leave Status</a></li><li class=''><a href='ProjectStatus.aspx'>Project Status</a></li><li class='menuActive'><a href='TimeSheet_missings.aspx' style='color:#ffffff;'>Reports & Analysis</a></li><li class=''><a href='SpeedCouncellingForm.aspx'>Counseling</a></li><li class='' style='display:block'><a href='Dashboard.aspx'>PMO</a></li><li class=''><a href='CreateProject.aspx'>Administration</a></li></td><td align='Right'><li><a style='cursor:hand' target='_blank' href='./ItrackHelp/iTrack User Manual.pdf' >Help</a> </li></td></tr></table></ul>";
                //    Session["Menu_cou"] = "<ul id='nav'><table cellspacing='0' style='width:100%;'><tr><td align='Left'><li class=''><a href='Home.aspx' >Home</a></li><li class=''><a href='Timesheet_single.aspx'>Time Sheets</a></li><li class=''><a href='LeaveStatus.aspx'>Leave Status</a></li><li class=''><a href='ProjectStatus.aspx'>Project Status</a></li><li class=''><a href='TimeSheet_missings.aspx'>Reports & Analysis</a></li><li class='menuActive'><a href='SpeedCouncellingForm.aspx' style='color:#ffffff;'>Counseling</a></li><li class='' style='display:block'><a href='Dashboard.aspx'>PMO</a></li><li class=''><a href='CreateProject.aspx'>Administration</a></li></td><td align='Right'><li><a style='cursor:hand' target='_blank' href='./ItrackHelp/iTrack User Manual.pdf' >Help</a></li> </td></tr></table></ul>";
                //    Session["Menu_adm"] = "<ul id='nav'><table cellspacing='0' style='width:100%;'><tr><td align='Left'><li class=''><a href='Home.aspx' >Home</a></li><li class=''><a href='Timesheet_single.aspx'>Time Sheets</a></li><li class=''><a href='LeaveStatus.aspx'>Leave Status</a></li><li class=''><a href='ProjectStatus.aspx'>Project Status</a></li><li class=''><a href='TimeSheet_missings.aspx'>Reports & Analysis</a></li><li class=''><a href='SpeedCouncellingForm.aspx'>Counseling</a></li><li class='' style='display:block'><a href='Dashboard.aspx'>PMO</a></li><li class='menuActive'><a href='CreateProject.aspx' style='color:#ffffff;'>Administration</a></li></td><td align='Right'><li><a style='cursor:hand' target='_blank' href='./ItrackHelp/iTrack User Manual.pdf' >Help</a> </li></td></tr></table></ul>";
                //    Session["Menu_PMO"] = "<ul id='nav'><table cellspacing='0' style='width:100%;'><tr><td align='Left'><li class=''><a href='Home.aspx' >Home</a></li><li class=''><a href='Timesheet_single.aspx'>Time Sheets</a></li><li class=''><a href='LeaveStatus.aspx'>Leave Status</a></li><li class=''><a href='ProjectStatus.aspx'>Project Status</a></li><li class=''><a href='TimeSheet_missings.aspx'>Reports & Analysis</a></li><li class=''><a href='SpeedCouncellingForm.aspx'>Counseling</a></li><li class='menuActive' style='display:block'><a href='Dashboard.aspx' style='color:#ffffff;'>PMO</a></li><li class=''><a href='CreateProject.aspx'>Administration</a></li></td><td align='Right'><li><a style='cursor:hand' target='_blank' href='./ItrackHelp/iTrack User Manual.pdf' >Help</a> </li></td></tr></table></ul>";

                //    DataSet ds = DC.getEmpDetails(EmployeeID);
                //    if (ds.Tables[0].Rows.Count > 0)
                //    {
                //        Session["Assc_ID"] = ds.Tables[0].Rows[0]["Associate_id"].ToString();
                //        Session["Assc_Name"] = ds.Tables[0].Rows[0]["Associate_name"].ToString();
                //        Session["Identityname"] = Request.LogonUserIdentity.Name;
                //        Session["internet_access"] = ds.Tables[0].Rows[0]["internet_access"].ToString();
                //        Session["TM_ID"] = ds.Tables[0].Rows[0]["Reporting_TM"].ToString();
                //        Session["TM_Name"] = DC.getEmpName(ds.Tables[0].Rows[0]["Reporting_TM"].ToString());
                //        Session["GL_ID"] = ds.Tables[0].Rows[0]["Reporting_GL"].ToString();
                //        Session["GL_Name"] = DC.getEmpName(ds.Tables[0].Rows[0]["Reporting_GL"].ToString());
                //        Session["PM_ID"] = DC.getProjManager(ds.Tables[0].Rows[0]["Project_Code"].ToString());
                //        string PM = DC.getProjManager(ds.Tables[0].Rows[0]["Project_Code"].ToString());
                //        Session["PM_Name"] = DC.getEmpName(PM);
                //        Session["Role_ID"] = ds.Tables[0].Rows[0]["Role_id"].ToString();
                //        Session["Role_Name"] = DC.getRoleName(Convert.ToInt16(ds.Tables[0].Rows[0]["Role_id"].ToString()));
                //        Session["project_code"] = ds.Tables[0].Rows[0]["project_code"].ToString();
                //        Session["Restric_Report_for_users"] = ds.Tables[0].Rows[0]["Restric_Report_for_users"].ToString();
                //        Session["IsRMG"] = ds.Tables[0].Rows[0]["IsRMG"].ToString();
                //        Session["Identityname"] = Request.LogonUserIdentity.Name;
                //        if ((ds.Tables[0].Rows[0]["Header_state"].ToString()) != null && (ds.Tables[0].Rows[0]["Header_state"].ToString()) != "")
                //        {
                //            Session["headerstate"] = ds.Tables[0].Rows[0]["Header_state"].ToString();
                //        }
                //        else
                //        {
                //            Session["headerstate"] = "2";
                //        }

                //        if ((ds.Tables[0].Rows[0]["menu_state"].ToString()) != null && (ds.Tables[0].Rows[0]["menu_state"].ToString()) != "")
                //        {
                //            Session["leftmenustate"] = ds.Tables[0].Rows[0]["menu_state"].ToString();
                //        }
                //        else
                //        {
                //            Session["leftmenustate"] = "2";
                //        }
                //        DataSet ds1 = DC.getProjectdetails(Session["project_code"].ToString());
                //        Session["working_hours"] = ds1.Tables[0].Rows[0]["working_hours"].ToString();
                //        Session["ot_hours"] = ds1.Tables[0].Rows[0]["ot_hours"].ToString();
                //        Session["project_name"] = ds1.Tables[0].Rows[0]["project_name"].ToString();
                //        Session["Project_Group"] = ds1.Tables[0].Rows[0]["project_group"].ToString();
                //        Session["project_location"] = ds1.Tables[0].Rows[0]["project_location"].ToString();
                //        Session["WorksinShifts"] = ds1.Tables[0].Rows[0]["WorksinShifts"].ToString();
                //        Session["ShowGen_act_single"] = ds1.Tables[0].Rows[0]["ShowGen_act_single"].ToString();
                //        Session["Timesheets_Weekly_req"] = ds1.Tables[0].Rows[0]["Timesheets_Weekly_req"].ToString();
                //        Session["Timesheets_Excel_req"] = ds1.Tables[0].Rows[0]["Timesheets_Excel_req"].ToString();
                //        Session["document_mgmt_req"] = ds1.Tables[0].Rows[0]["document_mgmt_req"].ToString();
                //        Session["manual_terminate"] = ds1.Tables[0].Rows[0]["manual_terminate"].ToString();
                //        Session["Bulk_Required"] = ds1.Tables[0].Rows[0]["Bulk_Required"].ToString();
                //        Session["SoftwareUsed"] = ds1.Tables[0].Rows[0]["Software_measurement_req"].ToString();
                //        Session["IsEPMCreated"] = ds1.Tables[0].Rows[0]["IsEPMcreated"].ToString();
                //        Session["OBS"] = ds1.Tables[0].Rows[0]["OBS"].ToString().ToUpper();
                //        Session["WBSPlanning"] = ds1.Tables[0].Rows[0]["wbs_planning"].ToString();
                //        Session["Group_Profile"] = ds1.Tables[0].Rows[0]["proj_group_profile"].ToString();

                //        MembershipUser mUser = Membership.GetUser(EmployeeID);
                //        MembershipCreateStatus msStatus;
                //        if (mUser == null)
                //        {
                //            mUser = Membership.CreateUser(EmployeeID, "itrack@123", "xyz@tdsc.com", "no question", "no answer", true, out msStatus);
                //        }
                //        //  Response.Redirect("http://e3.Cyient.com/e3", false);
                //        // FormsAuthentication.RedirectFromLoginPage(mUser.UserName, false);
                //        Response.Redirect("~/MyProject_Latest.aspx?fromJS=&Status=Waiting for Approval", false);

                //    }
                //    else
                //    {
                //        Session["internet_access"] = "false";
                //        Session["Role_ID"] = "1";
                //        Session["Role_Name"] = "User";
                //        Session["project_code"] = "";
                //        Session["Restric_Report_for_users"] = "";
                //        Session["IsRMG"] = "false";
                //        Session["working_hours"] = "8.5";
                //        Session["ot_hours"] = "8";
                //        Session["project_name"] = "";
                //        Session["Project_Group"] = "";
                //        Session["project_location"] = "";
                //        Session["WorksinShifts"] = "false";
                //        Session["ShowGen_act_single"] = "false";
                //        Session["Timesheets_Weekly_req"] = "false";
                //        Session["Timesheets_Excel_req"] = "false";
                //        Session["document_mgmt_req"] = "false";
                //        Session["manual_terminate"] = "true";
                //        Session["Bulk_Required"] = "false";
                //        Session["SoftwareUsed"] = "";
                //        Session["Group_Profile"] = "";
                //        DataSet dsOBS = DC.getAssociate_OBS(EmployeeID);

                //        if (dsOBS.Tables[0].Rows.Count > 0)
                //        {
                //            Session["Assc_ID"] = dsOBS.Tables[0].Rows[0]["Associate_id"].ToString(); ;
                //            Session["Assc_Name"] = dsOBS.Tables[0].Rows[0]["AssociateName"].ToString();
                //            Session["Identityname"] = Request.LogonUserIdentity.Name;
                //            Session["TM_ID"] = Session["Assc_ID"].ToString();
                //            Session["TM_Name"] = Session["Assc_Name"].ToString();
                //            Session["GL_ID"] = Session["Assc_ID"].ToString();
                //            Session["GL_Name"] = Session["Assc_Name"].ToString();
                //            Session["PM_ID"] = Session["Assc_ID"].ToString();
                //            Session["PM_Name"] = Session["Assc_Name"].ToString();
                //            Session["Role_ID"] = "6";
                //            Session["Role_Name"] = "Executive";
                //            MembershipUser mUser = Membership.GetUser(EmployeeID);
                //            MembershipCreateStatus msStatus;
                //            if (mUser == null)
                //            {
                //                mUser = Membership.CreateUser(EmployeeID, "itrack@123", "xyz@tdsc.com", "no question", "no answer", true, out msStatus);
                //            }
                //            Response.Redirect("~/Dashboard.aspx", true);
                //        }
                //        else
                //        {
                //            DataSet ds1 = new DataSet();
                //            ds1 = DC.getCreateProjectColumn(EmployeeID);
                //            if (ds1.Tables[0].Rows.Count > 0)
                //            {
                //                if (ds1.Tables[0].Rows[0]["createproject"].ToString() == "True" || ds1.Tables[0].Rows[0]["createproject"].ToString() == "1")
                //                {
                //                    Session["Assc_ID"] = EmployeeID;
                //                    Session["Assc_Name"] = DC.getEmpName(EmployeeID);
                //                    Session["Identityname"] = Request.LogonUserIdentity.Name;
                //                    Session["TM_ID"] = Session["Assc_ID"].ToString();
                //                    Session["TM_Name"] = Session["Assc_Name"].ToString();
                //                    Session["GL_ID"] = Session["Assc_ID"].ToString();
                //                    Session["GL_Name"] = Session["Assc_Name"].ToString();
                //                    Session["PM_ID"] = Session["Assc_ID"].ToString();
                //                    Session["PM_Name"] = Session["Assc_Name"].ToString();
                //                    Session["Role_ID"] = "4";
                //                    Session["Role_Name"] = "PM";
                //                    MembershipUser mUser = Membership.GetUser(EmployeeID);
                //                    MembershipCreateStatus msStatus;
                //                    if (mUser == null)
                //                    {
                //                        mUser = Membership.CreateUser(EmployeeID, "itrack@123", "xyz@tdsc.com", "no question", "no answer", true, out msStatus);
                //                    }
                //                    Response.Redirect("~/MyProject_Latest.aspx?fromJS=&Status=Waiting for Approval", false);
                //                }
                //                else
                //                {
                //                    Response.Redirect("https://e3.Cyient.com/e3", false);
                //                }
                //            }
                //            else
                //            {
                //                Response.Redirect("https://e3.Cyient.com/e3", false);
                //            }
                //        }
                //    }
                #endregion
            }
            catch (SqlException sqlException)
            {
                ErrDesc = "Error occurred while getting Session Details in IndexList page";
                objError = new ErrorLog();
                objError.WriteToErrorLog(ErrDesc + " Session Id involved: " + Session["UserID"].ToString(), "Message: " + sqlException.Message + "\n SP Name: " + sqlException.Procedure + "\n Line No.: " + sqlException.LineNumber, "SQL Exception");
                Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);
            }
            catch (Exception objException)
            {
                ErrDesc = "Error occurred while getting Session Details in IndexList page";
                objError = new ErrorLog();
                objError.WriteToErrorLog(ErrDesc + " Session Id involved: " + Session["UserID"].ToString(), "Message: " + objException.Message + "\n Method Name: " + objException.TargetSite, "Application Exception");
                Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);
            }
        }

        public static string encodeSTROnUrl(string thisEncode)
        {
            if (null == thisEncode)
                return string.Empty;

            return HttpUtility.UrlEncode(EnryptString(thisEncode));
        }

        public static string decodeSTROnUrl(string thisDecode)
        {
            return DecryptString(HttpUtility.UrlDecode(thisDecode));
        }

        public static string EnryptString(string serverName)
        {
            return Convert.ToBase64String(Encoding.UTF8.GetBytes(serverName));
        }

        public static string DecryptString(string encodedServername)
        {
            return Encoding.UTF8.GetString(Convert.FromBase64String(encodedServername));
        }
    }
}