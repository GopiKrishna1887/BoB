using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using Common_methods;
using System.Data.SqlClient;
using System.IO;
using Business_Layer;
using System.Security.Principal;
using System.Web;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Common_methods
{
    public class UserDetails : Page
    {
        public string strMonthName;
        Login_BF BALLeaveAtt = new Login_BF();
        ErrorLog objError = new ErrorLog();
        public string ErrDesc;
        string strCorpID = "";
        string strName = "";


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
                  // strEmpId = strCorpID.Substring(5); //strCorpIDArr[1];// dsEmpId.Tables[0].Rows[0]["AssociateID"].ToString();

                     strEmpId = strName.Substring(5);

                    Session["ValidCorpIP"] = strEmpId;// dsEmpId.Tables[0].Rows[0]["ValidCorp"].ToString();

                    if (!string.IsNullOrEmpty(strEmpId))
                    {
                        getEmpDetails(strEmpId);
                    }
                }

                else if (strCorpIDArr != null && strCorpIDArr.Length == 1)
                {
                 // strEmpId = strCorpID.Substring(5); //strCorpIDArr[1];// Convert.ToString(dsEmpId.Tables[0].Rows[0]["AssociateID"]);

                    strEmpId = strName.Substring(5);

                    Session["ValidCorpIP"] = strEmpId;// Convert.ToString(dsEmpId.Tables[0].Rows[0]["ValidCorp"]);

                    if (!string.IsNullOrEmpty(strEmpId))
                    {
                        getEmpDetails(strEmpId);
                    }
                }

                else
                {
                    //   lbl_error.Text = "You are not a valid user. Please contact administrator.";
                }
            }

            catch (SqlException sqlException)
            {
                ErrDesc = "Error occurred in checkuser Method in IndexList page: userdetILS";
                objError = new ErrorLog();
                objError.WriteToErrorLog(ErrDesc + " Session Id involved: " + strCorpID.ToString() + "," + strName.ToString(), "Message: " + sqlException.Message + "\n SP Name: " + sqlException.Procedure + "\n Line No.: " + sqlException.LineNumber, "SQL Exception");
                Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);
            }
            catch (Exception objException)
            {
                ErrDesc = "Error occurred in checkuser Method in IndexList page : userdetILS";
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
            }
            catch (SqlException sqlException)
            {
                ErrDesc = "Error occurred while getting Session Details in IndexList page: userdetILS";
                objError = new ErrorLog();
                objError.WriteToErrorLog(ErrDesc + " Session Id involved: " + Session["UserID"].ToString(), "Message: " + sqlException.Message + "\n SP Name: " + sqlException.Procedure + "\n Line No.: " + sqlException.LineNumber, "SQL Exception");
                Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);
            }
            catch (Exception objException)
            {
                ErrDesc = "Error occurred while getting Session Details in IndexList page userdetILS:userdetILS";
                objError = new ErrorLog();
                objError.WriteToErrorLog(ErrDesc + " Session Id involved: " + Session["UserID"].ToString(), "Message: " + objException.Message + "\n Method Name: " + objException.TargetSite, "Application Exception");
                Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);
            }
        }
    }
}