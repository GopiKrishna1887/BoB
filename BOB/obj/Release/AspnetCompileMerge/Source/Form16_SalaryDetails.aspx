<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Form16_SalaryDetails.aspx.cs"
    Inherits="Leave_Attendance.Form16_SalaryDetails" EnableEventValidation="false" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1" />
    <link href="images/style.css" rel="stylesheet" type="text/css" />
    <title>Salary Details</title>

    <script language="JavaScript" type="text/JavaScript">
<!--

    function fnGetvalues() {
        document.frmSalaryDet.action = "Form16_SalaryDetails.aspx?empno=" + document.frmSalaryDet.txtAid.value
        document.frmSalaryDet.submit();
    }

    function openWindow(url) {
        var browser_type = navigator.appName
        var browser_version = parseInt(navigator.appVersion)
        var wd = 700; //screen.width;
        var ht = 445; //screen.height;	

        if (browser_type == "Microsoft Internet Explorer" && browser_version >= 4) {
            // alert("in iff")
            window.open(url, "", "scrollbars=yes,resizable=yes,external.maximized=yes,ControlBox=no,top=40,left=40 width=" + wd + ",height=" + ht)
        } else if (browser_type == "Netscape" && browser_version >= 4) {
            windowFeatures = 'width=' + wd + ',height=' + ht + ',ControlBox=no,ControlBox=no,toolbar=0,location=0,directories=0,status=0,menuBar=0,titlebar=0,scrollBars=0,resizable=0,screenx=0,screeny=0';
            //alert("in else")
            return window.open(url, "win", windowFeatures)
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
        var i, j = 0, x, a = MM_swapImage.arguments; document.MM_sr = new Array; for (i = 0; i < (a.length - 2) ; i += 3)
            if ((x = MM_findObj(a[i])) != null) { document.MM_sr[j++] = x; if (!x.oSrc) x.oSrc = x.src; x.src = a[i + 2]; }
    }

    //-->
    </script>

    <style type="text/css">
        .style4 {
            font-weight: bold;
        }
    </style>
    <style type="text/css">
        body {
            font-family: Effra, Helvetica Neue, Segoe UI !important;
        }

        .mtt {
            font-family: Effra, Helvetica Neue, Segoe UI !important;
            font-size: 10.5pt;
        }
    </style>
</head>
<body oncontextmenu="return false" leftmargin="0" topmargin="0" rightmargin="0" bottommargin="0"
    onload="MM_preloadImages('images/b_home_over.gif','images/b_submit_hover.gif','images/b_cancel_hover.gif','images/b_reset_hover.gif','images/b_cancel_over.gif','images/next_but2.gif','images/new_pre_but2.gif','images/new_preeh_but2.gif','images/new_cur_but2.gif','images/new_sec80_but2.gif','images/new_sec88_but2.gif','images/new_com_but2.gif','images/new_annual_but2.gif')">
    <form name="frmSalaryDet" id="frmSalaryDet" runat="server">
        <table cellspacing="0" cellpadding="0" width="100%" border="0">
            <tbody>
                <%-- <%
			
	dim intITRefund		
	intITRefund = 0
	strsql = "select isnull(sum(pay_earn_ded_amt),0) from payslipd with(nolock) where "&_
	         "pay_code = 'A33' and P_year = '"&Fyear1&"' and CAST(ASS_ID AS NUMERIC)="& intempno&" "
	         
	          objrs.Open strSQL,strConString,3,3
				if not (objrs.EOF and objrs.BOF) then
				
				end if
			objrs.Close 
 
            %>--%>
                <tr>
                    <td width="100%" valign="top">
                        <form name="LeaveAppFrm" action="leave_applicationvam.asp?frmName=ADD" method="post">
                            <table cellspacing="0" cellpadding="0" width="100%" border="0">
                                <tbody>
                                    <tr>
                                        <td width="100%" height="13" align="left" bgcolor="#008c95">
                                            <table cellspacing="0" cellpadding="0" width="100%" border="0">
                                                <tbody>
                                                    <tr>
                                                        <td width="22%" height="40" style="color: #fff; font-size: 14pt; font-family: arial">&nbsp;&nbsp;&nbsp;Salary Details
                                                        </td>
                                                        <td width="73%" height="30" align="right">
                                                            <marquee style="font-size: 8pt; color: #ffffff; font-family: Verdana" scrolldelay="150"
                                                                width="600" height="13">
                    <%--  <%=strchk%>--%>
                    </marquee>
                                                        </td>
                                                        <td valign="middle" align="right" width="5%" height="30">
                                                            <a href="https://mysite.cyient.com" style="outline: none">
                                                                <img src="images_new/Home_icon.png" style="border: none"></a>&nbsp;&nbsp;
                                                        </td>
                                                    </tr>
                                                </tbody>
                                            </table>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td bgcolor="#e1e1e1">
                                            <table width="100%" border="0" cellpadding="6" cellspacing="0" class="mtt">
                                                <tr>
                                                    <td>&nbsp;
                                                    </td>
                                                    <td align="right">
                                                        <strong>DOJ:</strong>
                                                    </td>
                                                    <td align="left" class="dd" style="font-size: 10pt">&nbsp;<%=strDOJ%>
                                                    </td>
                                                    <td align="right">
                                                        <strong>Financial Year: </strong>
                                                    </td>
                                                    <td align="left">
                                                        <asp:DropDownList ID="ddlFinancialYear" runat="server" OnSelectedIndexChanged="ddlFinancialYear_SelectedIndexChanged"
                                                            AutoPostBack="true">
                                                        </asp:DropDownList>
                                                        <%--         
                                                <select name="Year" onchange="fnGetvalues();" style="color: Blue; font-family: Verdana;
                                                    font-size: 8pt">
                                                    <% 
                           
                            StrSql ="SELECT DISTINCT '20'+substring(m_fin_year,3,2) as M_TO_DATE,M_Fin_year FROM F16_FIN_YEAR_NEW with(nolock) WHERE year(m_to_date)>2009"
                            Objrs.Open strsql,objConn,3,3
                            if(not Objrs.EOF  or Objrs.BOF) then 
                               DO WHILE NOT Objrs.EOF 
                               if(trim(Request.Form("Year"))<>"" or trim(Request.QueryString("Year"))<>"")then                       
                                                    %>
                                                    <option value="<%=cdbl(Objrs("M_TO_DATE"))%>" <%if(trim(Objrs("M_TO_DATE")) = trim(Request.Form("Year")) or trim(Objrs("M_TO_DATE")) = trim(Request.QueryString("Year")))then%>selected<%end if%>>
                                                        <%=(cdbl(Objrs("M_TO_DATE"))-1)%>-<%=Objrs("M_TO_DATE")%></option>
                                                    <%else%>
                                                    <option value="<%=cdbl(Objrs("M_TO_DATE"))%>" <%if(trim(Objrs("M_TO_DATE")) =Fyear2)then%>selected<%end if%>>
                                                        <%=(cdbl(Objrs("M_TO_DATE"))-1)%>-<%=Objrs("M_TO_DATE")%></option>
                                                    <%     end if
                            Objrs.MoveNext 
                        loop
                       end if 
                     Objrs.Close 
                                                    %>
                                                </select>--%>
                                                    </td>
                                                    <td>&nbsp;
                                                    </td>
                                                    <td align="center">&nbsp;
                                                    </td>
                                                    <td height="25">&nbsp;
                                                    </td>
                                                </tr>
                                            </table>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td align="center" valign="top" bgcolor="#ffffff">&nbsp;&nbsp;<table cellspacing="0" cellpadding="2" width="98%">
                                            <tbody>
                                                <center>
                                                    <tr>
                                                        <td align="left" bgcolor="#889da4" style="font-family: arial; font-size: 12pt; color: #fff">
                                                            <strong><span style="letter-spacing: 1pt">&nbsp;&nbsp;Salary Details </span></strong>
                                                        </td>
                                                        <td align="right" width="50%" bgcolor="#889da4" height="25">
                                                            <a title="Help" href="##" onclick="javascript:openWindow('documents/F16Manual.pdf')">
                                                                <img border="0" src="images_new/help_icon-min.png" id="Img1" name="fpAnimswapImgFP14"
                                                                    dynamicanimation="fpAnimswapImgFP14" lowsrc="images/b_help_over.gif"></a>
                                                        </td>
                                                    </tr>
                                                    <tr align="center">
                                                        <td width="100%" height="1" colspan="2"></td>
                                                    </tr>
                                                    <tr align="left" valign="top">
                                                        <td colspan="2" class="mtt" height="30" valign="middle">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                                                        <%if (strAdmin == "sh")
                                                            {%>
                                                            <strong>Associate ID :</strong> &nbsp;&nbsp;&nbsp;&nbsp;<a class="hl"><strong><%=intempno%></strong></a>
                                                            &nbsp;&nbsp;&nbsp;&nbsp;<strong>Name :</strong> &nbsp;&nbsp;&nbsp;&nbsp;<a class="hl"><strong>
                                                                <%=strName%></a><strong><a class="mtt">&nbsp;&nbsp;PanNo:&nbsp;&nbsp;</a><a class="hl"><strong><%=strFpanno%></a></strong></a><a
                                                                    class="mtt">&nbsp;&nbsp;<strong>Period From :&nbsp;&nbsp;<a class="hl" style="font-size: 10pt"><strong>
                                                                        <%if (BlnFlg7 == true)
                                                                            { %>1/04/<%=Fyear1%>-31/03/<%=Fyear2%><%}
                                                                                                                else
                                                                                                                {%><%=strDOJ%>-31/3/<%=Fyear2%><%}%>
                                                                        <%}
                                                                            else
                                                                            {%><center>
                                                              <a class="mtt"><strong>Period From :</strong>&nbsp; <a class="hl" style="font-size: 10pt">
                                                                  <strong>
                                                                      <%if (BlnFlg7 == true)
                                                                          { %>
                                                                      1/04/<%=Fyear1%>
                                                                      - 31/03/<%=Fyear2%><%}
                                                                                             else
                                                                                             {%><%=strDOJ%>-31/3/<%=Fyear2%></a>
                                                                  <%}%><strong>&nbsp;&nbsp;<a class="mtt">PanNo:</a>&nbsp;<a class="hl" style="font-size: 10pt"><strong><%=strFpanno%></a></strong></center>
                                                                        <%}%>
                                                        </td>
                                                    </tr>
                                                    <tr align="center" valign="top">
                                                        <td colspan="2">
                                                            <table width="96%" border="0" cellpadding="0" cellspacing="0" class="mtt">
                                                                <tr>
                                                                    <td align="left" valign="bottom">
                                                                        <%if (BlnFlg7 == false)
                                                                            { %>
                                                                        <table border="0" cellspacing="0" cellpadding="0">
                                                                            <%}
                                                                                else
                                                                                {%>
                                                                            <table border="0" cellspacing="0" cellpadding="0">
                                                                                <%}%>
                                                                                <tr align="left" valign="bottom">
                                                                                    <td width="66">
                                                                                        <img src="images/new_sal_but2.gif" width="66" height="23">
                                                                                    </td>
                                                                                    <%if (strAdmin == "sh")
                                                                                        {%>
                                                                                    <td width="147">
                                                                                        <a href="Form16_AnnualEarnings1.aspx?empno=<%=decodeEmp%>&Admin=<%=strAdmin%>&Year=<%=strSYear%>"
                                                                                            onmouseout="MM_swapImgRestore()" onmouseover="MM_swapImage('Image15','','images/new_annual_but2.gif',1)">
                                                                                            <img src="images/new_annual_but1.gif" name="Image15" width="147" height="23" border="0" /></a>
                                                                                    </td>
                                                                                    <%}
                                                                                        else
                                                                                        {%>
                                                                                    <td width="147">
                                                                                        <a href="Form16_AnnualEarnings.aspx?empno=<%=decodeEmp%>&Admin=<%=strAdmin%>&Year=<%=strSYear%>"
                                                                                            onmouseout="MM_swapImgRestore()" onmouseover="MM_swapImage('Image15','','images/new_annual_but2.gif',1)">
                                                                                            <img src="images/new_annual_but1.gif" name="Image15" width="147" height="23" border="0" /></a>
                                                                                    </td>
                                                                                    <%}%>
                                                                                    <%if (BlnFlg7 == false)
                                                                                        {%><td width="166">
                                                                                      <a href="Form16_PrevEmpDetails.aspx?empno=<%=decodeEmp%>&Admin=<%=strAdmin%>&Year=<%=strSYear%>"
                                                                                          onmouseout="MM_swapImgRestore()" onmouseover="MM_swapImage('Image20','','images/new_pre_but2.gif',1)">
                                                                                          <img src="images/new_pre_but1.gif" name="Image20" width="166" height="23" border="0" /></a>
                                                                                  </td>
                                                                                    <%}%>
                                                                                    <%if (strForm16 == false)
                                                                                        {%>
                                                                                    <td width="146">
                                                                                        <a href="Fn_Prev_HRA_Det.asp?empno=<%=decodeEmp%>&Admin=<%=strAdmin%>&Year=<%=strSYear%>"
                                                                                            onmouseout="MM_swapImgRestore()" onmouseover="MM_swapImage('Image21','','images/new_preeh_but2.gif',1)">
                                                                                            <img src="images/new_preeh_but1.gif" name="Image21" width="146" height="23" border="0" /></a>
                                                                                    </td>
                                                                                    <%}%>
                                                                                    <td width="100">
                                                                                        <a href="Form16_CurrentHRADetails.aspx?empno=<%=decodeEmp%>&Admin=<%=strAdmin%>&Year=<%=strSYear%>"
                                                                                            onmouseout="MM_swapImgRestore()" onmouseover="MM_swapImage('Image141','','images/new_cur_but2.gif',1)">
                                                                                            <img src="images/new_cur_but1.gif" name="Image141" width="100" height="23" border="0"
                                                                                                id="Image141" /></a>
                                                                                    </td>
                                                                                    <td width="87" align="left">
                                                                                        <a href="Form16_Section80.aspx?empno=<%=decodeEmp%>&Admin=<%=strAdmin%>&Year=<%=strSYear%>"
                                                                                            onmouseout="MM_swapImgRestore()" onmouseover="MM_swapImage('Image17','','images/new_sec80_but2.gif',1)">
                                                                                            <img src="images/new_sec80_but1.gif" name="Image17" width="87" height="23" border="0" /></a>
                                                                                    </td>
                                                                                    <td width="87">
                                                                                        <a href="Form16_Section88.aspx?empno=<%=decodeEmp%>&Admin=<%=strAdmin%>&Year=<%=strSYear%>"
                                                                                            onmouseout="MM_swapImgRestore()" onmouseover="MM_swapImage('Image13','','images/new_sec88_but2.gif',1)">
                                                                                            <img src="images/new_sec88_but1.gif" name="Image13" width="87" height="23" border="0" /></a>
                                                                                    </td>
                                                                                    <td width="87">
                                                                                        <a href="Form16_Computation.aspx?empno=<%=decodeEmp%>&Admin=<%=strAdmin%>&Year=<%=strSYear%>"
                                                                                            onmouseout="MM_swapImgRestore()" onmouseover="MM_swapImage('Image11','','images/new_com_but2.gif',1)">
                                                                                            <img src="images/new_com_but1.gif" name="Image11" width="87" height="23" border="0" /></a>
                                                                                    </td>
                                                                                    <td>&nbsp;
                                                                                    </td>
                                                                                    <td width="146">&nbsp;
                                                                                    </td>
                                                                                </tr>
                                                                                <tr align="left" valign="bottom">
                                                                                    <td width="66" height="1"></td>
                                                                                    <td width="147" height="1" bgcolor="#84B0C7"></td>
                                                                                    <%if (BlnFlg7 == false)
                                                                                        {%>
                                                                                    <td width="166" height="1" bgcolor="#84B0C7"></td>
                                                                                    <%}%>
                                                                                    <%if (strForm16 == false)
                                                                                        {%>
                                                                                    <td width="146" height="1" bgcolor="#84B0C7"></td>
                                                                                    <%}%>
                                                                                    <td width="100" height="1" bgcolor="#84B0C7"></td>
                                                                                    <td width="87" height="1" bgcolor="#84B0C7"></td>
                                                                                    <td width="87" height="1" bgcolor="#84B0C7"></td>
                                                                                    <td width="87" height="1" bgcolor="#84B0C7"></td>
                                                                                    <td width="87" height="1" bgcolor="#84B0C7"></td>
                                                                                    <td width="146" height="1" bgcolor="#84B0C7"></td>
                                                                                </tr>
                                                                            </table>
                                                                    </td>
                                                                </tr>
                                                                <tr>
                                                                    <td height="10"></td>
                                                                </tr>
                                                                <tr>
                                                                    <td align="left" valign="top">
                                                                        <table width="100%" border="0" cellpadding="5" cellspacing="1" bgcolor="#C1C1C1"
                                                                            class="mtt">
                                                                            <tr align="center" bgcolor="#E1E1E1">
                                                                                <td width="110">
                                                                                    <span class="style4">Period</span>
                                                                                </td>
                                                                                <td class="style1">
                                                                                    <strong>Apr<br>
                                                                                        <%=Fyear1%></strong>
                                                                                </td>
                                                                                <td>
                                                                                    <span class="style1"><strong>May<br>
                                                                                        <%=Fyear1%></strong></span>
                                                                                </td>
                                                                                <td>
                                                                                    <span class="style1"><strong>Jun<br>
                                                                                        <%=Fyear1%></strong></span>
                                                                                </td>
                                                                                <td>
                                                                                    <span class="style1"><strong>July<br>
                                                                                        <%=Fyear1%></strong></span>
                                                                                </td>
                                                                                <td>
                                                                                    <span class="style1"><strong>Aug<br>
                                                                                        <%=Fyear1%></strong></span>
                                                                                </td>
                                                                                <td>
                                                                                    <span class="style1"><strong>Sep<br>
                                                                                        <%=Fyear1%></strong></span>
                                                                                </td>
                                                                                <td>
                                                                                    <span class="style1"><strong>Oct<br>
                                                                                        <%=Fyear1%></strong></span>
                                                                                </td>
                                                                                <td>
                                                                                    <span class="style1"><strong>Nov<br>
                                                                                        <%=Fyear1%></strong></span>
                                                                                </td>
                                                                                <td>
                                                                                    <span class="style1"><strong>Dec<br>
                                                                                        <%=Fyear1%></strong></span>
                                                                                </td>
                                                                                <td>
                                                                                    <span class="style1"><strong>Jan<br>
                                                                                        <%=Fyear2%></strong></span>
                                                                                </td>
                                                                                <td>
                                                                                    <span class="style1"><strong>Feb<br>
                                                                                        <%=Fyear2%></strong></span>
                                                                                </td>
                                                                                <td>
                                                                                    <span class="style1"><strong>Mar<br>
                                                                                        <%=Fyear2%></strong></span>
                                                                                </td>
                                                                                <td>
                                                                                    <strong>TOTAL</strong>
                                                                                </td>
                                                                            </tr>
                                                                            <%-- <%                     
										
										  
	            	  strSql=" SELECT ASS_ID, P_MONTH, P_YEAR, PAY_CODE, isnull(sum(PAY_EARN_DED_AMT),0) as PAY_AMOUNT "&_
							 " FROM f16_mon_trans with(nolock) WHERE CAST(ASS_ID AS NUMERIC)="& intempno&"   "&_
							 " GROUP BY ASS_ID, P_MONTH, P_YEAR, PAY_CODE " &_
							 " ORDER BY PAY_CODE "
					
					
							objRs.Open strSql,objConn,3,3
										
					function fngetpayvalue(strpaycode)
					 
						 select Case strPayCode
									case "A00"
										intBasicRt = FormatNumber(fnPersinFormat(intpayRate,2),2) 
										intBasicAmt = FormatNumber(fnPersinFormat(intpayEarnDedAmt,2),2)
										intBasicArr = FormatNumber(fnPersinFormat(intPayArrAmt,2),2) 
									case "A01"	
										intHRARt = FormatNumber(fnPersinFormat(intpayRate,2),2)
										intHRAAmt = FormatNumber(fnPersinFormat(intpayEarnDedAmt,2),2)
										intHRAArr = FormatNumber(fnPersinFormat(intPayArrAmt,2),2)
									case "A02"
										intConRt = FormatNumber(fnPersinFormat(intpayRate,2),2) 
										intConAmt = FormatNumber(fnPersinFormat(intpayEarnDedAmt,2),2) 
										intConArr = FormatNumber(fnPersinFormat(intPayArrAmt,2),2)  
									case "A15"
										intStaffWelRt = FormatNumber(fnPersinFormat(intpayRate,2),2)
										intStaffWelAmt = FormatNumber(fnPersinFormat(intpayEarnDedAmt,2),2) 
										intStaffWelArr = FormatNumber(fnPersinFormat(intPayArrAmt,2),2)
									case "A16"	
										intRDAllRt = FormatNumber(fnPersinFormat(intpayRate,2),2) 
										intRDAllAmt = FormatNumber(fnPersinFormat(intpayEarnDedAmt,2),2) 
										intRDAllArr = FormatNumber(fnPersinFormat(intPayArrAmt,2),2)
									case "A14"	
										intGrdAllRt = FormatNumber(fnPersinFormat(intpayRate,2),2) 
										intGrdAllAmt = FormatNumber(fnPersinFormat(intpayEarnDedAmt,2),2) 
										intGrdAllArr = FormatNumber(fnPersinFormat(intPayArrAmt,2),2)
									case "A04"
										intSplPayRt = FormatNumber(fnPersinFormat(intpayRate,2),2) 
										intSplPayAmt = FormatNumber(fnPersinFormat(intpayEarnDedAmt,2),2) 
										intSplPayArr = FormatNumber(fnPersinFormat(intPayArrAmt,2),2) 
									case "A22"
										intSplAllRt = FormatNumber(fnPersinFormat(intpayRate,2),2) 
										intSplAllAmt = FormatNumber(fnPersinFormat(intpayEarnDedAmt,2),2) 
										intSplAllArr = FormatNumber(fnPersinFormat(intPayArrAmt,2),2) 
									case "A19"														
										intOTAmt = FormatNumber(fnPersinFormat(intpayEarnDedAmt,2),2) 
										intOTArr = FormatNumber(fnPersinFormat(intPayArrAmt,2),2)
									case "A20"														
										intLeEncAmt = FormatNumber(fnPersinFormat(intpayEarnDedAmt,2),2) 
										intLeEncArr = FormatNumber(fnPersinFormat(intPayArrAmt,2),2)
									case "A21"														
										intNSAAmt = FormatNumber(fnPersinFormat(intpayEarnDedAmt,2),2) 
										intNSAArr = FormatNumber(fnPersinFormat(intPayArrAmt,2),2)
									case "A05"														
										intOthAllAmt = FormatNumber(fnPersinFormat(intpayEarnDedAmt,2),2) 
										intOthAllArr = FormatNumber(fnPersinFormat(intPayArrAmt,2),2)
									case "A25"														
										intVehSubAmt = FormatNumber(fnPersinFormat(intpayEarnDedAmt,2),2) 
										intVehSubArr = FormatNumber(fnPersinFormat(intPayArrAmt,2),2) 
									case "A26"
										intRefPolRt = FormatNumber(fnPersinFormat(intpayRate,2),2) 
										intRefPolAmt = FormatNumber(fnPersinFormat(intpayEarnDedAmt,2),2) 
										intRefPolArr = FormatNumber(fnPersinFormat(intPayArrAmt,2),2)
									case "A27"														
										intIncAmt = FormatNumber(fnPersinFormat(intpayEarnDedAmt,2),2) 
										intIncArr = FormatNumber(fnPersinFormat(intPayArrAmt,2),2) 
									case "A33"														
										intBusPassRefAmt = FormatNumber(fnPersinFormat(intpayEarnDedAmt,2),2) 
										intBusPassRefArr = FormatNumber(fnPersinFormat(intPayArrAmt,2),2)
									case Else 
										if (Mid(strPayCode,1,1)="A" and strPayCode<>"A37" AND  strPayCode<>"A38" and  strPayCode<>"A44" and  strPayCode<>"A45"  
										and strPayCode<>"A16" and  strPayCode<>"A14") then
										
										
														
											if trim(objRs("PAY_EARN_DED_AMT"))<> "" then
												intOthEarnAmt = ccur(intOthEarnAmt) + CCur(objRs("PAY_EARN_DED_AMT"))
											end if
											
																						
											intOthEarnAmt = FormatNumber(fnPersinFormat(intOthEarnAmt,2),2)
											
											
									   end if	 	
								end select
	                  fngetpayvalue = strpaycode
	                  end function											
	                
                                                                        %>--%>
                                                                            <tr align="left" bgcolor="#EEEEEE">
                                                                                <td colspan="14">
                                                                                    <strong>Earning Details:</strong>
                                                                                </td>
                                                                            </tr>
                                                                            <asp:Table ID="tblEarningDetails" runat="server" GridLines="Both">
                                                                            </asp:Table>
                                                                            <%-- <% 
						
						dim intJ,intI,intamt
						   DIM strOutput
						   dim strOtherEarnings
                           Dim arrEarnDesc(11)
                           Dim arrEarnCode(11)
                           Dim arrIntTot(12)
                           intamt = "0.00"
                           strOtherEarnings = "'A00','A01','A02','A04','A21','A19','A27','A25','A26','A20','A31','A33','A05','A99'"
                          
                           
                           arrEarnDesc(0) = "Basic:"
                           arrEarnDesc(1) = "HRA:"
                           arrEarnDesc(2) = "Conv:"
                           arrEarnDesc(3) = "Balance of mBA:"
                           arrEarnDesc(4) = "NSA:"
                           
                           arrEarnDesc(5) = "OT:"
                           arrEarnDesc(6) = "Vehicle Subsidy:"
                           arrEarnDesc(7) = "Incentives:"
                           arrEarnDesc(8) = "REF.Policy:"
                           arrEarnDesc(9) = "Leave Encashment:"
                           
                           arrEarnDesc(10) = "Medical Reimb:"
                           arrEarnDesc(11) = "LTA Reimb:"
                           
                           
                           
                           arrEarnCode(0) = "A00" ' --- Basic
                           arrEarnCode(1) = "A01"
                           arrEarnCode(2) = "A02" 
                           arrEarnCode(3) = "A04" 
                           arrEarnCode(4) = "A21"
                           arrEarnCode(5) = "A19" 
                           arrEarnCode(6) = "A25"
                           arrEarnCode(7) = "A27"
                           arrEarnCode(8) = "A26"
                           arrEarnCode(9) = "A20"
                           
                           arrEarnCode(10) = "A14"
                           arrEarnCode(11) = "A16"
                           
                           dim x
                           dim intTotEarnAmt1
                           DIM arrIT(20)
                          
                           FOR intI = 0 to 11
								intamt = "0.00"
								Response.Write "<tr bgcolor='#FFFFFF'>"
								Response.Write "<td align='right'>" & arrEarnDesc(intI) & "</td>"
								x= 0 	   
								intJ = 0
								intTotEarnAmt1 = "0.00"	
								for intJ = 4 to 16									 
									 intamt = "0.00"	
								     x=intj
								  	 								  	 
									 if x >= 13 then
										x= intj - 12
										
										strYear = Fyear2
									 else
										strYear = Fyear1
									 end if
									 
									if cdbl(intJ) <> 16 then 
										if not(objRs.EOF and objRs.BOF) then
											objRs.Filter = 0
											objRs.MoveFirst
										end if	
										if len(x) = 1 then x= "0" & x
										objRs.filter=" P_MONTH = "& x &" and P_YEAR ='"& strYear &"' and PAY_CODE = '"& arrEarnCode(intI)&"' "
										 
										
										if not(objRs.EOF and objRs.BOF) then
										intamt =  replace(FormatNumber((objrs("PAY_AMOUNT")),2),",","")
											 
											 
											 arrIntTot(x) = cdbl(arrIntTot(x)) + cdbl(objrs("PAY_AMOUNT"))
											 
										     intTotEarnAmt1 = cdbl(intTotEarnAmt1) + cdbl(objrs("PAY_AMOUNT"))
										     intTotEarnAmt1 =  replace(FormatNumber((intTotEarnAmt1),2),",","")
										     
										 else
										 intamt = "0.00"										 
										end if
										Response.Write "<td align = right>  "  &  round(intamt,0) &     "</td>"
									else
										Response.Write "<td align = right>"  & round(intTotEarnAmt1,0) &    "</td>"
									end if
								next
								Response.Write "</tr>"			  
							next	
                                                                        %>--%>
                                                                            <%-- <tr bgcolor='#FFFFFF'>
                                                                            <td align='right'>
                                                                                Others
                                                                            </td>
                                                                             <asp:Table ID="tblOthers" runat="server" GridLines="Both">
                                                                        </asp:Table>--%>
                                                                            <%--  <%	
                          Const adFilterConflictingRecords = 5
                          intJ = 0
                          intTotEarnAmt1 = 0
								x = 0
								strOutput=""
								
							   strsql = " SELECT ASS_ID, P_MONTH, P_YEAR,  isnull(sum(PAY_EARN_DED_AMT ),0) as PAY_AMOUNT FROM " &_
										" f16_mon_trans with(nolock) WHERE CAST(ASS_ID AS NUMERIC)='"&intempno&"'  and " &_
										" substring(pay_code,1,1)='A' and  pay_code  not in ('A00','A01','A02','A04','A21','A19','A25','A27','A26','A20','A37','A38','A44','A45','A16','A14') "&_
										
										
										" GROUP BY ASS_ID, P_MONTH, P_YEAR   " 
										
								     objFetchRs1.open strsql,strconstring,3,3
								
								for intJ = 4 to 16
								intamt ="0.00"
									 x=intj
									 if x >= 13 then
										 x= intj - 12
									 	strYear = Fyear2
									 else
										strYear = Fyear1
									 end if
									 
								if cdbl(intJ) <> 16	 then
								
									if not(objFetchRs1.EOF and objFetchRs1.BOF) then
										objFetchRs1.Filter = 0
										objFetchRs1.MoveFirst
									end if
								if len(x) = 1 then x= "0" & x
								
								objFetchRs1.filter=" P_MONTH = "& trim(x) &" and P_YEAR ='"& trim(strYear) &"'  "
								
										if not(objFetchRs1.EOF and objFetchRs1.BOF) then
											    intamt = objFetchRs1("PAY_AMOUNT")
												arrIntTot(x) = cdbl(arrIntTot(x)) + cdbl(objFetchRs1("PAY_AMOUNT"))
												intTotEarnAmt1 = cdbl(intTotEarnAmt1) + cdbl(objFetchRs1("PAY_AMOUNT"))
												
												
										else
												
										end if	
										
										
									 Response.Write "<td align = right>" & round(intamt,0) &   "</td>"
								else
								    Response.Write "<td align = right>"   &   round(intTotEarnAmt1,0)    &   "</td>"		
								end if	
							next
                                                                            %>--%>
                                                                            <%--</tr>--%>
                                                                            <%--  <tr bgcolor="#FFFFFF">
                                                                            <td align="right">
                                                                                <strong>TOTAL:</strong>
                                                                            </td>--%>
                                                                            <%-- <%
                         		
                         		for intJ = 4 to 16
								  	 x=intj
									 if x >= 13 then
										 x= intj - 12									 							 
									 end if		
									
								if cdbl(intJ) <> 16	 then
								    if arrIntTot(x) = "0" then
										arrIntTot(x) = cdbl(0.00)
								    end if
								    
								    Response.Write "<td align = right>" & round(arrIntTot(x),0)   &  "</td>"
								    
								    intTotEarnAmt1 = cdbl(intTotEarnAmt1)+ cdbl(arrIntTot(x))
								    amt11 = cdbl(amt11) +  cdbl(arrIntTot(x))
								    
								    
										     amt11 =  round(amt11,0)
								 else
								    if  cdbl(arrIntTot(x)) ="0"  or  cdbl(arrIntTot(x)) ="" then
								        arrIntTot(x) ="0"  
								    end if
									
									Response.Write "<td align = right>" & round(amt11,0) &   "</td>"
								 end if	
								next
			                Response.Write "</tr>"		
			                	 
                                                                            %>--%>
                                                                            <%--  </tr>--%>
                                                                            <tr align="left" bgcolor="#EEEEEE">
                                                                                <td colspan="14">
                                                                                    <strong class="style2">Deduction Details:</strong>
                                                                                    <asp:Table ID="tblDeductions" runat="server" GridLines="Both">
                                                                                    </asp:Table>
                                                                                </td>
                                                                            </tr>
                                                                            <tr bgcolor="#FFFFFF">
                                                                                <td colspan="14" align="right">&nbsp;
                                                                                </td>
                                                                            </tr>
                                                                            <tr bgcolor="#FFFFFF">
                                                                                <td align="left">
                                                                                    <strong>Net Amount: </strong>
                                                                                    <asp:Table ID="tblNetAmount" runat="server" GridLines="Both">
                                                                                    </asp:Table>
                                                                                </td>
                                                                                <%-- <% dim strOtherDeductions
                           Dim arrDedDesc(9)
                           Dim arrDedCode(9)
                           Dim arrIntTotDed(12)
                           intamt = "0"
                           strOtherDeductions = "'D01','D02','D03','D04','D05','D06','D08','D09','D26','D23','D24','D11','D15','D25','D16'"
                           
                           arrDedDesc(0) = "PF:"
                           arrDedDesc(1) = "PT:"
                           arrDedDesc(2) = "IT:"
                           arrDedDesc(3) = "Mediclaim:"
                           arrDedDesc(4) = "LIC:"
                           arrDedDesc(5) = "LIC-Housing:"
                           
                           arrDedCode(0) = "D01" ' --- Basic
                           
                           arrDedCode(1) = "D03" '- PT
                           arrDedCode(2) = "D06" '--IT
                           arrDedCode(3) = "D26" 
                           arrDedCode(4) = "D23"
                           arrDedCode(5) = "D24" 
                           'D01','D03' , 'D06' , 'D26' , 'D23', 'D24'
                           FOR intI = 0 to 5 
                           intTotDedAmt = "0.00"
								Response.Write "<tr bgcolor='#FFFFFF'>"
								Response.Write "<td align='right'>" & arrDedDesc(intI) & "</td>"
								x= 0 	   
								intJ = 0
								strOutput=""
								
								for intJ = 4 to 16
									intamt = 0
								  	 x=intj
									 if x >= 13 then
									 x= intj - 12
									 strYear = Fyear2
									 else
										strYear = Fyear1
									 end if
								  if cdbl(intJ) <> 16 then 
										if not(objRs.EOF and objRs.BOF) then
										objRs.Filter = 0
										objRs.MoveFirst
									end if
										if len(x) = 1 then x= "0" & x									
										
										objRs.filter=" P_MONTH = "& x &" and P_YEAR = "&stryear&" and PAY_CODE= '"& arrDedCode(intI)&"' "
								  if not(objRs.EOF and objRs.BOF) then
											
										if arrDedCode(intI) = "D06" AND arrIT(x) = "1" then
											 intamt = 0
										else
											 intamt = objrs("PAY_AMOUNT")
										end if
								  
											 arrIntTotDed(x) = cdbl(arrIntTotDed(x)) + cdbl(intamt)
											 intTotDedAmt = intTotDedAmt + cdbl(intamt)
											 intamt =  round(intamt,0)
										intTotDedAmt =  round(intTotDedAmt,0)
											 else
											 intamt = "0"
										end if
										
									Response.Write "<td align = right>" & round(intamt,0) &   "</td>"	
								   else
								   Response.Write "<td align = right>" & round(intTotDedAmt,0) &   "</td>" 
								end if	 
							   next
								Response.Write "</tr>"			  
							next			  				
                                                                            %>--%>
                                                                                <%-- <tr bgcolor='#FFFFFF'>
                                                                            <td align='right'>
                                                                                Other Deductions:
                                                                            </td>--%>
                                                                                <%-- <%
                            	intJ = 0
								x = 0
								strOutput=""
								intamt ="0"
								intamt6 ="0" 
								dim intamt6
								strsql = " SELECT ASS_ID, P_MONTH, P_YEAR, isnull(sum(PAY_EARN_DED_AMT ),0) as PAY_AMOUNT FROM " &_
										" f16_mon_trans with(nolock) WHERE CAST(ASS_ID AS NUMERIC)='"&intempno&"'    and " &_
										" P_year+p_month >= '"& trim(Fyear1) &"04'  and P_year+p_month <= '"& trim(Fyear2) &"03' and" &_
										" substring(pay_code,1,1)='D' and  pay_code  not in ('D01','D03','D06','D26','D23','D24','A31') "&_
										" GROUP BY ASS_ID, P_MONTH, P_YEAR" 
									
								     objFetchRs2.open strsql,strconstring,3,3
								
								for intJ = 4 to 16
									 x=intj
									 if x >= 13 then
										 x= intj - 12
									 	strYear = Fyear2
									 else
										strYear = Fyear1
									 end if
									 
								if cdbl(intJ) <> 16	 then
								
									if not(objFetchRs2.EOF and objFetchRs2.BOF) then
										objFetchRs2.Filter = 0
										objFetchRs2.MoveFirst
									end if
								if len(x) = 1 then x= "0"&x
								objFetchRs2.filter=" P_MONTH = "& x &" and P_YEAR ='"& strYear &"'  "
								
										if not(objFetchRs2.EOF and objFetchRs2.BOF) then
											    intamt = objFetchRs2("PAY_AMOUNT")
											    intamt =objFetchRs2("PAY_AMOUNT") 
											   
											    intTotDedAmt = Net Amount: </strong>
                                                                                    </td>
                                                                                    <%
                            	intJ = 0
								x = 0
								strOutput=""
								intamt ="0"
								intamt6 ="0" 
								dim intamt6
								strsql = " SELECT ASS_ID, P_MONTH, P_YEAR, isnull(sum(PAY_EARN_DED_AMT ),0) as PAY_AMOUNT FROM " &_
										" f16_mon_trans with(nolock) WHERE CAST(ASS_ID AS NUMERIC)='"&intempno&"'    and " &_
										" P_year+p_month >= '"& trim(Fyear1) &"04'  and P_year+p_month <= '"& trim(Fyear2) &"03' and" &_
										" substring(pay_code,1,1)='D' and  pay_code  not in ('D01','D03','D06','D26','D23','D24','A31') "&_
										" GROUP BY ASS_ID, P_MONTH, P_YEAR" 
									
								     objFetchRs2.open strsql,strconstring,3,3
								
								for intJ = 4 to 16
									 x=intj
									 if x >= 13 then
										 x= intj - 12
									 	strYear = Fyear2
									 else
										strYear = Fyear1
									 end if
									 
								if cdbl(intJ) <> 16	 then
								
									if not(objFetchRs2.EOF and objFetchRs2.BOF) then
										objFetchRs2.Filter = 0
										objFetchRs2.MoveFirst
									end if
								if len(x) = 1 then x= "0"&x
								objFetchRs2.filter=" P_MONTH = "& x &" and P_YEAR ='"& strYear &"'  "
								
										if not(objFetchRs2.EOF and objFetchRs2.BOF) then
											    intamt = objFetchRs2("PAY_AMOUNT")
											    intamt =objFetchRs2("PAY_AMOUNT") 
											   
											    intTotDedAmt = intTotDedAmt + cdbl(objFetchRs2("PAY_AMOUNT"))
											    arrIntTotDed(x) = cdbl(arrIntTotDed(x)) + cdbl(objFetchRs2("PAY_AMOUNT"))
												
												intamt =  intamt
												intTotDedAmt =  intTotDedAmt
												
												else
												intamt = "0"
										end if	
										
									 Response.Write "<td align = right>" & round(intamt,0) &   "</td>"
								else
								    Response.Write "<td align = right>" & round(intTotDedAmt,0) &   "</td>"	
								end if	
								next
								
								
                                                                                %>--%>
                                                                                <%-- <%
                         dim netamount
                         dim Totnetamt
                        		for intJ = 4 to 16
								  	 x=intj
									 if x >= 13 then
										 x= intj - 12									 							 
									 end if		
								if cdbl(intJ) <> 16	 then
								netamount = arrIntTot(x) -  arrIntTotDed(x)
								netamount =  netamount
								if netamount = "0" then
								   netamount = "0" 
								end if
									Response.Write "<td align = right>" & round(netamount,0) & "</td>"
								 else
								    Totnetamt  = cdbl(amt11) - cdbl(intTotDedAmt)
								    
								    			Totnetamt =  round(Totnetamt,0)
								    if Totnetamt = "0" then
										Totnetamt = "0"
								    end if
									Response.Write "<td align = right>" & round(Totnetamt,0) &   " </td>"
								 end if	
								next
						    Response.Write "</tr>"	
						    
						    set objConn  = nothing
						    set objRs  = nothing
						    		  
                                                                                %>--%>
                                                                        </table>
                                                                    </td>
                                                                </tr>
                                                                <tr>
                                                                    <td>&nbsp;
                                                                    </td>
                                                                </tr>
                                                                <tr>
                                                                    <td height="25">&nbsp;
                                                                    </td>
                                                                </tr>
                                                            </table>
                                                        </td>
                                                    </tr>
                                                    <tr align="center" valign="top">
                                                        <td colspan="2">&nbsp;
                                                        </td>
                                                    </tr>
                                                    <tr align="center">
                                                        <td colspan="2">
                                                            <a onmouseover="document['fpAnimswapImgFP21'].imgRolln=document['fpAnimswapImgFP21'].src;document['fpAnimswapImgFP21'].src=document['fpAnimswapImgFP21'].lowsrc;"
                                                                onmouseout="document['fpAnimswapImgFP21'].src=document['fpAnimswapImgFP21'].imgRolln"
                                                                href="body.aspx" target="main">
                                                                <img id="fpAnimswapImgFP21" height="18" src="images/b_cancel1.gif" width="77" lowsrc="images/b_cancel_over1.gif"
                                                                    border="0" name="fpAnimswapImgFP21" dynamicanimation="fpAnimswapImgFP21"></a>
                                                        </td>
                                                    </tr>
                                                    <tr align="center">
                                                        <td colspan="2">&nbsp;
                                                        </td>
                                                    </tr>
                                                </center>
                                        </table>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td align="middle" valign="top" bgcolor="#ffffff">&nbsp;
                                        </td>
                                    </tr>
                            </table>
                            <input type="hidden" name="txtAid" value="<%=decodeEmp%>">
                            <input type="hidden" value="<%=strAdmin%>" name="hdnAdmin">
                        </form>
                    </td>
                </tr>
            </tbody>
        </table>
    </form>
</body>
</html>
