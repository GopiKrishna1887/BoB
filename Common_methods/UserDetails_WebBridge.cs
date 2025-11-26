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
using System.Security;


namespace Common_methods
{
    public class UserDetails_WebBridge : Page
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

                //string str = System.Net.Dns.GetHostName(), strIPAddress = string.Empty;

                //if (str != null)
                //{
                //    if (System.Net.Dns.GetHostAddresses(str).GetValue(1).ToString() != null)
                //    {
                //        strIPAddress = Convert.ToString(System.Net.Dns.GetHostAddresses(str).GetValue(1));
                //    }
                //}

                //strIPAddress = HttpContext.Current.Request.ServerVariables["REMOTE_ADDR"];

                if (strCorpIDArr != null && strCorpIDArr.Length == 2)
                {
                     //strEmpId = strCorpID.Substring(5); //strCorpIDArr[1];// dsEmpId.Tables[0].Rows[0]["AssociateID"].ToString();
                     strEmpId = strName.Substring(5);

                    // objError.WriteToErrorLog(ErrDesc + " Test Session 1 Id involved:strCorpID  " + strName.ToString() + ",strEmpId " + strEmpId.ToString() + " Sessid: " + Session["LgnUserID"].ToString(), "Message: ", "Application Exception");
                    // objError.WriteToErrorLog(" Test Session 1 Id involved:strCorpID  ", " Sessid: Message: ", "Application Exception");


                     //if (strEmpId.ToUpper().ToString() == "PM17255" || strEmpId.ToUpper().ToString() == "GN4500" || strEmpId.ToUpper().ToString() == "GN4500" || strEmpId.ToUpper().ToString() == "SQ47191")
                     //{
                     //    if (Session["LgnUserID"] != null)
                     //       strEmpId = Session["LgnUserID"].ToString();
                     //}
                     //else
                     //    strEmpId = "";


                    Session["ValidCorpIP"] = strEmpId;// dsEmpId.Tables[0].Rows[0]["ValidCorp"].ToString();

                    if (!string.IsNullOrEmpty(strEmpId))
                    {
                        getEmpDetails(strEmpId);
                    }
                }

                else if (strCorpIDArr != null && strCorpIDArr.Length == 1)
                {
                    //strEmpId = strCorpIDArr[1].ToString();//Prod
                    strEmpId = strCorpID.Substring(5); //strCorpIDArr[1];// Convert.ToString(dsEmpId.Tables[0].Rows[0]["AssociateID"]);//Test
                    //strEmpId = strName.Substring(5);

                   // strEmpId = "US29487";

                 //   strEmpId = "gn4500";
                  //  strEmpId = "gp18058";

                        //if (strEmpId.ToUpper().ToString() == "PM17255" || strEmpId.ToUpper().ToString() == "GN4500" || strEmpId.ToUpper().ToString() == "SQ47191")
                        //{
                        //    if (Session["LgnUserID"]!=null)

                        //        strEmpId = Session["LgnUserID"].ToString();
                        //}
                        //else
                        //    strEmpId = "";

                //    objError.WriteToErrorLog( " Test Session 2 Id involved:strCorpID  " , " Sessid: Message: ", "Application Exception");


                    //strEmpId = strEmpId.Substring(5);



                    Session["ValidCorpIP"] = strEmpId;// Convert.ToString(dsEmpId.Tables[0].Rows[0]["ValidCorp"]);

                    if (!string.IsNullOrEmpty(strEmpId))
                    {
                        getEmpDetails(strEmpId);
                    }
                }

