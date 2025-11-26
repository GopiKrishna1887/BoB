using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;
using Business_Layer;
using Common_methods;

namespace Leave_Attendance
{
    public partial class visitingcards_process_Excel : System.Web.UI.Page
    {
        BLVisitingCardsProcessExcel BAL = new BLVisitingCardsProcessExcel();
        ErrorLog obj;

        private bool blnFlag;
        public bool _blnFlag
        {
            get { return blnFlag; }
            set { blnFlag = value; }
        }
        
        protected void Page_Load(object sender, EventArgs e)
        {
            //Session["UserID"] = "38739";
            //Session["LoginPrivilege"] = "VC1-212121";

            if (Session["UserID"].ToString() == "")
            {
                Response.Write("<script language=\"javascript\">window.parent.document.location ='showerr.asp?heading=Relogin &tag=Relogin&err=Sorry.<BR>Your session has been inactive beyond the permissible time<BR>and you have been logged out. Please login again.';</script>");
            }
            if (((Session["LoginPrivilege"].ToString().Trim().IndexOf("VC1-", 0) + 1)
                    <= 0))
            {
                Response.Redirect("showerr.asp?err=You are not authorized to view this page.&heading=Visiting Cards-Approval");
            }


            String sDate = DateTime.Now.ToString();
            DateTime datevalue = (Convert.ToDateTime(sDate.ToString()));

            int curDate = datevalue.Day;
            int curMonth = datevalue.Month;
            String intCYear = datevalue.Year.ToString();

            string intday;
            string intmnth;
            string strCurrDate;

            if (curDate < 10)
            {
                intday = ("0" + curDate);
            }
            else
            {
                intday = curDate.ToString();
            }

            if (curMonth < 10)
            {
                intmnth = ("0" + curMonth);
            }
            else
            {
                intmnth = curMonth.ToString();
            }

            strCurrDate = (intday + ("/"
                        + (intmnth + ("/" + intCYear))));


            string strstatus = string.Empty;
            string ErrDesc = string.Empty;
            blnFlag = false;
            DataSet ds;
            int sno;
            string strVert = string.Empty, strdept = string.Empty, strloc = string.Empty, strstas = string.Empty, strFrmdate = string.Empty, strTodate = string.Empty;

            try
            {
                if (Request.QueryString["exel"] == "GO")
                {
                    Response.ContentType = "application/x-msdownload";

                    Response.AddHeader("content-disposition", "attachment;filename=vc_dtls.xls");

                    Response.ContentType = "application/vnd.ms-excel";


                    if (Request.Form["cmbVert"].ToString() != "")
                    {
                        strVert = Request.Form["cmbVert"].ToString();
                    }

                    if (Request.Form["cmbDept"].ToString() != "")
                    {
                        strdept = Request.Form["cmbDept"].ToString();
                    }

                    if (Request.Form["cmbLoc"].ToString() != "")
                    {
                        strloc = Request.Form["cmbLoc"].ToString();
                    }

                    if (Request.Form["cmbstatus"].ToString() != "")
                    {
                        strstas = Request.Form["cmbstatus"].ToString();
                    }

                    if (Request.Form["txtfromdate"].ToString() != "")
                    {
                        strFrmdate = Request.Form["txtfromdate"].ToString();
                    }

                    if (Request.Form["txttodate"].ToString() != "")
                    {
                        strTodate = Request.Form["txttodate"].ToString();
                    }

                    string status;
                    status = "A";

                    DataSet dsExcelDetails;
                    dsExcelDetails = new DataSet();
                    dsExcelDetails.Clear();
                    DataTable dtExcelDetails = new DataTable();
                    dtExcelDetails.Columns.Add("status");
                    dtExcelDetails.Columns.Add("vertical");
                    dtExcelDetails.Columns.Add("Department");
                    dtExcelDetails.Columns.Add("location");
                    dtExcelDetails.Columns.Add("frmDate");
                    dtExcelDetails.Columns.Add("toDate");

                    dsExcelDetails.Tables.Add(dtExcelDetails);

                    DataRow drRow = dsExcelDetails.Tables[0].NewRow();

                    drRow["status"] = status;
                    drRow["vertical"] = strVert.Trim();
                    drRow["Department"] = strdept.Trim();
                    drRow["location"] = strloc.Trim();
                    drRow["frmDate"] = strFrmdate;
                    drRow["toDate"] = strTodate;


                    dsExcelDetails.Tables[0].Rows.Add(drRow);
                    DataTable dtExcel = new DataTable();
                    ds = new DataSet();
                    ds = BAL.GetExcelData(Convert.ToInt32(Session["UserID"]), dsExcelDetails.GetXml());

                    dtExcel = ds.Tables[0];

                    TableRow row = null;
                    //Add the Headers
                    row = new TableRow();

                    //Add the Column values
                    sno = 0;

                    for (int i = 0; i < dtExcel.Rows.Count; i++)
                    {
                        row = new TableRow();

                        sno = sno + 1;

                        for (int j = 0; j < 20; j++)
                        {
                            strstatus = dtExcel.Rows[i]["VC_STATUS"].ToString();

                            if (strstatus == "P")
                            {
                                strstatus = "Pending";
                            }
                            else if (strstatus == "A")
                            {
                                strstatus = "Sent For Printing";
                            }
                            else if (strstatus == "I")
                            {
                                strstatus = "Available For Issue";
                            }
                            else if (strstatus == "S")
                            {
                                strstatus = "Serviced";
                            }
                            else if (strstatus == "C")
                            {
                                strstatus = "Canceled";
                            }
                            else if (strstatus == "R")
                            {
                                strstatus = "Rejected";
                            }

                            blnFlag = true;

                            TableCell cell = new TableCell();

                            if (j == 0)
                            {
                                cell.Text = sno.ToString();
                            }
                            else if (j == 1)
                            {
                                cell.Text = dtExcel.Rows[i]["VC_ID"].ToString();
                            }

                            else if (j == 2)
                            {
                                cell.Text = dtExcel.Rows[i]["ASS_ID"].ToString();
                            }
                            else if (j == 3)
                            {
                                cell.Text = dtExcel.Rows[i]["name"].ToString();
                            }
                            else if (j == 4)
                            {
                                cell.Text = dtExcel.Rows[i]["Func_Desc"].ToString();
                            }
                            else if (j == 5)
                            {
                                cell.Text = dtExcel.Rows[i]["Dept_Desc"].ToString();
                            }
                            else if (j == 6)
                            {
                                cell.Text = dtExcel.Rows[i]["DesgDesc"].ToString();
                            }
                            else if (j == 7)
                            {
                                cell.Text = dtExcel.Rows[i]["email"].ToString();
                            }
                            else if (j == 8)
                            {
                                cell.Text = dtExcel.Rows[i]["office_telphno"].ToString();
                            }
                            else if (j == 9)
                            {
                                cell.Text = dtExcel.Rows[i]["phone_direct"].ToString();
                            }
                            else if (j == 10)
                            {
                                cell.Text = dtExcel.Rows[i]["phone_extn"].ToString();
                            }
                            else if (j == 11)
                            {
                                cell.Text = dtExcel.Rows[i]["phone1"].ToString();
                            }
                            else if (j == 12)
                            {
                                cell.Text = dtExcel.Rows[i]["faxno"].ToString();
                            }
                            else if (j == 13)
                            {
                                string strDisMobile = dtExcel.Rows[i]["Displaymobile"].ToString();
                                if (strDisMobile == "Y")
                                {
                                    strDisMobile = dtExcel.Rows[i]["mobile"].ToString();
                                }
                                else
                                {
                                    strDisMobile = string.Empty;
                                }

                                cell.Text = strDisMobile;
                            }
                            else if (j == 14)
                            {
                                cell.Text = dtExcel.Rows[i]["VC_QTY"].ToString();
                            }
                            else if (j == 15)
                            {
                                string strAddex = dtExcel.Rows[i]["OFFICE_ADDRS"].ToString();

                                if (strAddex != "")
                                {
                                    strAddex = strAddex.Replace('-', ',');
                                }

                                cell.Text = strAddex;
                            }
                            else if (j == 16)
                            {
                                cell.Text = dtExcel.Rows[i]["APPLDATE"].ToString();
                            }
                            else if (j == 17)
                            {
                                cell.Text = dtExcel.Rows[i]["APPRVDATE"].ToString();
                            }
                            else if (j == 18)
                            {
                                cell.Text = dtExcel.Rows[i]["VC_REMARKS"].ToString();
                            }
                            else if (j == 19)
                            {
                                var textBox = new TextBox();
                                cell.Controls.Add(textBox);
                            }
                            row.Cells.Add(cell);
                        }

                        row.Attributes.Add("align-content", "center");
                        row.Attributes.Add("background-color", "#E1E1E1");

                        // Add the TableRow to the Table

                        tblExcelData.Rows.Add(row);
                    }
                }
            }
            catch (SqlException sqlException)
            {
                ErrDesc = "Error occurred while binding data to excel in visitingcards_process_Excel page";
                obj = new ErrorLog();
                obj.WriteToErrorLog(ErrDesc + " Session Id involved: " + Session["UserID"].ToString(), "Message: " + sqlException.Message + "\n SP Name: " + sqlException.Procedure + "\n Line No.: " + sqlException.LineNumber, "SQL Exception");
                Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);
            }

            catch (Exception objException)
            {
                ErrDesc = "Error occurred while binding data to excel in visitingcards_process_Excel page";
                obj = new ErrorLog();
                obj.WriteToErrorLog(ErrDesc + " Session Id involved: " + Session["UserID"].ToString(), "Message: " + objException.Message + "\n Method Name: " + objException.TargetSite, "Application Exception");
                Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);
            }
        }
    }
}
