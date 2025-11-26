#region Namespaces

using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Text;
using System.Text.RegularExpressions;
using System.Configuration;
using System.Collections;
using System.Web.Security;
using System.Web.UI.WebControls.WebParts;
using System.Web.UI.HtmlControls;
using System.Net.Mail;
using System.Data.SqlClient;
using Business_Layer;
using System.Globalization;
using Common_methods;
using System.Drawing.Printing;
using System.Drawing;

#endregion

/// <SUMMARY OF THE SCREEN>
/// This screen will display attendance report for the associate month wise.
/// Salary processing is based on attendance report, so this screen is critical.
/// Attendance report stored procedure is written by Srinivas.
/// </SUMMARY OF THE SCREEN>

namespace Leave_Attendance
{
    public partial class Attendance_Report : System.Web.UI.Page
    {
        #region DECLARATIONS
        DataSet dsAttnRpt;
        Attendance_Report_BF objAttnRpt;
        Common objComm;
        ErrorLog obj;
        UserDetails ud = new UserDetails();
        #endregion

        #region VARIABLE DECLARATION
        string Mode;
        Int32 SessionId;
        string ErrDesc;
        int CurrDay;
        string SelectedMonth;
        Int16 SelectedYear;
        string TotalLessHrs;

        #endregion

        protected void Page_Load(object sender, EventArgs e)
        {
            //For Getting Session Details
           ud.checkuser();

            #region SESSION HANDLING
            if (Session["UserID"] == null)
            {
                ScriptManager1.Page.Response.Redirect("Session_Expired.aspx", true);
                //Server.Transfer("Session_Expired.aspx");
            }
            #endregion

            if (!IsPostBack)
            {
                RetrieveDetails();
                BindDropdown();
            }
        }
        public void BindDropdown()
        {
            try
            {
                string[] MonthValue, MonthText;
                string monthText;
                string Month;
                MonthValue = new string[5];
                MonthText = new string[5];
                CurrDay = System.DateTime.Now.Day;
                bool Flag = false;
                if (CurrDay >= int.Parse(hdnFromDt.Value))
                {
                    int CurMonth = DateTime.Now.Month + 1;
                    if (CurMonth == 13)
                    {
                        CurMonth = 1;
                    }
                    int Count = (CurMonth) + 1;
                    int Year = DateTime.Now.Year;
                    for (int i = 1; i < 5; i++)
                    {
                        Count = Count - 1;
                        if (Count == 0)
                        {
                            Count = 12;
                        }
                        if (Count <= CurMonth)
                        {
                            if (DateTime.Now.Month == 12)
                            {
                                Year = DateTime.Now.Year + 1;
                                Flag = true;
                            }
                            else
                            {
                                Year = DateTime.Now.Year;
                            }
                        }
                        else if (Flag)
                        {
                            Year = DateTime.Now.Year;
                        }
                        else
                        {
                            Year = DateTime.Now.Year - 1;
                        }
                        Month = Count.ToString() + "-" + Year.ToString();
                        monthText = MonthName(Count) + "-" + Year.ToString();
                        MonthText[i] = monthText;
                        MonthValue[i] = Month;
                        ListItem Mnth = new ListItem();
                        Mnth.Text = MonthText[i];
                        Mnth.Value = MonthValue[i];
                        ddlMonth.Items.Add(Mnth);
                    }
                }
                else
                {
                    int CurMonth = DateTime.Now.Month;

                    int Count = (DateTime.Now.Month) + 1;

                    int Year = DateTime.Now.Year;
                    for (int i = 1; i < 5; i++)
                    {
                        Count = Count - 1;
                        if (Count == 0)
                            Count = 12;
                        if (Count <= CurMonth)
                            Year = DateTime.Now.Year;
                        else
                            Year = (DateTime.Now.Year) - 1;
                        Month = Count.ToString() + "-" + Year.ToString();
                        monthText = MonthName(Count) + "-" + Year.ToString();
                        MonthText[i] = monthText;
                        MonthValue[i] = Month;
                        ListItem Mnth = new ListItem();
                        Mnth.Text = MonthText[i];
                        Mnth.Value = MonthValue[i];
                        ddlMonth.Items.Add(Mnth);
                    }
                }
            }
            #region SQL EXCEPTION
            catch (SqlException sqlException)
            {
                ErrDesc = "Error occurred while binding dropdown in Attendance report.";
                obj = new ErrorLog();
                obj.WriteToErrorLog(ErrDesc + " Session Id involved: " + SessionId.ToString(), "Message: " + sqlException.Message + "\n SP Name: " + sqlException.Procedure + "\n Line No.: " + sqlException.LineNumber, "SQL Exception");
                Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);
            }
            #endregion
            #region OBJECT EXCEPTION
            catch (Exception objException)
            {
                ErrDesc = "Error occurred while binding dropdown in Attendance report.";
                obj = new ErrorLog();
                obj.WriteToErrorLog(ErrDesc + " Session Id involved: " + SessionId.ToString(), "Message: " + objException.Message + "\n Method Name: " + objException.TargetSite, "Application Exception");
                Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);
            }
            #endregion
        }

        public void RetrieveDetails()
        {
            try
            {
                Mode = "RETRIEVE";
                SessionId = Int32.Parse(Session["UserID"].ToString());
                SelectedMonth = string.Empty;
                SelectedYear = 0;
                dsAttnRpt = new DataSet();
                objAttnRpt = new Attendance_Report_BF();
                dsAttnRpt = objAttnRpt.retvRecordsBF(Mode, SessionId, SelectedMonth, SelectedYear);
                //dsAttnRpt = objAttnRpt.retvAttendanceWithTSMRecordsBF(Mode, SessionId, SelectedMonth, SelectedYear);
                if (dsAttnRpt.Tables[0].Rows.Count > 0)
                {
                    hdnFromDt.Value = dsAttnRpt.Tables[0].Rows[0]["ATTN_FROM_DATE"].ToString();
                    hdnToDt.Value = dsAttnRpt.Tables[0].Rows[0]["ATTN_TO_DATE"].ToString();

                    if (System.DateTime.Now.Day >= int.Parse(hdnFromDt.Value))
                    {
                        lblFrom.Text = hdnFromDt.Value + '-' + System.DateTime.Now.ToString("MMMM") + '-' + System.DateTime.Now.Year.ToString();
                        if (System.DateTime.Now.AddMonths(1).ToString("MMMM") == "January")
                        {
                            lblTo.Text = hdnToDt.Value + '-' + System.DateTime.Now.AddMonths(1).ToString("MMMM") + '-' + System.DateTime.Now.AddYears(1).Year;
                        }
                        else
                        {
                            lblTo.Text = hdnToDt.Value + '-' + System.DateTime.Now.AddMonths(1).ToString("MMMM") + '-' + System.DateTime.Now.Year.ToString();
                        }
                    }
                    else
                    {
                        if (System.DateTime.Now.ToString("MMMM") == "January")
                        {
                            lblFrom.Text = hdnFromDt.Value + '-' + System.DateTime.Now.AddMonths(-1).ToString("MMMM") + '-' + System.DateTime.Now.AddYears(-1).Year;
                        }
                        else
                        {
                            lblFrom.Text = hdnFromDt.Value + '-' + System.DateTime.Now.AddMonths(-1).ToString("MMMM") + '-' + System.DateTime.Now.Year.ToString();
                        }

                        lblTo.Text = hdnToDt.Value + '-' + System.DateTime.Now.ToString("MMMM") + '-' + System.DateTime.Now.Year.ToString();
                    }
                    ChangeLabelStyle();
                }
                /*
                if (dsAttnRpt.Tables[1].Rows.Count > 0)
                {
                    DataTable dtLessHrs = new DataTable();
                    DataTable dtDuplicate = new DataTable();
                    DataTable dtcheck = new DataTable();
                    dtDuplicate = dsAttnRpt.Tables[1].Copy();

                    dtDuplicate.Columns.Remove("DATE");
                    dtDuplicate.Columns.Remove("DAY");
                    dtDuplicate.Columns.Remove("INTIME");
                    dtDuplicate.Columns.Remove("SHIFT");
                    dtDuplicate.Columns.Remove("REQHRS");
                    dtDuplicate.Columns.Remove("OUTTIME");
                    dtDuplicate.Columns.Remove("TOTALHRS");
                    dtDuplicate.Columns.Remove("REMARKS");
                    dtDuplicate.Columns.Remove("AS");
                    dtDuplicate.Columns.Remove("MS");
                    dtDuplicate.AcceptChanges();

                    dtLessHrs = dtDuplicate.Copy();

                    for (int i = dtLessHrs.Rows.Count - 1; i >= 0; i--)
                    {
                        DataRow dr = dtLessHrs.Rows[i];
                        string EmptyCheck = dr["LESSHRS"].ToString();
                        if ((EmptyCheck == string.Empty) || (EmptyCheck == null))
                        {
                            dtLessHrs.Rows.Remove(dr);
                        }
                    }
                    if (dtLessHrs.Rows.Count > 0)
                    {
                        DataTable dt = new DataTable();
                        dt.Columns.Add(new DataColumn("LESSHRS"));

                        // Calculating less hrs

                        for (int i = dtLessHrs.Rows.Count - 1; i >= 0; i--)
                        {
                            DataRow dr1 = dtLessHrs.Rows[i];
                            string chk = dr1["LESSHRS"].ToString();
                            chk = chk.Remove(0, 1);

                            dt.Rows.Add(chk);
                            dt.AcceptChanges();
                        }
                        DataTable dtHrs = new DataTable();
                        DataTable dtMnts = new DataTable();
                        dtHrs.Columns.Add(new DataColumn("HOURS", Type.GetType("System.Int64")));
                        dtMnts.Columns.Add(new DataColumn("MINUTES", Type.GetType("System.Int64")));

                        for (int i = dt.Rows.Count - 1; i >= 0; i--)
                        {
                            DataRow dr2 = dt.Rows[i];
                            string chk1 = dr2["LESSHRS"].ToString();
                            string[] split = chk1.Split(':');
                            dtHrs.Rows.Add(Int64.Parse(split[0]));
                            dtMnts.Rows.Add(Int64.Parse(split[1]));
                            dtHrs.AcceptChanges();
                            dtMnts.AcceptChanges();
                        }
                        Int64 Hrs = (Int64)dtHrs.Compute("Sum(HOURS)", string.Empty);
                        Int64 HrsIntoSeconds = Hrs * 3600;

                        Int64 Mnts = (Int64)dtMnts.Compute("Sum(MINUTES)", string.Empty);
                        Int64 MntsIntoSeconds = Mnts * 60;

                        Int64 TotalSeconds = HrsIntoSeconds + MntsIntoSeconds;
                        TotalLessHrs = "-" + String.Format("{0:00}:{1:00}", TotalSeconds / 3600, TotalSeconds / 60 % 60);
                    }
                    else
                    {
                        TotalLessHrs = "-" + "00" + ":" + "00";
                    }

                }
                else
                {
                    TotalLessHrs = "-" + "00" + ":" + "00";
                }
                */
                if (dsAttnRpt.Tables[4] != null)
                {
                    if (dsAttnRpt.Tables[4].Rows.Count > 0)
                    {
                        TotalLessHrs = dsAttnRpt.Tables[4].Rows[0]["LessHrs"].ToString();
                        if (TotalLessHrs != "00:00")
                        {
                            TotalLessHrs = "-" + TotalLessHrs;
                        }
                    }
                    else
                    {
                        TotalLessHrs = "00:00";
                    }
                }
                else
                {
                    TotalLessHrs = "00:00";
                }



                // Binding attendance report grid
                if (dsAttnRpt.Tables[1].Rows.Count > 0)
                {
                    DataTable DtNewGrid = new DataTable();
                    DtNewGrid = dsAttnRpt.Tables[1].Copy();
                    DataRow dr;

                    dr = DtNewGrid.NewRow();
                    dr[0] = string.Empty;
                    dr[1] = string.Empty;
                    dr[2] = string.Empty;
                    dr[3] = string.Empty;
                    dr[4] = "Avg Out Time:";
                    dr[5] = dsAttnRpt.Tables[3].Rows[0]["AvgOutTime"].ToString();
                    dr[6] = "Total Less Hours:";
                    dr[7] = TotalLessHrs;
                    dr[8] = string.Empty;
                    dr[9] = string.Empty;
                    dr[10] = string.Empty;
                    DtNewGrid.Rows.Add(dr);
                    gridAttnRpt.DataSource = DtNewGrid;
                    gridAttnRpt.DataBind();
                    gridAttnRpt.Rows[gridAttnRpt.Rows.Count - 1].Font.Bold = true;
                    gridAttnRpt.Rows[gridAttnRpt.Rows.Count - 1].Cells[1].Font.Bold = true;
                    gridAttnRpt.Rows[gridAttnRpt.Rows.Count - 1].Cells[2].Font.Bold = true;


                    gridAttnRpt.Rows[gridAttnRpt.Rows.Count - 1].Font.Bold = true;
                    gridAttnRpt.Rows[gridAttnRpt.Rows.Count - 1].ForeColor = System.Drawing.Color.Indigo;

                    Label lblAvgText = new Label();
                    lblAvgText.Text = "Avg In Time:";
                    lblAvgText.Font.Bold = true;

                    Label lblAvgVal = new Label();
                    lblAvgVal.Text = dsAttnRpt.Tables[2].Rows[0]["AvgInTime"].ToString();
                    gridAttnRpt.Rows[DtNewGrid.Rows.Count - 1].Cells[1].Controls.Add(lblAvgText);
                    gridAttnRpt.Rows[DtNewGrid.Rows.Count - 1].Cells[2].Controls.Add(lblAvgVal);
                }


                // Hiding columns which are not meant to be seen by general associates.Only to be viewed by administrators
                if ((SessionId == 10082) || (SessionId == 3518) || (SessionId == 14633))
                {
                    gridAttnRpt.Columns[8].Visible = true;
                    gridAttnRpt.Columns[9].Visible = true;
                    gridAttnRpt.Columns[10].Visible = true;
                }
                else
                {
                    gridAttnRpt.Columns[8].Visible = false;
                    gridAttnRpt.Columns[9].Visible = false;
                    gridAttnRpt.Columns[10].Visible = false;
                }

            }
            #region SQL EXCEPTION
            catch (SqlException sqlException)
            {
                ErrDesc = "Error occurred while retrieving details in attendance report.";
                obj = new ErrorLog();
                obj.WriteToErrorLog(ErrDesc + " Session Id involved: " + SessionId.ToString(), "Message: " + sqlException.Message + "\n SP Name: " + sqlException.Procedure + "\n Line No.: " + sqlException.LineNumber, "SQL Exception");
                Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);
            }
            #endregion
            #region OBJECT EXCEPTION
            catch (Exception objException)
            {
                ErrDesc = "Error occurred while retrieving details in attendance report.";
                obj = new ErrorLog();
                obj.WriteToErrorLog(ErrDesc + " Session Id involved: " + SessionId.ToString(), "Message: " + objException.Message + "\n Method Name: " + objException.TargetSite, "Application Exception");
                Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);
            }
            #endregion
        }
        static int MonthValue(string month)
        {
            switch (month)
            {
                case "JAN": return (1);

                case "FEB": return (2);

                case "MAR": return (3);

                case "APR": return (4);

                case "MAY": return (5);

                case "JUN": return (6);

                case "JUL": return (7);

                case "AUG": return (8);

                case "SEP": return (9);

                case "OCT": return (10);

                case "NOV": return (11);

                case "DEC": return (12);

                default: return (0);

            }

        }
        static string MonthName(int month)
        {
            switch (month)
            {
                case 1: return ("JAN");

                case 2: return ("FEB");

                case 3: return ("MAR");

                case 4: return ("APR");

                case 5: return ("MAY");

                case 6: return ("JUN");

                case 7: return ("JUL");

                case 8: return ("AUG");

                case 9: return ("SEP");

                case 10: return ("OCT");

                case 11: return ("NOV");

                case 12: return ("DEC");

                case 0: return ("DEC");

                case 13: return ("JAN");

                default: return ("Undefined month");

            }

        }

        protected void ddlMonth_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                SessionId = Int32.Parse(Session["UserID"].ToString());
                Mode = "RETRIEVEONSELECTION";

                string[] MonthYearSplit = ddlMonth.SelectedValue.Trim().Split('-');
                SelectedMonth = MonthName(int.Parse(MonthYearSplit[0].ToString()));
                SelectedYear = Int16.Parse(MonthYearSplit[1].ToString());

                dsAttnRpt = new DataSet();
                objAttnRpt = new Attendance_Report_BF();
                dsAttnRpt = objAttnRpt.retvRecordsBF(Mode, SessionId, SelectedMonth, SelectedYear);
                //dsAttnRpt = objAttnRpt.retvAttendanceWithTSMRecordsBF(Mode, SessionId, SelectedMonth, SelectedYear);
                /*
                // Calculating less hrs
                if (dsAttnRpt.Tables[0].Rows.Count > 0)
                {
                    DataTable dtLessHrs = new DataTable();
                    DataTable dtDuplicate = new DataTable();
                    DataTable dtcheck = new DataTable();
                    dtDuplicate = dsAttnRpt.Tables[0].Copy();

                    dtDuplicate.Columns.Remove("DATE");
                    dtDuplicate.Columns.Remove("DAY");
                    dtDuplicate.Columns.Remove("INTIME");
                    dtDuplicate.Columns.Remove("SHIFT");
                    dtDuplicate.Columns.Remove("REQHRS");
                    dtDuplicate.Columns.Remove("OUTTIME");
                    dtDuplicate.Columns.Remove("TOTALHRS");
                    dtDuplicate.Columns.Remove("REMARKS");
                    dtDuplicate.Columns.Remove("AS");
                    dtDuplicate.Columns.Remove("MS");
                    dtDuplicate.AcceptChanges();

                    dtLessHrs = dtDuplicate.Copy();

                    for (int i = dtLessHrs.Rows.Count - 1; i >= 0; i--)
                    {
                        DataRow dr = dtLessHrs.Rows[i];
                        string EmptyCheck = dr["LESSHRS"].ToString();
                        if ((EmptyCheck == string.Empty) || (EmptyCheck == null))
                        {
                            dtLessHrs.Rows.Remove(dr);
                        }
                    }
                    if (dtLessHrs.Rows.Count > 0)
                    {
                        DataTable dt = new DataTable();
                        dt.Columns.Add(new DataColumn("LESSHRS"));

                        // Calculating less hrs

                        for (int i = dtLessHrs.Rows.Count - 1; i >= 0; i--)
                        {
                            DataRow dr1 = dtLessHrs.Rows[i];
                            string chk = dr1["LESSHRS"].ToString();
                            chk = chk.Remove(0, 1);

                            dt.Rows.Add(chk);
                            dt.AcceptChanges();
                        }
                        DataTable dtHrs = new DataTable();
                        DataTable dtMnts = new DataTable();
                        dtHrs.Columns.Add(new DataColumn("HOURS", Type.GetType("System.Int64")));
                        dtMnts.Columns.Add(new DataColumn("MINUTES", Type.GetType("System.Int64")));

                        for (int i = dt.Rows.Count - 1; i >= 0; i--)
                        {
                            DataRow dr2 = dt.Rows[i];
                            string chk1 = dr2["LESSHRS"].ToString();
                            string[] split = chk1.Split(':');
                            dtHrs.Rows.Add(Int64.Parse(split[0]));
                            dtMnts.Rows.Add(Int64.Parse(split[1]));
                            dtHrs.AcceptChanges();
                            dtMnts.AcceptChanges();
                        }
                        Int64 Hrs = (Int64)dtHrs.Compute("Sum(HOURS)", string.Empty);
                        Int64 HrsIntoSeconds = Hrs * 3600;

                        Int64 Mnts = (Int64)dtMnts.Compute("Sum(MINUTES)", string.Empty);
                        Int64 MntsIntoSeconds = Mnts * 60;

                        Int64 TotalSeconds = HrsIntoSeconds + MntsIntoSeconds;
                        TotalLessHrs = "-" + String.Format("{0:00}:{1:00}", TotalSeconds / 3600, TotalSeconds / 60 % 60);

                    }
                    else
                    {
                        TotalLessHrs = "-" + "00" + ":" + "00";
                    }
                }
                else
                {
                    TotalLessHrs = "-" + "00" + ":" + "00";
                }
                */
                if (dsAttnRpt.Tables[3] != null)
                {
                    if (dsAttnRpt.Tables[3].Rows.Count > 0)
                    {
                        TotalLessHrs = dsAttnRpt.Tables[3].Rows[0]["LessHrs"].ToString();
                        if (TotalLessHrs != "00:00")
                        {
                            TotalLessHrs = "-" + TotalLessHrs;
                        }
                    }
                    else
                    {
                        TotalLessHrs = "00:00";
                    }
                }
                else
                {
                    TotalLessHrs = "00:00";
                }

                // Binding grid
                if (dsAttnRpt.Tables[0].Rows.Count > 0)
                {
                    DataTable DtNewGrid = new DataTable();
                    DtNewGrid = dsAttnRpt.Tables[0].Copy();
                    DataRow dr;

                    dr = DtNewGrid.NewRow();
                    dr[0] = string.Empty;

                    dr[1] = string.Empty;
                    dr[2] = string.Empty;
                    dr[3] = string.Empty;

                    dr[4] = "Avg Out Time:";
                    dr[5] = dsAttnRpt.Tables[2].Rows[0]["AvgOutTime"].ToString();
                    dr[6] = "Total Less Hours:";
                    dr[7] = TotalLessHrs;
                    dr[8] = string.Empty;

                    dr[9] = string.Empty;
                    dr[10] = string.Empty;

                    DtNewGrid.Rows.Add(dr);
                    gridAttnRpt.DataSource = DtNewGrid;
                    gridAttnRpt.DataBind();

                    gridAttnRpt.Rows[gridAttnRpt.Rows.Count - 1].Font.Bold = true;
                    gridAttnRpt.Rows[gridAttnRpt.Rows.Count - 1].ForeColor = System.Drawing.Color.Indigo;

                    Label lblAvgText = new Label();
                    lblAvgText.Text = "Avg In Time:";
                    lblAvgText.Font.Bold = true;

                    Label lblAvgVal = new Label();
                    lblAvgVal.Text = dsAttnRpt.Tables[1].Rows[0]["AvgInTime"].ToString();
                    gridAttnRpt.Rows[DtNewGrid.Rows.Count - 1].Cells[1].Controls.Add(lblAvgText);
                    gridAttnRpt.Rows[DtNewGrid.Rows.Count - 1].Cells[2].Controls.Add(lblAvgVal);
                }

                LoadLabelsOnMonthChange();

                // Hiding columns which are not meant to be seen by general associates.Only to be viewed by administrators
                if ((SessionId == 10082) || (SessionId == 3518) || (SessionId == 14633))
                {
                    gridAttnRpt.Columns[8].Visible = true;
                    gridAttnRpt.Columns[9].Visible = true;
                    gridAttnRpt.Columns[10].Visible = true;
                }
                else
                {
                    gridAttnRpt.Columns[8].Visible = false;
                    gridAttnRpt.Columns[9].Visible = false;
                    gridAttnRpt.Columns[10].Visible = false;
                }

            }
            #region SQL EXCEPTION
            catch (SqlException sqlException)
            {
                ErrDesc = "Error occurred while retrieving details in attendance report on month selection.";
                obj = new ErrorLog();
                obj.WriteToErrorLog(ErrDesc + " Session Id involved: " + SessionId.ToString(), "Message: " + sqlException.Message + "\n SP Name: " + sqlException.Procedure + "\n Line No.: " + sqlException.LineNumber, "SQL Exception");
                Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);
            }
            #endregion
            #region OBJECT EXCEPTION
            catch (Exception objException)
            {
                ErrDesc = "Error occurred while retrieving details in attendance report on month selection.";
                obj = new ErrorLog();
                obj.WriteToErrorLog(ErrDesc + " Session Id involved: " + SessionId.ToString(), "Message: " + objException.Message + "\n Method Name: " + objException.TargetSite, "Application Exception");
                Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);
            }
            #endregion
        }
        private void LoadLabelsOnMonthChange()
        {
            string MonthText;
            string YearValue;

            string[] MonthYearSplit = ddlMonth.SelectedValue.Trim().Split('-');
            MonthText = MonthName(int.Parse(MonthYearSplit[0].ToString()));
            YearValue = MonthYearSplit[1].ToString();

            if (MonthText == "JAN")
            {
                if (System.DateTime.Now.Month == 12)
                {
                    lblFrom.Text = hdnFromDt.Value + '-' + MonthName(int.Parse(MonthYearSplit[0].ToString()) - 1) + '-' + System.DateTime.Now.Year;
                }
                else
                {
                    lblFrom.Text = hdnFromDt.Value + '-' + MonthName(int.Parse(MonthYearSplit[0].ToString()) - 1) + '-' + System.DateTime.Now.AddYears(-1).Year;
                }
                lblTo.Text = hdnToDt.Value + '-' + MonthName(int.Parse(MonthYearSplit[0].ToString())) + '-' + YearValue;
            }
            else
            {
                lblFrom.Text = hdnFromDt.Value + '-' + MonthName(int.Parse(MonthYearSplit[0].ToString()) - 1) + '-' + YearValue;
                lblTo.Text = hdnToDt.Value + '-' + MonthName(int.Parse(MonthYearSplit[0].ToString())) + '-' + YearValue;
            }
            //if (MonthText == "JAN")
            //{
            //    lblFrom.Text = hdnFromDt.Value + '-' + MonthName(int.Parse(MonthYearSplit[0].ToString()) - 1) + '-' + System.DateTime.Now.AddYears(-1).Year;
            //    lblTo.Text = hdnToDt.Value + '-' + MonthName(int.Parse(MonthYearSplit[0].ToString())) + '-' + System.DateTime.Now.Year;


            //}
            //else
            //{
            //    lblFrom.Text = hdnFromDt.Value + '-' + MonthName(int.Parse(MonthYearSplit[0].ToString()) - 1) + '-' + YearValue;
            //    lblTo.Text = hdnToDt.Value + '-' + MonthName(int.Parse(MonthYearSplit[0].ToString())) + '-' + YearValue;
            //}
            ChangeLabelStyle();
        }
        private void ChangeLabelStyle()
        {
            lblFrom.ForeColor = System.Drawing.Color.Red;
            lblFrom.Font.Bold = true;
            lblTo.ForeColor = System.Drawing.Color.Red;
            lblTo.Font.Bold = true;
        }
        // Handling ajax time out error
        protected void ScriptManager1_AsyncPostBackError(object sender, AsyncPostBackErrorEventArgs e)
        {
            ScriptManager1.Page.Response.Redirect("Session_Expired.aspx", true);
            //Server.Transfer("Session_Expired.aspx");
        }
        public string DisplayColor(object objColor)
        {
            string Color;
            Color = objColor.ToString();
            if (Color == "AA")
            {
                Color = "<font color = Red><strong>AA<strong></font>";
            }
            else if (Color == "XA")
            {
                Color = "<font color = Red><strong>XA<strong></font>";
            }
            else if (Color == "AX")
            {
                Color = "<font color = Red><strong>AX<strong></font>";
            }
            else if (Color == "AN")
            {
                Color = "<font color = Red><strong>AN<strong></font>";
            }
            else if (Color == "NA")
            {
                Color = "<font color = Red><strong>NA<strong></font>";
            }
            return Color;
        }
        public void gridAttnRpt_RowDataBound(Object sender, GridViewRowEventArgs e)
        {
            try
            {
                if (e.Row.RowType == DataControlRowType.DataRow)
                {
                    Label lblSwipeEligible = new Label();
                    lblSwipeEligible = (Label)e.Row.FindControl("lblSwipeEligible");
                    if (lblSwipeEligible.Text == "N")
                    {
                        e.Row.BackColor = Color.FromName("Red");
                    }
                    else
                        e.Row.BackColor = Color.FromName("#ffffff");
                }
            }

            #region SQL EXCEPTION
            catch (SqlException sqlException)
            {
                ErrDesc = "Error while row data bounding in Attendance Report Grid.";
                obj = new ErrorLog();
                obj.WriteToErrorLog(ErrDesc + " Session Id involved: " + SessionId.ToString(), "Message: " + sqlException.Message + "\n SP Name: " + sqlException.Procedure + "\n Line No.: " + sqlException.LineNumber, "SQL Exception");
                Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);
            }
            #endregion
            #region OBJECT EXCEPTION
            catch (Exception objException)
            {
                ErrDesc = "Error while row data bounding in Attendance Report Grid.";
                obj = new ErrorLog();
                obj.WriteToErrorLog(ErrDesc + " Session Id involved: " + SessionId.ToString(), "Message: " + objException.Message + "\n Method Name: " + objException.TargetSite, "Application Exception");
                Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);
            }
            #endregion
        }
    }
}