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
    public partial class BouquetofBenefits : System.Web.UI.Page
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
            //string strPreviousPage = "";
            //if (Request.UrlReferrer != null)
            //{
            //    strPreviousPage = Request.UrlReferrer.Segments[Request.UrlReferrer.Segments.Length - 1];
            //}
            //if (strPreviousPage == "")
            //{
            //    objURLTamprd = new SAFURLTamperedBF();
            //    //SP USED : SAF_SP_URL_TAMPERED_DTLS
            //    objURLTamprd.InsertURLTamprdDtlsBF("T", Session["UserID"].ToString(), Request.Url.ToString());
            //    Page.ClientScript.RegisterClientScriptBlock(this.GetType(), "alertMsg", "alert('Attention! This details does not match with yours. "+
            //                                                "Please do not proceed further with the wrong details as it would lead to breaching privacy rules in the company! "+
            //                                                "Please re-enter your details correctly to proceed further.');window.close();", true);
            //    return;
            //}
            #endregion
            //System.Net.ServicePointManager.SecurityProtocol = System.Net.SecurityProtocolType.Tls12;
            #region CHECK FOR SESSION EXPIRATION
            if (Session["UserID"] == null)
            {
                Response.Write("<script language='javascript'>window.parent.document.location ='SAF_Session_Time_Out.asp?heading=Relogin &tag=Relogin&err=Sorry.<BR>Your session has been inactive beyond the permissible time<BR>and you have been logged out. Please login again.';</script>");
                Response.End();
            }
            else
            {
                //ServicePointManager.SecurityProtocol = SecurityProtocolType.Ssl3;
                ServicePointManager.SecurityProtocol = SecurityProtocolType.Tls12;
                //  WebRequest request = WebRequest.Create(@"https://wd3-impl-services1.workday.com/ccx/service/customreport2/cyient2/ISU_Cyient_Integration_Admin/INT015_-_Worker_Special_Allowance_for_myBasket?Employee_ID=" + Session["UserID"].ToString() + "&format=simplexml");//Prod
                //    WebRequest request = WebRequest.Create(@"https://wd3-services1.myworkday.com/ccx/service/customreport2/cyient/ISU_Cyient_Integration_Admin/INT015_-_Worker_Special_Allowance_for_myBasket?Employee_ID=" + Session["UserID"].ToString() + "&format=simplexml");//Prod

                //WebRequest request = WebRequest.Create(@"https://wd3-impl-services1.workday.com/ccx/service/customreport2/cyient2/ISU_Cyient_Integration_Admin/WD_BoB_RaaS?Employee_ID=" + Session["UserID"].ToString() + "&format=simplexml");//C2
                WebRequest request = WebRequest.Create(@"https://wd3-services1.myworkday.com/ccx/service/customreport2/cyient/ISU_Cyient_Integration_Admin/CY_GET_BOB_DETAILS?Employee_ID=" + Session["UserID"].ToString() + "&format=simplexml");//Prod

                ////WebRequest request = WebRequest.Create(@"https://wd3-services1.workday.com/ccx/service/customreport2/cyient/ISU_Cyient_Integration_Admin/INT015_-_Worker_Special_Allowance_for_myBasket?Employee_ID=" + Session["UserID"].ToString() + "&format=simplexml");//SBX

                request.Method = "GET";
                request.Headers["Authorization"] = "Basic " + Convert.ToBase64String(Encoding.Default.GetBytes("ISU_Cyient_Integration_Admin:gScQ0jA!1BmKw39{8UsFeKE3O0y+ts89"));

                HttpWebResponse response = request.GetResponse() as HttpWebResponse;
                //Console.WriteLine(((HttpWebResponse)response).StatusDescription);
                //Stream dataStream = response.GetResponseStream();

                DataSet ds = new DataSet();
                ds.ReadXml(response.GetResponseStream());

                dtEmployeeDetails = ds.Tables["Report_Entry"];
                dtComponentsAssigned = ds.Tables["Allowance_Plan"];
                dtComponentsAssignedCalc = ds.Tables["Calculated_Allowance_Plans_group"];

                dtVP = ds.Tables["Bonus_Plans"]; //ds.Tables[3];
                //FillSalaryDetails(Session["UserID"].ToString());
            }
            #endregion
            //HttpContext.Current.Response.Redirect("Maintenance.aspx", false);
            Page.MaintainScrollPositionOnPostBack = true;
            //funcCode = Session["FuncCode"].ToString();
            //Response.Write("Kiran");
            //Response.End();

            if (!IsPostBack)
            {
                #region FILL ASSOCIATE DETAILS


                lblAscID.Text = dtEmployeeDetails.Rows[0]["Employee_ID"].ToString();
                lblAscName.Text = dtEmployeeDetails.Rows[0]["Employee_Name"].ToString();


                #endregion

                FillSalaryDetails(lblAscID.Text);

                btnSubmit.Attributes.Add("onclick", "javascript:return confirmMessage()");

                if (hdnAscBand.Value == "Band E" || hdnAscBand.Value == "Band F" || hdnAscBand.Value == "Band G" || hdnAscBand.Value == "Band H" || hdnAscBand.Value == "Band I" || hdnAscBand.Value == "Band H1" || hdnAscBand.Value == "Band H2")
                {
                    ScriptManager.RegisterStartupScript(UpdatePanel1, UpdatePanel1.GetType(), "CloseWindow",
                        "window.alert('You are not authorised to view the page.');document.location.href ='Appraisal_Home.aspx';", true);
                    return;
                }

                else if (!(hdnAscBand.Value == "Band C" || hdnAscBand.Value == "Band D" || hdnAscBand.Value == "Band E" || hdnAscBand.Value == "Band F" || hdnAscBand.Value == "Band G" || hdnAscBand.Value == "Band H1" || hdnAscBand.Value == "Band H2"))
                {
                    trNPS.Visible = false;
                    trPRANResource.Visible = false;
                    ddlSupAnnPer.Enabled = false;
                    trSupAnn.Visible = false;
                }

                if (hdnAscBand.Value == "Band A" || hdnAscBand.Value == "Band B")
                {
                    trNPS.Visible = true;
                    trPRANResource.Visible = true;
                }


            }
        }
        #endregion

        #region METHODS CALLED
        private void FillSalaryDetails(string AscID)
        {
            try
            {
                if (AscID != string.Empty)
                {
                    //MedLTABFObj = new SAF_Med_LTA_Prefer_BF();
                    ////SP USED : SAF_SP_EMP_SALARY_BREAKUP  (MODE = 'R')
                    //dsTemp = MedLTABFObj.GetAscSalDtlsBF(AscID);

                    objmBA = new WD_BF_mBA();
                    //SP USED : SAF_SP_EMP_SALARY_BREAKUP  (MODE = 'R')
                    dsTemp = objmBA.GetWorkersmBAComponentsBF(AscID);

                    tAscSalDtls.Visible = false;
                    btnSubmit.Visible = false;
                    // btnSaveAsDraft.Visible = false;
                    btnReset.Visible = false;
                    trAddlHRA.Visible = false;
                    chkAddlHRA.Checked = false;
                    chkAddlHRA.Enabled = false;

                    //hdnAscLevel.Value = dsTemp.Tables[3].Rows[0]["EMP_DESG_LEVEL_NUM"].ToString();
                    //string AscLoc = dsTemp.Tables[3].Rows[0]["LOC_CODE"].ToString();

                    hdnAscBand.Value = Session["EmpBand"].ToString();
                    //string strBnd = Session["EmpBand"].ToString();

                    //   hdnAscLevel.Value = dtEmployeeDetails.Rows[0]["Management_Level"].ToString().Replace("Level ", "").Trim();
                    string AscLoc = dtEmployeeDetails.Rows[0]["Location"].ToString();

                    //   Int16 AscLevel = Convert.ToInt16(hdnAscLevel.Value);

                    if (dsTemp.Tables.Count > 0)
                    {
                        //if (dsTemp.Tables[1].Rows.Count == 0)
                        if (dtComponentsAssigned.Rows.Count == 0)
                        {
                            ScriptManager.RegisterStartupScript(UpdatePanel1, UpdatePanel1.GetType(), "AlertMsg",
                               "alert('Salary Break-Up Details not found.');window.parent.document.location ='Appraisal_Home.aspx';", true);
                            return;
                        }

                        if (dsTemp.Tables[3].Rows.Count > 0)
                        {
                            ddlNPSPer.DataSource = dsTemp.Tables[3];
                            // ddlNPSPer.DataBind();

                            ddlNPSPer.DataTextField = "NPS_Per_Desc";
                            ddlNPSPer.DataValueField = "NPS_Per";

                            //ddlNPSPer.DataTextField = dsTemp.Tables[2].Columns["0"].ColumnName;
                            //ddlNPSPer.DataValueField = dsTemp.Tables[2].Columns["1"].ColumnName;

                            ddlNPSPer.DataBind();
                            //ddlNPSPer.Items.Insert(0, new ListItem("Select All", string.Empty));
                            //ddlNPSPer.SelectedValue = "Select All";

                        }

                        if (dsTemp.Tables[0].Rows.Count > 0)
                        {
                            //FILLING THE SAVED SALARY BREAKUP DETAILS
                            FillNewSalBrkUpDtls(dsTemp.Tables[0]);
                            if (dsTemp.Tables[0].Rows.Count > 0)
                            {
                                ddlSupAnnPer.SelectedValue = dsTemp.Tables[0].Rows[0]["SUPANN_PER"].ToString();
                                ddlNPSPer.SelectedValue = dsTemp.Tables[0].Rows[0]["NPS_PER"].ToString();
                                if (ddlNPSPer.SelectedValue != "0")
                                {
                                    trPRAN.Visible = true;
                                    txtPRAN.Text = dsTemp.Tables[0].Rows[0]["PRAN"].ToString();
                                    // trPRANResource.Visible = true;
                                }
                            }
                            else
                            {
                                ddlSupAnnPer.SelectedValue = "0";
                                ddlNPSPer.SelectedValue = "0";
                            }
                            //if (AscLoc == "NDA")
                            //if ((AscLoc == "LOC_Noida") || (AscLoc == "LOC_Noida - SEZ"))

                            //if ((AscLoc == "Noida") || (AscLoc == "Noida - SEZ"))
                            //{
                            //    trAddlHRA.Visible = true;
                            //    //chkAddlHRA.Enabled = true;

                            //    if (Convert.ToDouble(lblBasic.Text) >= (Math.Round(Convert.ToDouble(lblBasic.Text) * 50 / 100)))
                            //    { chkAddlHRA.Enabled = false; }
                            //    else
                            //    { chkAddlHRA.Enabled = true; }

                            //    if (Convert.ToDouble(dsTemp.Tables[0].Rows[0]["ADDL_HRA"].ToString()) > 0)
                            //    {
                            //        chkAddlHRA.Checked = true;
                            //    }
                            //}
                            hasSubmitted = dsTemp.Tables[0].Rows[0]["ASC_SUBMIT"].ToString();
                        }
                        //else
                        //{
                        //    isEligible = false;
                        //}

                        //if (dsTemp.Tables[1].Rows.Count > 0)
                        //if (dtComponentsAssigned.Rows.Count > 0)
                        if (dtComponentsAssigned.Rows.Count > 0)
                        {
                            ////***FOR HRONLINE START***//
                            ////filling the previous salary details
                            //hdnWEF.Value = dsTemp.Tables[1].Rows[0]["REVIEW_DATE"].ToString();

                            //lblBasic.Text = dsTemp.Tables[1].Rows[0]["BASIC"].ToString();
                            //lblHRA.Text = dsTemp.Tables[1].Rows[0]["HRA"].ToString();
                            //lblConveyance.Text = dsTemp.Tables[1].Rows[0]["CONV"].ToString();

                            //lblAdvBonus.Text = dsTemp.Tables[1].Rows[0]["ADV_BONUS"].ToString();
                            //lblMedicalAllow.Text = dsTemp.Tables[1].Rows[0]["MED_AMT"].ToString();

                            //lblFoodVoucher.Text = dsTemp.Tables[1].Rows[0]["FOODVOUCHER"].ToString();
                            //lblSplAllow.Text = dsTemp.Tables[1].Rows[0]["SPECIAL_PAY"].ToString();
                            //lblIncentives.Text = dsTemp.Tables[1].Rows[0]["INCENTIVES"].ToString();
                            //lblGMS.Text = dsTemp.Tables[1].Rows[0]["GMS"].ToString();
                            //lblTotPackage.Text = dsTemp.Tables[1].Rows[0]["TOTPACKAGE"].ToString();

                            //lblLTA.Text = dsTemp.Tables[1].Rows[0]["LTA"].ToString();
                            //lblMed.Text = dsTemp.Tables[1].Rows[0]["MED"].ToString();
                            //lblExGratia.Text = dsTemp.Tables[1].Rows[0]["EXGRATIA"].ToString();
                            //lblPF.Text = dsTemp.Tables[1].Rows[0]["PF"].ToString();
                            //lblGratuity.Text = dsTemp.Tables[1].Rows[0]["GRATUITY"].ToString();
                            //lblESI.Text = dsTemp.Tables[1].Rows[0]["ESI"].ToString();
                            //lblCTC.Text = dsTemp.Tables[1].Rows[0]["APPCTC"].ToString();
                            ////if (Convert.ToDecimal(lblCTC.Text) < 450000)
                            ////{
                            ////    isEligibleCTC = false;
                            ////}
                            //lblVarPay.Text = dsTemp.Tables[1].Rows[0]["VARIABLEPAY"].ToString();
                            //lblVLSI.Text = dsTemp.Tables[1].Rows[0]["VLSI"].ToString();

                            ////for level 8 and above
                            //lblDriver.Text = dsTemp.Tables[1].Rows[0]["DRIVER"].ToString();
                            //lblPetrol.Text = dsTemp.Tables[1].Rows[0]["PETROL"].ToString();
                            //lblChildEdu.Text = dsTemp.Tables[1].Rows[0]["CHILDREN"].ToString();

                            //if (dsTemp.Tables[0].Rows.Count == 0)
                            //{
                            //    FillNewSalBrkUpDtls(dsTemp.Tables[1]);
                            //}

                            //if (AscLoc == "NDA")
                            //{
                            //    trAddlHRA.Visible = true;
                            //    chkAddlHRA.Enabled = true;
                            //    txtCurrAddlHRA.Text = Convert.ToString(Math.Round(Convert.ToDouble(lblBasic.Text) * 10 / 100));
                            //}
                            //lblRecommCTC.Text = dsTemp.Tables[1].Rows[0]["APPCTC"].ToString();
                            ////***FOR HRONLINE END***//

                            //***FOR WD START P2***//
                            //filling the previous salary details

                            //hdnWEF.Value = dsTemp.Tables[1].Rows[0]["REVIEW_DATE"].ToString();
                            lblCTC.Text = dtEmployeeDetails.Rows[0]["India_Cost_to_Company"].ToString();

                            lblChildEdu.Text = "0";
                            lblConveyance.Text = "0";
                            lblFoodVoucher.Text = "0";
                            lblMed.Text = "0";
                            lblDriver.Text = "0";
                            lblPetrol.Text = "0";
                            lblLTA.Text = "0";
                            lblEntertain.Text = "0";

                            foreach (DataRow dr in dtComponentsAssigned.Rows)
                            {
                                //  //////if(dr["Compensation_Element_ID"].ToString()=="COMPENSATION_PAY_EARNING-6-23")    //Books
                                //  //////if(dr["Allowance_Compensation_Element_ID"].ToString()=="COMPENSATION_PAY_EARNING-6-24")    //Children
                                //  ////if (dr["Allowance_Plan_ID"].ToString() == "Children Education")
                                //  ////    lblChildEdu.Text = dr["Allowance_Amount"].ToString();
                                //  ////lblChildEdu.Text = string.IsNullOrEmpty(lblChildEdu.Text) ? "0" : lblChildEdu.Text;

                                //  //////if (dr["Allowance_Compensation_Element_ID"].ToString() == "COMPENSATION_PAY_EARNING-6-9")   //Conveyance
                                //  ////if (dr["Allowance_Plan_ID"].ToString() == "Conveyance Allowance (CTC)")
                                //  ////    lblConveyance.Text = dr["Allowance_Amount"].ToString();
                                //  ////lblConveyance.Text = string.IsNullOrEmpty(lblConveyance.Text) ? "0" : lblConveyance.Text;

                                //  //////if(dr["Allowance_Compensation_Element_ID"].ToString()=="COMPENSATION_PAY_EARNING-6-16")    //Entertainment
                                //  //////if (dr["Allowance_Compensation_Element_ID"].ToString() == "COMPENSATION_PAY_EARNING-6-21")      //Food Voucher
                                //  ////if (dr["Allowance_Plan_ID"].ToString() == "Food Voucher")
                                //  ////    lblFoodVoucher.Text = dr["Allowance_Amount"].ToString();
                                //  ////lblFoodVoucher.Text = string.IsNullOrEmpty(lblFoodVoucher.Text) ? "0" : lblFoodVoucher.Text;

                                //  //////if (dr["Allowance_Compensation_Element_ID"].ToString() == "COMPENSATION_PAY_EARNING-6-12")   //Medical
                                //  ////if (dr["Allowance_Plan_ID"].ToString() == "Medical Reimbursement")
                                //  ////    lblMed.Text = dr["Allowance_Amount"].ToString();
                                //  ////lblMed.Text = string.IsNullOrEmpty(lblMed.Text) ? "0" : lblMed.Text;

                                //  //////if (dr["Allowance_Compensation_Element_ID"].ToString() == "COMPENSATION_PAY_EARNING-6-15")   //Driver
                                //  ////if (dr["Allowance_Plan_ID"].ToString() == "Driver")
                                //  ////    lblDriver.Text = dr["Allowance_Amount"].ToString();
                                //  ////lblDriver.Text = string.IsNullOrEmpty(lblDriver.Text) ? "0" : lblDriver.Text;

                                //  //////if (dr["Allowance_Compensation_Element_ID"].ToString() == "COMPENSATION_PAY_EARNING-6-11")   //LTA
                                //  ////if (dr["Allowance_Plan_ID"].ToString() == "LTA")
                                //  ////    lblLTA.Text = dr["Allowance_Amount"].ToString();
                                //  ////lblLTA.Text = string.IsNullOrEmpty(lblLTA.Text) ? "0" : lblLTA.Text;

                                //  //////if (dr["Allowance_Compensation_Element_ID"].ToString() == "COMPENSATION_PAY_EARNING-6-14")  //Petrol
                                //  ////if (dr["Allowance_Plan_ID"].ToString() == "Petrol")
                                //  ////    lblPetrol.Text = dr["Allowance_Amount"].ToString();
                                //  ////lblPetrol.Text = string.IsNullOrEmpty(lblPetrol.Text) ? "0" : lblPetrol.Text;

                                //  //if (dr["Allowance_Compensation_Element_ID"].ToString() == "COMPENSATION_PAY_EARNING-6-25")    //Telephone

                                //  //if (dr["Allowance_Compensation_Element_ID"].ToString() == "COMPENSATION_PAY_EARNING-6-3")  //Special Pay
                                //  ////if (dr["Allowance_Plan_ID"].ToString() == "Special Allowance (CTC)")
                                //  //if (dr["Allowance_Plan_ID"].ToString() == "Balance of mBA")
                                //  ////if (dr["Allowance_Plan_ID"].ToString() == "CP_Bouquet_of_Benefits_(IND)")
                                //  ////    lblSplAllow.Text = dr["Allowance_Amount"].ToString();
                                //  ////lblSplAllow.Text = string.IsNullOrEmpty(lblSplAllow.Text) ? "0" : lblSplAllow.Text;

                                //  //////if (dr["Allowance_Compensation_Element_ID"].ToString() == "COMPENSATION_PAY_EARNING-6-2")  //Advance Bonus
                                //  //if (dr["Allowance_Plan_ID"].ToString() == "Advance Bonus (CTC)")
                                //  ////if (dr["Allowance_Plan_ID"].ToString() == "CALCULATED_PLAN-6-4")
                                //  //    lblAdvBonus.Text = dr["Allowance_Amount"].ToString();
                                //  //lblAdvBonus.Text = string.IsNullOrEmpty(lblAdvBonus.Text) ? "0" : lblAdvBonus.Text;

                                //  ////if (dr["Allowance_Compensation_Element_ID"].ToString() == "COMPENSATION_PAY_EARNING-6-5")  //Medical Allowance
                                //  //if (dr["Allowance_Plan_ID"].ToString() == "Medical Allowance (CTC)")
                                //  //    lblMedicalAllow.Text = dr["Allowance_Amount"].ToString();
                                //  //lblMedicalAllow.Text = string.IsNullOrEmpty(lblMedicalAllow.Text) ? "0" : lblMedicalAllow.Text;

                                //  ////if(dr["Allowance_Compensation_Element_ID"].ToString()=="COMPENSATION_PAY_EARNING-6-20")   //Super Annuation

                                // // //if (dr["Allowance_Compensation_Element_ID"].ToString() == "COMPENSATION_PAY_EARNING-6-6")     //HRA
                                //// if (dr["Allowance_Plan_ID"].ToString() == "HRA (CTC)")
                                //////  if (dr["Allowance_Plan_ID"].ToString() == "CALCULATED_PLAN-6-3")
                                ////      lblHRA.Text = dr["Allowance_Amount"].ToString();
                                ////  lblHRA.Text = string.IsNullOrEmpty(lblHRA.Text) ? "0" : lblHRA.Text;

                                //  //////if (dr["Allowance_Compensation_Element_ID"].ToString() == "Basic Salary")     //Basic
                                //  //if (dr["Allowance_Plan_ID"].ToString() == "Basic Salary (CTC)")
                                //  ////if (dr["Allowance_Plan_ID"].ToString() == "Basic_Salary")


                                //  //    lblBasic.Text = dr["Allowance_Amount"].ToString();
                                //  //lblBasic.Text = string.IsNullOrEmpty(lblBasic.Text) ? "0" : lblBasic.Text;

                                //  ////if (dr["Allowance_Compensation_Element_ID"].ToString() == "COMPENSATION_PAY_EARNING-6-7")     //Gratuity
                                //  //if (dr["Allowance_Plan_ID"].ToString() == "Gratuity (CTC)")
                                //  //if (dr["Allowance_Plan_ID"].ToString() == "CP_Gratuity_(IND)")
                                //  //    lblGratuity.Text = dr["Allowance_Amount"].ToString();
                                //  //lblGratuity.Text = string.IsNullOrEmpty(lblGratuity.Text) ? "0" : lblGratuity.Text;

                                //  ////if (dr["Allowance_Compensation_Element_ID"].ToString() == "COMPENSATION_PAY_EARNING-6-8")     //ESI
                                //  if (dr["Allowance_Plan_ID"].ToString() == "ESI (CTC)")
                                //  //if (dr["Allowance_Plan_ID"].ToString() == "Employees_State_Insurance")
                                //      lblESI.Text = dr["Allowance_Amount"].ToString();
                                //  lblESI.Text = string.IsNullOrEmpty(lblESI.Text) ? "0" : lblESI.Text;


                                //  ////if (dr["Allowance_Compensation_Element_ID"].ToString() == "COMPENSATION_PAY_EARNING-6-10")     //Variable Pay
                                //  //if (dr["Allowance_Plan_ID"].ToString() == "Variable Pay (CTC)")
                                //  //if (dr["Allowance_Compensation_Element_ID"].ToString() == "COMPENSATION_PAY_EARNING-6-10")     //Variable Pay
                                //  if (dr["Allowance_Plan_ID"].ToString() == "Variable Pay")
                                //  {
                                //      lblVarPay.Text = dr["Allowance_Amount"].ToString();
                                //      if (dr["Allowance_Frequency"].ToString() == "Quarterly")
                                //      {
                                //          lblVarPay.Text = Convert.ToString(Convert.ToDouble(lblVarPay.Text) * 4);
                                //      }
                                //  }
                                //  lblVarPay.Text = string.IsNullOrEmpty(lblVarPay.Text) ? "0" : lblVarPay.Text;

                                ////if (dr["Allowance_Compensation_Element_ID"].ToString() == "COMPENSATION_PAY_EARNING-6-4")     //PF
                                //// if (dr["Allowance_Plan_ID"].ToString() == "Provident Fund (CTC)")
                                // if (dr["Allowance_Plan_ID"].ToString() == "CP_Provident_Fund_(IND)")
                                //     lblPF.Text = dr["Allowance_Amount"].ToString();
                                // lblPF.Text = string.IsNullOrEmpty(lblPF.Text) ? "0" : lblPF.Text;

                                ////if (dr["Allowance_Compensation_Element_ID"].ToString() == "COMPENSATION_PAY_EARNING-6-39")     //Incentives
                                //if (dr["Allowance_Plan_ID"].ToString() == "Incentive Pay (Monthly Bonus)")
                                //    lblIncentives.Text = dr["Allowance_Amount"].ToString();
                                //lblIncentives.Text = string.IsNullOrEmpty(lblIncentives.Text) ? "0" : lblIncentives.Text;

                                ////if (dr["Allowance_Compensation_Element_ID"].ToString() == "COMPENSATION_PAY_EARNING-6-35")     //VLSI
                                //if (dr["Allowance_Plan_ID"].ToString() == "Skill Bonus")
                                //    lblVLSI.Text = dr["Allowance_Amount"].ToString();
                                //lblVLSI.Text = string.IsNullOrEmpty(lblVLSI.Text) ? "0" : lblVLSI.Text;

                                if (dr["Allowance_Plan_ID"].ToString() == "CP_Bouquet_of_Benefits_(IND)")
                                    lblSplAllow.Text = dr["Allowance_Amount"].ToString();
                                lblSplAllow.Text = string.IsNullOrEmpty(lblSplAllow.Text) ? "0" : lblSplAllow.Text;

                                if (dr["Allowance_Plan_ID"].ToString() == "CP_Provident_Fund_(IND)")
                                    lblPF.Text = dr["Allowance_Amount"].ToString();
                                lblPF.Text = string.IsNullOrEmpty(lblPF.Text) ? "0" : lblPF.Text;

                                //if (dr["Allowance_Plan_ID"].ToString() == "CP_Gratuity_(IND)")
                                //    lblGratuity.Text = dr["Allowance_Amount"].ToString();
                                //lblGratuity.Text = string.IsNullOrEmpty(lblGratuity.Text) ? "0" : lblGratuity.Text;

                                if (dr["Allowance_Plan_ID"].ToString() == "Variable Pay")
                                {
                                    lblVarPay.Text = dr["Allowance_Amount"].ToString();
                                    if (dr["Allowance_Frequency"].ToString() == "Quarterly")
                                    {
                                        lblVarPay.Text = Convert.ToString(Convert.ToDouble(lblVarPay.Text) * 4);
                                    }
                                }
                                lblVarPay.Text = string.IsNullOrEmpty(lblVarPay.Text) ? "0" : lblVarPay.Text;


                            }

                            lblPF.Text = Convert.ToString(Convert.ToDouble(lblPF.Text) * 12);



                            if (dtComponentsAssignedCalc.Rows.Count > 0)
                            {
                                foreach (DataRow dr in dtComponentsAssignedCalc.Rows)
                                {
                                    if (dr["INT015_-_Compensation_Plan_Name"].ToString() == "Addl. Basic (IND)")
                                        lbladd_basic.Text = dr["Amount"].ToString();
                                    lbladd_basic.Text = string.IsNullOrEmpty(lbladd_basic.Text) ? "0" : lbladd_basic.Text;

                                    if (dr["INT015_-_Compensation_Plan_Name"].ToString() == "Advance Bonus (IND)")
                                        lblAdvBonus.Text = dr["Amount"].ToString();
                                    lblAdvBonus.Text = string.IsNullOrEmpty(lblAdvBonus.Text) ? "0" : lblAdvBonus.Text;

                                    if (dr["INT015_-_Compensation_Plan_Name"].ToString() == "Basic Salary (IND)")

                                        lblBasic.Text = dr["Amount"].ToString();
                                    lblBasic.Text = string.IsNullOrEmpty(lblBasic.Text) ? "0" : lblBasic.Text;



                                    if (dr["INT015_-_Compensation_Plan_Name"].ToString() == "Employees' State Insurance (ESI) (IND)")
                                        lblESI.Text = dr["Amount"].ToString();
                                    lblESI.Text = string.IsNullOrEmpty(lblESI.Text) ? "0" : lblESI.Text;


                                    if (dr["INT015_-_Compensation_Plan_Name"].ToString() == "House Rent Allowance (HRA) (IND)")
                                        lblHRA.Text = dr["Amount"].ToString();
                                    lblHRA.Text = string.IsNullOrEmpty(lblHRA.Text) ? "0" : lblHRA.Text;

                                    if (dr["INT015_-_Compensation_Plan_Name"].ToString() == "New Gratuity (IND)")
                                        lblGratuity.Text = dr["Amount"].ToString();
                                    lblGratuity.Text = string.IsNullOrEmpty(lblGratuity.Text) ? "0" : lblGratuity.Text;


                                }

                            }
                            lblGratuity.Text = Convert.ToString(Convert.ToDouble(lblGratuity.Text) * 12);
                            lblVarPay.Text = "0";
                            if ((dtVP == null) || (dtVP.Rows.Count == 0))
                            {

                            }
                            else
                            // if (dtVP.Rows.Count > 0)
                            {
                                foreach (DataRow dr in dtVP.Rows)
                                {

                                    if (dr["Bonus_Plan_ID"].ToString() == "CP_Variable_Pay")
                                    {
                                        lblVarPay.Text = dr["Bonus_Amount"].ToString();

                                        lblVarPay.Text = Convert.ToString(Convert.ToDouble(lblVarPay.Text) * 1);

                                    }
                                    lblVarPay.Text = string.IsNullOrEmpty(lblVarPay.Text) ? "0" : lblVarPay.Text;

                                }

                            }
                            if (dsTemp.Tables[2].Rows.Count > 0)
                            {

                                //lblChildEdu.Text = dsTemp.Tables[2].Rows[0]["CHILD"].ToString();
                                //lblConveyance.Text = dsTemp.Tables[2].Rows[0]["CONV"].ToString();
                                //lblFoodVoucher.Text = dsTemp.Tables[2].Rows[0]["FOOD"].ToString();
                                //lblDriver.Text = dsTemp.Tables[2].Rows[0]["DRIVE"].ToString();
                                //lblPetrol.Text = dsTemp.Tables[2].Rows[0]["PETRO"].ToString();
                                //lblLTA.Text = dsTemp.Tables[2].Rows[0]["LTA"].ToString();


                                //////txtCurrBooks.Text = dsTemp.Tables[2].Rows[0]["BOOKS"].ToString();
                                //////txtCurrBBand.Text = dsTemp.Tables[2].Rows[0]["TELEP"].ToString();
                                //////lblCurrCarLease.Text = dsTemp.Tables[2].Rows[0]["CAR_LEASE"].ToString();
                                //////txtCurrNPSAmt.Text = dsTemp.Tables[2].Rows[0]["NPS"].ToString();
                                //////txtCurrSupAnnAmt.Text = dsTemp.Tables[2].Rows[0]["Superanuation"].ToString();

                                ////txtCurrSplAllow.Text = dsTemp.Tables[2].Rows[0]["BALAN"].ToString();




                            }
                            hdn_BoB_WD.Value = "0";

                            hdn_BoB_WD.Value = lblSplAllow.Text.ToString();

                            lblMedicalAllow.Text = "0";


                            //double dblBoBCom = 0;

                            //dblBoBCom = Convert.ToDouble(lblCurrConv.Text) + Convert.ToDouble(lblFoodVoucher.Text) + Convert.ToDouble(lblChildEdu.Text) + Convert.ToDouble(lblDriver.Text) + Convert.ToDouble(lblPetrol.Text) +
                            //    (Convert.ToDouble(lblLTA.Text)/12) + Convert.ToDouble(lblMedicalAllow.Text);

                            //lblSplAllow.Text = Convert.ToString(Convert.ToDouble(lblSplAllow.Text) - dblBoBCom);



                            //lblCTC.Text = Convert.ToString(Convert.ToDouble(lblCTC.Text) - Convert.ToDouble(lblVarPay.Text));//Recent
                            lblCTC.Text = Convert.ToString(Convert.ToDouble(lblCTC.Text));//For WD2.0

                            lblGMS.Text = Convert.ToString(Convert.ToDouble(lblBasic.Text) +
                                Convert.ToDouble(lbladd_basic.Text) + Convert.ToDouble(lblHRA.Text) + Convert.ToDouble(lblConveyance.Text) + Convert.ToDouble(lblSplAllow.Text) +
                                Convert.ToDouble(lblFoodVoucher.Text) + Convert.ToDouble(lblChildEdu.Text) + Convert.ToDouble(lblDriver.Text) + Convert.ToDouble(lblPetrol.Text) +
                                Convert.ToDouble(lblAdvBonus.Text) + Convert.ToDouble(lblMedicalAllow.Text));
                            lblTotPackage.Text = Convert.ToString(Convert.ToDouble(lblCTC.Text) + Convert.ToDouble(lblVarPay.Text)); //Total Package

                            if (dsTemp.Tables[0].Rows.Count == 0)
                            {
                                //FillNewSalBrkUpDtls(dsTemp.Tables[1]);
                                FillNewSalBrkUpDtls_WD(dtComponentsAssigned);
                            }



                            //if (AscLoc == "NDA")
                            if ((AscLoc == "Noida") || (AscLoc == "Noida - SEZ"))
                            {
                                trAddlHRA.Visible = true;
                                chkAddlHRA.Enabled = true;

                                if (Convert.ToDouble(lblBasic.Text) >= (Math.Round(Convert.ToDouble(lblBasic.Text) * 50 / 100)))
                                { chkAddlHRA.Enabled = false; }
                                else
                                { chkAddlHRA.Enabled = true; }

                                txtCurrAddlHRA.Text = Convert.ToString(Math.Round(Convert.ToDouble(lblBasic.Text) * 10 / 100));
                            }
                            //***FOR WD END P2***//
                        }

                        if (txtCurrPetrol.Text.Trim() == string.Empty || txtCurrPetrol.Text.Trim() == "0")
                        {
                            txtCurrPetrol.Text = "0";
                            //lblCurrConv.Text = "800";
                            if (Convert.ToDecimal(lblCTC.Text) > 175000)
                            { lblCurrConv.Text = "2500"; }
                            else
                            { lblCurrConv.Text = "1600"; }
                            txtCurrDriver.Text = "0";
                            txtCurrDriver.Enabled = false;
                        }
                        else
                        {
                            lblCurrConv.Text = "0";
                            txtCurrDriver.Enabled = true;
                        }

                        //Restricting ESI employees from selecting Medical Component--Added by Kiran-Start
                        if ((lblCurrESI.Text.Trim() != "0") && (lblCurrESI.Text.Trim() != "0.00"))
                        {
                            txtCurrMed.Text = "0";
                            txtCurrMed.Enabled = false;
                        }
                        //Restricting ESI employees from selecting Medical Component--Added by Kiran-End

                        ////Restricting Car Leased employees from modifying Petrol & Driver Components - Added by Kiran - Start
                        //if (lblCurrCarLease.Text.Trim() != "0" && lblCurrCarLease.Text.Trim() != "0.00")
                        //{
                        //    txtCurrPetrol.Enabled = false;
                        //    txtCurrDriver.Enabled = false;
                        cbPC.Enabled = false;
                        //}

                        if (lblCurrCarLease.Text.Trim() != "0" && lblCurrCarLease.Text.Trim() != "0.00")
                        {
                            lblPetMulti.Text = "1000";
                            lblDriMulti.Text = "1000";
                        }
                        else
                        {
                            lblPetMulti.Text = "2400";
                            lblDriMulti.Text = "900";
                        }

                        if (txtCurrPetrol.Text.Trim() == string.Empty || txtCurrPetrol.Text.Trim() == "0")
                        {
                            txtCurrPetrol.Text = "0";
                            //lblCurrConv.Text = "800";
                            lblCurrConv.Text = "2500";
                            txtCurrDriver.Text = "0";
                            txtCurrDriver.Enabled = false;
                        }
                        else
                        {
                            lblCurrConv.Text = "0";
                            txtCurrDriver.Enabled = true;
                        }
                        //Restricting Car Leased employees from modifying Petrol & Driver Components - Added by Kiran - End

                        //CalSpecialPay();

                        //if (dsTemp.Tables[2].Rows.Count > 0)
                        //{
                        //    lblLTAMaxEligibility.Text = dsTemp.Tables[2].Rows[0]["LTA"].ToString();
                        //    lblMedMaxEligibility.Text = dsTemp.Tables[2].Rows[0]["MED"].ToString();
                        //    lblDriverMaxEligibility.Text = dsTemp.Tables[2].Rows[0]["DRIVER"].ToString();
                        //    lblPetrolMaxEligibility.Text = dsTemp.Tables[2].Rows[0]["PETROL"].ToString();
                        //}
                        if (dsTemp.Tables[1].Rows.Count > 0)
                        {
                            lblLTAMaxEligibility.Text = dsTemp.Tables[1].Rows[0]["LTA"].ToString();
                            lblMedMaxEligibility.Text = dsTemp.Tables[1].Rows[0]["MED"].ToString();
                            lblDriverMaxEligibility.Text = dsTemp.Tables[1].Rows[0]["DRIVER"].ToString();
                            lblPetrolMaxEligibility.Text = dsTemp.Tables[1].Rows[0]["PETROL"].ToString();



                            lblBooksMaxEligibility.Text = dsTemp.Tables[1].Rows[0]["BOOKS"].ToString();
                            lblBBMaxEligibility.Text = dsTemp.Tables[1].Rows[0]["BROADBAND"].ToString();
                            lblEntertainMaxEligibility.Text = dsTemp.Tables[1].Rows[0]["ENTERTAINMENT"].ToString();

                        }


                        //txtCurrEntertain.Text = "0";
                        //txtCurrEntertain.Text = dsTemp.Tables[1].Rows[0]["ENTERTAINMENT"].ToString();
                        if (Convert.ToDouble(txtCurrEntertain.Text) > Convert.ToDouble(lblEntertainMaxEligibility.Text))
                        {
                            txtCurrEntertain.Text = lblEntertainMaxEligibility.Text;
                        }
                        if (dsTemp.Tables[0].Rows.Count > 0)
                        {
                            ViewState["NewSalBreakUp"] = dsTemp.Tables[0];
                        }
                        else
                        {
                            dsTemp.Tables[0].Rows.Add(dsTemp.Tables[0].NewRow());
                            ViewState["NewSalBreakUp"] = dsTemp.Tables[0];
                        }

                        trDriver.Visible = false;
                        trPetrol.Visible = false;
                        trChildEdu.Visible = false;

                        trBooks.Visible = false;
                        trTelephone.Visible = false;

                        if (hdnAscBand.Value == "Band C" || hdnAscBand.Value == "Band D" || hdnAscBand.Value == "Band E" || hdnAscBand.Value == "Band F" || hdnAscBand.Value == "Band G" || hdnAscBand.Value == "Band H1" || hdnAscBand.Value == "Band H2" || hdnAscBand.Value == "Band I")

                        // if (AscLevel >= 6)
                        {
                            trChildEdu.Visible = true;
                            trDriver.Visible = true;
                            trPetrol.Visible = true;
                            trBooks.Visible = true;
                            trTelephone.Visible = true;

                        }

                        ////09/11/19
                        //if (AscLevel >= 8)
                        //{
                        //    trDriver.Visible = true;
                        //    trPetrol.Visible = true;
                        //}

                        if (hdnAscBand.Value == "Band A" || hdnAscBand.Value == "Band B")
                        {

                            trChildEdu.Visible = true;
                            trDriver.Visible = true;
                            trPetrol.Visible = true;
                            trBooks.Visible = true;
                            trTelephone.Visible = true;


                            //txtCurrChildEdu.Enabled = false;
                            //txtCurrPetrol.Enabled = false;
                            //txtCurrDriver.Enabled = false;
                            //txtCurrBooks.Enabled = false;
                            //txtCurrBBand.Enabled = false;

                            //trChildEdu.Disabled = true;
                            //trDriver.Disabled = true;
                            // trPetrol.Disabled = true;
                            //trBooks.Disabled = true;
                            //trTelephone.Disabled = true;
                        }

                        tAscSalDtls.Visible = true;
                        // btnSaveAsDraft.Visible = true;
                        btnSubmit.Visible = true;
                        btnReset.Visible = true;

                        if (hasSubmitted == "Y")
                        {
                            //  btnSaveAsDraft.Visible = false;
                            btnSubmit.Visible = false;
                            btnReset.Visible = false;
                        }

                        if (Convert.ToDouble(lblCTC.Text) < 450000)
                        {
                            // btnSaveAsDraft.Enabled = false;
                            btnSubmit.Enabled = false;
                            btnBack.Enabled = false;
                            lblNote.Visible = true;
                        }
                        if (ddlNPSPer.SelectedValue != "0")
                        {
                            trPRAN.Visible = true;
                            txtPRAN.Text = dsTemp.Tables[0].Rows[0]["PRAN"].ToString();
                        }
                        //if ((!isEligible) && Convert.ToDouble(lblCTC.Text) < 450000 )
                        ////if (!isEligible)
                        //{
                        //    btnSaveAsDraft.Visible = false;
                        //    btnSubmit.Visible = false;
                        //    btnReset.Visible = false;
                        //}
                    }
                    else
                    {
                        ScriptManager.RegisterStartupScript(UpdatePanel1, UpdatePanel1.GetType(), "AlertMsg",
                                "alert('Salary Break-Up Details not found.');window.parent.document.location ='Appraisal_Home.aspx';", true);
                    }
                }
            }
            #region EXCEPTION HANDLING
            catch (SqlException sqlException)
            {
                RegisterSQLException("Error while fetching Associate Salary Details.", sqlException);
            }
            catch (Exception objException)
            {
                RegisterAppException("Error while fetching Associate Salary Details.", objException);
            }
            #endregion
            finally
            {
                if (dsTemp.Tables[1].Rows.Count > 0)
                {
                    if (dsTemp.Tables[1].Rows[0]["FYSTATUS"].ToString() == "N")
                    {
                        //btnSaveAsDraft.Enabled = false;
                        btnSubmit.Enabled = false;
                    }
                }
            }
        }

        private void FillNewSalBrkUpDtls(DataTable dtCurrSalBrkUp)
        {
            //hdnRecomCTC.Value = dtCurrSalBrkUp.Rows[0]["APPCTC"].ToString();
            //lblRecommCTC.Text = hdnRecomCTC.Value;

            //lblRecommCTC.Text = dtCurrSalBrkUp.Rows[0]["APPCTC"].ToString();

            hdnWEF.Value = dtCurrSalBrkUp.Rows[0]["REVIEW_DATE"].ToString();
            lblCurrBasic.Text = dtCurrSalBrkUp.Rows[0]["BASIC"].ToString();
            lblCurrAddlBasic.Text = dtCurrSalBrkUp.Rows[0]["ADDl_BASIC"].ToString();
            lblCurrHRA.Text = dtCurrSalBrkUp.Rows[0]["HRA"].ToString();
            lblCurrConv.Text = dtCurrSalBrkUp.Rows[0]["CONV"].ToString();
            hdnInitialCurrConv.Value = dtCurrSalBrkUp.Rows[0]["CONV"].ToString();
            lblCurrCarLease.Text = dtCurrSalBrkUp.Rows[0]["CARLEASE"].ToString();

            //lblCurrAdvBonus.Text = dtCurrSalBrkUp.Rows[0]["ADV_BONUS"].ToString();
            //lblCurrAdvBonus.Text = "2000";
            lblCurrAdvBonus.Text = dtCurrSalBrkUp.Rows[0]["ADV_BONUS"].ToString();
            lblCurrMedicalAllow.Text = dtCurrSalBrkUp.Rows[0]["MED_AMT"].ToString();

            txtCurrFoodVoucher.Text = dtCurrSalBrkUp.Rows[0]["FOODVOUCHER"].ToString();
            ddlCurrFoodVoucher.SelectedValue = dtCurrSalBrkUp.Rows[0]["FOODVOUCHER"].ToString();
            txtCurrSplAllow.Text = dtCurrSalBrkUp.Rows[0]["SPECIAL_PAY"].ToString();
            lblCurrIncentives.Text = string.IsNullOrEmpty(dtCurrSalBrkUp.Rows[0]["INCENTIVES"].ToString()) ? "0" : dtCurrSalBrkUp.Rows[0]["INCENTIVES"].ToString();
            lblCurrGMS.Text = dtCurrSalBrkUp.Rows[0]["GMS"].ToString();
            lblCurrTotPackage.Text = dtCurrSalBrkUp.Rows[0]["TOTPACKAGE"].ToString();

            txtCurrLTA.Text = dtCurrSalBrkUp.Rows[0]["LTA"].ToString();
            txtCurrMed.Text = "0";//dtCurrSalBrkUp.Rows[0]["MED"].ToString();
            lblCurrExGratia.Text = string.IsNullOrEmpty(dtCurrSalBrkUp.Rows[0]["EXGRATIA"].ToString()) ? "0" : dtCurrSalBrkUp.Rows[0]["EXGRATIA"].ToString();
            lblCurrPF.Text = dtCurrSalBrkUp.Rows[0]["PF"].ToString();
            lblCurrGratuity.Text = dtCurrSalBrkUp.Rows[0]["GRATUITY"].ToString();
            lblCurrESI.Text = dtCurrSalBrkUp.Rows[0]["ESI"].ToString();
            lblCurrCTC.Text = dtCurrSalBrkUp.Rows[0]["APPCTC"].ToString();
            lblCurrVarPay.Text = dtCurrSalBrkUp.Rows[0]["VARIABLEPAY"].ToString();
            lblCurrVLSI.Text = string.IsNullOrEmpty(dtCurrSalBrkUp.Rows[0]["VLSI"].ToString()) ? "0" : dtCurrSalBrkUp.Rows[0]["VLSI"].ToString();
            txtCurrSupAnnAmt.Text = dtCurrSalBrkUp.Rows[0]["Superannuation"].ToString();
            txtCurrNPSAmt.Text = dtCurrSalBrkUp.Rows[0]["NPS"].ToString();
            //ddlSupAnnPer.SelectedValue = dtCurrSalBrkUp.Rows[0]["SUPANN_PER"].ToString();
            //ddlSupAnnPer.SelectedValue = dtCurrSalBrkUp.Rows[0]["SUPANN_PER"].ToString();

            txtCurrBBand.Text = dtCurrSalBrkUp.Rows[0]["BROADBAND"].ToString();
            txtCurrBooks.Text = dtCurrSalBrkUp.Rows[0]["BOOKS"].ToString();
            txtCurrEntertain.Text = dtCurrSalBrkUp.Rows[0]["ENTERTAINMENT"].ToString();


            //Added by Kiran - Start
            ddlSupAnnPer.SelectedValue = Convert.ToString(Math.Round((Convert.ToDouble(txtCurrSupAnnAmt.Text) / Convert.ToDouble(lblCurrBasic.Text) / 12) * 100));
            ddlNPSPer.SelectedValue = Convert.ToString(Math.Round((Convert.ToDouble(txtCurrNPSAmt.Text) / Convert.ToDouble(lblCurrBasic.Text) / 12) * 100));
            //Added by Kiran - End
            //txtCurrSupAnnAmt.Text = Convert.ToString(RupeeRound(Convert.ToDouble(lblCurrBasic.Text) * Convert.ToInt16(ddlSupAnnPer.SelectedValue) / 100) * 12);

            //level >= 6
            txtCurrChildEdu.Text = dtCurrSalBrkUp.Rows[0]["CHILDREN"].ToString();
            //level >= 8
            txtCurrDriver.Text = dtCurrSalBrkUp.Rows[0]["DRIVER"].ToString();
            txtCurrPetrol.Text = dtCurrSalBrkUp.Rows[0]["PETROL"].ToString();
            txtCurrEntertain.Text = dtCurrSalBrkUp.Rows[0]["ENTERTAINMENT"].ToString();
        }
        private void FillNewSalBrkUpDtls_WD(DataTable dtComponentsAssigned)
        {
            lblCurrCTC.Text = dtEmployeeDetails.Rows[0]["India_Cost_to_Company"].ToString();
            lblCurrCTC.Text = string.IsNullOrEmpty(lblCurrCTC.Text) ? "0" : lblCurrCTC.Text;

            //hdnWEF.Value = "2016-07-01";
            DateTime now = DateTime.Now;
            DateTime startDate = new DateTime(now.Year, now.Month, 1);
            hdnWEF.Value = startDate.ToString();

            foreach (DataRow dr in dtComponentsAssigned.Rows)
            {
                // //if(dr["Allowance_Compensation_Element_ID"].ToString()=="COMPENSATION_PAY_EARNING-6-23")    //Books
                // //if (dr["Allowance_Compensation_Element_ID"].ToString() == "COMPENSATION_PAY_EARNING-6-24")    //Children
                // if (dr["Allowance_Plan_ID"].ToString() == "Children Education")
                //     txtCurrChildEdu.Text = dr["Allowance_Amount"].ToString();
                // txtCurrChildEdu.Text = string.IsNullOrEmpty(txtCurrChildEdu.Text) ? "0" : txtCurrChildEdu.Text;

                // //if (dr["Allowance_Compensation_Element_ID"].ToString() == "COMPENSATION_PAY_EARNING-6-9")   //Conveyance
                // if (dr["Allowance_Plan_ID"].ToString() == "Conveyance Allowance (CTC)")
                // {
                //     lblCurrConv.Text = dr["Allowance_Amount"].ToString();
                //     hdnInitialCurrConv.Value = dr["Allowance_Amount"].ToString();
                // }
                // lblCurrConv.Text = string.IsNullOrEmpty(lblCurrConv.Text) ? "0" : lblCurrConv.Text;
                // hdnInitialCurrConv.Value = string.IsNullOrEmpty(hdnInitialCurrConv.Value) ? "0" : hdnInitialCurrConv.Value;

                // //if(dr["Allowance_Compensation_Element_ID"].ToString()=="COMPENSATION_PAY_EARNING-6-16")    //Entertainment
                // //if (dr["Allowance_Compensation_Element_ID"].ToString() == "COMPENSATION_PAY_EARNING-6-21")      //Food Voucher
                // if (dr["Allowance_Plan_ID"].ToString() == "Food Voucher")
                // {
                //     txtCurrFoodVoucher.Text = dr["Allowance_Amount"].ToString();
                //     ddlCurrFoodVoucher.SelectedValue = dr["Allowance_Amount"].ToString();
                // }
                // txtCurrFoodVoucher.Text = string.IsNullOrEmpty(txtCurrFoodVoucher.Text) ? "0" : txtCurrFoodVoucher.Text;

                // //if (dr["Allowance_Compensation_Element_ID"].ToString() == "COMPENSATION_PAY_EARNING-6-12")   //Medical
                // if (dr["Allowance_Plan_ID"].ToString() == "Medical Reimbursement")
                //     txtCurrMed.Text = "0";//dr["Allowance_Amount"].ToString();
                // txtCurrMed.Text = string.IsNullOrEmpty(txtCurrMed.Text) ? "0" : txtCurrMed.Text;

                // //if (dr["Allowance_Compensation_Element_ID"].ToString() == "COMPENSATION_PAY_EARNING-6-15")   //Driver
                // if (dr["Allowance_Plan_ID"].ToString() == "Driver")
                //     txtCurrDriver.Text = dr["Allowance_Amount"].ToString();
                // txtCurrDriver.Text = string.IsNullOrEmpty(txtCurrDriver.Text) ? "0" : txtCurrDriver.Text;

                // //if (dr["Allowance_Compensation_Element_ID"].ToString() == "COMPENSATION_PAY_EARNING-6-11")   //LTA
                // if (dr["Allowance_Plan_ID"].ToString() == "LTA")
                //     txtCurrLTA.Text = dr["Allowance_Amount"].ToString();
                // txtCurrLTA.Text = string.IsNullOrEmpty(txtCurrLTA.Text) ? "0" : txtCurrLTA.Text;

                // //if (dr["Allowance_Compensation_Element_ID"].ToString() == "COMPENSATION_PAY_EARNING-6-14")  //Petrol
                // if (dr["Allowance_Plan_ID"].ToString() == "Petrol")
                //     txtCurrPetrol.Text = dr["Allowance_Amount"].ToString();
                // txtCurrPetrol.Text = string.IsNullOrEmpty(txtCurrPetrol.Text) ? "0" : txtCurrPetrol.Text;

                // //if (dr["Allowance_Compensation_Element_ID"].ToString() == "COMPENSATION_PAY_EARNING-6-25")    //Telephone

                // //if (dr["Allowance_Compensation_Element_ID"].ToString() == "COMPENSATION_PAY_EARNING-6-3")  //Special Pay
                // //if (dr["Allowance_Plan_ID"].ToString() == "Special Allowance (CTC)")
                // if (dr["Allowance_Plan_ID"].ToString() == "Balance of mBA")
                //// if (dr["Allowance_Plan_ID"].ToString() == "Bouquet_of_Benefits")
                //     txtCurrSplAllow.Text = dr["Allowance_Amount"].ToString();
                // txtCurrSplAllow.Text = string.IsNullOrEmpty(txtCurrSplAllow.Text) ? "0" : txtCurrSplAllow.Text;

                // //if (dr["Allowance_Compensation_Element_ID"].ToString() == "COMPENSATION_PAY_EARNING-6-2")  //Advance Bonus
                // if (dr["Allowance_Plan_ID"].ToString() == "Advance Bonus (CTC)")
                // //if (dr["Allowance_Plan_ID"].ToString() == "CALCULATED_PLAN-6-4")
                //     lblCurrAdvBonus.Text = dr["Allowance_Amount"].ToString();
                // lblCurrAdvBonus.Text = string.IsNullOrEmpty(lblCurrAdvBonus.Text) ? "0" : lblCurrAdvBonus.Text;

                // //if (dr["Allowance_Compensation_Element_ID"].ToString() == "COMPENSATION_PAY_EARNING-6-5")  //Medical Allowance
                // if (dr["Allowance_Plan_ID"].ToString() == "Medical Allowance (CTC)")
                //     lblCurrMedicalAllow.Text = dr["Allowance_Amount"].ToString();
                // lblCurrMedicalAllow.Text = string.IsNullOrEmpty(lblCurrMedicalAllow.Text) ? "0" : lblCurrMedicalAllow.Text;

                // //if (dr["Allowance_Compensation_Element_ID"].ToString() == "COMPENSATION_PAY_EARNING-6-20")   //Super Annuation
                // if (dr["Allowance_Plan_ID"].ToString() == "Superannuation")
                // {
                //     txtCurrSupAnnAmt.Text = dr["Allowance_Amount"].ToString();
                //     //ddlSupAnnPer.SelectedValue = dr["Allowance_Percent"].ToString();
                // }
                // txtCurrSupAnnAmt.Text = string.IsNullOrEmpty(txtCurrSupAnnAmt.Text) ? "0" : txtCurrSupAnnAmt.Text;

                // if (dr["Allowance_Plan_ID"].ToString() == "NPS")
                // {
                //     txtCurrNPSAmt.Text = dr["Allowance_Amount"].ToString();
                // }
                // txtCurrNPSAmt.Text = string.IsNullOrEmpty(txtCurrNPSAmt.Text) ? "0" : txtCurrNPSAmt.Text;

                // //if (dr["Allowance_Compensation_Element_ID"].ToString() == "COMPENSATION_PAY_EARNING-6-6")     //HRA
                // if (dr["Allowance_Plan_ID"].ToString() == "HRA (CTC)")
                // //if (dr["Allowance_Plan_ID"].ToString() == "CALCULATED_PLAN-6-3")
                //     lblCurrHRA.Text = dr["Allowance_Amount"].ToString();
                // lblCurrHRA.Text = string.IsNullOrEmpty(lblCurrHRA.Text) ? "0" : lblCurrHRA.Text;

                // //if (dr["Allowance_Compensation_Element_ID"].ToString() == "Basic Salary")     //Basic
                // if (dr["Allowance_Plan_ID"].ToString() == "Basic Salary (CTC)")
                //// if (dr["Allowance_Plan_ID"].ToString() == "Basic_Salary")

                //     lblCurrBasic.Text = dr["Allowance_Amount"].ToString();
                // lblCurrBasic.Text = string.IsNullOrEmpty(lblCurrBasic.Text) ? "0" : lblCurrBasic.Text;

                // //if (dr["Allowance_Compensation_Element_ID"].ToString() == "COMPENSATION_PAY_EARNING-6-7")     //Gratuity
                // if (dr["Allowance_Plan_ID"].ToString() == "Gratuity (CTC)")
                //// if (dr["Allowance_Plan_ID"].ToString() == "Gratuity")
                //     lblCurrGratuity.Text = dr["Allowance_Amount"].ToString();
                // lblCurrGratuity.Text = string.IsNullOrEmpty(lblCurrGratuity.Text) ? "0" : lblCurrGratuity.Text;

                // //if (dr["Allowance_Compensation_Element_ID"].ToString() == "COMPENSATION_PAY_EARNING-6-8")     //ESI
                // if (dr["Allowance_Plan_ID"].ToString() == "ESI (CTC)")
                // //if (dr["Allowance_Plan_ID"].ToString() == "Employees_State_Insurance")
                //     lblCurrESI.Text = dr["Allowance_Amount"].ToString();
                // lblCurrESI.Text = string.IsNullOrEmpty(lblCurrESI.Text) ? "0" : lblCurrESI.Text;

                // //if (dr["Allowance_Compensation_Element_ID"].ToString() == "COMPENSATION_PAY_EARNING-6-10")     //Variable Pay
                // if (dr["Allowance_Plan_ID"].ToString() == "Variable Pay (CTC)")
                // {
                //     lblCurrVarPay.Text = dr["Allowance_Amount"].ToString();
                //     if (dr["Allowance_Frequency"].ToString() == "Quarterly")
                //     {
                //         lblCurrVarPay.Text = Convert.ToString(Convert.ToDouble(lblCurrVarPay.Text) * 4);
                //     }
                // }
                // lblCurrVarPay.Text = string.IsNullOrEmpty(lblCurrVarPay.Text) ? "0" : lblCurrVarPay.Text;

                // //if (dr["Allowance_Compensation_Element_ID"].ToString() == "COMPENSATION_PAY_EARNING-6-4")     //PF
                //// if (dr["Allowance_Plan_ID"].ToString() == "Provident Fund (CTC)")
                // if (dr["Allowance_Plan_ID"].ToString() == "Provident_Fund")
                //     lblCurrPF.Text = dr["Allowance_Amount"].ToString();
                // lblCurrPF.Text = string.IsNullOrEmpty(lblCurrPF.Text) ? "0" : lblCurrPF.Text;

                // //if (dr["Allowance_Compensation_Element_ID"].ToString() == "COMPENSATION_PAY_EARNING-6-13")     //Car Lease
                // if (dr["Allowance_Plan_ID"].ToString() == "Car Lease")
                //     lblCurrCarLease.Text = dr["Allowance_Amount"].ToString();
                // lblCurrCarLease.Text = string.IsNullOrEmpty(lblCurrCarLease.Text) ? "0" : lblCurrCarLease.Text;

                // //if (dr["Allowance_Compensation_Element_ID"].ToString() == "COMPENSATION_PAY_EARNING-6-39")     //Incentives
                // if (dr["Allowance_Plan_ID"].ToString() == "Incentive Pay (Monthly Bonus)")
                //     lblCurrIncentives.Text = dr["Allowance_Amount"].ToString();
                // lblCurrIncentives.Text = string.IsNullOrEmpty(lblCurrIncentives.Text) ? "0" : lblCurrIncentives.Text;

                // //if (dr["Allowance_Compensation_Element_ID"].ToString() == "COMPENSATION_PAY_EARNING-6-35")     //VLSI
                // if (dr["Allowance_Plan_ID"].ToString() == "Skill Bonus")
                //     lblCurrVLSI.Text = dr["Allowance_Amount"].ToString();
                // lblCurrVLSI.Text = string.IsNullOrEmpty(lblCurrVLSI.Text) ? "0" : lblCurrVLSI.Text;

                // //Telephone -Added by Ramya
                // if (dr["Allowance_Plan_ID"].ToString() == "Telephone") //Telephone
                //     txtCurrBBand.Text = dr["Allowance_Amount"].ToString();
                // txtCurrBBand.Text = string.IsNullOrEmpty(txtCurrBBand.Text) ? "0" : txtCurrBBand.Text;

                // if (dr["Allowance_Plan_ID"].ToString() == "Professional Development") //Professional Development
                //     txtCurrBooks.Text = dr["Allowance_Amount"].ToString();
                // txtCurrBooks.Text = string.IsNullOrEmpty(txtCurrBooks.Text) ? "0" : txtCurrBooks.Text;

                if (dr["Allowance_Plan_ID"].ToString() == "CP_Bouquet_of_Benefits_(IND)")
                    txtCurrSplAllow.Text = dr["Allowance_Amount"].ToString();
                txtCurrSplAllow.Text = string.IsNullOrEmpty(txtCurrSplAllow.Text) ? "0" : txtCurrSplAllow.Text;

                if (dr["Allowance_Plan_ID"].ToString() == "CP_Provident_Fund_(IND)")
                    lblCurrPF.Text = dr["Allowance_Amount"].ToString();
                lblCurrPF.Text = string.IsNullOrEmpty(lblCurrPF.Text) ? "0" : lblCurrPF.Text;



                //if (dr["Allowance_Plan_ID"].ToString() == "CP_Gratuity_(IND)")
                //    lblCurrGratuity.Text = dr["Allowance_Amount"].ToString();
                //lblCurrGratuity.Text = string.IsNullOrEmpty(lblCurrGratuity.Text) ? "0" : lblCurrGratuity.Text;


                if (dr["Allowance_Plan_ID"].ToString() == "Variable Pay")
                {
                    lblCurrVarPay.Text = dr["Allowance_Amount"].ToString();
                    if (dr["Allowance_Frequency"].ToString() == "Quarterly")
                    {
                        lblCurrVarPay.Text = Convert.ToString(Convert.ToDouble(lblCurrVarPay.Text) * 4);
                    }
                }
                lblCurrVarPay.Text = string.IsNullOrEmpty(lblCurrVarPay.Text) ? "0" : lblCurrVarPay.Text;



            }

            lblCurrPF.Text = Convert.ToString(Convert.ToDouble(lblCurrPF.Text) * 12);


            if (dtComponentsAssignedCalc.Rows.Count > 0)
            {
                foreach (DataRow dr in dtComponentsAssignedCalc.Rows)
                {
                    if (dr["INT015_-_Compensation_Plan_Name"].ToString() == "Addl. Basic (IND)")
                        lblCurrAddlBasic.Text = dr["Amount"].ToString();
                    lblCurrAddlBasic.Text = string.IsNullOrEmpty(lblCurrAddlBasic.Text) ? "0" : lblCurrAddlBasic.Text;

                    if (dr["INT015_-_Compensation_Plan_Name"].ToString() == "Advance Bonus (IND)")
                        lblCurrAdvBonus.Text = dr["Amount"].ToString();
                    lblCurrAdvBonus.Text = string.IsNullOrEmpty(lblCurrAdvBonus.Text) ? "0" : lblCurrAdvBonus.Text;

                    if (dr["INT015_-_Compensation_Plan_Name"].ToString() == "Basic Salary (IND)")

                        lblCurrBasic.Text = dr["Amount"].ToString();
                    lblCurrBasic.Text = string.IsNullOrEmpty(lblCurrBasic.Text) ? "0" : lblCurrBasic.Text;


                    if (dr["INT015_-_Compensation_Plan_Name"].ToString() == "Employees' State Insurance (ESI) (IND)")
                        lblCurrESI.Text = dr["Amount"].ToString();
                    lblCurrESI.Text = string.IsNullOrEmpty(lblCurrESI.Text) ? "0" : lblCurrESI.Text;


                    if (dr["INT015_-_Compensation_Plan_Name"].ToString() == "House Rent Allowance (HRA) (IND)")
                        lblCurrHRA.Text = dr["Amount"].ToString();
                    lblCurrHRA.Text = string.IsNullOrEmpty(lblCurrHRA.Text) ? "0" : lblCurrHRA.Text;

                    if (dr["INT015_-_Compensation_Plan_Name"].ToString() == "New Gratuity (IND)")
                        lblCurrGratuity.Text = dr["Amount"].ToString();
                    lblCurrGratuity.Text = string.IsNullOrEmpty(lblCurrGratuity.Text) ? "0" : lblCurrGratuity.Text;
                }

            }
            lblCurrGratuity.Text = Convert.ToString(Convert.ToDouble(lblCurrGratuity.Text) * 12);
            lblCurrVarPay.Text = "0";
            if ((dtVP == null) || (dtVP.Rows.Count == 0))
            {

            }
            else
            //if (dtVP.Rows.Count > 0)
            {
                foreach (DataRow dr in dtVP.Rows)
                {

                    if (dr["Bonus_Plan_ID"].ToString() == "CP_Variable_Pay")
                    {
                        lblCurrVarPay.Text = dr["Bonus_Amount"].ToString();

                        lblCurrVarPay.Text = Convert.ToString(Convert.ToDouble(lblCurrVarPay.Text) * 1);

                    }
                    lblCurrVarPay.Text = string.IsNullOrEmpty(lblVarPay.Text) ? "0" : lblCurrVarPay.Text;

                }

            }

            txtCurrChildEdu.Text = "0";
            lblCurrConv.Text = "0";
            hdnInitialCurrConv.Value = "0";
            txtCurrFoodVoucher.Text = "0";
            ddlCurrFoodVoucher.SelectedValue = "0";
            txtCurrDriver.Text = "0";
            txtCurrLTA.Text = "0";
            txtCurrPetrol.Text = "0";
            // txtCurrSplAllow.Text = "0";
            txtCurrSupAnnAmt.Text = "0";
            txtCurrNPSAmt.Text = "0";
            lblCurrCarLease.Text = "0";
            lblCurrIncentives.Text = "0";
            lblCurrVLSI.Text = "0";
            txtCurrBBand.Text = "0";
            txtCurrBooks.Text = "0";
            txtCurrEntertain.Text = "0";

            if (dsTemp.Tables[2].Rows.Count > 0)
            {

                txtCurrChildEdu.Text = dsTemp.Tables[2].Rows[0]["CHILD"].ToString();
                lblCurrConv.Text = dsTemp.Tables[2].Rows[0]["CONV"].ToString();
                hdnInitialCurrConv.Value = dsTemp.Tables[2].Rows[0]["CONV"].ToString();
                txtCurrFoodVoucher.Text = dsTemp.Tables[2].Rows[0]["FOOD"].ToString();
                ddlCurrFoodVoucher.SelectedValue = dsTemp.Tables[2].Rows[0]["FOOD"].ToString();
                txtCurrDriver.Text = dsTemp.Tables[2].Rows[0]["DRIVE"].ToString();
                txtCurrLTA.Text = dsTemp.Tables[2].Rows[0]["LTA"].ToString();
                txtCurrPetrol.Text = dsTemp.Tables[2].Rows[0]["PETRO"].ToString();
                // txtCurrSplAllow.Text = "0";
                txtCurrSupAnnAmt.Text = Convert.ToString((Convert.ToDouble(dsTemp.Tables[2].Rows[0]["Superanuation"].ToString()) * 12));
                txtCurrNPSAmt.Text = Convert.ToString((Convert.ToDouble(dsTemp.Tables[2].Rows[0]["NPS"].ToString()) * 12));
                txtCurrEntertain.Text = dsTemp.Tables[2].Rows[0]["ENTER"].ToString();
                if (Convert.ToDouble(txtCurrSupAnnAmt.Text) != 0)
                {
                    double iPerCent = 0;
                    iPerCent = Math.Round((Convert.ToDouble(txtCurrSupAnnAmt.Text) / 12) * 100 / Convert.ToDouble(lblBasic.Text), 0);
                    ddlSupAnnPer.SelectedValue = Convert.ToString(iPerCent);
                    txtCurrSupAnnAmt.Text = Convert.ToString(RupeeRound((Convert.ToDouble(lblBasic.Text)) * iPerCent / 100) * 12);

                }


                if (Convert.ToDouble(txtCurrNPSAmt.Text) != 0)
                {
                    double iPerCent = 0;
                    iPerCent = Math.Round((Convert.ToDouble(txtCurrNPSAmt.Text)) * 100 / (Convert.ToDouble(lblBasic.Text) * 12), 0);
                    ddlNPSPer.SelectedValue = Convert.ToString(iPerCent);
                    txtCurrNPSAmt.Text = Convert.ToString(RupeeRound((Convert.ToDouble(lblBasic.Text) * 12) * iPerCent / 100));

                }

                lblCurrCarLease.Text = dsTemp.Tables[2].Rows[0]["CAR_LEASE"].ToString();

                txtCurrBooks.Text = dsTemp.Tables[2].Rows[0]["BOOKS"].ToString();
                txtCurrBBand.Text = dsTemp.Tables[2].Rows[0]["TELEP"].ToString();
                txtCurrEntertain.Text = dsTemp.Tables[2].Rows[0]["ENTER"].ToString();

                // lblChildEdu.Text = dsTemp.Tables[2].Rows[0]["CHILD"].ToString();
                // lblConveyance.Text = dsTemp.Tables[2].Rows[0]["CONV"].ToString();
                // lblFoodVoucher.Text = dsTemp.Tables[2].Rows[0]["FOOD"].ToString();
                // lblDriver.Text = dsTemp.Tables[2].Rows[0]["DRIVE"].ToString();
                // lblPetrol.Text = dsTemp.Tables[2].Rows[0]["PETRO"].ToString();
                // lblLTA.Text = dsTemp.Tables[2].Rows[0]["LTA"].ToString();



                // txtCurrBooks.Text = dsTemp.Tables[2].Rows[0]["BOOKS"].ToString();
                // txtCurrBBand.Text = dsTemp.Tables[2].Rows[0]["TELEP"].ToString();
                // lblCurrCarLease.Text = dsTemp.Tables[2].Rows[0]["CAR_LEASE"].ToString();
                // txtCurrNPSAmt.Text = dsTemp.Tables[2].Rows[0]["NPS"].ToString();
                // txtCurrSupAnnAmt.Text = dsTemp.Tables[2].Rows[0]["Superanuation"].ToString();
                // txtCurrPetrol.Text = dsTemp.Tables[2].Rows[0]["PETRO"].ToString();
                //// txtCurrSplAllow.Text = dsTemp.Tables[2].Rows[0]["BALAN"].ToString();




            }

            //lblCurrVarPay.Text = "0";
            ///


            hdn_BoB_WD.Value = "0";

            hdn_BoB_WD.Value = txtCurrSplAllow.Text.ToString();

            lblMedicalAllow.Text = "0";
            lblCurrMedicalAllow.Text = "0";


            double dblBoBCom = 0;

            dblBoBCom = (Convert.ToDouble(lblCurrConv.Text)
               + Convert.ToDouble(lblMedicalAllow.Text)
               + Convert.ToDouble(txtCurrFoodVoucher.Text) + Convert.ToDouble(txtCurrChildEdu.Text) + Convert.ToDouble(txtCurrDriver.Text) + Convert.ToDouble(txtCurrPetrol.Text)
                 + Convert.ToDouble(txtCurrBBand.Text) + Convert.ToDouble(txtCurrBooks.Text) + Convert.ToDouble(txtCurrEntertain.Text));

            // dblBoBCom = dblBoBCom + Convert.ToDouble(txtCurrSupAnnAmt.Text) + Convert.ToDouble(txtCurrNPSAmt.Text) + Convert.ToDouble(lblCurrCarLease.Text)+Math.Round((Convert.ToDouble(txtCurrLTA.Text)/12),0);
            dblBoBCom = dblBoBCom + Math.Round((Convert.ToDouble(txtCurrSupAnnAmt.Text) / 12), 0) + Math.Round((Convert.ToDouble(txtCurrNPSAmt.Text) / 12), 0) + Convert.ToDouble(lblCurrCarLease.Text) + Math.Round((Convert.ToDouble(txtCurrLTA.Text) / 12), 0);

            txtCurrSplAllow.Text = Convert.ToString(Convert.ToDouble(lblSplAllow.Text) - dblBoBCom);

            ///


            //lblCurrCTC.Text = Convert.ToString(Convert.ToDouble(lblCurrCTC.Text) - Convert.ToDouble(lblCurrVarPay.Text));//
            lblCurrCTC.Text = Convert.ToString(Convert.ToDouble(lblCTC.Text));// for WD2.0


            lblCurrGMS.Text = Convert.ToString(Convert.ToDouble(lblBasic.Text) +
                Convert.ToDouble(lbladd_basic.Text)
                + Convert.ToDouble(lblHRA.Text) + Convert.ToDouble(lblCurrConv.Text)
                + Convert.ToDouble(txtCurrSplAllow.Text) + Convert.ToDouble(lblAdvBonus.Text) + Convert.ToDouble(lblMedicalAllow.Text)
                + Convert.ToDouble(txtCurrFoodVoucher.Text) + Convert.ToDouble(txtCurrChildEdu.Text) + Convert.ToDouble(txtCurrDriver.Text) + Convert.ToDouble(txtCurrPetrol.Text)
                  + Convert.ToDouble(txtCurrBBand.Text) + Convert.ToDouble(txtCurrBooks.Text));
            lblCurrTotPackage.Text = Convert.ToString(Convert.ToDouble(lblCTC.Text) + Convert.ToDouble(lblVarPay.Text)); //Total Package

            //hdnWEF.Value = dtCurrSalBrkUp.Rows[0]["REVIEW_DATE"].ToString();
            //lblCurrBasic.Text = dtCurrSalBrkUp.Rows[0]["BASIC"].ToString();
            //lblCurrHRA.Text = dtCurrSalBrkUp.Rows[0]["HRA"].ToString();
            //lblCurrConv.Text = dtCurrSalBrkUp.Rows[0]["CONV"].ToString();
            //hdnInitialCurrConv.Value = dtCurrSalBrkUp.Rows[0]["CONV"].ToString();
            //lblCurrCarLease.Text = dtCurrSalBrkUp.Rows[0]["CARLEASE"].ToString();

            //lblCurrAdvBonus.Text = "2000";
            //lblCurrMedicalAllow.Text = dtCurrSalBrkUp.Rows[0]["MED_AMT"].ToString();

            //txtCurrFoodVoucher.Text = dtCurrSalBrkUp.Rows[0]["FOODVOUCHER"].ToString();
            //ddlCurrFoodVoucher.SelectedValue = dtCurrSalBrkUp.Rows[0]["FOODVOUCHER"].ToString();
            //txtCurrSplAllow.Text = dtCurrSalBrkUp.Rows[0]["SPECIAL_PAY"].ToString();
            //lblCurrIncentives.Text = dtCurrSalBrkUp.Rows[0]["INCENTIVES"].ToString();
            //lblCurrGMS.Text = dtCurrSalBrkUp.Rows[0]["GMS"].ToString();
            //lblCurrTotPackage.Text = dtCurrSalBrkUp.Rows[0]["TOTPACKAGE"].ToString();

            //txtCurrLTA.Text = dtCurrSalBrkUp.Rows[0]["LTA"].ToString();
            //txtCurrMed.Text = dtCurrSalBrkUp.Rows[0]["MED"].ToString();
            //lblCurrExGratia.Text = dtCurrSalBrkUp.Rows[0]["EXGRATIA"].ToString();
            //lblCurrPF.Text = dtCurrSalBrkUp.Rows[0]["PF"].ToString();
            //lblCurrGratuity.Text = dtCurrSalBrkUp.Rows[0]["GRATUITY"].ToString();
            //lblCurrESI.Text = dtCurrSalBrkUp.Rows[0]["ESI"].ToString();
            //lblCurrCTC.Text = dtCurrSalBrkUp.Rows[0]["APPCTC"].ToString();
            //lblCurrVarPay.Text = dtCurrSalBrkUp.Rows[0]["VARIABLEPAY"].ToString();
            //lblCurrVLSI.Text = dtCurrSalBrkUp.Rows[0]["VLSI"].ToString();
            //txtCurrSupAnnAmt.Text = dtCurrSalBrkUp.Rows[0]["Superannuation"].ToString();

            //ddlSupAnnPer.SelectedValue = Convert.ToString(Math.Round((Convert.ToDouble(txtCurrSupAnnAmt.Text) / Convert.ToDouble(lblCurrBasic.Text) / 12) * 100));

            //txtCurrChildEdu.Text = dtCurrSalBrkUp.Rows[0]["CHILDREN"].ToString();
            //txtCurrDriver.Text = dtCurrSalBrkUp.Rows[0]["DRIVER"].ToString();
            //txtCurrPetrol.Text = dtCurrSalBrkUp.Rows[0]["PETROL"].ToString();
        }
        //private void FillNewSalBrkUpDtls_WD(DataTable dtComponentsAssigned)
        //{
        //    lblCurrCTC.Text = dtEmployeeDetails.Rows[0]["India_Cost_to_Company"].ToString();
        //    lblCurrCTC.Text = string.IsNullOrEmpty(lblCurrCTC.Text) ? "0" : lblCurrCTC.Text;

        //    //hdnWEF.Value = "2016-07-01";
        //    DateTime now = DateTime.Now;
        //    DateTime startDate = new DateTime(now.Year, now.Month, 1);
        //    hdnWEF.Value = startDate.ToString();

        //    foreach (DataRow dr in dtComponentsAssigned.Rows)
        //    {


        //           if (dr["Allowance_Plan_ID"].ToString() == "CP_Bouquet_of_Benefits_(IND)")
        //               txtCurrSplAllow.Text = dr["Allowance_Amount"].ToString();
        //           txtCurrSplAllow.Text = string.IsNullOrEmpty(txtCurrSplAllow.Text) ? "0" : txtCurrSplAllow.Text;

        //                        if (dr["Allowance_Plan_ID"].ToString() == "CP_Provident_Fund_(IND)")
        //                            lblCurrPF.Text = dr["Allowance_Amount"].ToString();
        //                        lblCurrPF.Text = string.IsNullOrEmpty(lblCurrPF.Text) ? "0" : lblCurrPF.Text;



        //                        //if (dr["Allowance_Plan_ID"].ToString() == "CP_Gratuity_(IND)")
        //                        //    lblCurrGratuity.Text = dr["Allowance_Amount"].ToString();
        //                        //lblCurrGratuity.Text = string.IsNullOrEmpty(lblCurrGratuity.Text) ? "0" : lblCurrGratuity.Text;


        //                        if (dr["Allowance_Plan_ID"].ToString() == "Variable Pay")
        //                        {
        //                            lblCurrVarPay.Text = dr["Allowance_Amount"].ToString();
        //                            if (dr["Allowance_Frequency"].ToString() == "Quarterly")
        //                            {
        //                                lblCurrVarPay.Text = Convert.ToString(Convert.ToDouble(lblCurrVarPay.Text) * 4);
        //                            }
        //                        }
        //                        lblCurrVarPay.Text = string.IsNullOrEmpty(lblCurrVarPay.Text) ? "0" : lblCurrVarPay.Text;



        //    }

        //    lblCurrPF.Text = Convert.ToString(Convert.ToDouble(lblCurrPF.Text) * 12);


        //    if (dtComponentsAssignedCalc.Rows.Count > 0)
        //                    {
        //                        foreach (DataRow dr in dtComponentsAssignedCalc.Rows)
        //                        {
        //                            if (dr["INT015_-_Compensation_Plan_Name"].ToString() == "Addl. Basic (IND)")
        //                                lblCurrAddlBasic.Text = dr["Amount"].ToString();
        //                            lblCurrAddlBasic.Text = string.IsNullOrEmpty(lblCurrAddlBasic.Text) ? "0" : lblCurrAddlBasic.Text;

        //                            if (dr["INT015_-_Compensation_Plan_Name"].ToString() == "Advance Bonus (IND)")
        //                                lblCurrAdvBonus.Text = dr["Amount"].ToString();
        //                            lblCurrAdvBonus.Text = string.IsNullOrEmpty(lblCurrAdvBonus.Text) ? "0" : lblCurrAdvBonus.Text;

        //                            if (dr["INT015_-_Compensation_Plan_Name"].ToString() == "Basic Salary (IND)")

        //                                lblCurrBasic.Text = dr["Amount"].ToString();
        //                            lblCurrBasic.Text = string.IsNullOrEmpty(lblCurrBasic.Text) ? "0" : lblCurrBasic.Text;


        //                            if (dr["INT015_-_Compensation_Plan_Name"].ToString() == "Employees' State Insurance (ESI) (IND)")
        //                                lblCurrESI.Text = dr["Amount"].ToString();
        //                            lblCurrESI.Text = string.IsNullOrEmpty(lblCurrESI.Text) ? "0" : lblCurrESI.Text;


        //                            if (dr["INT015_-_Compensation_Plan_Name"].ToString() == "House Rent Allowance (HRA) (IND)")
        //                                lblCurrHRA.Text = dr["Amount"].ToString();
        //                            lblCurrHRA.Text = string.IsNullOrEmpty(lblCurrHRA.Text) ? "0" : lblCurrHRA.Text;

        //            if (dr["INT015_-_Compensation_Plan_Name"].ToString() == "New Gratuity (IND)")
        //                lblCurrGratuity.Text = dr["Amount"].ToString();
        //            lblCurrGratuity.Text = string.IsNullOrEmpty(lblCurrGratuity.Text) ? "0" : lblCurrGratuity.Text;
        //        }

        //                    }
        //    lblCurrGratuity.Text = Convert.ToString(Convert.ToDouble(lblCurrGratuity.Text) * 12);
        //    lblCurrVarPay.Text = "0";
        //    if ((dtVP == null) || (dtVP.Rows.Count == 0))
        //    {

        //    }
        //    else 
        //    //if (dtVP.Rows.Count > 0)
        //    {
        //        foreach (DataRow dr in dtVP.Rows)
        //        {

        //            if (dr["Bonus_Plan_ID"].ToString() == "CP_Variable_Pay")
        //            {
        //                lblCurrVarPay.Text = dr["Bonus_Amount"].ToString();

        //                lblCurrVarPay.Text = Convert.ToString(Convert.ToDouble(lblCurrVarPay.Text) * 1);

        //            }
        //            lblCurrVarPay.Text = string.IsNullOrEmpty(lblVarPay.Text) ? "0" : lblCurrVarPay.Text;

        //        }

        //    }

        //    txtCurrChildEdu.Text = "0";
        //    lblCurrConv.Text = "0";
        //    hdnInitialCurrConv.Value = "0";
        //    txtCurrFoodVoucher.Text = "0";
        //    ddlCurrFoodVoucher.SelectedValue = "0";
        //    txtCurrDriver.Text = "0";
        //    txtCurrLTA.Text = "0";
        //    txtCurrPetrol.Text = "0";
        //   // txtCurrSplAllow.Text = "0";
        //    txtCurrSupAnnAmt.Text = "0";
        //    txtCurrNPSAmt.Text = "0";
        //    lblCurrCarLease.Text = "0";
        //    lblCurrIncentives.Text = "0";
        //    lblCurrVLSI.Text = "0";
        //    txtCurrBBand.Text = "0";
        //    txtCurrBooks.Text = "0";


        //     if (dsTemp.Tables[2].Rows.Count > 0)
        //        {

        //            txtCurrChildEdu.Text = dsTemp.Tables[2].Rows[0]["CHILD"].ToString();
        //            lblCurrConv.Text = dsTemp.Tables[2].Rows[0]["CONV"].ToString();
        //            hdnInitialCurrConv.Value = dsTemp.Tables[2].Rows[0]["CONV"].ToString();
        //            txtCurrFoodVoucher.Text = dsTemp.Tables[2].Rows[0]["FOOD"].ToString();
        //            ddlCurrFoodVoucher.SelectedValue = dsTemp.Tables[2].Rows[0]["FOOD"].ToString();
        //            txtCurrDriver.Text = dsTemp.Tables[2].Rows[0]["DRIVE"].ToString();
        //            txtCurrLTA.Text = dsTemp.Tables[2].Rows[0]["LTA"].ToString();
        //            txtCurrPetrol.Text = dsTemp.Tables[2].Rows[0]["PETRO"].ToString();
        //           // txtCurrSplAllow.Text = "0";
        //            txtCurrSupAnnAmt.Text =Convert.ToString( (Convert.ToDouble(dsTemp.Tables[2].Rows[0]["Superanuation"].ToString())*12));
        //            txtCurrNPSAmt.Text = Convert.ToString((Convert.ToDouble(dsTemp.Tables[2].Rows[0]["NPS"].ToString()) * 12));

        //            if (Convert.ToDouble(txtCurrSupAnnAmt.Text) != 0)
        //            {
        //                double iPerCent = 0;
        //                iPerCent = Math.Round((Convert.ToDouble(txtCurrSupAnnAmt.Text) / 12) * 100 / Convert.ToDouble(lblCurrBasic.Text), 0);
        //                txtCurrSupAnnAmt.Text = Convert.ToString(RupeeRound((Convert.ToDouble(lblCurrBasic.Text)) * iPerCent / 100) * 12);

        //            }


        //            if (Convert.ToDouble(txtCurrNPSAmt.Text) != 0)
        //            {
        //                double iPerCent = 0;
        //                iPerCent = Math.Round((Convert.ToDouble(txtCurrNPSAmt.Text)) * 100 / (Convert.ToDouble(lblCurrBasic.Text) * 12), 0);
        //                txtCurrNPSAmt.Text = Convert.ToString(RupeeRound((Convert.ToDouble(lblCurrBasic.Text) * 12) * iPerCent / 100));

        //            }

        //            lblCurrCarLease.Text = dsTemp.Tables[2].Rows[0]["CAR_LEASE"].ToString();

        //            txtCurrBooks.Text = dsTemp.Tables[2].Rows[0]["BOOKS"].ToString();
        //            txtCurrBBand.Text = dsTemp.Tables[2].Rows[0]["TELEP"].ToString();

        //           // lblChildEdu.Text = dsTemp.Tables[2].Rows[0]["CHILD"].ToString();
        //           // lblConveyance.Text = dsTemp.Tables[2].Rows[0]["CONV"].ToString();
        //           // lblFoodVoucher.Text = dsTemp.Tables[2].Rows[0]["FOOD"].ToString();
        //           // lblDriver.Text = dsTemp.Tables[2].Rows[0]["DRIVE"].ToString();
        //           // lblPetrol.Text = dsTemp.Tables[2].Rows[0]["PETRO"].ToString();
        //           // lblLTA.Text = dsTemp.Tables[2].Rows[0]["LTA"].ToString();



        //           // txtCurrBooks.Text = dsTemp.Tables[2].Rows[0]["BOOKS"].ToString();
        //           // txtCurrBBand.Text = dsTemp.Tables[2].Rows[0]["TELEP"].ToString();
        //           // lblCurrCarLease.Text = dsTemp.Tables[2].Rows[0]["CAR_LEASE"].ToString();
        //           // txtCurrNPSAmt.Text = dsTemp.Tables[2].Rows[0]["NPS"].ToString();
        //           // txtCurrSupAnnAmt.Text = dsTemp.Tables[2].Rows[0]["Superanuation"].ToString();
        //           // txtCurrPetrol.Text = dsTemp.Tables[2].Rows[0]["PETRO"].ToString();
        //           //// txtCurrSplAllow.Text = dsTemp.Tables[2].Rows[0]["BALAN"].ToString();




        //        }

        //     //lblCurrVarPay.Text = "0";
        //    ///


        //     hdn_BoB_WD.Value = "0";

        //     hdn_BoB_WD.Value = txtCurrSplAllow.Text.ToString();

        //      lblMedicalAllow.Text = "0";
        //      lblCurrMedicalAllow.Text = "0";


        //     double dblBoBCom = 0;

        //     dblBoBCom = ( Convert.ToDouble(lblCurrConv.Text)
        //        +  Convert.ToDouble(lblCurrMedicalAllow.Text)
        //        + Convert.ToDouble(txtCurrFoodVoucher.Text) + Convert.ToDouble(txtCurrChildEdu.Text) + Convert.ToDouble(txtCurrDriver.Text) + Convert.ToDouble(txtCurrPetrol.Text)
        //          + Convert.ToDouble(txtCurrBBand.Text) + Convert.ToDouble(txtCurrBooks.Text));

        //    // dblBoBCom = dblBoBCom + Convert.ToDouble(txtCurrSupAnnAmt.Text) + Convert.ToDouble(txtCurrNPSAmt.Text) + Convert.ToDouble(lblCurrCarLease.Text)+Math.Round((Convert.ToDouble(txtCurrLTA.Text)/12),0);
        //     dblBoBCom = dblBoBCom + Math.Round((Convert.ToDouble(txtCurrSupAnnAmt.Text) / 12), 0) + Math.Round((Convert.ToDouble(txtCurrNPSAmt.Text) / 12), 0) + Convert.ToDouble(lblCurrCarLease.Text) + Math.Round((Convert.ToDouble(txtCurrLTA.Text) / 12), 0);

        //     txtCurrSplAllow.Text = Convert.ToString(Convert.ToDouble(txtCurrSplAllow.Text) - dblBoBCom);

        //    ///


        //    //lblCurrCTC.Text = Convert.ToString(Convert.ToDouble(lblCurrCTC.Text) - Convert.ToDouble(lblCurrVarPay.Text));//
        //     lblCurrCTC.Text = Convert.ToString(Convert.ToDouble(lblCurrCTC.Text) );// for WD2.0


        //    lblCurrGMS.Text = Convert.ToString(Convert.ToDouble(lblCurrBasic.Text)+
        //        Convert.ToDouble(lblCurrAddlBasic.Text)
        //        + Convert.ToDouble(lblCurrHRA.Text) + Convert.ToDouble(lblCurrConv.Text)
        //        + Convert.ToDouble(txtCurrSplAllow.Text) + Convert.ToDouble(lblCurrAdvBonus.Text) + Convert.ToDouble(lblCurrMedicalAllow.Text)
        //        + Convert.ToDouble(txtCurrFoodVoucher.Text) + Convert.ToDouble(txtCurrChildEdu.Text) + Convert.ToDouble(txtCurrDriver.Text) + Convert.ToDouble(txtCurrPetrol.Text)
        //          + Convert.ToDouble(txtCurrBBand.Text) + Convert.ToDouble(txtCurrBooks.Text));
        //    lblCurrTotPackage.Text = Convert.ToString(Convert.ToDouble(lblCurrCTC.Text) + Convert.ToDouble(lblCurrVarPay.Text)); //Total Package

        //    //hdnWEF.Value = dtCurrSalBrkUp.Rows[0]["REVIEW_DATE"].ToString();
        //    //lblCurrBasic.Text = dtCurrSalBrkUp.Rows[0]["BASIC"].ToString();
        //    //lblCurrHRA.Text = dtCurrSalBrkUp.Rows[0]["HRA"].ToString();
        //    //lblCurrConv.Text = dtCurrSalBrkUp.Rows[0]["CONV"].ToString();
        //    //hdnInitialCurrConv.Value = dtCurrSalBrkUp.Rows[0]["CONV"].ToString();
        //    //lblCurrCarLease.Text = dtCurrSalBrkUp.Rows[0]["CARLEASE"].ToString();

        //    //lblCurrAdvBonus.Text = "2000";
        //    //lblCurrMedicalAllow.Text = dtCurrSalBrkUp.Rows[0]["MED_AMT"].ToString();

        //    //txtCurrFoodVoucher.Text = dtCurrSalBrkUp.Rows[0]["FOODVOUCHER"].ToString();
        //    //ddlCurrFoodVoucher.SelectedValue = dtCurrSalBrkUp.Rows[0]["FOODVOUCHER"].ToString();
        //    //txtCurrSplAllow.Text = dtCurrSalBrkUp.Rows[0]["SPECIAL_PAY"].ToString();
        //    //lblCurrIncentives.Text = dtCurrSalBrkUp.Rows[0]["INCENTIVES"].ToString();
        //    //lblCurrGMS.Text = dtCurrSalBrkUp.Rows[0]["GMS"].ToString();
        //    //lblCurrTotPackage.Text = dtCurrSalBrkUp.Rows[0]["TOTPACKAGE"].ToString();

        //    //txtCurrLTA.Text = dtCurrSalBrkUp.Rows[0]["LTA"].ToString();
        //    //txtCurrMed.Text = dtCurrSalBrkUp.Rows[0]["MED"].ToString();
        //    //lblCurrExGratia.Text = dtCurrSalBrkUp.Rows[0]["EXGRATIA"].ToString();
        //    //lblCurrPF.Text = dtCurrSalBrkUp.Rows[0]["PF"].ToString();
        //    //lblCurrGratuity.Text = dtCurrSalBrkUp.Rows[0]["GRATUITY"].ToString();
        //    //lblCurrESI.Text = dtCurrSalBrkUp.Rows[0]["ESI"].ToString();
        //    //lblCurrCTC.Text = dtCurrSalBrkUp.Rows[0]["APPCTC"].ToString();
        //    //lblCurrVarPay.Text = dtCurrSalBrkUp.Rows[0]["VARIABLEPAY"].ToString();
        //    //lblCurrVLSI.Text = dtCurrSalBrkUp.Rows[0]["VLSI"].ToString();
        //    //txtCurrSupAnnAmt.Text = dtCurrSalBrkUp.Rows[0]["Superannuation"].ToString();

        //    //ddlSupAnnPer.SelectedValue = Convert.ToString(Math.Round((Convert.ToDouble(txtCurrSupAnnAmt.Text) / Convert.ToDouble(lblCurrBasic.Text) / 12) * 100));

        //    //txtCurrChildEdu.Text = dtCurrSalBrkUp.Rows[0]["CHILDREN"].ToString();
        //    //txtCurrDriver.Text = dtCurrSalBrkUp.Rows[0]["DRIVER"].ToString();
        //    //txtCurrPetrol.Text = dtCurrSalBrkUp.Rows[0]["PETROL"].ToString();
        //}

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

        public void CalSpecialPay()
        {
            txtCurrSplAllow.BackColor = System.Drawing.Color.Aqua;
            lblCurrGMS.BackColor = System.Drawing.Color.Aqua;
            lblCurrCTC.BackColor = System.Drawing.Color.Aqua;
            lblCurrTotPackage.BackColor = System.Drawing.Color.Aqua;


            if (txtCurrBBand.Text == "" || txtCurrBBand.Text == string.Empty || txtCurrBBand.Text == null)
                txtCurrBBand.Text = "0";
            if (txtCurrBooks.Text == "" || txtCurrBooks.Text == string.Empty || txtCurrBooks.Text == null)
                txtCurrBooks.Text = "0";

            double dVal1, dVal2;

            newCTC = Convert.ToDouble(lblCTC.Text);

            //to Re-assigning currHRA after calculations
            string currHRA = lblHRA.Text;

            if (chkAddlHRA.Checked)
            {
                lblCurrHRA.Text = Convert.ToString(Convert.ToDouble(lblHRA.Text) + Convert.ToDouble(txtCurrAddlHRA.Text));
            }

            //Included Car Lease for deduction from mBA -- By Kiran
            //Included Advance Bonus, Medical Allowance -- By Kiran
            dVal1 = Convert.ToDouble(lblBasic.Text) + Convert.ToDouble(lbladd_basic.Text) + Convert.ToDouble(lblHRA.Text) + Convert.ToDouble(lblCurrConv.Text) + Convert.ToDouble(txtCurrFoodVoucher.Text) +
                Convert.ToDouble(lblCurrCarLease.Text) + Convert.ToDouble(txtCurrDriver.Text) + Convert.ToDouble(txtCurrPetrol.Text) + Convert.ToDouble(txtCurrChildEdu.Text) +
                Convert.ToDouble(lblSplAllow.Text) + Convert.ToDouble(lblAdvBonus.Text) + Convert.ToDouble(lblMedicalAllow.Text)
                + Convert.ToDouble(txtCurrBBand.Text) + Convert.ToDouble(txtCurrBooks.Text) + Convert.ToDouble(txtCurrEntertain.Text);

            //For Non ESI cases
            if (Convert.ToDouble(lblESI.Text) == 0)
            {
                dVal1 = (Convert.ToDouble(lblBasic.Text) + Convert.ToDouble(lbladd_basic.Text) + Convert.ToDouble(lblHRA.Text) + Convert.ToDouble(lblCurrConv.Text) + Convert.ToDouble(txtCurrFoodVoucher.Text)
                            + Convert.ToDouble(lblCurrCarLease.Text)
                         + Convert.ToDouble(txtCurrDriver.Text) + Convert.ToDouble(txtCurrPetrol.Text) + Convert.ToDouble(txtCurrChildEdu.Text)
                         + Convert.ToDouble(lblAdvBonus.Text) + Convert.ToDouble(lblMedicalAllow.Text) + Convert.ToDouble(txtCurrEntertain.Text)
                         + Convert.ToDouble(txtCurrBBand.Text) + Convert.ToDouble(txtCurrBooks.Text)) * 12;


                dVal2 = (Convert.ToDouble(txtCurrLTA.Text) + Convert.ToDouble(txtCurrMed.Text) + Convert.ToDouble(lblPF.Text)) +
                        Convert.ToDouble(lblGratuity.Text) + Convert.ToDouble(string.IsNullOrEmpty(lblIncentives.Text) ? "0" : lblIncentives.Text) + Convert.ToDouble(txtCurrSupAnnAmt.Text) + Convert.ToDouble(txtCurrNPSAmt.Text);

                //txtCurrSplAllow.Text = RoundTo5((newCTC - (dVal1 + dVal2)) / 12);
                txtCurrSplAllow.Text = Convert.ToString(Math.Round(((newCTC - (dVal1 + dVal2)) / 12), 2));

                dVal1 = (Convert.ToDouble(lblBasic.Text) + Convert.ToDouble(lbladd_basic.Text) + Convert.ToDouble(lblHRA.Text) + Convert.ToDouble(lblCurrConv.Text) + Convert.ToDouble(txtCurrFoodVoucher.Text) + Convert.ToDouble(lblCurrCarLease.Text)
                         + Convert.ToDouble(txtCurrDriver.Text) + Convert.ToDouble(txtCurrPetrol.Text) + Convert.ToDouble(txtCurrChildEdu.Text) +
                         Convert.ToDouble(lblAdvBonus.Text) + Convert.ToDouble(lblMedicalAllow.Text) + Convert.ToDouble(txtCurrSplAllow.Text)
                         + Convert.ToDouble(txtCurrBBand.Text) + Convert.ToDouble(txtCurrBooks.Text) + Convert.ToDouble(txtCurrEntertain.Text));

                lblCurrGMS.Text = Convert.ToString(Math.Round(dVal1, 2));

                lblCurrESI.Text = "0";
                lblCurrCTC.Text = Convert.ToString(dVal1 * 12 + dVal2);
            }
            //For ESI cases

            if (Convert.ToDouble(lblESI.Text) != 0)

            {
                dVal1 = (Convert.ToDouble(lblBasic.Text) + Convert.ToDouble(lbladd_basic.Text) + Convert.ToDouble(lblHRA.Text) + Convert.ToDouble(lblCurrConv.Text) + Convert.ToDouble(txtCurrFoodVoucher.Text) + Convert.ToDouble(lblAdvBonus.Text) + Convert.ToDouble(lblMedicalAllow.Text)
                        + Convert.ToDouble(txtCurrDriver.Text) + Convert.ToDouble(txtCurrPetrol.Text) + Convert.ToDouble(txtCurrChildEdu.Text)
                        + Convert.ToDouble(txtCurrBBand.Text) + Convert.ToDouble(txtCurrBooks.Text)) * 12;

                dVal2 = (Convert.ToDouble(txtCurrLTA.Text) + Convert.ToDouble(txtCurrMed.Text) + Convert.ToDouble(lblPF.Text)) +
                        Convert.ToDouble(lblGratuity.Text) + Convert.ToDouble(string.IsNullOrEmpty(lblIncentives.Text) ? "0" : lblIncentives.Text) + Convert.ToDouble(txtCurrSupAnnAmt.Text) + Convert.ToDouble(txtCurrNPSAmt.Text);

                txtCurrSplAllow.Text = Convert.ToString((newCTC - (dVal1 + dVal2)) / 12);

                lblCurrGMS.Text = Convert.ToString(Convert.ToDouble(lblBasic.Text) + Convert.ToDouble(lbladd_basic.Text) + Convert.ToDouble(lblHRA.Text) + Convert.ToDouble(lblCurrConv.Text) +
                    Convert.ToDouble(txtCurrFoodVoucher.Text) + Convert.ToDouble(lblAdvBonus.Text) + Convert.ToDouble(lblMedicalAllow.Text)
                                     + Convert.ToDouble(txtCurrSplAllow.Text));

                lblCurrESI.Text = Convert.ToString(Math.Round(Convert.ToDouble(lblCurrGMS.Text) * 4.75 / 100, 0));

                double dOldESI, dOldSPay;
                dOldESI = Convert.ToDouble(lblCurrESI.Text);
                dOldSPay = Convert.ToDouble(txtCurrSplAllow.Text);

                txtCurrSplAllow.Text = Convert.ToString(dOldSPay - dOldESI);

                lblCurrGMS.Text = Convert.ToString(Convert.ToDouble(lblBasic.Text) + Convert.ToDouble(lbladd_basic.Text) + Convert.ToDouble(lblHRA.Text) + Convert.ToDouble(lblCurrConv.Text) + Convert.ToDouble(txtCurrFoodVoucher.Text) + Convert.ToDouble(lblAdvBonus.Text) + Convert.ToDouble(lblMedicalAllow.Text)
                                 + Convert.ToDouble(txtCurrSplAllow.Text));

                lblCurrESI.Text = Convert.ToString(Math.Round(Convert.ToDouble(lblCurrGMS.Text) * 4.75 / 100, 0) * 12);


                dVal2 = (Convert.ToDouble(txtCurrLTA.Text) + Convert.ToDouble(txtCurrMed.Text) + //Convert.ToDouble(lblCurrAdvBonus.Text) +
                        Convert.ToDouble(lblPF.Text)) + Convert.ToDouble(lblGratuity.Text) + Convert.ToDouble(string.IsNullOrEmpty(lblIncentives.Text) ? "0" : lblIncentives.Text)
                        + Convert.ToDouble(lblESI.Text) + Convert.ToDouble(txtCurrSupAnnAmt.Text) + Convert.ToDouble(txtCurrNPSAmt.Text);

                txtCurrSplAllow.Text = RoundTo5((newCTC - (dVal1 + dVal2)) / 12);

                lblCurrGMS.Text = Convert.ToString(Convert.ToDouble(lblBasic.Text) + Convert.ToDouble(lbladd_basic.Text) + Convert.ToDouble(lblHRA.Text) + Convert.ToDouble(lblCurrConv.Text) + Convert.ToDouble(txtCurrFoodVoucher.Text) + Convert.ToDouble(lblAdvBonus.Text) + Convert.ToDouble(lblMedicalAllow.Text)
                                 + Convert.ToDouble(txtCurrSplAllow.Text));

                lblCurrESI.Text = Convert.ToString(Math.Round(Convert.ToDouble(lblCurrGMS.Text) * 4.75 / 100, 0) * 12);


                dVal2 = (Convert.ToDouble(txtCurrLTA.Text) + Convert.ToDouble(txtCurrMed.Text) + //Convert.ToDouble(lblCurrAdvBonus.Text) +
                        Convert.ToDouble(lblPF.Text)) + Convert.ToDouble(lblGratuity.Text) + Convert.ToDouble(string.IsNullOrEmpty(lblIncentives.Text) ? "0" : lblIncentives.Text) +
                        Convert.ToDouble(lblESI.Text) + Convert.ToDouble(txtCurrSupAnnAmt.Text) + Convert.ToDouble(txtCurrNPSAmt.Text);

                txtCurrSplAllow.Text = RoundTo5((newCTC - (dVal1 + dVal2)) / 12);
                lblCurrGMS.Text = Convert.ToString(Convert.ToDouble(lblBasic.Text) + Convert.ToDouble(lbladd_basic.Text) + Convert.ToDouble(lblHRA.Text) + Convert.ToDouble(lblCurrConv.Text) + Convert.ToDouble(txtCurrFoodVoucher.Text) +
                                  Convert.ToDouble(txtCurrSplAllow.Text) + Convert.ToDouble(lblCurrAdvBonus.Text) + Convert.ToDouble(lblMedicalAllow.Text));
                lblCurrESI.Text = Convert.ToString(Math.Round(Convert.ToDouble(lblCurrGMS.Text) * 4.75 / 100, 0) * 12);

                dVal2 = (Convert.ToDouble(txtCurrLTA.Text) + Convert.ToDouble(txtCurrMed.Text) + Convert.ToDouble(lblPF.Text)) +
                        Convert.ToDouble(lblGratuity.Text) + Convert.ToDouble(string.IsNullOrEmpty(lblIncentives.Text) ? "0" : lblIncentives.Text) +

                        Convert.ToDouble(lblESI.Text) + Convert.ToDouble(txtCurrSupAnnAmt.Text) + Convert.ToDouble(txtCurrNPSAmt.Text);

                dVal2 = dVal1 + Convert.ToDouble(lblSplAllow.Text) * 12 + dVal2;

                if (Convert.ToDouble(txtCurrSplAllow.Text) < 0)
                {
                    double dbSplAllow = Math.Abs(Convert.ToDouble(txtCurrSplAllow.Text));
                    txtCurrSplAllow.Text = "0";

                    double dbGMS = Convert.ToDouble(lblCurrGMS.Text) + dbSplAllow;
                    lblCurrGMS.Text = dbGMS.ToString();
                }

            }

            //Re-assigning currHRA
            lblCurrHRA.Text = currHRA;
            lblCurrTotPackage.Text = Convert.ToString(Convert.ToDouble(lblCTC.Text) + Convert.ToDouble(lblVarPay.Text) + Convert.ToDouble(string.IsNullOrEmpty(lblVLSI.Text) ? "0" : lblVLSI.Text));


        }
        //public void CalSpecialPay()
        //{
        //    txtCurrSplAllow.BackColor = System.Drawing.Color.Aqua;
        //    lblCurrGMS.BackColor = System.Drawing.Color.Aqua;
        //    lblCurrCTC.BackColor = System.Drawing.Color.Aqua;
        //    lblCurrTotPackage.BackColor = System.Drawing.Color.Aqua;


        //    if (txtCurrBBand.Text == "" || txtCurrBBand.Text == string.Empty || txtCurrBBand.Text == null)
        //        txtCurrBBand.Text = "0";
        //    if (txtCurrBooks.Text == "" || txtCurrBooks.Text == string.Empty || txtCurrBooks.Text == null)
        //        txtCurrBooks.Text = "0";

        //    double dVal1, dVal2;

        //    newCTC = Convert.ToDouble(lblCTC.Text);

        //    //to Re-assigning currHRA after calculations
        //    string currHRA = lblCurrHRA.Text;

        //    if (chkAddlHRA.Checked)
        //    {
        //        lblCurrHRA.Text = Convert.ToString(Convert.ToDouble(lblCurrHRA.Text) + Convert.ToDouble(txtCurrAddlHRA.Text));
        //    }

        //    //Included Car Lease for deduction from mBA -- By Kiran
        //    //Included Advance Bonus, Medical Allowance -- By Kiran
        //    dVal1 = Convert.ToDouble(lblCurrBasic.Text) + Convert.ToDouble(lblCurrAddlBasic.Text) + Convert.ToDouble(lblCurrHRA.Text) + Convert.ToDouble(lblCurrConv.Text) + Convert.ToDouble(txtCurrFoodVoucher.Text) +
        //        Convert.ToDouble(lblCurrCarLease.Text) + Convert.ToDouble(txtCurrDriver.Text) + Convert.ToDouble(txtCurrPetrol.Text) + Convert.ToDouble(txtCurrChildEdu.Text) +
        //        Convert.ToDouble(txtCurrSplAllow.Text) + Convert.ToDouble(lblCurrAdvBonus.Text) + Convert.ToDouble(lblCurrMedicalAllow.Text)
        //        + Convert.ToDouble(txtCurrBBand.Text) + Convert.ToDouble(txtCurrBooks.Text);

        //    //For Non ESI cases
        //    if (Convert.ToDouble(lblESI.Text) == 0)
        //    {
        //        dVal1 = (Convert.ToDouble(lblCurrBasic.Text) + Convert.ToDouble(lblCurrAddlBasic.Text) + Convert.ToDouble(lblCurrHRA.Text) + Convert.ToDouble(lblCurrConv.Text) + Convert.ToDouble(txtCurrFoodVoucher.Text)
        //                    + Convert.ToDouble(lblCurrCarLease.Text)
        //                 + Convert.ToDouble(txtCurrDriver.Text) + Convert.ToDouble(txtCurrPetrol.Text) + Convert.ToDouble(txtCurrChildEdu.Text)
        //                 + Convert.ToDouble(lblCurrAdvBonus.Text) + Convert.ToDouble(lblCurrMedicalAllow.Text)
        //                 + Convert.ToDouble(txtCurrBBand.Text) + Convert.ToDouble(txtCurrBooks.Text)) * 12;


        //        dVal2 = (Convert.ToDouble(txtCurrLTA.Text) + Convert.ToDouble(txtCurrMed.Text) + Convert.ToDouble(lblCurrPF.Text)) +
        //                Convert.ToDouble(lblCurrGratuity.Text) + Convert.ToDouble(lblCurrIncentives.Text) + Convert.ToDouble(txtCurrSupAnnAmt.Text) + Convert.ToDouble(txtCurrNPSAmt.Text);

        //        //txtCurrSplAllow.Text = RoundTo5((newCTC - (dVal1 + dVal2)) / 12);
        //        txtCurrSplAllow.Text = Convert.ToString(Math.Round(((newCTC - (dVal1 + dVal2)) / 12), 2));

        //        dVal1 = (Convert.ToDouble(lblCurrBasic.Text) + Convert.ToDouble(lblCurrAddlBasic.Text) + Convert.ToDouble(lblCurrHRA.Text) + Convert.ToDouble(lblCurrConv.Text) + Convert.ToDouble(txtCurrFoodVoucher.Text) + Convert.ToDouble(lblCurrCarLease.Text)
        //                 + Convert.ToDouble(txtCurrDriver.Text) + Convert.ToDouble(txtCurrPetrol.Text) + Convert.ToDouble(txtCurrChildEdu.Text) +
        //                 Convert.ToDouble(lblCurrAdvBonus.Text) + Convert.ToDouble(lblCurrMedicalAllow.Text) + Convert.ToDouble(txtCurrSplAllow.Text)
        //                 + Convert.ToDouble(txtCurrBBand.Text) + Convert.ToDouble(txtCurrBooks.Text));

        //        lblCurrGMS.Text = Convert.ToString(Math.Round(dVal1, 2));

        //        lblCurrESI.Text = "0";
        //        lblCurrCTC.Text = Convert.ToString(dVal1 * 12 + dVal2);
        //    }
        //    //For ESI cases

        //    if (Convert.ToDouble(lblESI.Text) != 0)

        //    {
        //        dVal1 = (Convert.ToDouble(lblCurrBasic.Text) + Convert.ToDouble(lblCurrAddlBasic.Text) + Convert.ToDouble(lblCurrHRA.Text) + Convert.ToDouble(lblCurrConv.Text) + Convert.ToDouble(txtCurrFoodVoucher.Text) + Convert.ToDouble(lblCurrAdvBonus.Text) + Convert.ToDouble(lblCurrMedicalAllow.Text)
        //                + Convert.ToDouble(txtCurrDriver.Text) + Convert.ToDouble(txtCurrPetrol.Text) + Convert.ToDouble(txtCurrChildEdu.Text)
        //                + Convert.ToDouble(txtCurrBBand.Text) + Convert.ToDouble(txtCurrBooks.Text)) * 12;

        //        dVal2 = (Convert.ToDouble(txtCurrLTA.Text) + Convert.ToDouble(txtCurrMed.Text) + Convert.ToDouble(lblCurrPF.Text)) +
        //                Convert.ToDouble(lblCurrGratuity.Text) + Convert.ToDouble(lblCurrIncentives.Text) + Convert.ToDouble(txtCurrSupAnnAmt.Text) + Convert.ToDouble(txtCurrNPSAmt.Text);

        //        txtCurrSplAllow.Text = Convert.ToString((newCTC - (dVal1 + dVal2)) / 12);

        //        lblCurrGMS.Text = Convert.ToString(Convert.ToDouble(lblCurrBasic.Text) + Convert.ToDouble(lblCurrAddlBasic.Text) + Convert.ToDouble(lblCurrHRA.Text) + Convert.ToDouble(lblCurrConv.Text) +
        //            Convert.ToDouble(txtCurrFoodVoucher.Text) + Convert.ToDouble(lblCurrAdvBonus.Text) + Convert.ToDouble(lblCurrMedicalAllow.Text)
        //                             + Convert.ToDouble(txtCurrSplAllow.Text));

        //        lblCurrESI.Text = Convert.ToString(Math.Round(Convert.ToDouble(lblCurrGMS.Text) * 4.75 / 100, 0));

        //        double dOldESI, dOldSPay;
        //        dOldESI = Convert.ToDouble(lblCurrESI.Text);
        //        dOldSPay = Convert.ToDouble(txtCurrSplAllow.Text);

        //        txtCurrSplAllow.Text = Convert.ToString(dOldSPay - dOldESI);

        //        lblCurrGMS.Text = Convert.ToString(Convert.ToDouble(lblCurrBasic.Text) + Convert.ToDouble(lblCurrAddlBasic.Text) + Convert.ToDouble(lblCurrHRA.Text) + Convert.ToDouble(lblCurrConv.Text) + Convert.ToDouble(txtCurrFoodVoucher.Text) + Convert.ToDouble(lblCurrAdvBonus.Text) + Convert.ToDouble(lblCurrMedicalAllow.Text)
        //                         + Convert.ToDouble(txtCurrSplAllow.Text));

        //        lblCurrESI.Text = Convert.ToString(Math.Round(Convert.ToDouble(lblCurrGMS.Text) * 4.75 / 100, 0) * 12);


        //        dVal2 = (Convert.ToDouble(txtCurrLTA.Text) + Convert.ToDouble(txtCurrMed.Text) + //Convert.ToDouble(lblCurrAdvBonus.Text) +
        //                Convert.ToDouble(lblCurrPF.Text)) + Convert.ToDouble(lblCurrGratuity.Text) + Convert.ToDouble(lblCurrIncentives.Text)
        //                + Convert.ToDouble(lblCurrESI.Text) + Convert.ToDouble(txtCurrSupAnnAmt.Text) + Convert.ToDouble(txtCurrNPSAmt.Text);

        //        txtCurrSplAllow.Text = RoundTo5((newCTC - (dVal1 + dVal2)) / 12);

        //        lblCurrGMS.Text = Convert.ToString(Convert.ToDouble(lblCurrBasic.Text) + Convert.ToDouble(lblCurrAddlBasic.Text) + Convert.ToDouble(lblCurrHRA.Text) + Convert.ToDouble(lblCurrConv.Text) + Convert.ToDouble(txtCurrFoodVoucher.Text) + Convert.ToDouble(lblCurrAdvBonus.Text) + Convert.ToDouble(lblCurrMedicalAllow.Text)
        //                         + Convert.ToDouble(txtCurrSplAllow.Text));

        //        lblCurrESI.Text = Convert.ToString(Math.Round(Convert.ToDouble(lblCurrGMS.Text) * 4.75 / 100, 0) * 12);


        //        dVal2 = (Convert.ToDouble(txtCurrLTA.Text) + Convert.ToDouble(txtCurrMed.Text) + //Convert.ToDouble(lblCurrAdvBonus.Text) +
        //                Convert.ToDouble(lblCurrPF.Text)) + Convert.ToDouble(lblCurrGratuity.Text) + Convert.ToDouble(lblCurrIncentives.Text) +
        //                Convert.ToDouble(lblCurrESI.Text) + Convert.ToDouble(txtCurrSupAnnAmt.Text) + Convert.ToDouble(txtCurrNPSAmt.Text);

        //        txtCurrSplAllow.Text = RoundTo5((newCTC - (dVal1 + dVal2)) / 12);
        //        lblCurrGMS.Text = Convert.ToString(Convert.ToDouble(lblCurrBasic.Text) + Convert.ToDouble(lblCurrAddlBasic.Text) + Convert.ToDouble(lblCurrHRA.Text) + Convert.ToDouble(lblCurrConv.Text) + Convert.ToDouble(txtCurrFoodVoucher.Text) +
        //                          Convert.ToDouble(txtCurrSplAllow.Text) + Convert.ToDouble(lblCurrAdvBonus.Text) + Convert.ToDouble(lblCurrMedicalAllow.Text));
        //        lblCurrESI.Text = Convert.ToString(Math.Round(Convert.ToDouble(lblCurrGMS.Text) * 4.75 / 100, 0) * 12);

        //        dVal2 = (Convert.ToDouble(txtCurrLTA.Text) + Convert.ToDouble(txtCurrMed.Text) + Convert.ToDouble(lblCurrPF.Text)) +
        //                Convert.ToDouble(lblCurrGratuity.Text) + Convert.ToDouble(lblCurrIncentives.Text) +

        //                Convert.ToDouble(lblCurrESI.Text) + Convert.ToDouble(txtCurrSupAnnAmt.Text) + Convert.ToDouble(txtCurrNPSAmt.Text);

        //        dVal2 = dVal1 + Convert.ToDouble(txtCurrSplAllow.Text) * 12 + dVal2;

        //        if (Convert.ToDouble(txtCurrSplAllow.Text) < 0)
        //        {
        //            double dbSplAllow = Math.Abs(Convert.ToDouble(txtCurrSplAllow.Text));
        //            txtCurrSplAllow.Text = "0";

        //            double dbGMS = Convert.ToDouble(lblCurrGMS.Text) + dbSplAllow;
        //            lblCurrGMS.Text = dbGMS.ToString();
        //        }

        //    }

        //    //Re-assigning currHRA
        //    lblCurrHRA.Text = currHRA;
        //    lblCurrTotPackage.Text = Convert.ToString(Convert.ToDouble(lblCurrCTC.Text) + Convert.ToDouble(lblCurrVarPay.Text) + Convert.ToDouble(lblCurrVLSI.Text));


        //}

        private bool ValidateMaxEligibilities()
        {
            bool blnIsValid = true;

            #region SET ALLOWANCE TO ZERO WHEN EMPTY AND CLICKED ON SAVE/SUBMIT
            if (txtCurrFoodVoucher.Text.Trim() == string.Empty)
            {
                txtCurrFoodVoucher.Text = "0";
            }
            if (txtCurrMed.Text.Trim() == string.Empty)
            {
                txtCurrMed.Text = "0";
            }
            if (txtCurrLTA.Text.Trim() == string.Empty)
            {
                txtCurrLTA.Text = "0";
            }
            if (txtCurrDriver.Text.Trim() == string.Empty)
            {
                txtCurrDriver.Text = "0";
            }
            if (txtCurrPetrol.Text.Trim() == string.Empty || txtCurrPetrol.Text.Trim() == "0")
            {
                txtCurrPetrol.Text = "0";
                //lblCurrConv.Text = "800";
                if (Convert.ToDecimal(lblCTC.Text) > 175000)
                { lblCurrConv.Text = "2500"; }
                else
                { lblCurrConv.Text = "1600"; }
                txtCurrDriver.Text = "0";
                txtCurrDriver.Enabled = false;
            }
            else
            {
                lblCurrConv.Text = "0";
                txtCurrDriver.Enabled = true;
            }

            //if (  (hdnAscBand.Value == "Band C") )  
            if ((hdnAscBand.Value == "Band C") && (lblCurrCarLease.Text.Trim() != "0" && lblCurrCarLease.Text.Trim() != "0.00"))
            {
                txtCurrDriver.Text = "0";
                txtCurrDriver.Enabled = true;

            }

            if (txtCurrEntertain.Text.Trim() == string.Empty)
            {
                txtCurrEntertain.Text = "0";
            }
            #endregion

            CalSpecialPay();

            #region FOOD VOUCHER VALIDATION CHECK
            if (Convert.ToInt32(txtCurrFoodVoucher.Text) > Convert.ToInt32(hdnFVMaxEligibility.Value))
            {
                ScriptManager.RegisterStartupScript(UpdatePanel1, UpdatePanel1.GetType(), "AlertMsg", "alert('Food Voucher Allowance cannot exceed Max. Eligibility Amount.');", true);
                txtCurrFoodVoucher.Text = "0";
                CalSpecialPay();
                ScriptManager1.SetFocus(txtCurrFoodVoucher);
                blnIsValid = false;
            }

            //if ((Convert.ToInt32(txtCurrFoodVoucher.Text) % 500) != 0)
            //{
            //    ScriptManager.RegisterStartupScript(UpdatePanel1, UpdatePanel1.GetType(), "AlertMsg", "alert('Food Voucher Allowance must be multiples of 500.');", true);
            //    txtCurrFoodVoucher.Text = "0";
            //    CalSpecialPay();
            //    ScriptManager1.SetFocus(txtCurrFoodVoucher);            
            //    blnIsValid = false;
            //}
            #endregion

            #region MEDICAL ALLOWANCE VALIDATION CHECK
            if (Convert.ToInt32(txtCurrMed.Text) > Convert.ToInt32(lblMedMaxEligibility.Text))
            {
                ScriptManager.RegisterStartupScript(UpdatePanel1, UpdatePanel1.GetType(), "AlertMsg", "alert('Medical Allowance cannot exceed Max. Eligibility Amount.');", true);
                txtCurrMed.Text = "0";
                CalSpecialPay();
                ScriptManager1.SetFocus(txtCurrMed);
                blnIsValid = false;
            }

            if ((Convert.ToInt32(txtCurrMed.Text) % 3000) != 0)
            {
                ScriptManager.RegisterStartupScript(UpdatePanel1, UpdatePanel1.GetType(), "AlertMsg", "alert('Medical Allowance must be multiples of 3000.');", true);
                txtCurrMed.Text = "0";
                CalSpecialPay();
                ScriptManager1.SetFocus(txtCurrMed);
                blnIsValid = false;
            }
            #endregion

            #region LTA ALLOWANCE VALIDATION CHECK
            if (Convert.ToInt32(txtCurrLTA.Text) > Convert.ToInt32(lblLTAMaxEligibility.Text))
            {
                ScriptManager.RegisterStartupScript(UpdatePanel1, UpdatePanel1.GetType(), "AlertMsg", "alert('LTA cannot exceed Max. Eligibility Amount.');", true);
                txtCurrLTA.Text = "0";
                CalSpecialPay();
                ScriptManager1.SetFocus(txtCurrLTA);
                blnIsValid = false;
            }

            if ((Convert.ToInt32(txtCurrLTA.Text) % 5000) != 0)
            {
                ScriptManager.RegisterStartupScript(UpdatePanel1, UpdatePanel1.GetType(), "AlertMsg", "alert('LTA must be multiples of 5000.');", true);
                txtCurrLTA.Text = "0";
                CalSpecialPay();
                ScriptManager1.SetFocus(txtCurrLTA);
                blnIsValid = false;
            }
            #endregion



            //if (Convert.ToInt16(hdnAscLevel.Value) >= 6)
            if (hdnAscBand.Value == "Band C" || hdnAscBand.Value == "Band D" || hdnAscBand.Value == "Band E" || hdnAscBand.Value == "Band F" || hdnAscBand.Value == "Band G" || hdnAscBand.Value == "Band H" || hdnAscBand.Value == "Band I")
            {
                #region CHILD EDUCATION ALLOWANCE VALIDATION CHECK
                if (Convert.ToInt32(txtCurrChildEdu.Text) > Convert.ToInt32(hdnChildEduMaxElig.Value))
                {
                    ScriptManager.RegisterStartupScript(UpdatePanel1, UpdatePanel1.GetType(), "AlertMsg", "alert('Children Education Allowance cannot exceed Max. Eligibility Amount.');", true);
                    txtCurrChildEdu.Text = "0";
                    CalSpecialPay();
                    ScriptManager1.SetFocus(txtCurrChildEdu);
                    blnIsValid = false;
                }

                if ((Convert.ToInt32(txtCurrChildEdu.Text) % 100) != 0)
                {
                    ScriptManager.RegisterStartupScript(UpdatePanel1, UpdatePanel1.GetType(), "AlertMsg", "alert('Children Education Allowance must be multiples of 100.');", true);
                    txtCurrChildEdu.Text = "0";
                    CalSpecialPay();
                    ScriptManager1.SetFocus(txtCurrChildEdu);
                    blnIsValid = false;
                }
                #endregion
            }


            //if (lblCurrCarLease.Text.Trim() != "0" && (txtCurrPetrol.Text=="0" || txtCurrPetrol.Text == ""))

            //{
            //    ScriptManager.RegisterStartupScript(UpdatePanel1, UpdatePanel1.GetType(), "AlertMsg",
            //                         "alert('Petrol Allowance must be multiples of 1000s.');", true);
            //    CalSpecialPay();
            //    ScriptManager1.SetFocus(txtCurrPetrol);
            //    blnIsValid = false;
            //}

            //if ((Convert.ToInt32(txtCurrPetrol.Text) % 1800) != 0)
            if (((Convert.ToInt32(txtCurrPetrol.Text) % 1000) != 0) && (lblCurrCarLease.Text.Trim() != "0" && lblCurrCarLease.Text.Trim() != "0.00"))
            {
                ScriptManager.RegisterStartupScript(UpdatePanel1, UpdatePanel1.GetType(), "AlertMsg",
                                                    "alert('Petrol Allowance must be multiples of 1000s.');", true);
                // txtCurrPetrol.Text = "0";
                //lblCurrConv.Text = "800";
                //if (Convert.ToDecimal(lblCTC.Text) > 175000)
                //{ lblCurrConv.Text = "2500"; }
                //else
                //{ lblCurrConv.Text = "1600"; }
                //txtCurrDriver.Text = "0";
                // txtCurrDriver.Enabled = false;
                CalSpecialPay();
                ScriptManager1.SetFocus(txtCurrPetrol);
                blnIsValid = false;
            }

            //if (Convert.ToInt16(hdnAscLevel.Value) >= 8)
            if (hdnAscBand.Value == "Band C" || hdnAscBand.Value == "Band D" || hdnAscBand.Value == "Band E" || hdnAscBand.Value == "Band F" || hdnAscBand.Value == "Band G" || hdnAscBand.Value == "Band H" || hdnAscBand.Value == "Band I")
            {
                #region DRIVER ALLOWANCE VALIDATION CHECK
                //if (Convert.ToInt32(txtCurrDriver.Text) > Convert.ToInt32(lblDriverMaxEligibility.Text))
                if ((Convert.ToInt32(txtCurrDriver.Text) > Convert.ToInt32(lblDriverMaxEligibility.Text)) && lblCurrCarLease.Text.Trim() == "0")
                {
                    ScriptManager.RegisterStartupScript(UpdatePanel1, UpdatePanel1.GetType(), "AlertMsg",
                                    "alert('Driver Allowance cannot exceed Max. Eligibility Amount.');", true);
                    txtCurrDriver.Text = "0";
                    CalSpecialPay();
                    ScriptManager1.SetFocus(txtCurrDriver);
                    blnIsValid = false;
                }

                //if ((Convert.ToInt32(txtCurrDriver.Text) % 900) != 0)
                if (((Convert.ToInt32(txtCurrDriver.Text) % 900) != 0) && (lblCurrCarLease.Text.Trim() == "0" && lblCurrCarLease.Text.Trim() == "0.00"))
                {
                    ScriptManager.RegisterStartupScript(UpdatePanel1, UpdatePanel1.GetType(), "AlertMsg", "alert('Driver Allowance must be multiples of 900.');", true);
                    txtCurrDriver.Text = "0";
                    CalSpecialPay();
                    ScriptManager1.SetFocus(txtCurrDriver);
                    blnIsValid = false;
                }

                //if ((Convert.ToInt32(txtCurrDriver.Text) % 900) != 0)
                if (((Convert.ToInt32(txtCurrDriver.Text) % 1000) != 0) && (lblCurrCarLease.Text.Trim() != "0" && lblCurrCarLease.Text.Trim() != "0.00"))
                {
                    ScriptManager.RegisterStartupScript(UpdatePanel1, UpdatePanel1.GetType(), "AlertMsg", "alert('Driver Allowance must be multiples of 1000.');", true);
                    // txtCurrDriver.Text = "0";
                    CalSpecialPay();
                    ScriptManager1.SetFocus(txtCurrDriver);
                    blnIsValid = false;
                }
                #endregion

                #region PETROL ALLOWANCE VALIDATION CHECK
                //if (Convert.ToInt32(txtCurrPetrol.Text) > Convert.ToInt32(lblPetrolMaxEligibility.Text))
                //if ((Convert.ToInt32(txtCurrPetrol.Text) > Convert.ToInt32(lblPetrolMaxEligibility.Text)) && lblCurrCarLease.Text.Trim() == "0")
                //{
                //    ScriptManager.RegisterStartupScript(UpdatePanel1, UpdatePanel1.GetType(), "AlertMsg",
                //                                        "alert('Petrol Allowance cannot exceed Max. Eligibility Amount.');", true);
                //    txtCurrPetrol.Text = "0";
                //    //lblCurrConv.Text = "800";
                //    if (Convert.ToDecimal(lblCTC.Text) > 175000)
                //    { lblCurrConv.Text = "2500"; }
                //    else
                //    { lblCurrConv.Text = "1600"; }
                //    txtCurrDriver.Text = "0";
                //    txtCurrDriver.Enabled = false;
                //    CalSpecialPay();
                //    ScriptManager1.SetFocus(txtCurrPetrol);
                //    blnIsValid = false;
                //}
                //if ((Convert.ToInt32(txtCurrPetrol.Text) % 1800) != 0)
                //if (((Convert.ToInt32(txtCurrPetrol.Text) % 1800) != 0) && lblCurrCarLease.Text.Trim() == "0")
                if (((Convert.ToInt32(txtCurrPetrol.Text) % 1800) != 0) && ((Convert.ToInt32(txtCurrPetrol.Text) % 2400) != 0) &&  lblCurrCarLease.Text.Trim() == "0")
                {
                    ScriptManager.RegisterStartupScript(UpdatePanel1, UpdatePanel1.GetType(), "AlertMsg",
                                                        "alert('Petrol Allowance must be 1800 0r 2400.');", true);
                    txtCurrPetrol.Text = "0";
                    //lblCurrConv.Text = "800";
                    if (Convert.ToDecimal(lblCTC.Text) > 175000)
                    { lblCurrConv.Text = "2500"; }
                    else
                    { lblCurrConv.Text = "1600"; }
                    txtCurrDriver.Text = "0";
                    txtCurrDriver.Enabled = false;
                    CalSpecialPay();
                    ScriptManager1.SetFocus(txtCurrPetrol);
                    blnIsValid = false;
                }


                #endregion

                #region COMMENTED PMHC ALLOWANCE VALIDATION CHECK
                /*
                if (Convert.ToInt32(txtCurrPMHC.Text) > Convert.ToInt32(lblPMHCMaxEligibility.Text))
                {
                    ScriptManager.RegisterStartupScript(UpdatePanel1, UpdatePanel1.GetType(), "AlertMsg", "alert('Preventive Medical Health Check-up cannot exceed Max. Eligibility Amount.');", true);
                    txtCurrPMHC.Text = "0";
                    CalSpecialPay();
                    ScriptManager1.SetFocus(txtCurrPMHC);
                    blnIsValid = false;
                }
                if ((Convert.ToInt32(txtCurrPMHC.Text) % 1000) != 0)
                {
                    ScriptManager.RegisterStartupScript(UpdatePanel1, UpdatePanel1.GetType(), "AlertMsg", "alert('Peventive Medical Health Check-Up Allowance must be multiples of 1000.');", true);
                    txtCurrPMHC.Text = "0";
                    CalSpecialPay();
                    ScriptManager1.SetFocus(txtCurrPMHC);
                    blnIsValid = false;
                }
                 */
                #endregion
            }

            #region BROADBAND ALLOWANCE VALIDATION CHECK
            if (Convert.ToInt32(txtCurrBBand.Text) > Convert.ToInt32(lblBBMaxEligibility.Text))
            {
                ScriptManager.RegisterStartupScript(UpdatePanel1, UpdatePanel1.GetType(), "AlertMsg", "alert('Broadband Allowance cannot exceed Max. Eligibility Amount.');", true);
                txtCurrBBand.Text = "0";
                CalSpecialPay();
                ScriptManager1.SetFocus(txtCurrBBand);
                blnIsValid = false;
            }

            if ((Convert.ToInt32(txtCurrBBand.Text) % 500) != 0)
            {
                ScriptManager.RegisterStartupScript(UpdatePanel1, UpdatePanel1.GetType(), "AlertMsg", "alert('Broadband Allowance must be multiples of 500.');", true);
                txtCurrBBand.Text = "0";
                CalSpecialPay();
                ScriptManager1.SetFocus(txtCurrBBand);
                blnIsValid = false;
            }
            #endregion


            #region BOOKS ALLOWANCE VALIDATION CHECK
            if (Convert.ToInt32(txtCurrBooks.Text) > Convert.ToInt32(lblBooksMaxEligibility.Text))
            {
                ScriptManager.RegisterStartupScript(UpdatePanel1, UpdatePanel1.GetType(), "AlertMsg", "alert('Allowance for Books/Periodicals cannot exceed Max. Eligibility Amount.');", true);
                txtCurrBooks.Text = "0";
                CalSpecialPay();
                ScriptManager1.SetFocus(txtCurrBooks);
                blnIsValid = false;
            }

            if ((Convert.ToInt32(txtCurrBooks.Text) % 500) != 0)
            {
                ScriptManager.RegisterStartupScript(UpdatePanel1, UpdatePanel1.GetType(), "AlertMsg", "alert('Allowance for Books/Periodicals must be multiples of 500.');", true);
                txtCurrBooks.Text = "0";
                CalSpecialPay();
                ScriptManager1.SetFocus(txtCurrBooks);
                blnIsValid = false;
            }
            #endregion

            #region ENTERTAINMENT ALLOWANCE VALIDATION CHECK
            if (txtCurrEntertain.Text.Trim() != string.Empty)
            {
                if (Convert.ToInt32(txtCurrEntertain.Text) > Convert.ToInt32(lblEntertainMaxEligibility.Text))
                {
                    ScriptManager.RegisterStartupScript(UpdatePanel1, UpdatePanel1.GetType(), "AlertMsg", "alert('Allowance for Entertainment cannot exceed Max. Eligibility Amount.');", true);
                    txtCurrEntertain.Text = "0";
                    CalSpecialPay();
                    ScriptManager1.SetFocus(txtCurrEntertain);
                    blnIsValid = false;
                }
            }
            if ((Convert.ToInt32(txtCurrEntertain.Text) % 1000) != 0 && Convert.ToInt32(txtCurrEntertain.Text) != Convert.ToInt32(lblEntertainMaxEligibility.Text))
            {
                ScriptManager.RegisterStartupScript(UpdatePanel1, UpdatePanel1.GetType(), "AlertMsg", "alert('Allowance for Entertainment must be multiples of 1000 (or) Max Eligibility Amount..');", true);
                txtCurrEntertain.Text = "0";
                CalSpecialPay();
                ScriptManager1.SetFocus(txtCurrEntertain);
                blnIsValid = false;
            }
            #endregion


            return blnIsValid;
        }

        private string UpdateSalBrkUpDtls(string submitStat)
        {
            string resStat = "VF"; //Validation Failure

            if (ValidateMaxEligibilities())
            {
                DataRow drSalBrkUp;
                DataTable dtSalBrkUp = (DataTable)ViewState["NewSalBreakUp"];
                drSalBrkUp = dtSalBrkUp.Rows[0];

                drSalBrkUp["ASS_ID"] = lblAscID.Text;
                drSalBrkUp["PERF_FINYR"] = 2016;
                drSalBrkUp["REVIEW_DATE"] = hdnWEF.Value;
                //drSalBrkUp["RECOMM_SAL"] = newCTC;
                //drSalBrkUp["ACTUAL_SAL"] = lblCurrTotPackage.Text;

                drSalBrkUp["BASIC"] = lblCurrBasic.Text;
                drSalBrkUp["ADDL_BASIC"] = lblCurrAddlBasic.Text;
                drSalBrkUp["HRA"] = lblCurrHRA.Text;
                drSalBrkUp["CONV"] = lblCurrConv.Text;

                //drSalBrkUp["EXGRATIA"] = lblCurrExGratia.Text;
                drSalBrkUp["PF"] = lblCurrPF.Text;
                drSalBrkUp["GRATUITY"] = lblCurrGratuity.Text;
                drSalBrkUp["ESI"] = lblCurrESI.Text;
                drSalBrkUp["INCENTIVES"] = String.IsNullOrEmpty(lblCurrIncentives.Text) ? "0" : lblCurrIncentives.Text;
                drSalBrkUp["VARIABLEPAY"] = lblCurrVarPay.Text;
                drSalBrkUp["VLSI"] = String.IsNullOrEmpty(lblCurrVLSI.Text) ? "0" : lblCurrVLSI.Text;

                drSalBrkUp["FOODVOUCHER"] = txtCurrFoodVoucher.Text;
                drSalBrkUp["LTA"] = txtCurrLTA.Text;
                drSalBrkUp["MED"] = txtCurrMed.Text;

                drSalBrkUp["CHILDREN"] = txtCurrChildEdu.Text;
                drSalBrkUp["DRIVER"] = txtCurrDriver.Text;
                drSalBrkUp["PETROL"] = txtCurrPetrol.Text;

                drSalBrkUp["BROADBAND"] = txtCurrBBand.Text;
                drSalBrkUp["BOOKS"] = txtCurrBooks.Text;
                drSalBrkUp["ENTERTAINMENT"] = txtCurrEntertain.Text;

                drSalBrkUp["SPECIAL_PAY"] = txtCurrSplAllow.Text;
                drSalBrkUp["GMS"] = RupeeRound(Convert.ToDouble(lblCurrGMS.Text));
                drSalBrkUp["APPCTC"] = lblCurrCTC.Text;
                drSalBrkUp["TOTPACKAGE"] = lblCurrTotPackage.Text;
                if (chkAddlHRA.Checked)
                {
                    drSalBrkUp["ADDL_HRA"] = txtCurrAddlHRA.Text;
                }
                else
                {
                    drSalBrkUp["ADDL_HRA"] = 0;
                }
                drSalBrkUp["SUPERANNUATION"] = txtCurrSupAnnAmt.Text;
                drSalBrkUp["SUPANN_PER"] = ddlSupAnnPer.SelectedValue;
                drSalBrkUp["NPS"] = txtCurrNPSAmt.Text;
                drSalBrkUp["NPS_PER"] = ddlNPSPer.SelectedValue;
                drSalBrkUp["PRAN"] = txtPRAN.Text.Trim() == "" ? 0 : Convert.ToInt64(txtPRAN.Text);
                drSalBrkUp["ASC_SUBMIT"] = submitStat;

                drSalBrkUp["ADV_BONUS"] = lblCurrAdvBonus.Text;
                drSalBrkUp["MED_AMT"] = lblCurrMedicalAllow.Text;
                drSalBrkUp["CARLEASE"] = lblCurrCarLease.Text;

                drSalBrkUp["GADGETS"] = 0;

                dtSalBrkUp.AcceptChanges();

                dsTemp = new DataSet();
                dsTemp.Tables.Add(dtSalBrkUp);

                //MedLTABFObj = new SAF_Med_LTA_Prefer_BF();
                ////SP USED : SAF_SP_EMP_SALARY_BREAKUP (MODE = 'U')
                //resStat = MedLTABFObj.UpdateSalBrkUpDtlsBF(lblAscID.Text, dsTemp.GetXml());

                objmBA = new WD_BF_mBA();
                //SP USED : SAF_SP_EMP_SALARY_BREAKUP (MODE = 'U')
                resStat = objmBA.SetWorkersmBAComponents(lblAscID.Text, dsTemp.GetXml());
            }

            return resStat;
        }

        private void ResetCtrlColors()
        {
            txtCurrFoodVoucher.BackColor = System.Drawing.ColorTranslator.FromHtml("#F0EEE7");
            txtCurrLTA.BackColor = System.Drawing.ColorTranslator.FromHtml("#F0EEE7");
            txtCurrMed.BackColor = System.Drawing.ColorTranslator.FromHtml("#F0EEE7");
            txtCurrChildEdu.BackColor = System.Drawing.ColorTranslator.FromHtml("#F0EEE7");
            txtCurrPetrol.BackColor = System.Drawing.ColorTranslator.FromHtml("#F0EEE7");
            txtCurrDriver.BackColor = System.Drawing.ColorTranslator.FromHtml("#F0EEE7");

            txtCurrSplAllow.BackColor = System.Drawing.ColorTranslator.FromHtml("#F0EEE7");
            lblCurrGMS.BackColor = System.Drawing.Color.Empty;
            lblCurrCTC.BackColor = System.Drawing.Color.Empty;
            lblCurrTotPackage.BackColor = System.Drawing.Color.Empty;
            lblCurrConv.BackColor = System.Drawing.Color.Empty;

            txtCurrEntertain.BackColor = System.Drawing.ColorTranslator.FromHtml("#F0EEE7");

        }
        #endregion

        #region BUTTON CLICK EVENTS
        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            try
            {
                if (ddlNPSPer.SelectedValue != "0" && txtPRAN.Text.Trim() == "")
                {
                    ScriptManager.RegisterStartupScript(UpdatePanel1, UpdatePanel1.GetType(), "AlertMsg", "alert('Your PRAN is mandatory.');", true);
                    ScriptManager1.SetFocus(txtPRAN);
                    return;
                }
                #region SPECIAL PAY CHECK
                if (Convert.ToDouble(txtCurrSplAllow.Text) < 0)
                {
                    ScriptManager.RegisterStartupScript(UpdatePanel1, UpdatePanel1.GetType(), "AlertMsg", "alert('Balance of mBA cannot be zero. Change the components accordingly.');", true);
                    ScriptManager1.SetFocus(txtCurrFoodVoucher);
                    return;
                }
                #endregion
                #region CTC less than 4.5 L CHECK
                if (Convert.ToDouble(lblCTC.Text) < 450000)
                {
                    if ((Convert.ToDouble(ddlCurrFoodVoucher.SelectedValue) > Convert.ToDouble(lblFoodVoucher.Text)) || (Convert.ToDouble(txtCurrLTA.Text) > Convert.ToDouble(lblLTA.Text)) || (Convert.ToDouble(txtCurrMed.Text) > Convert.ToDouble(lblMed.Text)))
                    {
                        ScriptManager.RegisterStartupScript(UpdatePanel1, UpdatePanel1.GetType(), "AlertMsg", "alert('To avail more benefits, component values cannot be more than existing values. Decrease or make zero.');", true);
                        ScriptManager1.SetFocus(txtCurrFoodVoucher);
                        return;
                    }
                }
                #endregion
                string submitStatus = UpdateSalBrkUpDtls("Y");
                if (submitStatus.Contains("ERROR"))
                {
                    ScriptManager.RegisterStartupScript(UpdatePanel1, UpdatePanel1.GetType(), "ErrMsg", "alert('Error while submitting Salary Breakup Details.');", true);
                }
                else if (submitStatus.Contains("SUCCESS"))
                {
                    ScriptManager.RegisterStartupScript(UpdatePanel1, UpdatePanel1.GetType(), "ErrMsg", "alert('Salary Breakup Details submitted successfully.');", true);
                    FillSalaryDetails(lblAscID.Text);
                }
            }
            #region EXCEPTION HANDLING
            catch (SqlException sqlException)
            {
                RegisterSQLException("Error while submitting Salary Breakup Details.", sqlException);
            }
            catch (Exception objException)
            {
                RegisterAppException("Error while submitting Salary Breakup Details.", objException);
            }
            #endregion
        }

        //protected void btnSaveAsDraft_Click(object sender, EventArgs e)
        //{
        //    try
        //    {
        //        #region SPECIAL PAY CHECK
        //        if (Convert.ToDouble(txtCurrSplAllow.Text) < 0)
        //        {
        //            ScriptManager.RegisterStartupScript(UpdatePanel1, UpdatePanel1.GetType(), "AlertMsg", "alert('Balance of mBA cannot be zero. Change the components accordingly.');", true);
        //            ScriptManager1.SetFocus(txtCurrFoodVoucher);
        //            return;
        //        }
        //        #endregion
        //        #region CTC less than 4.5 L CHECK
        //        if (Convert.ToDouble(lblCTC.Text) < 450000)
        //        {
        //            if ((Convert.ToDouble(ddlCurrFoodVoucher.SelectedValue) > Convert.ToDouble(lblFoodVoucher.Text)) || (Convert.ToDouble(txtCurrLTA.Text) > Convert.ToDouble(lblLTA.Text)) || (Convert.ToDouble(txtCurrMed.Text) > Convert.ToDouble(lblMed.Text)))
        //            {
        //                ScriptManager.RegisterStartupScript(UpdatePanel1, UpdatePanel1.GetType(), "AlertMsg", "alert('To avail more benefits, component values cannot be more than existing values. Decrease or make zero.');", true);
        //                ScriptManager1.SetFocus(txtCurrFoodVoucher);
        //                return;
        //            }
        //        }
        //        #endregion

        //        string saveStatus = UpdateSalBrkUpDtls("N");
        //        if (saveStatus.Contains("ERROR"))
        //        {
        //            ScriptManager.RegisterStartupScript(UpdatePanel1, UpdatePanel1.GetType(), "ErrMsg", "alert('Error while saving Salary Breakup Details.');", true);
        //        }
        //        else if (saveStatus.Contains("SUCCESS"))
        //        {
        //            ScriptManager.RegisterStartupScript(UpdatePanel1, UpdatePanel1.GetType(), "ErrMsg", "alert('Salary Breakup Details saved successfully.');", true);
        //            FillSalaryDetails(lblAscID.Text);
        //        }
        //    }
        //    #region EXCEPTION HANDLING
        //    catch (SqlException sqlException)
        //    {
        //        RegisterSQLException("Error while saving Salary Breakup Details.", sqlException);
        //    }
        //    catch (Exception objException)
        //    {
        //        RegisterAppException("Error while saving Salary Breakup Details.", objException);
        //    }
        //    #endregion
        //}

        protected void btnReset_Click(object sender, EventArgs e)
        {
            ViewState["NewSalBreakUp"] = null;
            FillSalaryDetails(lblAscID.Text);
            ResetCtrlColors();
        }

        protected void btnHistory_Click(object sender, EventArgs e)
        {
            ViewState["NewSalBreakUp"] = null;
            FillSalaryDetails(lblAscID.Text);
            ResetCtrlColors();
        }
        
        protected void btnBack_Click(object sender, EventArgs e)
        {
            Response.Redirect("Appraisal_Home.aspx", false);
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

        protected void chkAddlHRA_CheckedChanged(object sender, EventArgs e)
        {
            CalSpecialPay();
        }

        protected void ddlSupAnnPer_SelectedIndexChanged(object sender, EventArgs e)
        {
            txtCurrSupAnnAmt.Text = Convert.ToString(RupeeRound(Convert.ToDouble(lblCurrBasic.Text) * Convert.ToInt16(ddlSupAnnPer.SelectedValue) / 100) * 12);
            CalSpecialPay();
        }

        protected void ddlNPS_SelectedIndexChanged(object sender, EventArgs e)
        {
            txtCurrNPSAmt.Text = Convert.ToString(RupeeRound(Convert.ToDouble(lblCurrBasic.Text) * Convert.ToInt16(ddlNPSPer.SelectedValue) / 100) * 12);

            if (ddlNPSPer.SelectedValue != "0")
            //   { trPRAN.Visible = true; txtPRAN.CausesValidation = true; }
            { trPRAN.Visible = true; txtPRAN.CausesValidation = true; }

            else
            { trPRAN.Visible = false; ; }
            //{ trPRAN.Visible = false; }

            CalSpecialPay();
        }

        protected void ddlCurrFoodVoucher_SelectedIndexChanged(object sender, EventArgs e)
        {
            txtCurrFoodVoucher.Text = Convert.ToString(Convert.ToDouble(ddlCurrFoodVoucher.SelectedValue));
            CalSpecialPay();
        }

        protected void ddlCurrPetrol_SelectedIndexChanged(object sender, EventArgs e)
        {
            //txtCurrPetrol.Text = Convert.ToString(Convert.ToDouble(ddlCurrPetrol.SelectedValue));


            //txtCurrPetrolTextChanged();
            //CalSpecialPay();
        }
        
        protected void cbPC_CheckedChanged(object sender, EventArgs e)
        {
            string strConvTemp = lblConveyance.Text;
            if (cbPC.Checked == true)
            {
                lblCurrConv.Text = "3200";
                lblPC.Visible = true;
            }
            else
            {
                lblCurrConv.Text = strConvTemp;
                lblPC.Visible = false;
            }
        }


        public void txtCurrPetrolTextChanged()
        {
            txtCurrPetrol.BackColor = System.Drawing.Color.Pink;
            txtCurrDriver.BackColor = System.Drawing.Color.Pink;
            lblCurrConv.BackColor = System.Drawing.Color.Aqua;

            if ((lblCurrCarLease.Text != "0" && lblCurrCarLease.Text != "0.00"))
            {
                txtCurrDriver.Text = "0";
                txtCurrDriver.Enabled = false;
                if (txtCurrPetrol.Text.Trim() == string.Empty || txtCurrPetrol.Text.Trim() == "0")
                {
                    txtCurrPetrol.Text = "0";
                    //lblCurrConv.Text = "800";
                    if (Convert.ToDecimal(lblCTC.Text) > 175000)
                    { lblCurrConv.Text = "2500"; }
                    else
                    { lblCurrConv.Text = "1600"; }
                    txtCurrDriver.Text = "0";
                    txtCurrDriver.Enabled = false;
                }
                else
                {
                    lblCurrConv.Text = "0";
                    //txtCurrDriver.Enabled = true;
                }
                CalSpecialPay();
                if (Convert.ToInt32(txtCurrPetrol.Text) > Convert.ToInt32(lblPetrolMaxEligibility.Text))
                {
                    ScriptManager.RegisterStartupScript(UpdatePanel1, UpdatePanel1.GetType(), "AlertMsg", "alert('Petrol Allowance cannot exceed Max. Eligibility Amount.');", true);
                    txtCurrPetrol.Text = "0";
                    //lblCurrConv.Text = "800";
                    if (Convert.ToDecimal(lblCTC.Text) > 175000)
                    { lblCurrConv.Text = "2500"; }
                    else
                    { lblCurrConv.Text = "1600"; }
                    txtCurrDriver.Text = "0";
                    txtCurrDriver.Enabled = false;
                    CalSpecialPay();
                    ScriptManager1.SetFocus(txtCurrPetrol);
                    return;
                }
                if ((Convert.ToInt32(txtCurrPetrol.Text) % 1000) != 0)
                {
                    ScriptManager.RegisterStartupScript(UpdatePanel1, UpdatePanel1.GetType(), "AlertMsg", "alert('Petrol Allowance must be multiples of 1000.');", true);
                    txtCurrPetrol.Text = "0";
                    //lblCurrConv.Text = "800";
                    if (Convert.ToDecimal(lblCTC.Text) > 175000)
                    { lblCurrConv.Text = "2500"; }
                    else
                    { lblCurrConv.Text = "1600"; }
                    txtCurrDriver.Text = "0";
                    txtCurrDriver.Enabled = false;
                    CalSpecialPay();
                    ScriptManager1.SetFocus(txtCurrPetrol);
                    return;
                }

            }
            else
            {

                if (txtCurrPetrol.Text.Trim() == string.Empty || txtCurrPetrol.Text.Trim() == "0")
                {
                    txtCurrPetrol.Text = "0";
                    //lblCurrConv.Text = "800";
                    if (Convert.ToDecimal(lblCTC.Text) > 175000)
                    { lblCurrConv.Text = "2500"; }
                    else
                    { lblCurrConv.Text = "1600"; }
                    txtCurrDriver.Text = "0";
                    txtCurrDriver.Enabled = false;
                }
                else
                {
                    lblCurrConv.Text = "0";
                    txtCurrDriver.Enabled = true;
                }
                CalSpecialPay();
                if (Convert.ToInt32(txtCurrPetrol.Text) > Convert.ToInt32(lblPetrolMaxEligibility.Text))
                {
                    ScriptManager.RegisterStartupScript(UpdatePanel1, UpdatePanel1.GetType(), "AlertMsg", "alert('Petrol Allowance cannot exceed Max. Eligibility Amount.');", true);
                    txtCurrPetrol.Text = "0";
                    //lblCurrConv.Text = "800";
                    if (Convert.ToDecimal(lblCTC.Text) > 175000)
                    { lblCurrConv.Text = "2500"; }
                    else
                    { lblCurrConv.Text = "1600"; }
                    txtCurrDriver.Text = "0";
                    txtCurrDriver.Enabled = false;
                    CalSpecialPay();
                    ScriptManager1.SetFocus(txtCurrPetrol);
                    return;
                }
                //if ((Convert.ToInt32(txtCurrPetrol.Text) % 1800) != 0)
                //{
                //    ScriptManager.RegisterStartupScript(UpdatePanel1, UpdatePanel1.GetType(), "AlertMsg", "alert('Petrol Allowance must be multiples of 1800.');", true);
                //    txtCurrPetrol.Text = "0";
                //    //lblCurrConv.Text = "800";
                //    if (Convert.ToDecimal(lblCTC.Text) > 175000)
                //    { lblCurrConv.Text = "2500"; }
                //    else
                //    { lblCurrConv.Text = "1600"; }
                //    txtCurrDriver.Text = "0";
                //    txtCurrDriver.Enabled = false;
                //    CalSpecialPay();
                //    ScriptManager1.SetFocus(txtCurrPetrol);
                //    return;
                //}
            }

        }
    }
}