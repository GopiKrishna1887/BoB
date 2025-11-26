<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Form16_AnnualEarnings1.aspx.cs"
    Inherits="Leave_Attendance.Form16_AnnualEarnings1" EnableEventValidation="false"%>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1">
    <link href="images/style.css" rel="stylesheet" type="text/css">
    <title>Annual & Other Earnings</title>

    <script src="includes/Validate_support.js"></script>

    <script src="includes/CommonGrid.js"></script>

    <script src="includes/CommonValidations.js"></script>

    <script src="includes/Validate_js.js"></script>

    <script language="JavaScript" type="text/JavaScript">
<!--


        function fnGetvalues() {
            document.FrmAnnual.action = "annualearnings1.asp?empno=" + document.FrmAnnual.txtAid.value
            document.FrmAnnual.submit();
        }

        function fnSubmit() {
            var amntVal, amntSplit
            document.FrmAnnual.target = "_self"
            //document.FrmAnnual.action="annualearnings1.asp?Mode=Submit&empno=<%=intempno%>"
            document.FrmAnnual.action = "annualearnings1.aspx?Mode=Submit&empno=<%=decodeEmp%>"
            document.FrmAnnual.submit();
            //return
        }



        function fnDetails() {
            var amntVal, amntSplit

            if (document.FrmAnnual.cmbOFMonth.value == '') {
                alert("Please select the month")
                document.FrmAnnual.cmbOFMonth.focus();
                return
            }

            if (document.FrmAnnual.cmbYear.value == '') {
                alert("Please select the year")
                document.FrmAnnual.cmbYear.focus();
                return
            }
            document.FrmAnnual.target = "_self"
            //document.FrmAnnual.action="annualearnings1.asp?empno=<%=intempno%>"
            document.FrmAnnual.action = "annualearnings1.asp?empno=<%=decodeEmp%>"
            document.FrmAnnual.submit();
            //return
        }



        function fnDetails1() {
            var amntVal, amntSplit
            document.FrmAnnual.target = "_self"
            //document.FrmAnnual.action="annualearnings1.asp?empno=<%=intempno%>&view=y"
            document.FrmAnnual.action = "annualearnings1.asp?empno=<%=decodeEmp%>&view=y"
            document.FrmAnnual.submit();
            //return
        }

        function fngetEarnings() {
            // document.FrmAnnual.target = "_self"
            //document.FrmAnnual.action="annualearnings1.asp?empno=<%=intempno%>&view=y"
            document.FrmAnnual.action = "Form16_AnnualEarnings1.aspx?empno=<%=decodeEmp%>&view=y"
            document.FrmAnnual.submit();
        }

        function fnReset() {
            document.FrmAnnual.target = "_self"


        }

        function fnCancel() {
            window.parent.main.location.href = "home.asp";
            //return
        }

        function fnHome() {
            document.FrmAnnual.target = "_self"
            document.FrmAnnual.action = "home.asp"
            document.FrmAnnual.submit();
            //return
        }

        function fnCheckAmt(this1) {
            if (this1.value != '') {
                if (parseFloat(this1.value) == parseFloat(0)) {
                    //alert("Bill Amount cannot be zero")
                    //document.FrmAnnual.txtAmnt.value='';
                    //document.FrmAnnual.txtAmnt.focus(); 
                    return false;
                }
                else {
                    //document.FrmAnnual.txtAmnt.value=fnRoundAssign(this1.value,2)	
                    //return true;
                }
            }
            else {
                return false;
            }
        }
        function MM_preloadImages() { //v3.0
            var d = document; if (d.images) {
                if (!d.MM_p) d.MM_p = new Array();
                var i, j = d.MM_p.length, a = MM_preloadImages.arguments; for (i = 0; i < a.length; i++)
                    if (a[i].indexOf("#") != 0) { d.MM_p[j] = new Image; d.MM_p[j++].src = a[i]; }
            }
        }

        function MM_findObj(n, d) { //v4.01
            var p, i, x; if (!d) d = document; if ((p = n.indexOf("?")) > 0 && parent.frames.length) {
                d = parent.frames[n.substring(p + 1)].document; n = n.substring(0, p);
            }
            if (!(x = d[n]) && d.all) x = d.all[n]; for (i = 0; !x && i < d.forms.length; i++) x = d.forms[i][n];
            for (i = 0; !x && d.layers && i < d.layers.length; i++) x = MM_findObj(n, d.layers[i].document);
            if (!x && d.getElementById) x = d.getElementById(n); return x;
        }

        function MM_swapImgRestore() { //v3.0
            var i, x, a = document.MM_sr; for (i = 0; a && i < a.length && (x = a[i]) && x.oSrc; i++) x.src = x.oSrc;
        }

        function MM_swapImage() { //v3.0
            var i, j = 0, x, a = MM_swapImage.arguments; document.MM_sr = new Array; for (i = 0; i < (a.length - 2); i += 3)
                if ((x = MM_findObj(a[i])) != null) { document.MM_sr[j++] = x; if (!x.oSrc) x.oSrc = x.src; x.src = a[i + 2]; }
        }



