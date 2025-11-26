using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Configuration;
using Business_Layer;
using Common_methods;
using System.Data.SqlClient;

namespace Leave_Attendance
{
    public partial class indent_visitingcards_list : System.Web.UI.Page
    {
        BLIndentVisitingCards BAL = new BLIndentVisitingCards();
        ErrorLog obj;

        private string strPopUpStatus;

        public string _strPopUpStatus
        {
            get { return strPopUpStatus; }
            set { strPopUpStatus = value; }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            string ErrDesc;

            try
            {
                string strStatus;
                strPopUpStatus = "N";

                DataTable dtVisitingDtls = new DataTable();
                DataSet ds;

                //Session["UserID"] = "38739";
                //Session["DesgGrade"] = "SSE";
                //Session["Email"] = "ramya.reddi@cyient.com";

                if ((Session["UserID"].ToString() == ""))
                {
                    Response.Write("<script language=\"javascript\">window.parent.document.location =\'showerr.asp?heading=Relogin &tag=Relo" +
                    "gin&err=Sorry.<BR>Your session has been inactive beyond the permissible time<BR>and you have been lo" +
                    "gged out. Please login again.\';</script>");

                }

                if (((Session["DesgGrade"].ToString() == "JCE")
                    || ((Session["DesgGrade"].ToString() == "JC")
                    || ((Session["DesgGrade"].ToString() == "JE")
                    || ((Session["DesgGrade"].ToString() == "JCS")
                    || (Session["DesgGrade"].ToString() == "JGISE"))))))
                {
                    Response.Redirect("showerr.asp?err=You are not authorized to view this page.&heading=Visiting Cards Indent");
                }

                if (((Session["Email"].ToString() == "") || string.IsNullOrEmpty(Session["Email"].ToString())))
                {
                    Response.Redirect("showerr.asp?err=Your e-Mail ID is not updated in HrOnline. Kindly update your email id before indenti" +
                        "ng for visiting cards.&heading=Visiting Cards Indent");
                }


                try
                {
                    ds = BAL.GetVisitCardsDetails(Convert.ToInt32(Session["UserID"]), "VisitCardsDetails", null, "<Newdataset></Newdataset>");
                    dtVisitingDtls = ds.Tables[0];
                }
                catch (SqlException sqlException)
                {
                    ErrDesc = "Error occurred while binding Indent Table in indent_visitingcards_list page";
                    obj = new ErrorLog();
                    obj.WriteToErrorLog(ErrDesc + " Session Id involved: " + Session["UserID"].ToString(), "Message: " + sqlException.Message + "\n SP Name: " + sqlException.Procedure + "\n Line No.: " + sqlException.LineNumber, "SQL Exception");
                    Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);
                }

                catch (Exception objException)
                {
                    ErrDesc = "Error occurred while binding Indent Table in indent_visitingcards_list page";
                    obj = new ErrorLog();
                    obj.WriteToErrorLog(ErrDesc + " Session Id involved: " + Session["UserID"].ToString(), "Message: " + objException.Message + "\n Method Name: " + objException.TargetSite, "Application Exception");
                    Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);
                }

                if (dtVisitingDtls.Rows.Count > 0 && dtVisitingDtls != null)
                {
                    foreach (DataRow dr in dtVisitingDtls.Rows)
                    {
                        strStatus = dr["STATUS"].ToString();

                        if ((strStatus == "Pending"))
                        {
                            strPopUpStatus = "Y";
                        }
                        else if ((strStatus == "Sent For Printing"))
                        {
                            strPopUpStatus = "Y";
                        }
                        else if ((strStatus == "Available for Issue"))
                        {
                            strPopUpStatus = "Y";
                        }
                    }

                    TableRow row = null;

                    //Add the Headers
                    row = new TableRow();

                    //Add the Column values

                    for (int i = 0; i < dtVisitingDtls.Rows.Count; i++)
                    {
                        row = new TableRow();
                        for (int j = 0; j < dtVisitingDtls.Columns.Count; j++)
                        {
                            TableCell cell = new TableCell();

                            if (j == 1)
                            {
                                HyperLink hl = new HyperLink()
                                {
                                    Text = dtVisitingDtls.Rows[i][1].ToString(),
                                    NavigateUrl = "indent_visitingcards_newindent.aspx?mode=EDIT&s=y&VC_ID=" + dtVisitingDtls.Rows[i][1].ToString(),
                                    CssClass = "dd"
                                };

                                cell.Controls.Add(hl);
                            }
                            else
                            {
                                cell.Text = dtVisitingDtls.Rows[i][j].ToString();
                            }
                            row.Cells.Add(cell);
                        }

                        row.Attributes.Add("align-content", "center");
                        row.Attributes.Add("background-color", "#E1E1E1");

                        // Add the TableRow to the Table

                        tblIndData.Rows.Add(row);
                    }
                }
            }
            catch (SqlException sqlException)
            {
                ErrDesc = "Error occurred while binding Indent Table in indent_visitingcards_list page";
                obj = new ErrorLog();
                obj.WriteToErrorLog(ErrDesc + " Session Id involved: " + Session["UserID"].ToString(), "Message: " + sqlException.Message + "\n SP Name: " + sqlException.Procedure + "\n Line No.: " + sqlException.LineNumber, "SQL Exception");
                Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);
            }

            catch (Exception objException)
            {
                ErrDesc = "Error occurred while binding Indent Table in indent_visitingcards_list page";
                obj = new ErrorLog();
                obj.WriteToErrorLog(ErrDesc + " Session Id involved: " + Session["UserID"].ToString(), "Message: " + objException.Message + "\n Method Name: " + objException.TargetSite, "Application Exception");
                Response.Redirect("ErrMsg.aspx?Err=" + ErrDesc, true);
            }

        }
    }
}