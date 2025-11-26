using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using MeritApplication.BusinessLayer;
using MeritApplication.Common_methods;
using System.Data.SqlClient;
using System.Data;
using System.Configuration;

namespace MeritApplication
{
    public partial class Security_question : System.Web.UI.Page
    {
        public string strMonthName;
        BusinessClass objBCl = new BusinessClass();

        BL_Session BALLeaveAtt = new BL_Session();
        ErrorLog objError = new ErrorLog();
        public string ErrDesc;

        protected void Page_Load(object sender, EventArgs e)
        {
            
        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            try
            {
               string s_ques= ConfigurationManager.AppSettings["S_ques"].ToString();

                if (s_ques==txt_mgr.Text)
                {
                    // Session["UserID"] = txtEmployee.Text.ToString();
                    setSessionValues11(Convert.ToString(Session["Lgn_txt"]));
                    //Session["Lgn_txt"] = txtEmployee.Text;

                    // Response.Redirect("Home_New.aspx", false);
                    //Response.Redirect("Main_Var.aspx", false);
                    Response.Redirect("Main.aspx", false);
                    //Server.Transfer("Home_New.aspx");
                }
                else
                {
                    Response.Redirect("~/Restricted.aspx", false);
                }

            }
            catch (SqlException sqlException)
            {
                ErrDesc = "Error occurred in btnSubmit_Click in Login page";
                objError = new ErrorLog();
                objError.WriteToErrorLog(ErrDesc + " Session Id involved: " + Session["UserID"].ToString(), "Message: " + sqlException.Message + "\n SP Name: " + sqlException.Procedure + "\n Line No.: " + sqlException.LineNumber, "SQL Exception");
                Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);
            }
            catch (Exception objException)
            {
                ErrDesc = "Error occurred in btnSubmit_Click in Login page";
                objError = new ErrorLog();
                objError.WriteToErrorLog(ErrDesc + " Session Id involved: " + Session["UserID"].ToString(), "Message: " + objException.Message + "\n Method Name: " + objException.TargetSite, "Application Exception");
                Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);
            }
        }
        public void setSessionValues11(string empid)
        {
            try
            {
                //  GRCommon objCommon = new GRCommon();

                DataTable dtTemp = new DataTable();
                DataSet dsTemp = new DataSet();

                DataSet dsDomain = new DataSet();
                DataTable dtDomain = new DataTable();


                //For Checking aaa.bbb login type
                bool flgDomain = false;

                if (empid.Any(Char.IsDigit))
                {
                    flgDomain = true;
                }


                if (flgDomain == false)
                {
                    dsDomain = BALLeaveAtt.GetSessionDetails(empid, "getEmpNo");
                    dtDomain = dsDomain.Tables[0];
                    empid = dtDomain.Rows[0][0].ToString();
                }


                //For Checking aa1234 login type
                int result;
                if (int.TryParse(empid, out result))
                {
                    result = 1;
                }
                else
                {
                    result = 100000;
                }

                if (result == 100000)
                {
                    dsDomain = BALLeaveAtt.GetSessionDetails(empid, "getEmpNo");
                    dtDomain = dsDomain.Tables[0];
                    empid = dtDomain.Rows[0][0].ToString();
                }


                dsTemp = BALLeaveAtt.GetSessionDetails(empid, "getSessionDetails");
                dtTemp = dsTemp.Tables[0];

                if (dtTemp.Rows.Count > 0)
                {
                    Session["UserID"] = dtTemp.Rows[0]["empno"].ToString();
                    Session["UserName"] = dtTemp.Rows[0]["name"];
                    Session["DomainUserName"] = dtTemp.Rows[0]["User_Name"].ToString();
                    //Session["LoginPrivilege"] = dtTemp.Rows[0]["login_type"].ToString(); //objHrOnlineL.LoginPrivilege
                    //Session["DesgGrade"] = dtTemp.Rows[0]["desggrade"].ToString().Trim();
                    //Session["Email"] = dtTemp.Rows[0]["Email"].ToString().Trim();
                    //Session["FuncCode"] = dtTemp.Rows[0]["Function_Code"].ToString().Trim();

                    //Session["Dept"] = dtTemp.Rows[0]["Dept"].ToString().Trim();
                    //Session["DeptCode"] = dtTemp.Rows[0]["Dept_Code"].ToString().Trim();
                    //Session["Designation"] = dtTemp.Rows[0]["desg"].ToString().Trim();
                    ////  Session["CCNO"] = dtTemp.Rows[0]["CCNO"].ToString().Trim();
                    //Session["LocCode"] = dtTemp.Rows[0]["location_Code"].ToString().Trim();
                    //Session["DIV"] = dtTemp.Rows[0]["division"].ToString().Trim();
                    //Session["FuncDesc"] = dtTemp.Rows[0]["Func_Desc"].ToString().Trim();
                    //Session["UnitDesc"] = dtTemp.Rows[0]["Unit_Desc"].ToString().Trim();
                    //Session["DeptDesc"] = dtTemp.Rows[0]["Dept_Desc"].ToString().Trim();
                    //Session["LocDesc"] = dtTemp.Rows[0]["LOC_Desc"].ToString().Trim();
                    //Session["holdstatus"] = dtTemp.Rows[0]["holdstatus"].ToString().Trim();
                    //Session["HDAYCATE"] = dtTemp.Rows[0]["holiday_categ"].ToString().Trim();
                    //Session["DesgLevel"] = dtTemp.Rows[0]["Desg_Level"].ToString().Trim();
                    ////Session["PF"] = dtTemp.Rows[0]["PF"].ToString().Trim();
                    //Session["STATUS"] = dtTemp.Rows[0]["status"].ToString().Trim();

                    //Session["DesgDesc"] = dtTemp.Rows[0]["description"].ToString().Trim();
                }

                if (System.DateTime.Now.Date.Month == 1)
                {
                    strMonthName = "January";
                }
                if (System.DateTime.Now.Date.Month == 2)
                {
                    strMonthName = "February";
                }
                if (System.DateTime.Now.Date.Month == 3)
                {
                    strMonthName = "March";
                }

                if (System.DateTime.Now.Date.Month == 4)
                {
                    strMonthName = "April";
                }

                if (System.DateTime.Now.Date.Month == 5)
                {
                    strMonthName = "May";
                }

                if (System.DateTime.Now.Date.Month == 6)
                {
                    strMonthName = "June";
                }

                if (System.DateTime.Now.Date.Month == 7)
                {
                    strMonthName = "July";
                }

                if (System.DateTime.Now.Date.Month == 8)
                {
                    strMonthName = "August";
                }

                if (System.DateTime.Now.Date.Month == 9)
                {
                    strMonthName = "September";
                }

                if (System.DateTime.Now.Date.Month == 10)
                {
                    strMonthName = "October";
                }

                if (System.DateTime.Now.Date.Month == 11)
                {
                    strMonthName = "November";
                }

                if (System.DateTime.Now.Date.Month == 12)
                {
                    strMonthName = "December";
                }

                Session["MonthName"] = strMonthName;
                GETSUPERUSER();
                GETCOMPACCESS();
                GETFY();
                GETVPAccess_BL();
                GETPROM_ACCESS_BL_PROM1();
                GETPROM_ACCESS_BL_PROM2();
            }
            catch (SqlException sqlException)
            {
                ErrDesc = "Error occurred while getting Session Details in Login page";
                objError = new ErrorLog();
                objError.WriteToErrorLog(ErrDesc + " Session Id involved: " + Session["UserID"].ToString(), "Message: " + sqlException.Message + "\n SP Name: " + sqlException.Procedure + "\n Line No.: " + sqlException.LineNumber, "SQL Exception");
                Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);
            }
            catch (Exception objException)
            {
                ErrDesc = "Error occurred while getting Session Details in Login page";
                objError = new ErrorLog();
                objError.WriteToErrorLog(ErrDesc + " Session Id involved: " + Session["UserID"].ToString(), "Message: " + objException.Message + "\n Method Name: " + objException.TargetSite, "Application Exception");
                Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);
            }
        }


        public void GETCOMPACCESS()
        {
            try
            {
                Session["ACC_LEV_COMP"] = "";
                DataSet ds = new DataSet();
                objBCl = new BusinessClass();
                ds = objBCl.GET_ACCLEV_COMP_BL(Convert.ToString(Session["UserID"]));
                if (ds.Tables.Count > 0)
                {
                    if (ds.Tables[0].Rows.Count > 0)
                    {
                        Session["ACC_LEV_COMP"] = ds.Tables[0].Rows[0]["Access_Lev"].ToString();
                        Session["HEAD"] = ds.Tables[0].Rows[0]["HEAD"].ToString();
                        Session["IsSuperUser"] = ds.Tables[0].Rows[0]["IsSuperUser"].ToString();
                    }
                    else
                    {
                        Session["ACC_LEV_COMP"] = "";
                        Session["HEAD"] = "";
                        Session["IsSuperUser"] = "0";
                    }

                }

            }
            catch (SqlException sqlException)
            {
                ErrDesc = "Error occurred while getting GETCOMPACCESS() in Login page";
                objError = new ErrorLog();
                objError.WriteToErrorLog(ErrDesc + " Session Id involved: " + Session["UserID"].ToString(), "Message: " + sqlException.Message + "\n SP Name: " + sqlException.Procedure + "\n Line No.: " + sqlException.LineNumber, "SQL Exception");
                Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);
            }
            catch (Exception objException)
            {
                ErrDesc = "Error occurred while getting GETCOMPACCESS() in Login page";
                objError = new ErrorLog();
                objError.WriteToErrorLog(ErrDesc + " Session Id involved: " + Session["UserID"].ToString(), "Message: " + objException.Message + "\n Method Name: " + objException.TargetSite, "Application Exception");
                Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);
            }
        }

        public void GETSUPERUSER()
        {
            try
            {
              
                DataSet ds = new DataSet();
                objBCl = new BusinessClass();
                ds = objBCl.GET_ACCLEV_COMP_BL(Convert.ToString(Session["UserID"]));
                if (ds.Tables.Count > 0)
                {
                    if (ds.Tables[0].Rows.Count > 0)
                    {
                       
                        Session["IsSuperUser"] = ds.Tables[0].Rows[0]["IsSuperUser"].ToString();
                    }
                    else
                    {
                      
                        Session["IsSuperUser"] = "0";
                    }

                }
                else
                {
                    Session["IsSuperUser"] = "0";
                }

            }
            catch (SqlException sqlException)
            {
                ErrDesc = "Error occurred while getting GETSUPERUSER() in Login page";
                objError = new ErrorLog();
                objError.WriteToErrorLog(ErrDesc + " Session Id involved: " + Session["UserID"].ToString(), "Message: " + sqlException.Message + "\n SP Name: " + sqlException.Procedure + "\n Line No.: " + sqlException.LineNumber, "SQL Exception");
                Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);
            }
            catch (Exception objException)
            {
                ErrDesc = "Error occurred while getting GETSUPERUSER() in Login page";
                objError = new ErrorLog();
                objError.WriteToErrorLog(ErrDesc + " Session Id involved: " + Session["UserID"].ToString(), "Message: " + objException.Message + "\n Method Name: " + objException.TargetSite, "Application Exception");
                Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);
            }
        }
        public void GETFY()
        {
            try
            {
                string FY = string.Empty;
                objBCl = new BusinessClass();
                FY = objBCl.GETFISCALYEAR_BL();
                Session["FY"] = FY;
                //Session["FY"] = "2017-18";
            }
            catch (SqlException sqlException)
            {
                ErrDesc = "Error occurred while getting GETFY() in Login page";
                objError = new ErrorLog();
                objError.WriteToErrorLog(ErrDesc + " Session Id involved: " + Session["UserID"].ToString(), "Message: " + sqlException.Message + "\n SP Name: " + sqlException.Procedure + "\n Line No.: " + sqlException.LineNumber, "SQL Exception");
                Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);

            }
            catch (Exception objException)
            {
                ErrDesc = "Error occurred while getting GETFY() in Login page";
                objError = new ErrorLog();
                objError.WriteToErrorLog(ErrDesc + " Session Id involved: " + Session["UserID"].ToString(), "Message: " + objException.Message + "\n Method Name: " + objException.TargetSite, "Application Exception");
                Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);
            }
        }
        public void GETVPAccess_BL()
        {
            try
            {
                string VP = string.Empty;
                objBCl = new BusinessClass();
                DataSet ds = new DataSet();
                ds = objBCl.GETVPAccess_BL(Convert.ToString(Session["UserID"]));
                if (ds.Tables.Count > 0)
                {
                    if (ds.Tables[0].Rows.Count > 0)
                    {

                        Session["VP"] = "1";

                    }
                    else
                    {
                        Session["VP"] = "0";
                    }
                }
                else
                {
                    Session["VP"] = "0";
                }

            }
            catch (SqlException sqlException)
            {
                ErrDesc = "Error occurred while getting GETVPAccess_BL() in Login page";
                objError = new ErrorLog();
                objError.WriteToErrorLog(ErrDesc + " Session Id involved: " + Session["UserID"].ToString(), "Message: " + sqlException.Message + "\n SP Name: " + sqlException.Procedure + "\n Line No.: " + sqlException.LineNumber, "SQL Exception");
                Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);

            }
            catch (Exception objException)
            {
                ErrDesc = "Error occurred while getting GETVPAccess_BL() in Login page";
                objError = new ErrorLog();
                objError.WriteToErrorLog(ErrDesc + " Session Id involved: " + Session["UserID"].ToString(), "Message: " + objException.Message + "\n Method Name: " + objException.TargetSite, "Application Exception");
                Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);
            }
        }
        public void GETPROM_ACCESS_BL_PROM1()
        {
            try
            {
                string VP = string.Empty;
                objBCl = new BusinessClass();
                DataSet ds = new DataSet();
                ds = objBCl.GETPROM_ACCESS_BL(Convert.ToString(Session["UserID"]), "1");
                if (ds.Tables.Count > 0)
                {
                    if (ds.Tables[0].Rows.Count > 0)
                    {
                        if (Convert.ToString(ds.Tables[0].Rows[0]["HEAD"]) == Convert.ToString(Session["UserID"]))
                        {
                            Session["PROMHEAD"] = "1";
                        }
                        else
                        {
                            Session["PROMHEAD"] = "0";
                        }
                        Session["PROM1"] = "1";

                    }
                    else
                    {
                        Session["PROM1"] = "0";
                        Session["PROMHEAD"] = "0";
                    }
                }
                else
                {
                    Session["PROM1"] = "0";
                    Session["PROMHEAD"] = "0";
                }

            }
            catch (SqlException sqlException)
            {
                ErrDesc = "Error occurred while getting GETPROM_ACCESS_BL() in Login page";
                objError = new ErrorLog();
                objError.WriteToErrorLog(ErrDesc + " Session Id involved: " + Session["UserID"].ToString(), "Message: " + sqlException.Message + "\n SP Name: " + sqlException.Procedure + "\n Line No.: " + sqlException.LineNumber, "SQL Exception");
                Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);

            }
            catch (Exception objException)
            {
                ErrDesc = "Error occurred while getting GETPROM_ACCESS_BL() in Login page";
                objError = new ErrorLog();
                objError.WriteToErrorLog(ErrDesc + " Session Id involved: " + Session["UserID"].ToString(), "Message: " + objException.Message + "\n Method Name: " + objException.TargetSite, "Application Exception");
                Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);
            }
        }
        public void GETPROM_ACCESS_BL_PROM2()
        {
            try
            {
                string VP = string.Empty;
                objBCl = new BusinessClass();
                DataSet ds = new DataSet();
                ds = objBCl.GETPROM_ACCESS_BL(Convert.ToString(Session["UserID"]), "2");
                if (ds.Tables.Count > 0)
                {
                    if (ds.Tables[0].Rows.Count > 0)
                    {

                        Session["PROM2"] = "1";

                    }
                    else
                    {
                        Session["PROM2"] = "0";
                    }
                }
                else
                {
                    Session["PROM2"] = "0";
                }

            }
            catch (SqlException sqlException)
            {
                ErrDesc = "Error occurred while getting GETPROM_ACCESS_BL_PROM2() in Login page";
                objError = new ErrorLog();
                objError.WriteToErrorLog(ErrDesc + " Session Id involved: " + Session["UserID"].ToString(), "Message: " + sqlException.Message + "\n SP Name: " + sqlException.Procedure + "\n Line No.: " + sqlException.LineNumber, "SQL Exception");
                Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);

            }
            catch (Exception objException)
            {
                ErrDesc = "Error occurred while getting GETPROM_ACCESS_BL_PROM2() in Login page";
                objError = new ErrorLog();
                objError.WriteToErrorLog(ErrDesc + " Session Id involved: " + Session["UserID"].ToString(), "Message: " + objException.Message + "\n Method Name: " + objException.TargetSite, "Application Exception");
                Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);
            }
        }
    }
}