//-->
    </script>

    <script language="JavaScript" fptype="dynamicanimation">
<!--
        function dynAnimation() { }
        function clickSwapImg() { }
//-->
    </script>

    <script language="JavaScript1.2" fptype="dynamicanimation" src="animate.js">
    </script>

    <style>
        .submitClass
        {
            background-image: url('/images/b_submit1.gif');
        }
        .submitClass:hover
        {
            background-image: url('/images/b_submit_over.gif');
        }
        .cancelClass
        {
            background-image: url('/images/b_cancel1.gif');
        }
        .cancelClass:hover
        {
            background-image: url('/images/b_cancel_over.gif');
        }
        .resetClass
        {
            background-image: url('/images/b_reset1.gif');
        }
        .resetClass:hover
        {
            background-image: url('/images/b_reset_over.gif');
        }
    </style>
</head>
<body oncontextmenu="return false" leftmargin="0" topmargin="0" rightmargin="0" bottommargin="0"
    onload="dynAnimation()">
    <table cellspacing="0" cellpadding="0" width="100%" border="0">
        <tbody>
            <tr>
                <td width="100%" valign="top">
                    <form id="FrmAnnual" name="FrmAnnual" runat="server">
                    <table cellspacing="0" cellpadding="0" width="100%" border="0">
                        <tbody>
                            <input type="hidden" name="txtAid" value="<%=decodeEmp%>">
                            <tr>
                                <td width="100%" height="13" align="left" bgcolor="528CAD">
                                    <table cellspacing="0" cellpadding="0" width="100%" border="0">
                                        <tbody>
                                            <tr>
                                                <td width="22%" height="40">
                                                    <img src="images/hr_logo5.gif" width="133" height="23">
                                                </td>
                                                <td width="73%" height="30" align="right">
                                                    <marquee style="font-size: 8pt; color: #ffffff; font-family: Verdana" scrolldelay="150"
                                                        width="600" height="13">
                      
                    </marquee>
                                                </td>
                                                <td valign="middle" align="center" width="5%" height="30">
                                                    <a href="body.aspx" onmouseout="MM_swapImgRestore()" onmouseover="MM_swapImage('Image2','','images/b_home_over.gif',1)">
                                                        <img src="images/b_home.gif" alt="Home" name="Image2" width="22" height="22" border="0"></a>
                                                </td>
                                            </tr>
                                        </tbody>
                                    </table>
                                </td>
                            </tr>
                            <tr>
                                <td width="100%" align="middle" valign="top" bgcolor="#ffffff">
                                    <div align="center">
                                        <table width="1004" border="0" cellpadding="0" cellspacing="0" class="mtt">
                                            <tr>
                                                <td width="30" bgcolor="528CAD">
                                                    &nbsp;
                                                </td>
                                                <td width="50" align="right">
                                                    <strong>DOJ:</strong>
                                                </td>
                                                <td width="200" align="left" class="dd">
                                                    &nbsp;<%=strDOJ%>
                                                </td>
                                                <td width="240" align="right">
                                                    <strong>Financial Year: </strong>
                                                </td>
                                                <td align="left">
                                                    <asp:DropDownList ID="ddlFinancialYear" runat="server" OnSelectedIndexChanged="ddlFinacialYear_SelectedIndexChanged"
                                                        AutoPostBack="true">
                                                    </asp:DropDownList>
                                                </td>
                                                <td>
                                                    &nbsp;
                                                </td>
                                                <td width="200" align="center">
                                                    <span class="hl"><strong>
                                                        <%= DateTime.Now.ToString("dddd, dd MMMM yyyy")%></strong></span>
                                                </td>
                                                <td width="31" height="25" bgcolor="528CAD">
                                                    &nbsp;
                                                </td>
                                            </tr>
                                        </table>
                                    </div>
                                </td>
                            </tr>
                            <tr>
                                <td align="center" valign="top" bgcolor="#ffffff">
                                    <table cellspacing="0" cellpadding="0" width="94%" style="border-left: 1px solid #528CAD;
                                        border-right: 1px solid #528CAD; border-bottom: 1px solid #528CAD">
                                        <tbody>
                                            <center>
                                                <tr>
                                                    <td width="50%" height="25" align="left" bgcolor="50B2EA">
                                                        <p class="ss" style="margin-left: 24px">
                                                            <strong><span style="letter-spacing: 1pt">Annual &amp; Other Earnings </span></strong>
                                                        </p>
                                                    </td>
                                                    <td align="right" width="50%" bgcolor="50B2EA" height="25">
                                                        <p style="margin-right: 15px">
                                                            &nbsp;</p>
                                                    </td>
                                                </tr>
                                                <tr align="center">
                                                    <td width="100%" height="1" colspan="2">
                                                    </td>
                                                </tr>
                                                <input type="hidden" value="<%=strAdmin%>" name="hdnAdmin">
                                                <tr align="center" valign="top">
                                                    <td colspan="2" class="mtt" height="30" valign="middle" align="left">
                                                        &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                                                        <%if (strAdmin == "sh")
                                                          {%>
                                                        <strong>Associate ID :</strong> &nbsp;&nbsp;&nbsp;&nbsp;<a class="hl"><strong><%=intempno%></strong></a>
                                                        &nbsp;&nbsp;&nbsp;&nbsp;<strong>Name :</strong> &nbsp;&nbsp;&nbsp;&nbsp;<a class="hl"><strong>
                                                            <%=strName%></a><strong><a class="mtt">&nbsp;&nbsp;PanNo:&nbsp;&nbsp;</a><a class="hl"><strong><%=strFpanno%></a></strong></a><a
                                                                class="mtt">&nbsp;&nbsp;<strong>Period From :&nbsp;&nbsp;<a class="hl"><strong>
                                                                    <%if (BlnFlg7 == true)
                                                                      {%>1/04/<%=Fyear1%>-31/03/<%=Fyear2%><%}
                                                                      else
                                                                      {%><%=strDOJ%>-31/3/<%=Fyear2%><%}%>
                                                                    <%}
                                                          else
                                                          {%><center>
                                                              <a class="mtt"><strong>Period From :</strong>&nbsp;&nbsp; <a class="hl"><strong>
                                                                  <%if (BlnFlg7 == true)
                                                                    {%>
                                                                  1/04/<%=Fyear1%>
                                                                  - 31/03/<%=Fyear2%><%}
                                                                    else
                                                                    {%><%=strDOJ%>-31/3/<%=Fyear2%></a>
                                                                  <%}%><strong>&nbsp;&nbsp;<a class="mtt">PanNo:</a>&nbsp;<a class="hl"><strong>
                                                                      <%=strFpanno%></a></strong></center>
                                                                    <%}%>
                                                    </td>
                                                </tr>
                                                <tr align="center" valign="top">
                                                    <td colspan="2">
                                                        <table width="96%" border="0" cellspacing="0" cellpadding="0">
                                                            <tr>
                                                                <td align="left" valign="bottom">
                                                                    <%if (BlnFlg7 == false)
                                                                      {%>
                                                                    <table width="908" border="0" cellspacing="0" cellpadding="0">
                                                                        <%}
                                                                      else
                                                                      {%>
                                                                        <table width="60%" border="0" cellspacing="0" cellpadding="0">
                                                                            <%}%>
                                                                            <tr align="left" valign="bottom">
                                                                                <td width="66">
                                                                                    <a href="Form16_SalaryDetails.aspx?empno=<%=decodeEmp%>&Admin=sh&Year=<%=strSYear%>" onmouseout="MM_swapImgRestore()"
                                                                                        onmouseover="MM_swapImage('Image19','','images/new_sal_but2.gif',1)">
                                                                                        <img src="images/new_sal_but1.gif" name="Image19" width="66" height="23" border="0"></a>
                                                                                </td>
                                                                                <td width="147">
                                                                                    <img src="images/new_annual_but2.gif" width="147" height="23">
                                                                                </td>
                                                                                <%if (BlnFlg7 == false)
                                                                                  {%>
                                                                                <td width="166">
                                                                                    <a href="Form16_PrevEmpDetails.aspx?empno=<%=decodeEmp%>&Admin=sh&Year=<%=strSYear%>" onmouseout="MM_swapImgRestore()"
                                                                                        onmouseover="MM_swapImage('Image20','','images/new_pre_but2.gif',1)">
                                                                                        <img src="images/new_pre_but1.gif" name="Image20" width="166" height="23" border="0"></a>
                                                                                </td>
                                                                                <%}%>
                                                                                <%if (strForm16 == false)
                                                                                  {%><td width="146">
                                                                                      <a href="Fn_Prev_HRA_Det.asp?empno=<%=decodeEmp%>&Admin=sh&Year=<%=strSYear%>" onmouseout="MM_swapImgRestore()"
                                                                                          onmouseover="MM_swapImage('Image21','','images/new_preeh_but2.gif',1)">
                                                                                          <img src="images/new_preeh_but1.gif" name="Image21" width="146" height="23" border="0"></a>
                                                                                  </td>
                                                                                <%}%>
                                                                                <td width="100">
                                                                                    <a href="Form16_CurrentHRADetails.aspx?empno=<%=decodeEmp%>&Admin=sh&Year=<%=strSYear%>" onmouseout="MM_swapImgRestore()"
                                                                                        onmouseover="MM_swapImage('Image141','','images/new_cur_but2.gif',1)">
                                                                                        <img src="images/new_cur_but1.gif" name="Image141" width="100" height="23" border="0"
                                                                                            id="Image141"></a>
                                                                                </td>
                                                                                <td width="87">
                                                                                    <a href="Form16_Section80.aspx?empno=<%=decodeEmp%>&Admin=sh&Year=<%=strSYear%>" onmouseout="MM_swapImgRestore()"
                                                                                        onmouseover="MM_swapImage('Image17','','images/new_sec80_but2.gif',1)">
                                                                                        <img src="images/new_sec80_but1.gif" name="Image17" width="87" height="23" border="0"></a>
                                                                                </td>
                                                                                <td width="87">
                                                                                    <a href="Form16_Section88.aspx?empno=<%=decodeEmp%>&Admin=sh&Year=<%=strSYear%>" onmouseout="MM_swapImgRestore()"
                                                                                        onmouseover="MM_swapImage('Image13','','images/new_sec88_but2.gif',1)">
                                                                                        <img src="images/new_sec88_but1.gif" name="Image13" width="87" height="23" border="0"></a>
                                                                                </td>
                                                                                <td width="87">
                                                                                    <a href="Form16_Computation.aspx?empno=<%=decodeEmp%>&Admin=sh&Year=<%=strSYear%>" onmouseout="MM_swapImgRestore()"
                                                                                        onmouseover="MM_swapImage('Image11','','images/new_com_but2.gif',1)">
                                                                                        <img src="images/new_com_but1.gif" name="Image11" width="87" height="23" border="0"></a>
                                                                                </td>
                                                                                <td>
                                                                                    &nbsp;
                                                                                </td>
                                                                                <td width="146">
                                                                                    &nbsp;
                                                                                </td>
                                                                            </tr>
                                                                            <tr align="left" valign="bottom">
                                                                                <td width="66" height="1" bgcolor="#84B0C7">
                                                                                </td>
                                                                                <td width="147" height="1">
                                                                                </td>
                                                                                <%if (BlnFlg7 == false)
                                                                                  {%><td width="166" hight="1" bgcolor="#84B0C7">
                                                                                  </td>
                                                                                <%}%>
                                                                                <%if (strForm16 == false)
                                                                                  { %><td width="146" hight="1" bgcolor="#84B0C7">
                                                                                  </td>
                                                                                <%}%>
                                                                                <td width="100" height="1" bgcolor="#84B0C7">
                                                                                </td>
                                                                                <td width="87" height="1" bgcolor="#84B0C7">
                                                                                </td>
                                                                                <td width="87" height="1" bgcolor="#84B0C7">
                                                                                </td>
                                                                                <td width="87" height="1" bgcolor="#84B0C7">
                                                                                </td>
                                                                                <td width="87" height="1" bgcolor="#84B0C7">
                                                                                </td>
                                                                                <td width="146" height="1" bgcolor="#84B0C7">
                                                                                </td>
                                                                            </tr>
                                                                        </table>
                                                                        <tr>
                                                                            <td height="10">
                                                                            </td>
                                                                        </tr>
                                                                        <tr>
                                                                            <td align="left" valign="top">
                                                                                <table width="100%" border="0" cellpadding="3" cellspacing="0" class="mtt">
                                                                                    <tr>
                                                                                        <td bgcolor="#F4F4F4" style="border-right: 1px solid #CCCCCC; border-left: 1px solid #CCCCCC">
                                                                                            <strong>Annual &amp; Other Earnings </strong>
                                                                                        </td>
                                                                                    </tr>
                                                                                    <tr>
                                                                                        <td align="right" valign="top" style="border: 1px solid #CCCCCC">
                                                                                            <table width="95%" border="0" cellpadding="0" cellspacing="0" class="mtt">
                                                                                                <tr>
                                                                                                    Cummulative&nbsp;
                                                                                                    <asp:Button runat="server" ID="btnGo1" Text="Go" OnClick="btnGo1_Click" />
                                                                                                    <%--<input type="button" value="Go" name="Go1" onclick="javascript:fnDetails1();">--%>
                                                                                                    &nbsp;&nbsp;Month&nbsp;
                                                                                                    <asp:DropDownList ID="ddlOFMonth" runat="server" Style="color: #010066; font-family: Verdana;
                                                                                                        font-size: 8pt">
                                                                                                    </asp:DropDownList>
                                                                                                    Year&nbsp;
                                                                                                    <asp:DropDownList ID="ddlYear" runat="server" Style="color: #010066; font-family: Verdana;
                                                                                                        font-size: 8pt">
                                                                                                    </asp:DropDownList>
                                                                                                    &nbsp;
                                                                                                    <asp:Button runat="server" ID="btnGo" Text="Go" OnClick="btnGo_Click" />
                                                                                                    <%-- <input type="button" value="Go" name="Go" onclick="javascript:fnDetails();">--%>
                                                                                                </tr>
                                                                                            </table>
                                                                                        </td>
                                                                                    </tr>
                                                                                    <tr>
                                                                                        <td align="left" valign="top">
                                                                                            <div align="left">
                                                                                                <table border="0" width="100%" cellpadding="0" cellspacing="0" class="mtt">
                                                                                                    <tr>
                                                                                                        <td width="70%">
                                                                                                            <asp:GridView Width="100%" border="0" CellPadding="2" CellSpacing="1" bgcolor="#C1C1C1"
                                                                                                                class="mtt" runat="server" ID="gvEarningAmntTax" OnRowDataBound="gvEarningAmntTax_RowDataBound"
                                                                                                                ShowFooter="true" ShowHeaderWhenEmpty="true" OnRowCreated="gvEarningAmntTax_RowCreated">
                                                                                                                <%-- <Columns>
                                                                                                                <asp:BoundField DataField="lov_code" HeaderText="Earning" />
                                                                                                                 <asp:BoundField DataField="Earning" HeaderText="Earning" />
                                                                                                                    <asp:TemplateField HeaderText="AMount" ItemStyle-Width="110px">
                                                                                                                        <EditItemTemplate >
                                                                                                                            <asp:TextBox ID="txtAmount" Text='<%# Eval("Amount") %>' runat="server"  />
                                                                                                                        </EditItemTemplate >
                                                                                                                    </asp:TemplateField> 
                                                                                                                    <asp:TemplateField HeaderText="Tax Amount" ItemStyle-Width="110px" >
                                                                                                                        <EditItemTemplate >
                                                                                                                            <asp:TextBox ID="txtTaxAmount" Text='<%# Eval("Tax Amount") %>' runat="server" />
                                                                                                                        </EditItemTemplate >
                                                                                                                    </asp:TemplateField>
                                                                                                                </Columns>--%>
                                                                                                            </asp:GridView>
                                                                                                            <%-- <table width="100%" border="0" cellpadding="2" cellspacing="1" bgcolor="#C1C1C1"
                                                                                                                            class="mtt">
                                                                                                                            <tr align="center" bgcolor="#E1E1E1">
                                                                                                                                <td width="170" align="left">
                                                                                                                                    <strong>Earning</strong>
                                                                                                                                </td>
                                                                                                                                <td width="200">
                                                                                                                                    <strong>Amount</strong>
                                                                                                                                </td>
                                                                                                                                <td>
                                                                                                                                    <strong>Tax Amount </strong>
                                                                                                                                </td>
                                                                                                                            </tr>--%>
                                                                                                            <%--    <%	 inti = 0
								     strsql1="select lov_code,lov_shrt_desc from lov_details where lov_type='ANNUALEARN'  order by  lov_code"
									 rsEarnDesc.Open strsql1,objconn,3,3
									 if not(rsEarnDesc.EOF and rsEarnDesc.BOF) THEN 
										do while not  rsEarnDesc.EOF
                                  		inti = inti + 1
                                  		strlov2 = strlov2 & "," & rsEarnDesc("lov_code")
                                  		strsql= " select a.annual_allow_code as annualcode,isnull(sum(annual_allow_amt),0) as amnt,isnull(sum(a.annual_tax_amt),0) as tax " & _
												" from f16_annual_trans a,lov_details b where a.annual_allow_code=b.lov_code and a.annual_allow_code='"& rsEarnDesc("lov_code") &"' and CAST(a.ASS_ID AS NUMERIC)='"&struserid&"' and fy_code = "&fyear2&" "
                                           												
												
										IF Request.QueryString("view")  <> "y" then
										
										    if Request.Form("cmbOFMonth") = "" then
										       
										           strMonth = cdbl(intmnth)
										       
										    end if
											strsql= strsql & " and  AMonth ='"& strMonth &"' and AYear = '"&strYear&"' " 
										end if
										
										
											strsql= strsql & " group by  a.annual_allow_code "
										
										
									
												
										rsAmnt.Open strsql,objconn,3,3 
										
											if not(rsAmnt.EOF and rsAmnt.BOF) THEN 
												intAmt =rsAmnt("amnt")
												intTaxAmt =rsAmnt("tax")  
											end if
                                                                                                                            %>--%>
                                                                                                            <%--<tr align="center" bgcolor="#FFFFFF">
                                                                                                                                <tr align="center" bgcolor="#FFFFFF">
                                                                                                                                    <td width="170" align="left">
                                                                                                                                        <%=rsEarnDesc("lov_shrt_desc")%>
                                                                                                                                    </td>
                                                                                                                                    <td align="center">
                                                                                                                                        <input type="text" name="txtAmnt<%=inti%>" <%if not(rsAmnt.EOF and rsAmnt.BOF) THEN %>
                                                                                                                                            value="<%=rsAmnt("amnt")%>" <%end if%> size="15" onblur="Javascript:if(checkDecimal(9,2,this)){fnCheckAmt(this);}"
                                                                                                                                            maxlength="9" style="font-size: 8pt; font-family: Arial; color: black; border: 1 solid black">
                                                                                                                                    </td>
                                                                                                                                    <td align="center" size="10">
                                                                                                                                        <input type="text" name="txtTax<%=inti%>" <%if not(rsAmnt.EOF and rsAmnt.BOF) THEN %>
                                                                                                                                            value="<%=rsAmnt("tax")%>" <%end if%> size="6" onblur="Javascript:if(checkDecimal(9,2,this)){fnCheckAmt(this);}"
                                                                                                                                            maxlength="9" style="font-size: 8pt; font-family: Arial; color: black; border: 1 solid black">
                                                                                                                                    </td>
                                                                                                                                    <%
										   if not(rsAmnt.EOF and rsAmnt.BOF) THEN 
												totAmt=totAmt+rsAmnt("amnt")
												totTax=totTax+rsAmnt("tax")
											end if %>
                                                                                                                                </tr>
                                                                                                                                <%rsAmnt.Close 
										rsEarnDesc.MoveNext
										loop 
										end if
										rsEarnDesc.Close%>
                                                                                                                                <tr align="center" bgcolor="#FFFFFF">
                                                                                                                                    <td colspan="3" align="left">
                                                                                                                                        &nbsp;
                                                                                                                                    </td>
                                                                                                                                </tr>
                                                                                                                                <tr align="center" bgcolor="#FFFFFF">
                                                                                                                                    <td align="left">
                                                                                                                                        <strong>Total:</strong>
                                                                                                                                    </td>
                                                                                                                                    <%if (blnflag==true) { %>
                                                                                                                                    <% 
										totAmt=totAmt + rsOther("annual_allow_amt")
                                                                                                                                    %>
                                                                                                                                    <%}else{ %>
                                                                                                                                    <% 
										totAmt=totAmt + Request.Form("txtAmnt")
                                                                                                                                    %>
                                                                                                                                    <%} %>
                                                                                                                                    <td>
                                                                                                                                        <b>
                                                                                                                                            <%=totAmt%></b>
                                                                                                                                    </td>
                                                                                                                                    <td>
                                                                                                                                        <b>
                                                                                                                                            <%=totTax%></b>
                                                                                                                                    </td>
                                                                                                                                </tr>
                                                                                                                        </table>--%>
                                                                                                        </td>
                                                                                                        <td width="30%" align="right" valign="top">
                                                                                                            <div>
                                                                                                                <table border="1" cellpadding="0" cellspacing="1" width="97%" class="mtt">
                                                                                                                    <tr color="#ffffff">
                                                                                                                        <td width="33%" align="center">
                                                                                                                            Earning Type &nbsp;
                                                                                                                        </td>
                                                                                                                        <td width="34%" align="center">
                                                                                                                            &nbsp;
                                                                                                                            <asp:DropDownList ID="ddlEarning" runat="server" Style="color: #010066; font-family: Verdana;
                                                                                                                                font-size: 8pt" OnSelectedIndexChanged="ddlEarning_SelectedIndexChanged" AutoPostBack="true">
                                                                                                                            </asp:DropDownList>
                                                                                                                        </td>
                                                                                                                    </tr>
                                                                                                                </table>
                                                                                                                <asp:GridView ID="gvEarnAmnt" runat="server" border="1" CellPadding="0" CellSpacing="1"
                                                                                                                    Width="97%" class="mtt" OnRowDataBound="gvEarnAmnt_RowDataBound">
                                                                                                                </asp:GridView>
                                                                                                            </div>
                                                                                                        </td>
                                                                                                    </tr>
                                                                                                </table>
                                                                                            </div>
                                                                                        </td>
                                                                                    </tr>
                                                                                    <tr>
                                                                                        <td>
                                                                                            &nbsp;
                                                                                        </td>
                                                                                    </tr>
                                                                                </table>
                                                                            </td>
                                                                        </tr>
                                                                        <tr>
                                                                            <td>
                                                                                &nbsp;
                                                                            </td>
                                                                        </tr>
                                                                    </table>
                                                                </td>
                                                            </tr>
                                                        </table>
                                                    </td>
                                                </tr>
                                                <input type="hidden" value="<%=strlov2%>" name="hdnLov">
                                                <input type="hidden" value="<%=inti%>" name="hdnNo">
                                                <tr align="center" valign="top">
                                                    <td colspan="2">
                                                        &nbsp;
                                                    </td>
                                                </tr>
                                                <tr align="center">
                                                    <td colspan="2">
                                                        <asp:Button ID="btnSubmit" runat="server" CssClass="submitClass" Height="21" Width="81"
                                                            OnClick="btnSubmit_Click" Visible="false" />
                                                        &nbsp;&nbsp;
                                                        <asp:Button ID="btnReset" runat="server" CssClass="resetClass" Visible="true" Height="21"
                                                            Width="81" />
                                                        <asp:Button ID="btnCanel" runat="server" CssClass="cancelClass" Visible="true" OnClick="btnCanel_Click"
                                                            Height="21" Width="81" />
                                                    </td>
                                                </tr>
                                                <tr align="center">
                                                    <td colspan="2">
                                                        &nbsp;
                                                    </td>
                                                </tr>
                                            </center>
                                    </table>
                                </td>
                            </tr>
                            <tr>
                                <td align="middle" valign="top" bgcolor="#ffffff">
                                    &nbsp;
                                </td>
                            </tr>
                    </table>
                    </form>
                </td>
            </tr>
        </tbody>
    </table>
</body>