                else
                {
                    ////   lbl_error.Text = "You are not a valid user. Please contact administrator.";
                    //strEmpId = Session["LgnUserID"].ToString();

                    //Session["ValidCorpIP"] = strEmpId;// Convert.ToString(dsEmpId.Tables[0].Rows[0]["ValidCorp"]);

                    //if (!string.IsNullOrEmpty(strEmpId))
                    //{
                    //    getEmpDetails(strEmpId);
                    //}

                }
            }

            catch (SqlException sqlException)
            {
                ErrDesc = "Error occurred in checkuser Method in IndexList page : webridge";
                objError = new ErrorLog();
                objError.WriteToErrorLog(ErrDesc + " Session Id involved: " + strCorpID.ToString() + "," + strName.ToString(), "Message: " + sqlException.Message + "\n SP Name: " + sqlException.Procedure + "\n Line No.: " + sqlException.LineNumber, "SQL Exception");
                Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);
            }
            catch (Exception objException)
            {
                ErrDesc = "Error occurred in checkuser Method in IndexList page: webridge";
                objError = new ErrorLog();
                objError.WriteToErrorLog(ErrDesc + " Session Id involved: " + strCorpID.ToString() + "," + strName.ToString(), "Message: " + objException.Message + "\n Method Name: " + objException.TargetSite, "Application Exception");
                Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);
            }
        }


        public void checkuserAdmin()
        {
            try
            {
                strCorpID = WindowsIdentity.GetCurrent().Name;

                strName = HttpContext.Current.User.Identity.Name.ToString();

                string[] strCorpIDArr = strName.Split('\\');

                string strEmpId = string.Empty;

                string strAss = string.Empty;

                //string strEmpId

                //string str = System.Net.Dns.GetHostName(), strIPAddress = string.Empty;

                //if (str != null)
                //{
                //    if (System.Net.Dns.GetHostAddresses(str).GetValue(1).ToString() != null)
                //    {
                //        strIPAddress = Convert.ToString(System.Net.Dns.GetHostAddresses(str).GetValue(1));
                //    }
                //}

                //strIPAddress = HttpContext.Current.Request.ServerVariables["REMOTE_ADDR"];

                //if (strCorpIDArr != null && strCorpIDArr.Length == 2)
                //{
                //    //strEmpId = strCorpID.Substring(5); //strCorpIDArr[1];// dsEmpId.Tables[0].Rows[0]["AssociateID"].ToString();
                //    strEmpId = strName.Substring(5);

                //    // objError.WriteToErrorLog(ErrDesc + " Test Session 1 Id involved:strCorpID  " + strName.ToString() + ",strEmpId " + strEmpId.ToString() + " Sessid: " + Session["LgnUserID"].ToString(), "Message: ", "Application Exception");
                //    // objError.WriteToErrorLog(" Test Session 1 Id involved:strCorpID  ", " Sessid: Message: ", "Application Exception");


                //    //if (strEmpId.ToUpper().ToString() == "PM17255" || strEmpId.ToUpper().ToString() == "GN4500" || strEmpId.ToUpper().ToString() == "GN4500" || strEmpId.ToUpper().ToString() == "SQ47191")
                //    //{
                //    //    if (Session["LgnUserID"] != null)
                //    //       strEmpId = Session["LgnUserID"].ToString();
                //    //}
                //    //else
                //    //    strEmpId = "";


                //    Session["ValidCorpIP"] = strEmpId;// dsEmpId.Tables[0].Rows[0]["ValidCorp"].ToString();

                //    if (!string.IsNullOrEmpty(strEmpId))
                //    {
                //        getEmpDetails(strEmpId);
                //    }
                //}

                //else if (strCorpIDArr != null && strCorpIDArr.Length == 1)
                //{
                //    //strEmpId = strCorpIDArr[1].ToString();//Prod
                //    strEmpId = strCorpID.Substring(5); //strCorpIDArr[1];// Convert.ToString(dsEmpId.Tables[0].Rows[0]["AssociateID"]);//Test
                //                                       //strEmpId = strName.Substring(5);

                //    // strEmpId = "US29487";

                //    //   strEmpId = "gn4500";
                //    //  strEmpId = "gp18058";

                //    //if (strEmpId.ToUpper().ToString() == "PM17255" || strEmpId.ToUpper().ToString() == "GN4500" || strEmpId.ToUpper().ToString() == "SQ47191")
                //    //{
                //    //    if (Session["LgnUserID"]!=null)

                //    //        strEmpId = Session["LgnUserID"].ToString();
                //    //}
                //    //else
                //    //    strEmpId = "";

                //    //    objError.WriteToErrorLog( " Test Session 2 Id involved:strCorpID  " , " Sessid: Message: ", "Application Exception");


                //    //strEmpId = strEmpId.Substring(5);



                //    Session["ValidCorpIP"] = strEmpId;// Convert.ToString(dsEmpId.Tables[0].Rows[0]["ValidCorp"]);

                //    if (!string.IsNullOrEmpty(strEmpId))
                //    {
                //        getEmpDetails(strEmpId);
                //    }
                //}

                //else
                {
                    //   lbl_error.Text = "You are not a valid user. Please contact administrator.";
                    strEmpId = Session["LgnUserID"].ToString();

                    Session["ValidCorpIP"] = strEmpId;// Convert.ToString(dsEmpId.Tables[0].Rows[0]["ValidCorp"]);

                    if (!string.IsNullOrEmpty(strEmpId))
                    {
                        getEmpDetails(strEmpId);
                    }

                }
            }

            catch (SqlException sqlException)
            {
                ErrDesc = "Error occurred in Admin checkuser Method in IndexList page : webridge";
                objError = new ErrorLog();
                objError.WriteToErrorLog(ErrDesc + " Session Id involved: " + strCorpID.ToString() + "," + strName.ToString(), "Message: " + sqlException.Message + "\n SP Name: " + sqlException.Procedure + "\n Line No.: " + sqlException.LineNumber, "SQL Exception");
                Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);
            }
            catch (Exception objException)
            {
                ErrDesc = "Error occurred in Admin checkuser Method in IndexList page: webridge";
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
                    dsDomain = BALLeaveAtt.GetSessionDetailsWebBridge(EmployeeID, "getEmpNo");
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

                Session["UserID"] = EmployeeID.ToString();

                //dsTemp = BALLeaveAtt.GetSessionDetailsWebBridge(EmployeeID, "getSessionDetails");
                //dtTemp = dsTemp.Tables[0];

                //if (dtTemp.Rows.Count > 0)
                //{
                //    Session["UserID"] = dtTemp.Rows[0]["empno"].ToString();
                //    //Session["UserName"] = dtTemp.Rows[0]["name"];
                //    // Session["LoginPrivilege"] = dtTemp.Rows[0]["login_type"].ToString(); //objHrOnlineL.LoginPrivilege
                //    // Session["DesgGrade"] = dtTemp.Rows[0]["desggrade"].ToString().Trim();
                //    // Session["Email"] = dtTemp.Rows[0]["Email"].ToString().Trim();
                //}
            }
            catch (SqlException sqlException)
            {
                ErrDesc = "Error occurred while getting Session Details in IndexList page: webridge";
                objError = new ErrorLog();
                objError.WriteToErrorLog(ErrDesc + " Session Id involved: " + Session["UserID"].ToString(), "Message: " + sqlException.Message + "\n SP Name: " + sqlException.Procedure + "\n Line No.: " + sqlException.LineNumber, "SQL Exception");
                Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);
            }
            catch (Exception objException)
            {
                ErrDesc = "Error occurred while getting Session Details in IndexList page: webridge";
                objError = new ErrorLog();
                objError.WriteToErrorLog(ErrDesc + " Session Id involved: " + Session["UserID"].ToString(), "Message: " + objException.Message + "\n Method Name: " + objException.TargetSite, "Application Exception");
                Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);
            }
        }

        public string checkuserCompAdmin(string strBoBEmployee,string strpass)
        {
            DataTable dtTemp1 = new DataTable();
            DataSet dsTemp1 = new DataSet();
            string strOutput = "";
            strOutput = "N";

            try
            {
                strCorpID = WindowsIdentity.GetCurrent().Name;

                strName = HttpContext.Current.User.Identity.Name.ToString();

                string[] strCorpIDArr = strName.Split('\\');

                string strEmpId = string.Empty;

                string strAss = string.Empty;

                

                if (strCorpIDArr != null && strCorpIDArr.Length == 2)
                {
                    //strEmpId = strCorpID.Substring(5); //strCorpIDArr[1];// dsEmpId.Tables[0].Rows[0]["AssociateID"].ToString();
                    strEmpId = strName.Substring(5);

                    

                    Session["ValidCorpIP"] = strEmpId;// dsEmpId.Tables[0].Rows[0]["ValidCorp"].ToString();

                    if (!string.IsNullOrEmpty(strEmpId))
                    {
                        //getEmpDetails(strEmpId);
                        dsTemp1 = BALLeaveAtt.ValidateCompUsersBF(strBoBEmployee,strEmpId, strpass);
                        if (dsTemp1.Tables[0].Rows.Count != 0)  
                         {
                            // strOutput = dsTemp1.Tables[0][0];

                            strOutput =  dsTemp1.Tables[0].Rows[0]["Result"].ToString().Trim();
                            return strOutput;
                        }

                    }
                }

                else if (strCorpIDArr != null && strCorpIDArr.Length == 1)
                {
                    //strEmpId = strCorpIDArr[1].ToString();//Prod
                    strEmpId = strCorpID.Substring(5); //strCorpIDArr[1];// Convert.ToString(dsEmpId.Tables[0].Rows[0]["AssociateID"]);//Test
                                                       //strEmpId = strName.Substring(5);

                    

                    Session["ValidCorpIP"] = strEmpId;// Convert.ToString(dsEmpId.Tables[0].Rows[0]["ValidCorp"]);

                    if (!string.IsNullOrEmpty(strEmpId))
                    {
                        //getEmpDetails(strEmpId);
                        dsTemp1 = BALLeaveAtt.ValidateCompUsersBF( strBoBEmployee, strEmpId, strpass);
                        if (dsTemp1.Tables[0].Rows.Count != 0)
                        {
                            // strOutput = dsTemp1.Tables[0][0];

                            strOutput = dsTemp1.Tables[0].Rows[0]["Result"].ToString().Trim();
                            return strOutput;
                        }
                    }
                }

                else
                {
                    return strOutput;

                }

                return strOutput;
            }

            catch (SqlException sqlException)
            {
                ErrDesc = "Error occurred in Admin checkuser Method in IndexList page : webridge";
                objError = new ErrorLog();
                objError.WriteToErrorLog(ErrDesc + " Session Id involved: " + strCorpID.ToString() + "," + strName.ToString(), "Message: " + sqlException.Message + "\n SP Name: " + sqlException.Procedure + "\n Line No.: " + sqlException.LineNumber, "SQL Exception");
                Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);
            }
            catch (Exception objException)
            {
                ErrDesc = "Error occurred in Admin checkuser Method in IndexList page: webridge";
                objError = new ErrorLog();
                objError.WriteToErrorLog(ErrDesc + " Session Id involved: " + strCorpID.ToString() + "," + strName.ToString(), "Message: " + objException.Message + "\n Method Name: " + objException.TargetSite, "Application Exception");
                Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);
            }
            return strOutput;
        }

        public void getEmpDetailsCompUser(string EmployeeID,string strCompuser)
        {
            try
            {
                DataTable dtTemp = new DataTable();
                DataSet dsTemp = new DataSet();

                DataSet dsDomain = new DataSet();
                DataTable dtDomain = new DataTable();

                //For Checking aaa.bbb login type
                bool flgDomain = false;

                if (strCompuser.Any(Char.IsDigit))
                {
                    flgDomain = true;
                }


                if (flgDomain == false)
                {
                    dsDomain = BALLeaveAtt.ValidateCompUsersBF(EmployeeID, "getEmpNo","");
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
                    dsDomain = BALLeaveAtt.ValidateCompUsersBF(EmployeeID, "getEmpNo","");
                    dtDomain = dsDomain.Tables[0];
                    EmployeeID = dtDomain.Rows[0][0].ToString();
                }

                Session["UserID"] = EmployeeID.ToString();

                //dsTemp = BALLeaveAtt.GetSessionDetailsWebBridge(EmployeeID, "getSessionDetails");
                //dtTemp = dsTemp.Tables[0];

                //if (dtTemp.Rows.Count > 0)
                //{
                //    Session["UserID"] = dtTemp.Rows[0]["empno"].ToString();
                //    //Session["UserName"] = dtTemp.Rows[0]["name"];
                //    // Session["LoginPrivilege"] = dtTemp.Rows[0]["login_type"].ToString(); //objHrOnlineL.LoginPrivilege
                //    // Session["DesgGrade"] = dtTemp.Rows[0]["desggrade"].ToString().Trim();
                //    // Session["Email"] = dtTemp.Rows[0]["Email"].ToString().Trim();
                //}
            }
            catch (SqlException sqlException)
            {
                ErrDesc = "Error occurred while getting Session Details in IndexList page: webridge";
                objError = new ErrorLog();
                objError.WriteToErrorLog(ErrDesc + " Session Id involved: " + Session["UserID"].ToString(), "Message: " + sqlException.Message + "\n SP Name: " + sqlException.Procedure + "\n Line No.: " + sqlException.LineNumber, "SQL Exception");
                Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);
            }
            catch (Exception objException)
            {
                ErrDesc = "Error occurred while getting Session Details in IndexList page: webridge";
                objError = new ErrorLog();
                objError.WriteToErrorLog(ErrDesc + " Session Id involved: " + Session["UserID"].ToString(), "Message: " + objException.Message + "\n Method Name: " + objException.TargetSite, "Application Exception");
                Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);
            }
        }

    }
}
