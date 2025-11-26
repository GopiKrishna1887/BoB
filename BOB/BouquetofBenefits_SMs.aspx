<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="BouquetofBenefits_SMs.aspx.cs" Inherits="Leave_Attendance.BouquetofBenefits_SMs" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="cc1" %>

<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">

<html xmlns="http://www.w3.org/1999/xhtml" >
<head id="Head1" runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1" />
    <%--<meta http-equiv="Page-Enter" content="blendTrans(Duration=0.2)" />
    <meta http-equiv="Page-Exit" content="blendTrans(Duration=0.2)" />--%>

    <title>Bouquet of Benefits</title>
    <link rel="stylesheet" type="text/css" href="images/jqueryslidemenu.css" />
    <link href="images/style18.css" rel="stylesheet" type="text/css" />
    <link href="images/style_new.css" rel="stylesheet" type="text/css" />
    
    <script type="text/javascript" language="javascript">
                  
        function confirmMessage()
        {
            return confirm('Please note that these changes will be applied for your salary structure for the entire financial year. Do you want to continue and make these changes? Click cancel to review again.');             
        }
        
        function txtCurrFoodVoucher_TextChanged()   {}
        function txtCurrPetrol_TextChanged()        {}
        function txtCurrDriver_TextChanged()        {}
        function txtCurrChildEdu_TextChanged()      {}
        function txtCurrLTA_TextChanged()           {}
        function txtCurrMed_TextChanged()           {}
        function txtCurrBBand_TextChanged()         {}
        function txtCurrBooks_TextChanged()         {}
        function txtCurrEntertain_TextChanged() { }
        function txtCurrentGadgets_TextChanged() { }

        function BoB_History(txt) {
            var screenwidth = 50;
            var screenheight = 30;
            var strVCidcode

            var strURL
            //if (txt == "vc")
                strURL = "BoB_History.aspx";


            window.open(strURL, txt,
                "toolbar=no, location=no, directories=no, status=no, menubar=no, scrollbars=yes, resizable=no, top:10,left:10, width:" + screenwidth + ",height:" + screenheight);
            return false;
        }
        
    </script>
    
    <script runat="server">
       
        protected void txtCurrFoodVoucher_TextChanged(object sender, EventArgs e)
        {
            txtCurrFoodVoucher.BackColor = System.Drawing.Color.Pink;
            if (txtCurrFoodVoucher.Text.Trim() == string.Empty)
            {
                txtCurrFoodVoucher.Text = "0";               
            }
            CalSpecialPay();
            
            if (Convert.ToInt32(txtCurrFoodVoucher.Text) > Convert.ToInt32(hdnFVMaxEligibility.Value))
            {
                ScriptManager.RegisterStartupScript(UpdatePanel1, UpdatePanel1.GetType(), "AlertMsg", "alert('Food Voucher Allowance cannot exceed Max. Eligibility Amount.');", true);
                txtCurrFoodVoucher.Text = "0";
                CalSpecialPay();
                ScriptManager1.SetFocus(txtCurrFoodVoucher);                
                return;
            }

            if ((Convert.ToInt32(txtCurrFoodVoucher.Text) % 500) != 0)
            {
                ScriptManager.RegisterStartupScript(UpdatePanel1, UpdatePanel1.GetType(), "AlertMsg", "alert('Food Voucher Allowance must be multiples of 500.');", true);
                txtCurrFoodVoucher.Text = "0";
                CalSpecialPay();
                ScriptManager1.SetFocus(txtCurrFoodVoucher);
                return;
            }           
        }

        protected void txtCurrLTA_TextChanged(object sender, EventArgs e)
        {
            txtCurrLTA.BackColor = System.Drawing.Color.Pink;
            if (txtCurrLTA.Text.Trim() == string.Empty)
            {
                txtCurrLTA.Text = "0";                
            }            
            CalSpecialPay();
            
            if (Convert.ToInt32(txtCurrLTA.Text) > Convert.ToInt32(lblLTAMaxEligibility.Text))
            {
                ScriptManager.RegisterStartupScript(UpdatePanel1, UpdatePanel1.GetType(), "AlertMsg", "alert('LTA cannot exceed Max. Eligibility Amount.');", true);
                txtCurrLTA.Text = "0";
                CalSpecialPay();
                ScriptManager1.SetFocus(txtCurrLTA);                
                return;
            }

            if ((Convert.ToInt32(txtCurrLTA.Text) % 5000) != 0 && Convert.ToInt32(txtCurrLTA.Text) != Convert.ToInt32(lblLTAMaxEligibility.Text))
            {   
                ScriptManager.RegisterStartupScript(UpdatePanel1, UpdatePanel1.GetType(), "AlertMsg", "alert('LTA must be multiples of 5000 (or) Max Eligibility Amount.');", true);
                txtCurrLTA.Text = "0";
                CalSpecialPay();
                ScriptManager1.SetFocus(txtCurrLTA);
                return;
            }
            
        }

        protected void txtCurrMed_TextChanged(object sender, EventArgs e)
        {
            txtCurrMed.BackColor = System.Drawing.Color.Pink;
            if (txtCurrMed.Text.Trim() == string.Empty)
            {
                txtCurrMed.Text = "0";
            }
            CalSpecialPay();

            if (Convert.ToInt32(txtCurrMed.Text) > Convert.ToInt32(lblMedMaxEligibility.Text))
            {
                ScriptManager.RegisterStartupScript(UpdatePanel1, UpdatePanel1.GetType(), "AlertMsg", "alert('Medical Allowance cannot exceed Max. Eligibility Amount.');", true);
                txtCurrMed.Text = "0";
                CalSpecialPay();
                ScriptManager1.SetFocus(txtCurrMed);
                return;
            }

            if ((Convert.ToInt32(txtCurrMed.Text) % 3000) != 0)
            {
                ScriptManager.RegisterStartupScript(UpdatePanel1, UpdatePanel1.GetType(), "AlertMsg", "alert('Medical Allowance must be multiples of 3000.');", true);
                txtCurrMed.Text = "0";
                CalSpecialPay();
                ScriptManager1.SetFocus(txtCurrMed);
                return;
            }
        }

        protected void txtCurrBBand_TextChanged(object sender, EventArgs e)
        {
            txtCurrBBand.BackColor = System.Drawing.Color.Pink;
            if (txtCurrBBand.Text.Trim() == string.Empty)
            {
                txtCurrBBand.Text = "0";
            }
            CalSpecialPay();
            
            if (Convert.ToInt32(txtCurrBBand.Text) > Convert.ToInt32(lblBBMaxEligibility.Text))
            {
                ScriptManager.RegisterStartupScript(UpdatePanel1, UpdatePanel1.GetType(), "AlertMsg", "alert('Broadband Allowance cannot exceed Max. Eligibility Amount.');", true);
                txtCurrBBand.Text = "0";
                CalSpecialPay();
                ScriptManager1.SetFocus(txtCurrBBand);
                return;
            }

            if ((Convert.ToInt32(txtCurrBBand.Text) % 500) != 0)
            {
                ScriptManager.RegisterStartupScript(UpdatePanel1, UpdatePanel1.GetType(), "AlertMsg", "alert('Broadband Allowance must be multiples of 500.');", true);
                txtCurrBBand.Text = "0";
                CalSpecialPay();
                ScriptManager1.SetFocus(txtCurrBBand);
                return;
            }            
        }

        protected void txtCurrDriver_TextChanged(object sender, EventArgs e)
        {
            txtCurrDriver.BackColor = System.Drawing.Color.Pink;
            if (txtCurrDriver.Text.Trim() == string.Empty)
            {
                txtCurrDriver.Text = "0";
            }
            CalSpecialPay();
            
            if (Convert.ToInt32(txtCurrDriver.Text) > Convert.ToInt32(lblDriverMaxEligibility.Text))
            {
                 ScriptManager.RegisterStartupScript(UpdatePanel1, UpdatePanel1.GetType(), "AlertMsg", "alert('Driver Allowance cannot exceed Max. Eligibility Amount.');", true);
                txtCurrDriver.Text = "0";
                CalSpecialPay();
                ScriptManager1.SetFocus(txtCurrDriver);
                return;
            }
            if ((lblCurrCarLease.Text != "0" && lblCurrCarLease.Text != "0.00"))
            {
                if ((Convert.ToInt32(txtCurrDriver.Text) % 1000) != 0)
                {
                    ScriptManager.RegisterStartupScript(UpdatePanel1, UpdatePanel1.GetType(), "AlertMsg", "alert('Driver Allowance must be multiples of 1000.');", true);
                    txtCurrDriver.Text = "0";
                    CalSpecialPay();
                    ScriptManager1.SetFocus(txtCurrDriver);
                    return;
                }
            }

            else 
            if ((Convert.ToInt32(txtCurrDriver.Text) % 900) != 0)
            {
                ScriptManager.RegisterStartupScript(UpdatePanel1, UpdatePanel1.GetType(), "AlertMsg", "alert('Driver Allowance must be multiples of 900.');", true);
                txtCurrDriver.Text = "0";
                CalSpecialPay();
                ScriptManager1.SetFocus(txtCurrDriver);
                return;
            }            
        }

        protected void txtCurrPetrol_TextChanged(object sender, EventArgs e)
        {
            txtCurrPetrol.BackColor = System.Drawing.Color.Pink;
            txtCurrDriver.BackColor = System.Drawing.Color.Pink;
            lblCurrConv.BackColor = System.Drawing.Color.Aqua;
            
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
                //lblCurrConv.Text = hdnInitialCurrConv.Value;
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

            if ((lblCurrCarLease.Text != "0" && lblCurrCarLease.Text != "0.00"))
            {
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
            if (((Convert.ToInt32(txtCurrPetrol.Text) % 1800) != 0) && ((Convert.ToInt32(txtCurrPetrol.Text) % 2400) != 0))
            {
                ScriptManager.RegisterStartupScript(UpdatePanel1, UpdatePanel1.GetType(), "AlertMsg", "alert('Fuel & Maintenance must be 1800 or 2400');", true);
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

        protected void txtCurrChildEdu_TextChanged(object sender, EventArgs e)
        {
            txtCurrChildEdu.BackColor = System.Drawing.Color.Pink;
            if (txtCurrChildEdu.Text.Trim() == string.Empty)
            {
                txtCurrChildEdu.Text = "0";
            }
            CalSpecialPay();         

            if (Convert.ToInt32(txtCurrChildEdu.Text) > Convert.ToInt32(hdnChildEduMaxElig.Value))
            {
                ScriptManager.RegisterStartupScript(UpdatePanel1, UpdatePanel1.GetType(), "AlertMsg", "alert('Children Education Allowance cannot exceed Max. Eligibility Amount.');", true);
                txtCurrChildEdu.Text = "0";
                CalSpecialPay();
                ScriptManager1.SetFocus(txtCurrChildEdu);
                return;
            }

            if ((Convert.ToInt32(txtCurrChildEdu.Text) % 100) != 0)
            {
                ScriptManager.RegisterStartupScript(UpdatePanel1, UpdatePanel1.GetType(), "AlertMsg", "alert('Children Education Allowance must be multiples of 100.');", true);
                txtCurrChildEdu.Text = "0";
                CalSpecialPay();
                ScriptManager1.SetFocus(txtCurrChildEdu);
                return;
            }
        }

        protected void txtCurrBooks_TextChanged(object sender, EventArgs e)
        {
            txtCurrBooks.BackColor = System.Drawing.Color.Pink;
            if (txtCurrBooks.Text.Trim() == string.Empty)
            {
                txtCurrBooks.Text = "0";
            }
            CalSpecialPay();

            if (Convert.ToInt32(txtCurrBooks.Text) > Convert.ToInt32(lblBooksMaxEligibility.Text))
            {
                ScriptManager.RegisterStartupScript(UpdatePanel1, UpdatePanel1.GetType(), "AlertMsg", "alert('Allowance for Books/Periodicals cannot exceed Max. Eligibility Amount.');", true);
                txtCurrBooks.Text = "0";
                CalSpecialPay();
                ScriptManager1.SetFocus(txtCurrBooks);
                return;
            }

            if ((Convert.ToInt32(txtCurrBooks.Text) % 500) != 0)
            {
                ScriptManager.RegisterStartupScript(UpdatePanel1, UpdatePanel1.GetType(), "AlertMsg", "alert('Allowance for Books/Periodicals must be multiples of 500.');", true);
                txtCurrBooks.Text = "0";
                CalSpecialPay();
                ScriptManager1.SetFocus(txtCurrBooks);
                return;
            }
        }

        protected void txtCurrEntertain_TextChanged(object sender, EventArgs e)
        {
            txtCurrEntertain.BackColor = System.Drawing.Color.Pink;
            if (txtCurrEntertain.Text.Trim() == string.Empty)
            {
                txtCurrEntertain.Text = "0";
            }
            CalSpecialPay();

            if (txtCurrEntertain.Text.Trim() != string.Empty)
            {
                if (Convert.ToInt32(txtCurrEntertain.Text) > Convert.ToInt32(lblEntertainMaxEligibility.Text))
                {
                    ScriptManager.RegisterStartupScript(UpdatePanel1, UpdatePanel1.GetType(), "AlertMsg", "alert('Allowance for Entertainment cannot exceed Max. Eligibility Amount.');", true);
                    txtCurrEntertain.Text = "0";
                    CalSpecialPay();
                    ScriptManager1.SetFocus(txtCurrEntertain);
                    return;
                }
            }
            if ((Convert.ToInt32(txtCurrEntertain.Text) % 1000) != 0 && Convert.ToInt32(txtCurrEntertain.Text) != Convert.ToInt32(lblEntertainMaxEligibility.Text))
            {
                ScriptManager.RegisterStartupScript(UpdatePanel1, UpdatePanel1.GetType(), "AlertMsg", "alert('Allowance for Entertainment must be multiples of 1000 (or) Max Eligibility Amount.');", true);
                txtCurrEntertain.Text = "0";
                CalSpecialPay();
                ScriptManager1.SetFocus(txtCurrEntertain);
                return;
            }

        }

        protected void txtCurrentGadgets_TextChanged(object sender, EventArgs e)
        {
            txtCurrentGadgets.BackColor = System.Drawing.Color.Pink;
            if (txtCurrentGadgets.Text.Trim() == string.Empty)
            {
                txtCurrentGadgets.Text = "0";
            }
            CalSpecialPay();

            if (txtCurrentGadgets.Text.Trim() != string.Empty)
            {
                if (Convert.ToInt32(txtCurrentGadgets.Text) > Convert.ToInt32(lblGadgetMaxEligibility.Text))
                {
                    ScriptManager.RegisterStartupScript(UpdatePanel1, UpdatePanel1.GetType(), "AlertMsg", "alert('Allowance for Gadgets cannot exceed Max. Eligibility Amount.');", true);
                    txtCurrentGadgets.Text = "0";
                    CalSpecialPay();
                    ScriptManager1.SetFocus(txtCurrentGadgets);
                    return;
                }
            }
            if ((Convert.ToInt32(txtCurrentGadgets.Text) % 1000) != 0 && Convert.ToInt32(txtCurrentGadgets.Text) != Convert.ToInt32(lblGadgetMaxEligibility.Text))
            {
                ScriptManager.RegisterStartupScript(UpdatePanel1, UpdatePanel1.GetType(), "AlertMsg", "alert('Allowance for Gadgets must be multiples of 1000 (or) Max Eligibility Amount.');", true);
                txtCurrentGadgets.Text = "0";
                CalSpecialPay();
                ScriptManager1.SetFocus(txtCurrentGadgets);
                return;
            }

        }
    </script>
       <style type="text/css">
    body
    {
    background-color: #fff !important;
    font-family: "Effra", "Helvetia Neue", "Segoe UI" !important;
    font-size:12pt !important;
    margin:0px;
    padding:0px
    }
    html
    {
    background-color: #fff !important;
    font-family: "Effra", "Helvetia Neue", "Segoe UI" !important;
    font-size:12pt !important;
    }
    table
    {
    font-family: "Effra", "Helvetia Neue", "Segoe UI" !important;
    font-size:12pt !important;
    }
    .loginbutt2
    {
    background-color: #159EB3;
    border-radius: 3px;
  border: 0px solid #336666;
  padding: 3px 10px;
  color: #fff;
  font-size:12pt;
  margin:10px 0px;
  cursor:hand;
    }
    .tb1
{
background-color:#bfecfc !important;
font-family: Efra !important;
font-size:12px;
color:#000;
}
.tr1
{
background-color: #e0f6ff;
}
.td1
{
background-color:#fff;
}
.tb
{
background-color:#e1e1e1 !important;
font-family: Efra !important;
font-size:12px;
color:#000;
}
.tr
{
background-color: #f1f1f1;
}
.td
{
background-color:#fff;
padding:7px;
font-weight:normal
}
    .fixed_footer {
    position:fixed;
    width:100%;
    background-color:#666;
    padding:3px 6px;
    color:#fff;
    font-family: "Effra", "Helvetia Neue", "Segoe UI" !important;
    font-size:11pt !important;
    bottom:0px
    }
    .tablecss {
    font-family: "Effra", "Helvetia Neue", "Segoe UI" !important;
    font-size:11pt !important;
    }
    .textbox {
    font-family: "Effra", "Helvetia Neue", "Segoe UI" !important;
    font-size:11pt !important;
    } 
    </style> 
</head>
<body>
    <form id="form1" runat="server">
        <asp:ScriptManager ID="ScriptManager1" runat="server" AsyncPostBackTimeout="1200">
        </asp:ScriptManager>
        <asp:UpdatePanel ID="UpdatePanel1" runat="server">
        <ContentTemplate>
        
        
        <table width="100%" cellpadding="0" cellspacing="0" border="0">
        <tr><td style="background-color:#53565A; padding:15px 10px; text-align:left; font-size:15pt; color: #fff">Selection of Bouquet of Benefits</td></tr>
        
        <tr><td style="padding:10px">
        <table width="100%" border="0" cellspacing="0" cellpadding="0">
                                        <tr>
                                            <td>
                                                <table width="100%" cellpadding="0" cellspacing="0" border="0" runat="server" id="tblRvwrDtls">
                                                    <tr>
                                                        <td align="center" class="tdbg">
                                                            <table width="100%" border="0" cellspacing="1" cellpadding="4" class="tablecss tb1">
                                                                <tr class="tr1">
                                                                    <td align="center">
                                                                        Associate ID</td>
                                                                    <td align="center">
                                                                        Associate Name</td>
                                                                   <%-- <td align="center">
                                                                        Vertical</td>
                                                                    <td align="center">
                                                                        Department</td>     --%>                                                               
                                                                </tr>
                                                                <tr class="td1">
                                                                    <td align="center">
                                                                        <asp:Label ID="lblAscID" runat="server"></asp:Label></td>
                                                                    <td align="center">
                                                                        <asp:Label ID="lblAscName" runat="server"></asp:Label></td>
                                                                  <%--  <td align="center">
                                                                        <asp:Label ID="lblVert" runat="server"></asp:Label></td>
                                                                    <td align="center">
                                                                        <asp:Label ID="lblDept" runat="server"></asp:Label></td>--%>
                                                                </tr>
                                                            </table>
                                                        </td>
                                                    </tr>
                                                    <tr>
                                                        <td align="center" style="color: #ff0000" height="30">
                                                            <asp:Button ID="btnReset" runat="server" CssClass="loginbutt2" Text="Reset" OnClick="btnReset_Click" />

                                                            
                                                            <input name="Submit" type="button" class="loginbutt2" value="History" onclick="return BoB_History('vc')" />

                                                        </td>
                                                    </tr>
                                                    <tr>
                                                        <td>
                                                        
                                                        <div style="font-size:12pt;border:1px solid #e5dac5;border-left:5px solid #00c10c;padding:5px 10px; background-color:#f7f1e6; color:#333; margin:10px 0px">Existing Fixed/Variable Components</div>
                                                            </td>
                                                    </tr>
                                                    <tr>
                                                        <td class="tdbg">
                                                            <table id="tAscSalDtls" runat="server" border="0" cellpadding="4" cellspacing="1"
                                                                class="tablecss tb" style="width: 100%; text-align: left">
                                                                <tr>
                                                                    <td class="tr" width="20%">
                                                                        Basic :</td>
                                                                    <td class="td" width="30%">
                                                                        <asp:Label ID="lblBasic" runat="server"></asp:Label></td>
                                                                    <td class="tr" width="20%">
                                                                        P.F :</td>
                                                                    <td class="td" width="30%">
                                                                        <asp:Label ID="lblPF" runat="server"></asp:Label></td>
                                                                </tr>
                                                                <tr>
                                                                    <td class="tr">
                                                                        HRA :</td>
                                                                    <td class="td">
                                                                        <asp:Label ID="lblHRA" runat="server"></asp:Label></td>

                                                                    <td class="tr">
                                                                        Gratuity :</td>
                                                                    <td class="td">
                                                                        <asp:Label ID="lblGratuity" runat="server"></asp:Label></td>
                                                                </tr>

                                                                 <tr>
                                                                     <td class="tr">
                                                                        Advance Bonus :</td>
                                                                    <td class="td">
                                                                        <asp:Label ID="lblAdvBonus" runat="server"></asp:Label></td>
                                                                   <td class="tr">
                                                                        Variable Pay :</td>
                                                                    <td class="td">
                                                                        <asp:Label ID="lblVarPay" runat="server" visible="true"></asp:Label></td>
                                                                </tr>

                                                                <tr>
                                                                    
                                                                    <td class="tr">
                                                                        Balance of BoB :</td>
                                                                    <td class="td">
                                                                        <asp:Label ID="lblSplAllow" runat="server"></asp:Label></td>
                                                                    <td class="tr">
                                                                        Fixed compensation :</td>
                                                                    <td class="td">
                                                                        <asp:Label ID="lblCTC" runat="server"></asp:Label></td>
                                                                </tr>
                                                                <tr>
                                                                    <td class="tr">
                                                                        GMS :</td>
                                                                    <td class="td">
                                                                        <asp:Label ID="lblGMS" runat="server"></asp:Label></td>
                                                                    
                                                                     <td class="tr">
                                                                         Total Compensation :</td>
                                                                    <%--<td class="tr">
                                                                        </td>--%>
                                                                    <td class="td">
                                                                        <asp:Label ID="lblTotPackage" runat="server" visible="true"></asp:Label></td>
                                                                </tr>

                                                                <tr id="trNewHidd" visible="false">
                                                                    
                                                                    <td class="tr" style="width: 20%">Addtl. Basic :
                                                                        </td>
                                                                        <td class="td" style="width: 30%">
                                                                            <asp:Label ID="lbladd_basic" runat="server"></asp:Label>
                                                                        </td>
                                                                    <td class="tr">
                                                                        Ex-Gratia :</td>
                                                                    <td class="td">
                                                                        <asp:Label ID="lblExGratia" runat="server"></asp:Label></td>
                                                                </tr>
                                                                <tr id="trNewHidd1" visible="false">
                                                                    <td class="tr">
                                                                        Conveyance :</td>
                                                                    <td class="td">
                                                                        <asp:Label ID="lblConveyance" runat="server"></asp:Label></td>
                                                                    <td class="tr">
                                                                        VLSI :</td>
                                                                    <td class="td">
                                                                        <asp:Label ID="lblVLSI" runat="server"></asp:Label></td>
                                                                    
                                                                </tr>
                                                                
                                                               
                                                                <tr id="trNewHidd2" visible="false">
                                                                    <td class="tr">
                                                                        Medical Allowance :</td>
                                                                    <td class="td">
                                                                        <asp:Label ID="lblMedicalAllow" runat="server"></asp:Label></td>
                                                                     
                                                                    <td class="tr">
                                                                        LTA :</td>
                                                                    <td class="td">
                                                                        <asp:Label ID="lblLTA" runat="server"></asp:Label></td>
                                                                </tr>
                                                                
                                                                <tr id="trNewHidd3" visible="false">
                                                                   
                                                                    <td class="tr">
                                                                        Food Voucher :</td>
                                                                    <td class="td">
                                                                        <asp:Label ID="lblFoodVoucher" runat="server"></asp:Label></td>
                                                                     <td class="tr">
                                                                        Medical :</td>
                                                                    <td class="td">
                                                                        <asp:Label ID="lblMed" runat="server"></asp:Label></td>
                                                                </tr>
                                                                <tr id="trNewHidd4" visible="false">
                                                                    
                                                                    <td class="tr">
                                                                        Petrol :</td>
                                                                    <td class="td">
                                                                        <asp:Label ID="lblPetrol" runat="server"></asp:Label></td>
                                                                   <td class="tr">
                                                                        Super Annuation :
                                                                        </td>
                                                                    <td class="td">
                                                                        <asp:Label ID="lblSupAnn" runat="server"></asp:Label></td>
                                                                </tr>
                                                                
                                                                <tr id="trNewHidd5" visible="false">
                                                                    
                                                                    <td class="tr">
                                                                        Driver :</td>
                                                                    <td class="td">
                                                                        <asp:Label ID="lblDriver" runat="server"></asp:Label></td>
                                                                    <td class="tr">
                                                                        </td>
                                                                    <td class="td">
                                                                        </td>
                                                                    
                                                                </tr>
                                                                <tr id="trNewHidd6" visible="false">
                                                                    
                                                                    <td class="tr">
                                                                        Telephone :</td>
                                                                    <td class="td">
                                                                        <asp:Label ID="lblBBand" runat="server"></asp:Label></td>
                                                                   <td class="tr">
                                                                        </td>
                                                                    <td class="td">
                                                                        </td>
                                                                </tr>
                                                                <tr id="trNewHidd7" visible="false">
                                                                    
                                                                    <td class="tr">
                                                                        Children Education :</td>
                                                                    <td class="td">
                                                                        <asp:Label ID="lblChildEdu" runat="server"></asp:Label></td>
                                                                    <td class="tr">
                                                                        </td>
                                                                    <td class="td">
                                                                        </td>
                                                                </tr>
                                                                <tr id="trNewHidd8" visible="false">
                                                                    
                                                                    <td class="tr">
                                                                        Books :</td>
                                                                    <td class="td">
                                                                        <asp:Label ID="lblBooks" runat="server"></asp:Label></td>
                                                                    <td class="tr">
                                                                        </td>
                                                                    <td class="td">
                                                                        </td>
                                                                    
                                                                </tr>
                                                                <tr id="trNewHidd9" visible="false">
                                                                    
                                                                    <td class="tr">
                                                                        Entertainment :</td>
                                                                    <td class="td">
                                                                        <asp:Label ID="lblEntertain" runat="server"></asp:Label></td>
                                                                    <td class="tr">
                                                                        </td>
                                                                    <td class="td">
                                                                        </td>
                                                                    
                                                                </tr>
                                                                
                                                            </table>
                                                        </td>
                                                    </tr>
                                                  
                                                    <tr>
                                                        <td>
                                                        
                                                        <div style="font-size:12pt;border:1px solid #e5dac5;border-left:5px solid #00c10c;padding:5px 10px; background-color:#f7f1e6; color:#333; margin:10px 0px">Proposing Fixed/Variable Components</div>
                                                            </td>
                                                    </tr>
                                                    <tr>
                                                        <td class="tdbg">
                                                            <table border="0" cellpadding="4" cellspacing="1" style="width: 100%; text-align: left"
                                                                class="tablecss tb" id="tAscCurrSalDtls" runat="server">
                                                                <tr>
                                                                    <td colspan="2" style="text-align:left; background-color: White; font-weight: bold; color: #16A89F; height:30px"
                                                                        align="center">
                                                                        Bouquet of Benefits (Monthly Fixed)</td>
                                                                    <td colspan="2" style="text-align:left; background-color: White; font-weight: bold; color: #16A89F; height:30px"
                                                                        align="center">
                                                                        Bouquet of Benefits </td>
                                                                </tr>
                                                                <tr>
                                                                    <td class="tr" style="width: 20%">
                                                                        Basic :</td>
                                                                    <td class="td" style="width: 30%">
                                                                        <asp:Label ID="lblCurrBasic" runat="server"></asp:Label></td>
                                                                    <td class="tr">
                                                                        P.F :</td>
                                                                    <td class="td">
                                                                        <asp:Label ID="lblCurrPF" runat="server"></asp:Label></td>
                                                                </tr>
                                                                 <tr>
                                                                      <td class="tr">
                                                                        HRA :</td>
                                                                    <td class="td">
                                                                        <asp:Label ID="lblCurrHRA" runat="server"></asp:Label></td>
                                                                        
                                                                     <td class="tr">
                                                                        Gratuity :</td>
                                                                    <td class="td">
                                                                        <asp:Label ID="lblCurrGratuity" runat="server"></asp:Label></td>
                                                                     </tr>
                                                                <tr>

                                                                     <td class="tr">
                                                                    Advance Bonus :</td>
                                                                    <td class="td">
                                                                        <asp:Label ID="lblCurrAdvBonus" runat="server"></asp:Label></td>
                                                                    <td class="tr">
                                                                        Variable Pay :</td>
                                                                    <td class="td">
                                                                        <asp:Label ID="lblCurrVarPay" runat="server" visible="true"></asp:Label></td>
                                                                    
                                                                </tr>
                                                                <tr>
                                                                    <td class="tr">
                                                                        Conveyance :</td>
                                                                    <td class="td">
                                                                        <asp:Label ID="lblCurrConv" runat="server"></asp:Label></td>
                                                                    <td class="tr">
                                                                        Car Lease :</td>
                                                                    <td class="td">
                                                                        <asp:Label ID="lblCurrCarLease" runat="server"></asp:Label></td>
                                                                    
                                                                </tr>
                                                                <tr id="trCurrid1" visible="false">
                                                                   <td class="tr">
                                                                        VLSI :</td>
                                                                    <td class="td">
                                                                        <asp:Label ID="lblCurrVLSI" runat="server"></asp:Label></td>
                                                                   <td class="tr">
                                                                        Ex-Gratia :</td>
                                                                    <td class="td">
                                                                        <asp:Label ID="lblCurrExGratia" runat="server"></asp:Label></td>
                                                                </tr>
                                                                <tr id="trCurrid2" visible="false">
                                                                  <td class="tr" style="height: 20px">Addtl. Basic :</td>
                                                                         <td class="td" style="width: 30%">
                                                                            <asp:Label ID="lblCurrAddlBasic" runat="server"></asp:Label>
                                                                        </td>
                                                                    <td class="tr">
                                                                        Super Annuation :</td>
                                                                    <td class="td">
                                                                        <asp:Label ID="lblCurrSupAnn" runat="server"></asp:Label></td>
                                                                </tr>
                                                                <tr id="trCurrid3" visible="false">
                                                                    <td class="tr">
                                                                    Medical Allowance :</td>
                                                                    <td class="td" colspan="3">
                                                                        <asp:Label ID="lblCurrMedicalAllow" runat="server"></asp:Label></td>
                                                                    
                                                                </tr>
                                                            </table>
                                                        </td>
                                                    </tr>
                                                    <tr>
                                                        <td>
                                                        
                                                        <div style="font-size:12pt;border:1px solid #e5dac5;border-left:5px solid #ff6600;padding:5px 10px; background-color:#f7f1e6; color:#333; margin:10px 0px">Choose Monthly/Yearly Variable Components</div>
                                                            </td>
                                                    </tr>
                                                    <tr>
                                                        <td>
                                                            <table style="width: 100%" cellpadding="4" cellspacing="0" border="0">
                                                                <tr>
                                                                    <td style="text-align: left" valign="top" width="50%">
                                                                        <table border="0" cellpadding="2" cellspacing="1" style="width: 100%; text-align: left"
                                                                            class="tablecss tb" id="Table5" runat="server">
                                                                            <tr>
                                                                                <td colspan="2" style="text-align:left; background-color: White; font-weight: bold; color: #16A89F; height:30px"
                                                                                    align="center">
                                                                                    Bouquet of Benefits (Monthly Variable)</td>
                                                                            </tr>
                                                                            <tr>
                                                                                <td class="tr" style="width: 20%">
                                                                                    Meal Card :</td>
                                                                                <%--<td class="td" style="width: 30%">
                                                                                    <asp:TextBox ID="txtCurrFoodVoucher" runat="server" CssClass="textbox" MaxLength="5"
                                                                                        OnBlur="txtCurrFoodVoucher_TextChanged" OnTextChanged="txtCurrFoodVoucher_TextChanged"
                                                                                        AutoPostBack="True" Width="50px"></asp:TextBox>
                                                                                    Max Eligibility Rs :
                                                                                    <asp:Label ID="lblFVMaxEligibility" runat="server" Text="2200"></asp:Label>
                                                                                    <span style="color: #ff0000">(in multiples of 500)</span></td>--%>
                                                                                  <td class="td" style="width:30%">
                                                                                     <asp:DropDownList ID="ddlCurrFoodVoucher" runat="server" CssClass="textbox" OnSelectedIndexChanged="ddlCurrFoodVoucher_SelectedIndexChanged" AutoPostBack="True">
                                                                                        <asp:ListItem Value="0">0</asp:ListItem>
                                                                                        <asp:ListItem Value="500">500</asp:ListItem>
                                                                                        <asp:ListItem Value="1000">1000</asp:ListItem>
                                                                                        <asp:ListItem Value="1500">1500</asp:ListItem>
                                                                                        <asp:ListItem Value="2000">2000</asp:ListItem>
                                                                                         <asp:ListItem Value="2200">2200</asp:ListItem>
                                                                                    </asp:DropDownList>
                                                                                    <asp:TextBox ID="txtCurrFoodVoucher"  ReadOnly="true" Visible="false" CssClass="textbox" runat="server" MaxLength="5" 
                                                                                         AutoPostBack="True" Width="50px"></asp:TextBox>
                                                                                       Max Eligibility Rs : 2200
                                                                                 </td>
                                                                            </tr>
                                                                            <tr id="trPetrol" runat="server">
                                                                                <td class="tr">
                                                                                   Fuel & Maintenance :</td>
                                                                                <td class="td">
                                                                                    <asp:TextBox ID="txtCurrPetrol" runat="server" CssClass="textbox" MaxLength="5" OnBlur="txtCurrPetrol_TextChanged"
                                                                                        OnTextChanged="txtCurrPetrol_TextChanged" AutoPostBack="True" Width="50px"></asp:TextBox>
                                                                                    Max Eligibility Rs :
                                                                                    <asp:Label ID="lblPetrolMaxEligibility" runat="server"></asp:Label>
                                                                                    <br />
                                                                                    &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Below 1600 CC 1800<br />
                                                                                    &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Above 1600 CC 2400 
                                                                                    <br />
                                                                                    <span style="color: #ff0000">
                                                                                       
                                                                                         <asp:Label runat="server" ID="lblPetMulti" Visible="false">2400</asp:Label></span></td>
                                                                            </tr>
                                                                            <tr id="trDriver" runat="server">
                                                                                <td class="tr">
                                                                                    Driver Salary :</td>
                                                                                <td class="td">
                                                                                    <asp:TextBox ID="txtCurrDriver" runat="server" CssClass="textbox" MaxLength="5" OnBlur="txtCurrDriver_TextChanged"
                                                                                        OnTextChanged="txtCurrDriver_TextChanged" AutoPostBack="True" Width="50px"></asp:TextBox>
                                                                                    Max Eligibility Rs :
                                                                                    <asp:Label ID="lblDriverMaxEligibility" runat="server"></asp:Label>
                                                                                    <span style="color: #ff0000">(in multiples of <asp:Label runat="server" ID="lblDriMulti">900</asp:Label>)</span></td>
                                                                            </tr>
                                                                            <tr runat="server" id="Tr1">
                                                                                <td class="tr">
                                                                                    Telecommunication <span style="color: #ff0000"></span> :</td>
                                                                                <td class="td">
                                                                                    <asp:TextBox ID="txtCurrBBand" runat="server" AutoPostBack="True" CssClass="textbox"
                                                                                        MaxLength="5" OnBlur="txtCurrBBand_TextChanged" OnTextChanged="txtCurrBBand_TextChanged" Width="50px"></asp:TextBox>
                                                                                   Max Eligibility Rs :
                                                                                    <asp:Label ID="lblBBMaxEligibility" runat="server"></asp:Label>
                                                                                    <span style="color: #ff0000">(in multiples of 500)</span></td>
                                                                            </tr>
                                                                            <tr runat="server" id="Tr2">
                                                                                <td class="tr">
                                                                                    Children Education :</td>
                                                                                <td class="td">
                                                                                    <asp:TextBox ID="txtCurrChildEdu" runat="server" AutoPostBack="True" CssClass="textbox"
                                                                                        MaxLength="5" OnBlur="txtCurrChildEdu_TextChanged" OnTextChanged="txtCurrChildEdu_TextChanged" Width="50px"></asp:TextBox>
                                                                                    Max Eligibility Rs :
                                                                                    <asp:Label ID="lblChildEduMaxEligibility" runat="server" Text="200"></asp:Label>&nbsp;
                                                                                    <span style="color: #ff0000">(in multiples of 100) (100 foreach Child)</span></td>
                                                                            </tr>
                                                                            <tr runat="server" id="Tr3">
                                                                                <td class="tr">
                                                                                    Books :</td>
                                                                                <td class="td">
                                                                                    <asp:TextBox ID="txtCurrBooks" runat="server" AutoPostBack="True" CssClass="textbox"
                                                                                        MaxLength="5" OnBlur="txtCurrBooks_TextChanged" OnTextChanged="txtCurrBooks_TextChanged" Width="50px"></asp:TextBox>
                                                                                    Max Eligibility Rs :
                                                                                    <asp:Label ID="lblBooksMaxEligibility" runat="server"></asp:Label>
                                                                                    <span style="color: #ff0000">(in multiples of 500)</span></td>
                                                                            </tr>
                                                                            <tr runat="server" id="Tr4">
                                                                                <td class="tr">
                                                                                    Entertainment :
                                                                                </td>
                                                                                <td class="td">
                                                                                    <asp:TextBox ID="txtCurrEntertain" runat="server" AutoPostBack="True" CssClass="textbox" Text="0"
                                                                                        MaxLength="5" OnBlur="txtCurrEntertain_TextChanged" OnTextChanged="txtCurrEntertain_TextChanged" Width="50px"></asp:TextBox>
                                                                                    Max Eligibility Rs :
                                                                                    <asp:Label ID="lblEntertainMaxEligibility" runat="server"></asp:Label>&nbsp;<span
                                                                                        style="color: #ff0000">(in multiples of 1000)</span>
                                                                                </td>
                                                                            </tr>

                                                                             <tr runat="server" id="trGadgets">
                                                                                <td class="tr">
                                                                                    Electronic Gadget :
                                                                                </td>
                                                                                <td class="td" >
                                                                                    <asp:TextBox ID="txtCurrentGadgets" runat="server" AutoPostBack="True" CssClass="textbox" Text="0"
                                                                                        MaxLength="5" OnBlur="txtCurrentGadgets_TextChanged" OnTextChanged="txtCurrentGadgets_TextChanged" Width="50px"></asp:TextBox>
                                                                                    Max Eligibility Rs :
                                                                                    <asp:Label ID="lblGadgetMaxEligibility" runat="server"></asp:Label>&nbsp;<span
                                                                                        style="color: #ff0000">(in multiples of 1000)</span>
                                                                                </td>
                                                                            </tr>

                                                                            <tr id="trAddlHRA" runat="server">
                                                                                <td class="tr">
                                                                                    Additional HRA : (Please tick the box if Addl. HRA required)</td>
                                                                                <td class="td">
                                                                                    <asp:TextBox ID="txtCurrAddlHRA" runat="server" AutoPostBack="True" CssClass="textbox"                                                                                       
                                                                                        ReadOnly="True" Width="50px"></asp:TextBox>
                                                                                         &nbsp;<asp:CheckBox ID="chkAddlHRA" runat="server"
                                                                                            AutoPostBack="True" BackColor="SkyBlue" Font-Bold="true" ForeColor="Red" OnCheckedChanged="chkAddlHRA_CheckedChanged" /></td>
                                                                            </tr>
                                                                        </table>
                                                                    </td>
                                                                    <td style="text-align: left" valign="top">
                                                                        <table border="0" cellpadding="2" cellspacing="1" style="width: 100%; text-align: left"
                                                                            class="tablecss tb" id="Table6" runat="server">
                                                                            <tr>
                                                                                <td colspan="2" style="text-align:left; background-color: White; font-weight: bold; color: #16A89F; height:30px"
                                                                                    align="center">
                                                                                    Bouquet of Benefits (Yearly Variable)</td>
                                                                            </tr>
                                                                            <tr>
                                                                                <td class="tr" style="width: 20%">
                                                                                    LTA :</td>
                                                                                <td class="td" style="width: 30%">
                                                                                    <asp:TextBox ID="txtCurrLTA" CssClass="textbox" runat="server" MaxLength="6" AutoPostBack="True"
                                                                                        OnBlur="txtCurrLTA_TextChanged" OnTextChanged="txtCurrLTA_TextChanged" Width="50px"></asp:TextBox>
                                                                                    Max Eligibility Rs :
                                                                                    <asp:Label ID="lblLTAMaxEligibility" runat="server"></asp:Label>
                                                                                    <font color='red'>(in multiples of 5000)</font></td>
                                                                            </tr>
                                                                            <tr>
                                                                                <td class="tr" visible="false">
                                                                                    Medical :</td>
                                                                                <td class="td" visible="false">
                                                                                    <asp:TextBox ID="txtCurrMed" CssClass="textbox" runat="server" MaxLength="5" OnBlur="txtCurrMed_TextChanged"
                                                                                        OnTextChanged="txtCurrMed_TextChanged" AutoPostBack="True" Width="50px"></asp:TextBox>
                                                                                    Max Eligibility Rs :
                                                                                    <asp:Label ID="lblMedMaxEligibility" runat="server"></asp:Label>
                                                                                    <font color='red'>(in multiples of 3000)</font></td>
                                                                            </tr>
                                                                            <tr>
                                                                                <td class="tr">
                                                                                    Super Annuation :</td>
                                                                                <td class="td">
                                                                                    <asp:DropDownList ID="ddlSupAnnPer" runat="server" CssClass="textbox" OnSelectedIndexChanged="ddlSupAnnPer_SelectedIndexChanged" AutoPostBack="True">
                                                                                        <asp:ListItem Value="0">0%</asp:ListItem>
                                                                                        <asp:ListItem Value="5">5%</asp:ListItem>
                                                                                        <asp:ListItem Value="10">10%</asp:ListItem>
                                                                                        <asp:ListItem Value="15">15%</asp:ListItem>
                                                                                    </asp:DropDownList>
                                                                                    <asp:TextBox ID="txtCurrSupAnnAmt"  ReadOnly="true" CssClass="textbox" runat="server" MaxLength="5" 
                                                                                         AutoPostBack="True" Width="50px"></asp:TextBox>
                                                                                    Max Eligibility Rs :
                                                                                    
                                                                                    <font color='red'>(Select required %(Max 15))</font></td>
                                                                            </tr>
                                                                            
                                                         <tr runat="server" id="trNPS">
                                                            <td class="tr">National Pension Scheme (NPS) :
                                                            </td>
                                                            <td class="td">
                                                                <asp:DropDownList ID="ddlNPSPer" runat="server" CssClass="textbox" AutoPostBack="True" OnSelectedIndexChanged="ddlNPS_SelectedIndexChanged">
                                                                   <%-- <asp:ListItem Value="0">0%</asp:ListItem>
                                                                    <asp:ListItem Value="5">5%</asp:ListItem>
                                                                    <asp:ListItem Value="7">7%</asp:ListItem>
                                                                    <asp:ListItem Value="10">10%</asp:ListItem>--%>
                                                                </asp:DropDownList>
                                                                <asp:TextBox ID="txtCurrNPSAmt" ReadOnly="true" CssClass="textbox" runat="server"
                                                                    MaxLength="5" AutoPostBack="True" Width="50px"></asp:TextBox>
                                                            </td>
                                                        </tr>
                                                        <tr runat="server" id="trPRAN" visible="false">
                                                            <td class="tr"><span class="color:red">*</span>PRAN :</td>
                                                            <td class="td">
                                                                <asp:TextBox ID="txtPRAN" CssClass="textbox" runat="server" MaxLength="12" Width="100px"></asp:TextBox>
                                                                <%--<a href="https://www.icicibank.com/" target="_blank">Click here to generate PRAN</a><br />--%>
                                                                <a href="https://www.iciciprupension.com/" target="_blank">Click here to generate PRAN</a><br />
                                                                <asp:RegularExpressionValidator Display="Dynamic" ControlToValidate="txtPRAN" ID="revPRAN" ForeColor="Red" ValidationExpression="^[0-9]{12}$" runat="server" ErrorMessage="Only 12 digits allowed"></asp:RegularExpressionValidator>
                                                            </td>
                                                        </tr>
                                                        
                                                        <tr>
                                                            <td class="tr">Resources : </td>
                                                            <td class="td">
                                                                <a href="Includes/Docs/Corporate NPS FAQs.pdf" target="_blank">Corporate NPS FAQs</a><br />
                                                                <a href="Includes/Docs/Cyient NPS Presentation.pdf" target="_blank">Cyient NPS Presentation</a><br />
                                                                <a href="Includes/Docs/Inter CRA Subscriber Shifting.pdf" target="_blank">Inter CRA Subscriber Shifting</a><br />
                                                                <a href="Includes/Docs/Inter Sector Subscriber Shifting.pdf" target="_blank">Inter Sector Subscriber Shifting</a><br />

<a href="Includes/Docs/Zaggle FAQ.pdf" target="_blank">Zaggle FAQ</a><br />
<a href="Includes/Docs/Zaggle Card_User Journey.pdf" target="_blank">Zaggle Card_User Journey</a><br />

                                                                 <a href="Includes/Docs/Car Lease Eligibility Calculator.xlsb" target="_blank">Car Lease Eligibility Calculator </a><br />

                                                            </td>
                                                        </tr>                                                                              
                                                                            <%--<tr id="trPMHC" runat="server">
                                                                                <td class="tr">
                                                                                    Preventive Medical Health Check-up :</td>
                                                                                <td class="td">
                                                                                    <asp:TextBox ID="txtCurrPMHC" runat="server" CssClass="textbox" MaxLength="5" OnBlur="txtCurrPMHC_TextChanged"
                                                                                        OnTextChanged="txtCurrPMHC_TextChanged" AutoPostBack="True" Width="50px"></asp:TextBox>
                                                                                    Max Eligibility Rs :
                                                                                    <asp:Label ID="lblPMHCMaxEligibility" runat="server"></asp:Label>
                                                                                    <font color='red'>(in multiples of 1000)</font></td>
                                                                            </tr>--%>
                                                                        </table>
                                                                    </td>
                                                                </tr>
                                                            </table>
                                                        </td>
                                                    </tr>
                                                    <tr>
                                                        <td>
                                                            &nbsp;</td>
                                                    </tr>
                                                    <tr>
                                                        <td class="tdbg">
                                                            <table border="0" cellpadding="2" cellspacing="1" style="width: 100%; text-align: left"
                                                                class="tablecss tb" id="Table3" runat="server">
                                                                <tr>
                                                                    <td colspan="4" style="text-align:left; background-color: White; font-weight: bold; color: #16A89F; height:30px"
                                                                        align="center">
                                                                        GMS, Spl. Pay, Total Package Details based on the
                                                                    </td>
                                                                </tr>
                                                                <tr>
                                                                    <td class="tr" style="width: 20%">
                                                                        Balance of BoB :</td>
                                                                    <td class="td" style="width: 30%">
                                                                        <asp:TextBox ID="txtCurrSplAllow" runat="server" CssClass="textbox" MaxLength="5"
                                                                            ReadOnly="True" Width="50px"></asp:TextBox></td>
                                                                    <td class="tr" style="width: 20%">
                                                                        Applicable C.T.C :</td>
                                                                    <td class="td" style="width: 30%">
                                                                        <asp:Label ID="lblCurrCTC" runat="server"></asp:Label></td>
                                                                </tr>
                                                                <tr>
                                                                    <td class="tr">
                                                                        GMS :</td>
                                                                    <td class="td">
                                                                        <asp:Label ID="lblCurrGMS" runat="server"></asp:Label></td>
                                                                    <td class="tr">
                                                                        Total Package :
                                                                    </td>
                                                                    <%--<td class="tr">
                                                                        
                                                                    </td>--%>
                                                                    <td class="td">
                                                                        <asp:Label ID="lblCurrTotPackage" runat="server" visible="true"></asp:Label>                                                                        
                                                                    </td>
                                                                </tr>
                                                            </table>
                                                            <asp:HiddenField ID="hdn_BoB_WD" runat="server" />
                                                                <asp:HiddenField ID="hdnCTC" runat="server" />
                                                                <asp:HiddenField ID="hdnAscLevel" runat="server" />
                                                             <asp:HiddenField ID="hdnAscBand" runat="server" />
                                                                <asp:HiddenField ID="hdnInitialCurrConv" runat="server" />
                                                                <asp:HiddenField ID="hdnFVMaxEligibility" runat="server" Value="2200" />
                                                                <asp:HiddenField ID="HiddenField1" runat="server" Value="2000" />
                                                                <asp:HiddenField ID="hdnChildEduMaxElig" runat="server" Value="200" />
                                                                <cc1:FilteredTextBoxExtender ID="FTECurrLTA" runat="server" FilterType="Numbers"
                                                                    FilterMode="ValidChars" TargetControlID="txtCurrLTA" ValidChars=".">
                                                                </cc1:FilteredTextBoxExtender>
                                                                <cc1:FilteredTextBoxExtender ID="FTECurrMed" runat="server" FilterType="Numbers"
                                                                    FilterMode="ValidChars" TargetControlID="txtCurrMed" ValidChars=".">
                                                                </cc1:FilteredTextBoxExtender>
                                                                <cc1:FilteredTextBoxExtender ID="FTECurrFoodVoucher" runat="server" FilterType="Numbers"
                                                                    FilterMode="ValidChars" TargetControlID="txtCurrFoodVoucher" ValidChars=".">
                                                                </cc1:FilteredTextBoxExtender>
                                                                <cc1:FilteredTextBoxExtender ID="FTECurrDriver" runat="server" FilterType="Numbers"
                                                                    FilterMode="ValidChars" TargetControlID="txtCurrDriver" ValidChars=".">
                                                                </cc1:FilteredTextBoxExtender>
                                                                <cc1:FilteredTextBoxExtender ID="FTECurrPetrol" runat="server" FilterType="Numbers"
                                                                    FilterMode="ValidChars" TargetControlID="txtCurrPetrol" ValidChars=".">
                                                                </cc1:FilteredTextBoxExtender>
                                                                <cc1:FilteredTextBoxExtender ID="FTECurrChildEdu" runat="server" FilterType="Numbers"
                                                                   FilterMode="ValidChars" TargetControlID="txtCurrChildEdu" ValidChars=".">
                                                                </cc1:FilteredTextBoxExtender>
                                                            <asp:HiddenField ID="hdnWEF" runat="server" />
                                                        </td>
                                                    </tr>
                                                    <tr>
                                                    <td>
                                                        <div style="margin: 10px 0px">
                                                            <font color="red"><i><b>Note:</font>BOB components can be changed once during the 1st to 15th of the starting month of each quarter and the submitted changes will be effective from the 1st of the respective month. Subsequent changes will only be allowed during the next quarter.<br>
                                                            <br>
                                                            
                                                          
                                                            <asp:Label ID="lblNote" runat="server" Visible="false">BoB is not applicable for CTC less than 4.5 Lakhs.</asp:Label>
                                                            
                                                            
                                                            </b></i></br>
                                                       
                                                        </div>
                                                    </td>
                                                </tr>
                                                    <tr>
                                                        <td align="center" valign="middle" style="height: 30px">
                                                            <%--<asp:Button ID="btnSaveAsDraft" runat="server" CssClass="loginbutt2" Text="Save As Draft"
                                                                OnClick="btnSaveAsDraft_Click"></asp:Button>--%>
                                                            <asp:Button ID="btnSubmit" runat="server" CssClass="loginbutt2" OnClick="btnSubmit_Click"
                                                                Text="Submit" />
                                                                <asp:Button ID="btnBack" runat="server" Text="Back" CssClass="loginbutt2" OnClick="btnBack_Click" Visible="false" />
                                                        </td>
                                                    </tr>
                                                </table>
                                            </td>
                                        </tr>
                                    </table>
        
        </td></tr>
        </table>
        
        <div style="height:80px">&nbsp;</div>
        <div class="fixed_footer">
        &copy; 2019 Cyient
        </div>
        
        </ContentTemplate>
        </asp:UpdatePanel>
        
    </form>
</body>
</html>

