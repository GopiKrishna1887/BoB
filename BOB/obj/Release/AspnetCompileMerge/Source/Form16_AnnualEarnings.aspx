<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Form16_AnnualEarnings.aspx.cs"
    Inherits="Leave_Attendance.Form16_AnnualEarnings" EnableEventValidation="false"%>

<!DOCTYPE html PUBLIC "-//W3C//Dtd XHTML 1.0 transitional//EN" "http://www.w3.org/tr/xhtml1/Dtd/xhtml1-transitional.dtd">
<!DOCTYPE HTML PUBLIC "-//W3C//Dtd HTML 4.01 transitional//EN"
"http://www.w3.org/tr/html4/loose.dtd">
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1" />
    <link href="images/style.css" rel="stylesheet" type="text/css" />
    <title>Annual & Other Earnings</title>

    <script type="text/javascript" src="includes/Validate_support.js"></script>

    <script type="text/javascript" src="includes/CommonGrid.js"></script>

    <script type="text/javascript" src="includes/CommonValidations.js"></script>

    <script type="text/javascript" src="includes/Validate_js.js"></script>

    <script language="JavaScript" type="text/JavaScript">
<!--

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

        function fnSubmit() {

            var amntVal
            amntVal = FrmAnnual.txtAmnt.value;
            //alert(amntVal);

            if (FrmAnnual.txtAmnt.value == 0.00) {
                alert("enter the income");
                FrmAnnual.txtAmnt.focus();
                return
            }
            else {
                FrmAnnual.target = "_self"
                FrmAnnual.action = "Form16_AnnualEarnings.aspx?Mode=Submit&Amt=" + document.FrmAnnual.txtAmnt.value
                //document.FrmAnnual.action="annualearnings.asp?Mode=Show&Amt="+AmntVal 
                FrmAnnual.submit();
                return
            }
        }

        function fnReset() {
            FrmAnnual.target = "_self"
            FrmAnnual.txtAmnt.value = "0.00"

        }

        function fnCancel() {
            window.parent.main.location.href = "home.asp";
            //return
        }

        function fnHome() {
            FrmAnnual.target = "_self"
            FrmAnnual.action = "home.asp"
            FrmAnnual.submit();
            //return
        }

        function fnCheckAmt(this1) {
            if (this1.value != '') {
                if (parseFloat(this1.value) == parseFloat(0)) {
                    alert("Bill Amount cannot be zero")
                    FrmAnnual.txtAmnt.value = '';
                    FrmAnnual.txtAmnt.focus();
                    return false;
                }
                else {
                    FrmAnnual.txtAmnt.value = fnRoundAssign(this1.value, 2)
                    return true;
                }
            }
            else {
                return false;
            }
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


        function fnGetvalues() {
            FrmAnnual.action = "Form16_AnnualEarnings.aspx?empno=" + document.FrmAnnual.txtAid.value
            FrmAnnual.submit();
        }

//-->
    </script>

    <style type="text/css">
        body
        {
            font-family: Effra, Helvetica Neue, Segoe UI !important;
        }
        .mtt
        {
            font-family: Effra, Helvetica Neue, Segoe UI !important;
            font-size: 10.5pt;
        }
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
    onload="MM_preloadImages('images/b_submit_hover.gif','images/b_cancel_hover.gif','images/b_reset_hover.gif','images/new_sal_but2.gif','images/new_pre_but2.gif','images/new_cur_but2.gif','images/new_sec88_but2.gif','images/new_com_but2.gif','images/new_preeh_but2.gif','images/new_sec80_but2.gif','images/b_home_over.gif','images/b_cancel_over.gif','images/b_reset_over.gif','images/b_submit_over.gif')">
    <table cellspacing="0" cellpadding="0" width="100%" border="0">
        <tbody>
            <tr>
                <td width="100%" valign="top">
                    <form name="FrmAnnual" id="FrmAnnual" runat="server">
                    <table cellspacing="0" cellpadding="0" width="100%" border="0">
                        <tbody>
                            <tr>
                                <td width="100%" height="13" align="left">
                                    <table cellspacing="0" cellpadding="0" width="100%" border="0">
                                        <tbody>
                                            <input type="hidden" name="txtAid" value="<%=intempno%>" />
                                            <tr>
                                                <td width="100%" height="13" align="left" bgcolor="#008c95">
                                                    <table cellspacing="0" cellpadding="0" width="100%" border="0">
                                                        <tbody>
                                                            <tr>
                                                                <td width="22%" height="40" style="color: #fff; font-size: 14pt; font-family: arial">
                                                                    &nbsp;&nbsp;&nbsp;Annual Earning Details
                                                                </td>
                                                                <td width="73%" height="30" align="right">
                                                                    <marquee style="font-size: 8pt; color: #ffffff; font-family: Verdana" scrolldelay="150"
                                                                        width="600" height="13">
                     <%-- <%=strchk%>--%>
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
                                                <td style="width: 100%; vertical-align: top; background-color: #e1e1e1">
                                                    <table width="100%" border="0" cellpadding="6" cellspacing="0" class="mtt">
                                                        <tr>
                                                            <td width="30">
                                                                &nbsp;
                                                            </td>
                                                            <td width="50" align="right">
                                                                <strong>DOJ:</strong>
                                                            </td>
                                                            <td width="200" align="left" class="dd" style="font-size: 10pt">
                                                                <%=strDOJ%>
                                                            </td>
                                                            <td align="right">
                                                                <strong>Financial Year: </strong>
                                                            </td>
                                                            <td align="left">
                                                                <asp:DropDownList ID="ddlFinacialYear" runat="server" OnSelectedIndexChanged="ddlFinacialYear_SelectedIndexChanged"
                                                                    AutoPostBack="true">
                                                                </asp:DropDownList>
                                                                <%--             <select name="Year" onchange="fnGetvalues();" style="color: Blue; font-family: Verdana;
                                                                    font-size: 8pt">
                                                                    <% 
                          //  '>2006 because module was launched after 2006
                           // 'StrSql ="SELECT DISTINCT '20'+substring(m_fin_year,3,2) as M_TO_DATE,M_Fin_year FROM F16_FIN_YEAR with(nolock) WHERE year(m_to_date)>2006"
                            StrSql ="SELECT DISTINCT '20'+substring(m_fin_year,3,2) as M_TO_DATE,M_Fin_year FROM F16_FIN_YEAR with(nolock) WHERE year(m_to_date)>2009"
                            Objrs7.Open strsql,objConn,3,3
                            if(not Objrs7.EOF  or Objrs7.BOF) then 
                               DO WHILE NOT Objrs7.EOF 
                               if(trim(Request.Form("Year"))<>"" or trim(Request.QueryString("Year"))<>"")then                       
                                                                    %>
                                                                    <option value="<%=cdbl(Objrs7("M_TO_DATE"))%>" <%if(trim(Objrs7("M_TO_DATE")) = trim(Request.Form("Year")) or trim(Objrs7("M_TO_DATE")) = trim(Request.QueryString("Year")))then%>selected<%end if%>>
                                                                        <%=(cdbl(Objrs7("M_TO_DATE"))-1)%>-<%=Objrs7("M_TO_DATE")%></option>
                                                                    <%else%>
                                                                    <option value="<%=cdbl(Objrs7("M_TO_DATE"))%>" <%if(trim(Objrs7("M_TO_DATE")) =Fyear2)then%>selected<%end if%>>
                                                                        <%=(cdbl(Objrs7("M_TO_DATE"))-1)%>-<%=Objrs7("M_TO_DATE")%></option>
                                                                    <%     end if
                            Objrs7.MoveNext 
                        loop
                       end if 
                     Objrs7.Close 
                                                                    %>--%>
                                                            </td>
                                                            <td align="left">
                                                                <!--<%=Fyear1%>-<%=Fyear2%>!-->
                                                            </td>
                                                            <td>
                                                                &nbsp;
                                                            </td>
                                                            <td width="200" align="center">
                                                                &nbsp;
                                                            </td>
                                                            <td width="31" height="25">
                                                                &nbsp;
                                                            </td>
                                                        </tr>
                                                    </table>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td align="center" valign="top" bgcolor="#ffffff">
                                                    &nbsp;&nbsp;<table cellspacing="0" cellpadding="2" width="98%">
                                                        <tbody>
                                                            <center>
                                                                <tr>
                                                                    <td align="left" bgcolor="#889da4" style="font-family: arial; font-size: 12pt; color: #fff">
                                                                        <strong><span style="letter-spacing: 1pt">&nbsp;&nbsp;Annual &amp; Other Earnings </span>
                                                                        </strong>
                                                                    </td>
                                                                    <td align="right" width="50%" bgcolor="#889da4">
                                                                        <a title="Help" href="##" onclick="javascript:openWindow('documents/F16Manual.pdf')">
                                                                            <img border="0" src="images_new/help_icon-min.png" id="fpAnimswapImgFP14" name="fpAnimswapImgFP14"
                                                                                dynamicanimation="fpAnimswapImgFP14" lowsrc="images/b_help_over.gif"></a>
                                                                    </td>
                                                                </tr>
                                                                <%--<tr align="center">
                                                                    <td width="100%" height="1" colspan="2">
                                                                        <%if (Request.QueryString["Mode"] == "Submit")
                                                                          { %>
                                                                        <strong><font color="green">Record Saved</font></strong>
                                                                        <%}%>
                                                                    </td>
                                                                </tr>--%>
                                                                <input type="hidden" value="<%=strAdmin%>" name="hdnAdmin" />
                                                                <tr align="center" valign="top">
                                                                    <td colspan="2" class="mtt" height="30" valign="middle">
                                                                        &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                                                                        <%if (strAdmin == "Y")
                                                                          {%>
                                                                        <strong>Associate ID :</strong> &nbsp;&nbsp;&nbsp;&nbsp;<a class="hl"><strong><%=intempno%></strong></a>
                                                                        &nbsp;&nbsp;&nbsp;&nbsp;<strong>Name :</strong> &nbsp;&nbsp;&nbsp;&nbsp;
                                                                        <%--  <a class="hl"><strong>
                                                                            <%=strname%></a>--%>
                                                                        <a class="mtt">&nbsp;&nbsp;<strong>Period From :&nbsp;&nbsp;<a class="hl" style="font-size: 10pt"><strong>
                                                                            <%if (BlnFlg7 == true)
                                                                              { %>1/04/<%=Fyear1%>-31/03/<%=Fyear2%>
                                                                            <%}
                                                                              else
                                                                              {%>
                                                                            <%=strDOJ%>-31/3/<%=Fyear2%><%}%>
                                                                            <strong><a class="mtt">&nbsp;PanNo:&nbsp;&nbsp;</a><a class="hl"><strong><%=strFpanno%></a></strong></a>
                                                                            <%}
                                                                          else
                                                                          {%><center>
                                                                              <a class="mtt"><strong>Period From :</strong>&nbsp;&nbsp; <a class="hl" style="font-size: 10pt">
                                                                                  <strong>
                                                                                      <%if (BlnFlg7 == true)
                                                                                          {%>
                                                                                      1/04/<%=Fyear1%>- 31/03/<%=Fyear2%><%}
                                                                                          else
                                                                                          {%><%=strDOJ%>-31/3/<%=Fyear2%></a>
                                                                                  <%}%><strong>&nbsp;&nbsp;<a class="mtt">PanNo:</a>&nbsp;<a class="hl" style="font-size: 10pt">
                                                                                      <strong>
                                                                                          <%=strFpanno%></a></strong></center>
                                                                            <%}%>
                                                                    </td>
                                                                </tr>
                                            </tr>
                                            <tr align="center" valign="top">
                                                <td colspan="2">
                                                    <table width="96%" border="0" cellspacing="0" cellpadding="0">
                                                        <tr>
                                                            <%bool strForm16;
                                                              strForm16 = true;
                                                            %>
                                                            <td align="left" valign="bottom">
                                                                <%if (BlnFlg7 == false)
                                                                  {%>
                                                                <table border="0" cellspacing="0" cellpadding="0">
                                                                    <%}
                                                                  else
                                                                  {%>
                                                                    <table border="0" cellspacing="0" cellpadding="0">
                                                                        <%}%>
                                                                        <tr align="left" valign="bottom">
                                                                            <td width="66">
                                                                                <a href="Form16_SalaryDetails.aspx?empno=<%=decodeEmp%>&Admin=<%=strAdmin%>&Year=<%=strSYear%>"
                                                                                    onmouseout="MM_swapImgRestore()" onmouseover="MM_swapImage('Image19','','images/new_sal_but2.gif',1)">
                                                                                    <img src="images/new_sal_but1.gif" name="Image19" width="66" height="23" border="0"></a>
                                                                            </td>
                                                                            <td width="147">
                                                                                <img src="images/new_annual_but2.gif" width="147" height="23">
                                                                            </td>
                                                                            <%if (BlnFlg7 == false)
                                                                              {%>
                                                                            <td width="166">
                                                                                <a href="Form16_PrevEmpDetails.aspx?empno=<%=decodeEmp%>&Admin=<%=strAdmin%>&Year=<%=strSYear%>"
                                                                                    onmouseout="MM_swapImgRestore()" onmouseover="MM_swapImage('Image20','','images/new_pre_but2.gif',1)">
                                                                                    <img src="images/new_pre_but1.gif" name="Image20" width="166" height="23" border="0"></a>
                                                                            </td>
                                                                            <%}%>
                                                                            <%if (strForm16 == false)
                                                                              { %><td width="146">
                                                                                  <a href="Fn_Prev_HRA_Det.asp?empno=<%=decodeEmp%>&Admin=<%=strAdmin%>&Year=<%=strSYear%>"
                                                                                      onmouseout="MM_swapImgRestore()" onmouseover="MM_swapImage('Image21','','images/new_preeh_but2.gif',1)">
                                                                                      <img src="images/new_preeh_but1.gif" name="Image21" width="146" height="23" border="0"></a>
                                                                              </td>
                                                                            <%}%>
                                                                            <td width="100">
                                                                                <a href="Form16_CurrentHRADetails.aspx?empno=<%=decodeEmp%>&Admin=<%=strAdmin%>&Year=<%=strSYear%>"
                                                                                    onmouseout="MM_swapImgRestore()" onmouseover="MM_swapImage('Image141','','images/new_cur_but2.gif',1)">
                                                                                    <img src="images/new_cur_but1.gif" name="Image141" width="100" height="23" border="0"
                                                                                        id="Image141"></a>
                                                                            </td>
                                                                            <td width="87">
                                                                                <a href="Form16_Section80.aspx?empno=<%=decodeEmp%>&Admin=<%=strAdmin%>&Year=<%=strSYear%>"
                                                                                    onmouseout="MM_swapImgRestore()" onmouseover="MM_swapImage('Image17','','images/new_sec80_but2.gif',1)">
                                                                                    <img src="images/new_sec80_but1.gif" name="Image17" width="87" height="23" border="0"></a>
                                                                            </td>
                                                                            <td width="87">
                                                                                <a href="Form16_Section88.aspx?empno=<%=decodeEmp%>&Admin=<%=strAdmin%>&Year=<%=strSYear%>"
                                                                                    onmouseout="MM_swapImgRestore()" onmouseover="MM_swapImage('Image13','','images/new_sec88_but2.gif',1)">
                                                                                    <img src="images/new_sec88_but1.gif" name="Image13" width="87" height="23" border="0"></a>
                                                                            </td>
                                                                            <td width="87">
                                                                                <a href="Form16_Computation.aspx?empno=<%=decodeEmp%>&Admin=<%=strAdmin%>&Year=<%=strSYear%>"
                                                                                    onmouseout="MM_swapImgRestore()" onmouseover="MM_swapImage('Image11','','images/new_com_but2.gif',1)">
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
                                                                            <td width="66" hight="1" bgcolor="#84B0C7">
                                                                            </td>
                                                                            <td width="147" hight="1">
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
                                                            </td>
                                                        </tr>
                                                        <tr class="mtt" align="center" height="25" valign="bottom">
                                                            <td>
                                                                <font color='red'>
                                                                    <%=strMsg%></font>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td align="left" valign="top">
                                                                <table width="100%" border="0" cellpadding="3" cellspacing="0" class="mtt">
                                                                    <tr>
                                                                        <td height="10">
                                                                        </td>
                                                                    </tr>
                                                                    <tr>
                                                                        <td height="1" bgcolor="#CCCCCC">
                                                                        </td>
                                                                    </tr>
                                                                    <tr>
                                                                        <td bgcolor="#F4F4F4" style="border-right: 1px solid #CCCCCC; border-left: 1px solid #CCCCCC">
                                                                            <strong>Annual &amp; Other Earnings </strong>
                                                                        </td>
                                                                    </tr>
                                                                    <tr>
                                                                        <td align="center" valign="top" style="border: 1px solid #CCCCCC">
                                                                            <table width="95%" border="0" cellpadding="0" cellspacing="0" class="mtt">
                                                                                <tr>
                                                                                    <td height="18" align="right">
                                                                                        &nbsp;
                                                                                    </td>
                                                                                </tr>
                                                                                <tr>
                                                                                    <td align="left" valign="top">
                                                                                        <%--<table width="70%" border="0" cellpadding="5" cellspacing="1" bgcolor="#C1C1C1" class="mtt">
                                                                                            <tr align="center" bgcolor="#E1E1E1">
                                                                                                <td align="left">
                                                                                                    <strong>Earning</strong>
                                                                                                </td>
                                                                                                <td width="200">
                                                                                                    <strong>Amount</strong>
                                                                                                </td>
                                                                                                <td>
                                                                                                    <strong>Tax Amount </strong>
                                                                                                </td>
                                                                                            </tr>
                                                                                            <tr align="center" bgcolor="#FFFFFF">
                                                                                                <td align="left">
                                                                                                    Any Other Income:
                                                                                                </td>
                                                                                                <% 
                                   
                                      rsOther.Open "select annual_allow_amt from f16_annual_trans with(nolock) where CAST(ASS_ID AS NUMERIC)='"&struserid&"' and annual_allow_code='B10' and  fy_code ='"&fyear2&"'",objconn,1,2
                                                                                                %>
                                                                                                <%if not(rsOther.EOF) then %>
                                                                                                <td colspan="2" align="left">
                                                                                                    <input name="txtAmnt" id="txtAmnt" type="text" readonly value="<%=rsOther("annual_allow_amt")%>"
                                                                                                        onblur="Javascript:if(checkDecimal(8,2,this)){fnCheckAmt(this);}" size="15"/>
                                                                                                </td>
                                                                                                <%blnflag=true %>
                                                                                                <%else%>
                                                                                                <td colspan="2" align="left">
                                                                                                    <input name="txtAmnt" id="Text1" type="text" readonly value="0.00" onblur="Javascript:if(checkDecimal(8,2,this)){fnCheckAmt(this);}"
                                                                                                        size="15"/>
                       
                                                                                                </td>
                                                                                                <%blnflag=false %>
                                                                                                <%end if
                                    
                                                                                                %>
                                                                                            </tr>--%>
                                                                                        <asp:GridView ID="gvAnnual" runat="server" OnRowDataBound="gvAnnual_RowDataBound" 
                                                                                        width="70%" border="0" cellpadding="5" cellspacing="1" bgcolor="#C1C1C1" class="mtt" ShowFooter="true" ShowHeaderWhenEmpty="true">
                                                                                        </asp:GridView>
                                                                                        <%-- <%
									// strsql1="select lov_code,lov_shrt_desc from lov_details where lov_type='ANNUALEARN' and lov_code<>'B10' order by lov_value_seq"
									// rsEarnDesc.Open strsql1,objconn,1,2
  													
                                  	do while not  rsEarnDesc.EOF%>
                                                                                            <% strsql="select a.annual_allow_code as annualcode,isnull(sum(a.annual_allow_amt ),0) as amnt,isnull(sum(a.annual_tax_amt ),0) as tax " & _
										" from f16_annual_trans a with(nolock),lov_details b with(nolock) where a.annual_allow_code=b.lov_code and a.annual_allow_code='"& rsEarnDesc("lov_code") &"' "&_
										"  and CAST(ASS_ID AS NUMERIC) = "&session("userid")&"  and  fy_code = "&fyear2&" group by a.annual_allow_code " 
										
										
									//	'Response.Write StrSQL
									//	'Response.End 
									
										rsAmnt.Open strsql,objconn,1,2 %>
                                                                                            <% if not(rsAmnt.EOF and rsAmnt.BOF) THEN %>
                                                                                            <tr align="center" bgcolor="#FFFFFF">
                                                                                                <td align="left">
                                                                                                    <%=rsEarnDesc("lov_shrt_desc")%>:
                                                                                                </td>
                                                                                                <td>
                                                                                                    <%=rsAmnt("amnt")%>
                                                                                                </td>
                                                                                                <%If rsAmnt("tax")<>"0" then %>
                                                                                                <td>
                                                                                                    <%=rsAmnt("tax")%>
                                                                                                </td>
                                                                                                <% else %>
                                                                                                <td>
                                                                                                    0.00
                                                                                                                                                                              <%end if %>
                                                                                                <%
											     totAmt=totAmt+rsAmnt("amnt")
											     totTax=totTax+rsAmnt("tax")
                                                                                                %>
                                                                                                <% else %>
                                                                                                <tr align="center" bgcolor="#FFFFFF">
                                                                                                    <td align="left">
                                                                                                        <%=rsEarnDesc("lov_shrt_desc")%>:
                                                                                                    </td>
                                                                                                    <td>
                                                                                                        0.00
                                                                                                    </td>
                                                                                                    <td>
                                                                                                        0.00
                                                                                                    </td>
                                                                                                    <%end if %>
                                                                                                </tr>
                                                                                                <% rsAmnt.Close 
										rsEarnDesc.MoveNext
									loop %>
                                                                                                <tr align="center" bgcolor="#FFFFFF">
                                                                                                    <td colspan="3" align="left">
                                                                                                        &nbsp;
                                                                                                    </td>
                                                                                                </tr>
                                                                                                <tr align="center" bgcolor="#FFFFFF">
                                                                                                    <td align="left">
                                                                                                        <strong>Total:</strong>
                                                                                                    </td>
                                                                                                    <%if (blnflag=true) then %>
                                                                                                    <% 
										totAmt=totAmt + rsOther("annual_allow_amt")
                                                                                                    %>
                                                                                                    <%else %>
                                                                                                    <% 
										totAmt=totAmt + Request.Form("txtAmnt")
                                                                                                    %>
                                                                                                    <%end if %>
                                                                                                    <td>
                                                                                                        <b>
                                                                                                            <%=totAmt%></b>
                                                                                                    </td>
                                                                                                    <td>
                                                                                                        <b>
                                                                                                            <%=totTax%></b>
                                                                                                    </td>
                                                                                                </tr>
                                                                                                <%
                                     rsEarnDesc.Close 
                                     rsOther.Close 
                                     set rsEarnDesc = nothing
                                     set rsOther = nothing
                                     set ObjConn = nothing
                                                                                                %>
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
                                                                    <tr>
                                                                        <td>
                                                                            &nbsp;
                                                                        </td>
                                                                    </tr>
                                                                </table>
                                                            </td>
                                                        </tr>
                                                    </table>--%>
                                                                                    </td>
                                                                                </tr>
                                                                                <tr align="center" valign="top">
                                                                                    <td colspan="2">
                                                                                        &nbsp;
                                                                                    </td>
                                                                                </tr>
                                                                                <tr align="center">
                                                                                    <td colspan="15">
                                                                                        <%
                                                                                            
                                                                                            if (strAdmin != null && strAdmin != "")
                                                                                            {
                                                                                                strAdmin = strAdmin.Trim();
                                                                                            }
                                                                                            if (strSubmit != null && strSubmit != "")
                                                                                            {
                                                                                                strSubmit = strSubmit.Trim();
                                                                                            }
                                                                                            //if ((Convert.ToDouble(DTFinYr) == Convert.ToDouble(Fyear2) && strSubmit.Trim() == "Y") || (Convert.ToDouble(DTFinYr) == Convert.ToDouble(Fyear2)
                                                                                            //    && strAdmin == "sh"))
                                                                                            //{
                                                                                            %>
                                                                                        <%-- <a onclick="javascript:fnSubmit();return false;" onmouseout="document['fpAnimswapImgFP15'].src=document['fpAnimswapImgFP15'].imgRolln"
                                                        onmouseover="document['fpAnimswapImgFP15'].imgRolln=document['fpAnimswapImgFP15'].src;document['fpAnimswapImgFP15'].src=document['fpAnimswapImgFP15'].lowsrc;">
                                                        
                                                        <img border="0" height="18" id="fpAnimswapImgFP15" lowsrc="imagesF16/b_submit_over.gif"
                                                            name="fpAnimswapImgFP15" src="imagesF16/b_submit1.gif" width="77" dynamicanimation="fpAnimswapImgFP15"></a>
                                                            --%>
                                                                                        <%--  <a onclick="return fnClear();" onmouseout="document['fpAnimswapImgFP17'].src=document['fpAnimswapImgFP17'].imgRolln"
                                                        onmouseover="document['fpAnimswapImgFP17'].imgRolln=document['fpAnimswapImgFP17'].src;document['fpAnimswapImgFP17'].src=document['fpAnimswapImgFP17'].lowsrc;"
                                                        href="javascript:void(0)">
                                                        <img border="0" height="18" id="fpAnimswapImgFP17" lowsrc="imagesF16/b_reset_over.gif"
                                                            name="fpAnimswapImgFP17" src="imagesF16/b_reset1.gif" width="77" dynamicanimation="fpAnimswapImgFP17"></a>
                                                   --%>
                                                                                        <%-- <a onmouseover="document['fpAnimswapImgFP21'].imgRolln=document['fpAnimswapImgFP21'].src;document['fpAnimswapImgFP21'].src=document['fpAnimswapImgFP21'].lowsrc;"
                                                        onmouseout="document['fpAnimswapImgFP21'].src=document['fpAnimswapImgFP21'].imgRolln"
                                                        href="body.aspx">
                                                        <img border="0" src="imagesF16/b_cancel1.gif" id="fpAnimswapImgFP21" name="fpAnimswapImgFP21"
                                                            dynamicanimation="fpAnimswapImgFP21" lowsrc="imagesF16/b_cancel_over.gif" width="77"
                                                            height="18"></a><br>--%>
                                                                                        <asp:Button ID="btnSubmit" runat="server" CssClass="submitClass" Height="21" Width="81"
                                                                                            OnClientClick="javascript:fnSubmit();return false;" OnClick="btnSubmit_Click"
                                                                                            Visible="false" />
                                                                                        &nbsp;&nbsp;
                                                                                        <asp:Button ID="btnReset" runat="server" CssClass="resetClass" Visible="false" Height="21" Width="81"/>
                                                                                        <asp:Button ID="btnCanel" runat="server" CssClass="cancelClass" Visible="false" OnClick="btnCanel_Click" Height="21" Width="81"/>
                                                                                      <%--  <%}%>--%>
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
                                                                </table>
                    </form>
                </td>
            </tr>
        </tbody>
    </table>
    <div style="text-align: right; position: fixed; bottom: 0px; width: 100%; background-color: #666;
        color: #fff; font-family: arial; font-size: 10pt; padding: 5px">
        &copy; 2016 CYIENT, All rights reserved.&nbsp;&nbsp;</div>
</body>
</html>
