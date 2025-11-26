using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Business_Layer;
using Common_methods;
using System.Text;
using System.Data;
using System.Data.SqlClient;

namespace Leave_Attendance
{
    public partial class Login : System.Web.UI.Page
    {
        public string strMonthName;
        Login_BF BALLeaveAtt = new Login_BF();
        ErrorLog objError = new ErrorLog();
        public string ErrDesc;

        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            // Session["UserID"] = txtEmployee.Text.ToString();
            setSessionValues11(txtEmployee.Text.ToString());
            Response.Redirect("IndexList.aspx?empno=" + encodeSTROnUrl(txtEmployee.Text.ToString()));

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

        //public void setSessionValues(string empid)
        //{
        //    try
        //    {
        //        //  GRCommon objCommon = new GRCommon();

        //        DataTable dtTemp = new DataTable();
        //        DataSet dsTemp = new DataSet();

        //        DataSet dsDomain = new DataSet();
        //        DataTable dtDomain = new DataTable();

        //        bool flgDomain = false;

        //        if (empid.Any(Char.IsDigit))
        //        {
        //            flgDomain = true;
        //        }


        //        if(flgDomain==false)
        //        {
        //            dsDomain = BALLeaveAtt.GetSessionDetails(empid, "getEmpNo");
        //            dtDomain = dsDomain.Tables[0];
        //            empid = dtDomain.Rows[0][0].ToString();
        //        }

        //        dsTemp = BALLeaveAtt.GetSessionDetails(empid, "getSessionDetails");
        //        dtTemp = dsTemp.Tables[0];

        //        if (dtTemp.Rows.Count > 0)
        //        {
        //            Session["UserID"] = dtTemp.Rows[0]["empno"].ToString();
        //            Session["UserName"] = dtTemp.Rows[0]["name"];
        //            Session["LoginPrivilege"] = dtTemp.Rows[0]["login_type"].ToString(); //objHrOnlineL.LoginPrivilege
        //            Session["DesgGrade"] = dtTemp.Rows[0]["desggrade"].ToString().Trim();
        //            Session["Email"] = dtTemp.Rows[0]["Email"].ToString().Trim();
        //            Session["FuncCode"] = dtTemp.Rows[0]["Function_Code"].ToString().Trim();

        //            Session["Dept"] = dtTemp.Rows[0]["Dept"].ToString().Trim();
        //            Session["DeptCode"] = dtTemp.Rows[0]["Dept_Code"].ToString().Trim();
        //            Session["Designation"] = dtTemp.Rows[0]["desg"].ToString().Trim();
        //            //  Session["CCNO"] = dtTemp.Rows[0]["CCNO"].ToString().Trim();
        //            Session["LocCode"] = dtTemp.Rows[0]["location_Code"].ToString().Trim();
        //            Session["DIV"] = dtTemp.Rows[0]["division"].ToString().Trim();
        //            Session["FuncDesc"] = dtTemp.Rows[0]["Func_Desc"].ToString().Trim();
        //            Session["UnitDesc"] = dtTemp.Rows[0]["Unit_Desc"].ToString().Trim();
        //            Session["DeptDesc"] = dtTemp.Rows[0]["Dept_Desc"].ToString().Trim();
        //            Session["LocDesc"] = dtTemp.Rows[0]["LOC_Desc"].ToString().Trim();
        //            Session["holdstatus"] = dtTemp.Rows[0]["holdstatus"].ToString().Trim();
        //            Session["HDAYCATE"] = dtTemp.Rows[0]["holiday_categ"].ToString().Trim();
        //            Session["DesgLevel"] = dtTemp.Rows[0]["Desg_Level"].ToString().Trim();
        //            //Session["PF"] = dtTemp.Rows[0]["PF"].ToString().Trim();
        //            Session["STATUS"] = dtTemp.Rows[0]["status"].ToString().Trim();

        //            Session["DesgDesc"] = dtTemp.Rows[0]["description"].ToString().Trim();
        //        }

        //        if (System.DateTime.Now.Date.Month == 1)
        //        {
        //            strMonthName = "January";
        //        }
        //        if (System.DateTime.Now.Date.Month == 2)
        //        {
        //            strMonthName = "February";
        //        }
        //        if (System.DateTime.Now.Date.Month == 3)
        //        {
        //            strMonthName = "March";
        //        }

        //        if (System.DateTime.Now.Date.Month == 4)
        //        {
        //            strMonthName = "April";
        //        }

        //        if (System.DateTime.Now.Date.Month == 5)
        //        {
        //            strMonthName = "May";
        //        }

        //        if (System.DateTime.Now.Date.Month == 6)
        //        {
        //            strMonthName = "June";
        //        }

        //        if (System.DateTime.Now.Date.Month == 7)
        //        {
        //            strMonthName = "July";
        //        }

        //        if (System.DateTime.Now.Date.Month == 8)
        //        {
        //            strMonthName = "August";
        //        }

        //        if (System.DateTime.Now.Date.Month == 9)
        //        {
        //            strMonthName = "September";
        //        }

        //        if (System.DateTime.Now.Date.Month == 10)
        //        {
        //            strMonthName = "October";
        //        }

        //        if (System.DateTime.Now.Date.Month == 11)
        //        {
        //            strMonthName = "November";
        //        }

        //        if (System.DateTime.Now.Date.Month == 12)
        //        {
        //            strMonthName = "December";
        //        }

        //        Session["MonthName"] = strMonthName;

        //    }
        //    catch (SqlException sqlException)
        //    {
        //        ErrDesc = "Error occurred while getting Session Details in Login page";
        //        objError = new ErrorLog();
        //        objError.WriteToErrorLog(ErrDesc + " Session Id involved: " + Session["UserID"].ToString(), "Message: " + sqlException.Message + "\n SP Name: " + sqlException.Procedure + "\n Line No.: " + sqlException.LineNumber, "SQL Exception");
        //        Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);
        //    }
        //    catch (Exception objException)
        //    {
        //        ErrDesc = "Error occurred while getting Session Details in Login page";
        //        objError = new ErrorLog();
        //        objError.WriteToErrorLog(ErrDesc + " Session Id involved: " + Session["UserID"].ToString(), "Message: " + objException.Message + "\n Method Name: " + objException.TargetSite, "Application Exception");
        //        Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);
        //    }
        //}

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