<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Form16_Computation.aspx.cs"
    Inherits="Leave_Attendance.Form16_Computation" EnableEventValidation="false"%>

<!DOCTYPE html PUBLIC "-//W3C//Dtd XHTML 1.0 transitional//EN" "http://www.w3.org/tr/xhtml1/Dtd/xhtml1-transitional.dtd">
<!DOCTYPE HTML PUBLIC "-//W3C//Dtd HTML 4.01 transitional//EN"
"http://www.w3.org/tr/html4/loose.dtd">
<html>
<head>
    <title>Computation</title>
    <meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1">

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
        function fnPrint() {
            this.print()
            //document.LeaveAppFrm.target="_blank"
            //document.LeaveAppFrm.action = "Computation.asp"
            //document.LeaveAppFrm.submit(); 
        }
        

        //<a href="HRA.asp?1=<%=intHRA1%>&2=<%=IntHraRented%>&3=<%=IntBasic40%>"
        /*nction fnHRA1(qno,tag,strNo,F)
        {
        var screenwidth = 240;
        var screenheight = 300;
        var strURL	
        var strTempdept
        var strNo
        var QN
        var QN5
	
	
	strURL = "HRA.asp?1="+<%=intHRA1%>+"&2="+<%=IntHraRented%>+"&3="+<%=IntBasic40%>;
        window.open(strURL,tag,strNo,
        "toolbar=no, location=no, directories=no, status=no, menubar=no, scrollbars=yes, resizable=no, " +
        "width=" + screenwidth + ",height=" + screenheight + ",top=20, left=20");  
        return false; 
        }*/




        function fnSection80(HYPERLINK) {
            var browser_type = navigator.appName
            var browser_version = parseInt(navigator.appVersion)
            var wd = 700; //screen.width;
            var ht = 445; //screen.height;	

            if (HYPERLINK == 'A') {
                var url = "Form16_Section80.aspx?H=L&empno=<%=intempno%>&Admin=<%=strAdmin%>"
            }
            if (HYPERLINK == 'B') {
                var url = "Form16_Section88.aspx?H=L&empno=<%=intempno%>&Admin=<%=strAdmin%>"
            }

            if (browser_type == "Microsoft Internet Explorer" && browser_version >= 4) {
                // alert("in iff")
                window.open(url, "", "scrollbars=yes,resizable=yes,external.maximized=yes,ControlBox=no,top=40,left=40 width=" + wd + ",height=" + ht)
            } else if (browser_type == "Netscape" && browser_version >= 4) {
                windowFeatures = 'width=' + wd + ',height=' + ht + ',ControlBox=no,ControlBox=no,toolbar=0,location=0,directories=0,status=0,menuBar=0,titlebar=0,scrollBars=0,resizable=0,screenx=0,screeny=0';
                //alert("in else")
                return window.open(url, "win", windowFeatures)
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
                alert("in else")
                return window.open(url, "win", windowFeatures)
            }
        }

        function fnLock(L) {


            if (L == 'Y' || L == '') {
                document.getElementById("1").style.visibility = "hidden";
                document.getElementById("1").innerText = "Lock";
                //document.LeaveAppFrm.action ="Computation.asp?L=y&Admin=sh&empno=<%=intempno%>"
                document.LeaveAppFrm.action = "Form16_Computation.aspx?L=y&Admin=sh&empno=<%=decodeEmp%>"

                document.LeaveAppFrm.submit();
            }
            else {
                //document.getElementById("2").style.visibility="hidden";
                document.getElementById("1").style.visibility = "hidden";
                document.getElementById("1").innerText = "UnLock";
                //document.LeaveAppFrm.action ="Computation.asp?U=y&Admin=sh&empno=<%=intempno%>"
                document.LeaveAppFrm.action = "Form16_Computation.aspx?U=y&Admin=sh&empno=<%=decodeEmp%>"
                document.LeaveAppFrm.submit();
            }

        }


        function fnGetFyvalue() {
            document.LeaveAppFrm.action = "Form16_Computation.aspx"
            document.LeaveAppFrm.submit();
        }

        function fnUnLock() {

        }

        function fnGetvalues() {
            document.LeaveAppFrm.action = "Form16_Computation.aspx?empno=" + document.LeaveAppFrm.txtAid.value
            document.LeaveAppFrm.submit();
        }

function 1_onclick() {

}

//-->
    </script>

    <%--<meta content="MSHTML 6.00.2800.1528" name="GENERATOR">--%>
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
        .style1
        {
            width: 68px;
        }
    </style>
</head>
<body oncontextmenu="return false" bottommargin="0" leftmargin="0" topmargin="0"
    rightmargin="0" onload="fnMsg('<%=strLock%>');">
    <table cellspacing="0" cellpadding="0" width="100%" border="0" runat="server">
        <tbody>
            <tr>
                <td valign="top" width="100%">
                    <form name="LeaveAppFrm" id="frmComputation" runat="server">
                    <table cellspacing="0" cellpadding="0" width="100%" border="0">
                        <tbody>
                            <%if (QueOE)
                              {%>
                            <tr>
                                <td align="left" width="100%" bgcolor="#008c95" height="13">
                                    <table cellspacing="0" cellpadding="0" width="100%" border="0">
                                        <tbody>
                                            <tr>
                                                <td width="22%" height="40" style="color: #fff; font-size: 14pt; font-family: arial">
                                                    &nbsp;&nbsp;&nbsp;Computation
                                                </td>
                                                <td align="right" width="73%" height="30">
                                                </td>
                                                <td valign="center" align="middle" width="5%" height="30">
                                                    <a href="https://mysite.cyient.com" style="outline: none">
                                                        <img src="images_new/Home_icon.png" style="border: none"></a>
                                                </td>
                                            </tr>
                                        </tbody>
                                    </table>
                                </td>
                            </tr>
                            <%}%>
                            <input type="hidden" name="txtAid" value="<%=decodeEmp%>">
                            <tr>
                                <td valign="top" align="middle" width="100%" bgcolor="#e1e1e1">
                                    <div align="center">
                                        <table class="mtt" align="center" cellspacing="0" cellpadding="6" width="100%" border="0">
                                            <tbody>
                                                <tr>
                                                    <td width="30">
                                                        &nbsp;
                                                    </td>
                                                    <%-- <%if (QueOE){%>--%>
                                                    <td align="right" width="50">
                                                        <strong>DOJ:</strong>
                                                    </td>
                                                    <td class="dd" align="left" width="200" style="font-size: 10pt">
                                                        <%=strDOJDay%>-<%=strDOJMonth%>-<%=strDOJYear%>
                                                    </td>
                                                    <td align="right">
                                                        <strong>Financial Year:&nbsp </strong>
                                                    </td>
                                                    <td align="left">
                                                        <asp:DropDownList ID="ddlFinacialYear" runat="server" OnSelectedIndexChanged="ddlFinacialYear_SelectedIndexChanged"
                                                            AutoPostBack="true">
                                                        </asp:DropDownList>
                                                    </td>
                                                    <td>
                                                        &nbsp;
                                                    </td>
                                                    <td align="middle" width="200">
                                                        &nbsp;
                                                    </td>
                                                    <%--    <%}%>--%>
                                                    <td width="31" height="25">
                                                        &nbsp;
                                                    </td>
                                                </tr>
                                            </tbody>
                                        </table>
                                    </div>
                                </td>
                            </tr>
                            <tr>
                                <td valign="top" align="middle" bgcolor="#ffffff">
                                    &nbsp;&nbsp;
                                    <table cellspacing="0" cellpadding="2" width="98%">
                                        <tbody>
                                            <tr align="middle">
                                                <td width="100%" colspan="2" height="1">
                                                </td>
                                            </tr>
                                            <tr valign="top" align="left">
                                                <td colspan="2" class="mtt" height="30" valign="middle">
                                                    &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                                                    <%if (strAdmin == "sh")
                                                      {%>
                                                    <strong>Associate ID :</strong> &nbsp;&nbsp;&nbsp;&nbsp;<a class="hl"><strong><%=intempno%></strong></a>
                                                    &nbsp;&nbsp;&nbsp;&nbsp;<strong>Name :</strong> &nbsp;&nbsp;&nbsp;&nbsp;<a class="hl"><strong>
                                                        <%=strName%></a><strong><a class="mtt">&nbsp;&nbsp;PanNo:&nbsp;&nbsp;</a><a class="hl">
                                                            <strong>
                                                                <%=strFpanno%></a></strong></a><a class="mtt">&nbsp;&nbsp;<strong>Period From :&nbsp;&nbsp;<a
                                                                    class="hl" style="font-size: 10pt"><strong>
                                                                        <%if (BlnFlg7 == true)
                                                                          {%>1/04/<%=Fyear1%>-31/03/<%=Fyear2%><%}
                                                                          else
                                                                          {%><%=strDOJ%>-31/3/<%=Fyear2%><%}%>
                                                                        <%}
                                                      else
                                                      {%>
                                                                        <center>
                                                                            <a class="mtt"><strong>Period From :</strong>&nbsp;&nbsp; <a class="hl" style="font-size: 10pt">
                                                                                <strong>
                                                                                    <%if (BlnFlg7 == true)
                                                                                      {%>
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
                                                    <table width="96%" border="0" cellspacing="0" cellpadding="0">
                                                        <tr>
                                                            <%-- <%if (QueOE == true){%>--%>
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
                                                                            <%if (strAdmin == "sh")
                                                                              {%>
                                                                            <td width="147">
                                                                                <a href="Form16_AnnualEarnings1.aspx?empno=<%=decodeEmp%>&Admin=<%=strAdmin%>&Year=<%=strSYear%>"
                                                                                    onmouseout="MM_swapImgRestore()" onmouseover="MM_swapImage('Image15','','images/new_annual_but2.gif',1)">
                                                                                    <img src="images/new_annual_but1.gif" name="Image15" width="147" height="23" border="0"></a>
                                                                            </td>
                                                                            <%}
                                                                              else
                                                                              {%>
                                                                            <td width="147">
                                                                                <a href="Form16_AnnualEarnings.aspx?empno=<%=decodeEmp%>&Admin=<%=strAdmin%>&Year=<%=strSYear%>"
                                                                                    onmouseout="MM_swapImgRestore()" onmouseover="MM_swapImage('Image15','','images/new_annual_but2.gif',1)">
                                                                                    <img src="images/new_annual_but1.gif" name="Image15" width="147" height="23" border="0"></a>
                                                                            </td>
                                                                            <%}%>
                                                                            <%if (BlnFlg7 == false)
                                                                              {%>
                                                                            <td width="166">
                                                                                <a href="Form16_PrevEmpDetails.aspx?empno=<%=decodeEmp%>&Admin=<%=strAdmin%>&Year=<%=strSYear%>"
                                                                                    onmouseout="MM_swapImgRestore()" onmouseover="MM_swapImage('Image20','','images/new_pre_but2.gif',1)">
                                                                                    <img src="images/new_pre_but1.gif" name="Image20" width="166" height="23" border="0"></a>
                                                                            </td>
                                                                            <%}%>
                                                                            <%if (strForm16 == false)
                                                                              {%>
                                                                            <td width="146">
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
                                                                                <img src="images/new_com_but2.gif" width="87" height="23">
                                                                            </td>
                                                                            <td>
                                                                                &nbsp;
                                                                            </td>
                                                                            <td width="146">
                                                                            </td>
                                                                        </tr>
                                                                        <tr align="left" valign="bottom">
                                                                            <td width="66" height="1" bgcolor="#84B0C7">
                                                                            </td>
                                                                            <td width="147" height="1" bgcolor="#84B0C7">
                                                                            </td>
                                                                            <%if (BlnFlg7 == false)
                                                                              {%><td width="166" height="1" bgcolor="#84B0C7">
                                                                              </td>
                                                                            <%}%>
                                                                            <%if (strForm16 == false)
                                                                              {%><td width="146" height="1" bgcolor="#84B0C7">
                                                                              </td>
                                                                            <%}%>
                                                                            <td width="100" height="1" bgcolor="#84B0C7">
                                                                            </td>
                                                                            <td width="87" height="1" bgcolor="#84B0C7">
                                                                            </td>
                                                                            <td width="87" height="1" bgcolor="#84B0C7">
                                                                            </td>
                                                                            <td width="87" height="1">
                                                                            </td>
                                                                            <td width="87" height="1" bgcolor="#84B0C7">
                                                                            </td>
                                                                            <td width="146" height="1" bgcolor="#84B0C7">
                                                                            </td>
                                                                        </tr>
                                                                    </table>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td valign="top" align="left">
                                                                <%--<%}else{%>
                                                                <%}%>--%>
                                                                <table class="mtt" cellspacing="0" cellpadding="3" width="100%" border="0">
                                                                    <tbody>
                                                                        <tr>
                                                                            <td height="10">
                                                                                <!--'----------!-->
                                                                                <%if (QueOE1)
                                                                                  {%>
                                                                                <strong>DOJ:</strong>
                                                                                <%=strDOJDay%>-<%=strDOJMonth%>-<%=strDOJYear%>
                                                                                <strong>Financial Year: </strong>
                                                                                <%=Fyear1%>-<%=Fyear2%>
                                                                                <span><strong>
                                                                                    <%= DateTime.Now.ToString("dddd, dd MMMM yyyy")%>
                                                                                </strong></span>
                                                                                <td width="31" bgcolor="#528cad" height="25">
                                                                                    &nbsp;
                                                                                </td>
                                                                        </tr>
                                                                        <%}%>
                                                                        <!--'----------!-->
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td style="border-right: #cccccc 1px solid; border-top: #cccccc 1px solid; border-left: #cccccc 1px solid"
                                                                bgcolor="#f4f4f4">
                                                                <strong>Computation </strong>
                                                                <%if (QueL)
                                                                  {%>
                                                                &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                                                                <font color="red"><b>System has been Locked</b></font><%}%>
                                                                <%if (QueU)
                                                                  {%>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<font
                                                                      color="red"><b>System has been UnLocked</b></font><%}%>
                                                            </td>
                                                            <td>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td style="border-right: #cccccc 1px solid; border-top: #cccccc 1px solid; border-left: #cccccc 1px solid;
                                                                border-bottom: #cccccc 1px solid" valign="top" align="middle">
                                                                <table cellspacing="0" cellpadding="0" width="90%" border="0">
                                                                    <tbody>
                                                                        <tr>
                                                                            <td align="right" height="35">
                                                                                <table cellspacing="0" cellpadding="0" width="8%" border="0">
                                                                                    <tbody>
                                                                                        <%--  <%if (QueOE)
                                                                                          {%>--%>
                                                                                        <tr align="right">
                                                                                            <td>
                                                                                                <a href="javascript:fnPrint();">
                                                                                                    <img height="17" alt="Print" src="images/print_but.gif" width="21" border="0"></a>
                                                                                            </td>
                                                                                            <td>
                                                                                                <%--  <a href="ComputationExcel.asp?O=E&empno=<%=decodeEmp%>&Year=<%=Fyear2%>">
                                                                                                    <img height="17" alt="Excel" src="images/excel_but.gif" width="21" border="0">  </a>--%>
                                                                                                <asp:ImageButton runat="server" Height="17px" alt="Excel" ImageUrl="images/excel_but.gif"
                                                                                                    ID="imgbtnExcel1" Width="21px" border="0" OnClick="BtnExportToExcel_Click"></asp:ImageButton>
                                                                                            </td>
                                                                                        </tr>
                                                                                        <%-- <%}%>--%></tbody></table>
                                                                            </td>
                                                                        </tr>
                                                                        <tr>
                                                                            <td valign="top" align="left">
                                                                                <table class="mtt" cellspacing="1" cellpadding="5" width="100%" bgcolor="#c1c1c1"
                                                                                    border="0" align="center" runat="server" id="tblIncomefrmSal">
                                                                                    <tbody>
                                                                                        <tr align="left" bgcolor="#e1e1e1">
                                                                                            <td colspan="3" height="20">
                                                                                                <strong>Income From Salaries </strong>
                                                                                            </td>
                                                                                        </tr>
                                                                                        <tr align="left" bgcolor="#ffffff">
                                                                                            <td align="left" width="250" height="20">
                                                                                                &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Basic
                                                                                            </td>
                                                                                            <td width="200">
                                                                                                &nbsp;
                                                                                            </td>
                                                                                            <td align="right">
                                                                                                <%=Math.Round(intBasicAmt,0)%>
                                                                                            </td>
                                                                                        </tr>
                                                                                        <tr align="left" bgcolor="#ffffff">
                                                                                            <td align="left" height="20">
                                                                                                &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Other Allowances<%if (QueOE1)
                                                                                                                                                                                          {%>
                                                                                                <br>
                                                                                                (Allowences in any form,Bonus /Ex-gratia,Leave Encashment,Incentive,Others & etc)<%}%>
                                                                                            </td>
                                                                                            <td>
                                                                                                &nbsp;
                                                                                            </td>
                                                                                            <td align="right">
                                                                                                <%=Math.Round(intAllowAmt,0)%>
                                                                                            </td>
                                                                                        </tr>
                                                                                        <tr align="left" bgcolor="#ffffff">
                                                                                            <td align="left" height="20">
                                                                                                (Less) Salary Recovery
                                                                                            </td>
                                                                                            <td>
                                                                                                &nbsp;
                                                                                            </td>
                                                                                            <td align="right">
                                                                                                <%=Math.Round(intSalRecovery,0)%>
                                                                                            </td>
                                                                                        </tr>
                                                                                        <tr align="left" bgcolor="#ffffff">
                                                                                            <td align="left" height="20">
                                                                                                Other Income Reported by the Associate
                                                                                            </td>
                                                                                            <td>
                                                                                                &nbsp;
                                                                                            </td>
                                                                                            <td align="right">
                                                                                                <%=Math.Round(OtherIncome,0)%>
                                                                                            </td>
                                                                                        </tr>
                                                                                        <tr align="left" bgcolor="#ffffff">
                                                                                            <td align="left" height="20">
                                                                                                Income from House Property
                                                                                            </td>
                                                                                            <td>
                                                                                                &nbsp;
                                                                                            </td>
                                                                                            <td align="right">
                                                                                                <%=NETADJAMT%>
                                                                                            </td>
                                                                                        </tr>
                                                                                        <tr align="left" bgcolor="#ffffff">
                                                                                            <td align="left" colspan="3" height="10">
                                                                                            </td>
                                                                                        </tr>
                                                                                        <tr align="left" bgcolor="#efefef">
                                                                                            <td align="left" height="20">
                                                                                                <strong>Total </strong>
                                                                                            </td>
                                                                                            <td align="right">
                                                                                                &nbsp;
                                                                                            </td>
                                                                                            <td align="right">
                                                                                                &nbsp;<%=Math.Round((Convert.ToDouble(intBasicAmt) + Convert.ToDouble(intAllowAmt) + Convert.ToDouble(OtherIncome)-Convert.ToDouble(intSalRecovery) +Convert.ToDouble(NETADJAMT)),0)%>
                                                                                            </td>
                                                                                        </tr>
                                                                                        <tr align="left" bgcolor="#e1e1e1">
                                                                                            <td bgcolor="#e1e1e1" colspan="3" height="20">
                                                                                                <strong>Less</strong>
                                                                                            </td>
                                                                                        </tr>
                                                                                        <tr align="left" bgcolor="#ffffff">
                                                                                            <td align="left" height="20">
                                                                                                &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Conveyance
                                                                                            </td>
                                                                                            <td align="right">
                                                                                                <%=Math.Round(intconv,0)%>
                                                                                            </td>
                                                                                            <td align="right">
                                                                                                &nbsp;
                                                                                            </td>
                                                                                        </tr>
                                                                                        <tr align="left" bgcolor="#ffffff">
                                                                                            <td align="left" height="20">
                                                                                                &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                                                                                                <asp:HyperLink runat="server" ID="hpHRA" Target="_blank" Text="HRA"></asp:HyperLink>
                                                                                            </td>
                                                                                            <td align="right">
                                                                                                &nbsp;<%=Math.Round(IntActHra,0)%>
                                                                                            </td>
                                                                                            <td align="right">
                                                                                                &nbsp;
                                                                                            </td>
                                                                                        </tr>
                                                                                        <tr align="left" bgcolor="#ffffff">
                                                                                            <td align="left" height="20">
                                                                                                &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Children
                                                                                                Education
                                                                                            </td>
                                                                                            <td align="right">
                                                                                                <%=Math.Round(intChildEdu,0)%>
                                                                                            </td>
                                                                                            <td align="right">
                                                                                                &nbsp;
                                                                                            </td>
                                                                                        </tr>
                                                                                        <tr align="left" bgcolor="#ffffff">
                                                                                            <td align="left" height="20">
                                                                                                &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Professional
                                                                                                Tax
                                                                                            </td>
                                                                                            <td align="right">
                                                                                                <%=Math.Round(intProffTax,0)%>
                                                                                            </td>
                                                                                            <td align="right">
                                                                                                &nbsp;
                                                                                            </td>
                                                                                        </tr>
                                                                                        <tr align="left" bgcolor="#ffffff">
                                                                                            <td align="left" height="20">
                                                                                                &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;House Loan
                                                                                                Interest
                                                                                            </td>
                                                                                            <td align="right">
                                                                                                <%=Math.Round(intHouseLoan,0)%>
                                                                                            </td>
                                                                                            <td align="right">
                                                                                                &nbsp;
                                                                                            </td>
                                                                                        </tr>
                                                                                        <tr align="left" bgcolor="#efefef">
                                                                                            <td align="left" height="20">
                                                                                                &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<strong>TOTAL</strong>
                                                                                            </td>
                                                                                            <td align="right">
                                                                                                &nbsp;<%=intTotLessAmt%>
                                                                                            </td>
                                                                                            <td align="right">
                                                                                                <strong></strong>
                                                                                            </td>
                                                                                        </tr>
                                                                                        <tr align="left" bgcolor="#ffffff">
                                                                                            <td align="left" colspan="3" height="10">
                                                                                            </td>
                                                                                        </tr>
                                                                                        <tr align="left" bgcolor="#efefef">
                                                                                            <td align="left" height="20">
                                                                                                <strong>Gross Total Income </strong>
                                                                                            </td>
                                                                                            <td align="right" bgcolor="#efefef">
                                                                                                &nbsp;
                                                                                            </td>
                                                                                            <td align="right">
                                                                                                &nbsp;<%=Math.Round(GrossTotalincome,0)%>
                                                                                            </td>
                                                                                        </tr>
                                                                                        <tr align="left" bgcolor="#ffffff">
                                                                                            <td align="left" colspan="3" height="10">
                                                                                            </td>
                                                                                        </tr>
                                                                                        <tr align="left" bgcolor="#e1e1e1">
                                                                                            <td align="left" bgcolor="#e1e1e1" colspan="3" height="20">
                                                                                                <strong>Section 80C</strong>
                                                                                            </td>
                                                                                        </tr>
                                                                                        <tr align="left" bgcolor="#ffffff">
                                                                                            <td colspan="3" align="left">
                                                                                                <asp:GridView ID="gvSection80" runat="server" OnRowDataBound="gvSection80_RowDataBound"
                                                                                                    Width="100%">
                                                                                                </asp:GridView>
                                                                                            </td>
                                                                                        </tr>
                                                                                        <tr bgcolor="#efefef">
                                                                                            <td align="left" height="10">
                                                                                                &nbsp;Total
                                                                                            </td>
                                                                                            <td align="right" height="10">
                                                                                                &nbsp;<%=TEMP2%>
                                                                                            </td>
                                                                                            <td align="right" height="10">
                                                                                                &nbsp;
                                                                                            </td>
                                                                                        </tr>
                                                                                        <tr align="left" bgcolor="#e1e1e1">
                                                                                            <td align="left" colspan="3" height="20">
                                                                                                <strong>VIA Other Sections</strong>
                                                                                            </td>
                                                                                        </tr>
                                                                                        <tr align="left" bgcolor="#ffffff">
                                                                                            <td colspan="3" align="left">
                                                                                                <asp:GridView ID="gvVIAOther" Width="100%" runat="server" OnRowDataBound="gvVIAOther_RowDataBound">
                                                                                                </asp:GridView>
                                                                                            </td>
                                                                                        </tr>
                                                                                        <tr bgcolor="#efefef">
                                                                                            <td align="left" height="10">
                                                                                                &nbsp;Total
                                                                                            </td>
                                                                                            <td align="right" height="10">
                                                                                                &nbsp;<%=Convert.ToDouble(intsec88) + Convert.ToDouble(TEMP1)%>
                                                                                            </td>
                                                                                            <td align="right" height="10">
                                                                                                &nbsp;
                                                                                            </td>
                                                                                        </tr>
                                                                                        <tr align="left" bgcolor="#ffffff">
                                                                                            <td align="left" colspan="3" height="10">
                                                                                            </td>
                                                                                        </tr>
                                                                                        <tr align="left">
                                                                                            <td align="left" height="20">
                                                                                                Aggregate of Deductable amount under chapter VI-A
                                                                                            </td>
                                                                                            <td align="right">
                                                                                                <%=Math.Round(TempTotalIncomeAmt,0)%>
                                                                                            </td>
                                                                                        </tr>
                                                                                        <tr align="left" bgcolor="#efefef">
                                                                                            <td align="left" height="20">
                                                                                                <strong>TOTAL INCOME</strong>
                                                                                            </td>
                                                                                            <td align="right">
                                                                                                &nbsp;
                                                                                            </td>
                                                                                            <td align="right">
                                                                                                &nbsp;<%= Math.Round((intTotalIncome - (intTotLessAmt+TempTotalIncomeAmt)),0)%>
                                                                                            </td>
                                                                                        </tr>
                                                                                    </tbody>
                                                                                </table>
                                                                            </td>
                                                                        </tr>
                                                                        <tr>
                                                                            <td>
                                                                                &nbsp;
                                                                            </td>
                                                                        </tr>
                                                                        <tr>
                                                                            <%if (QueOE)
                                                                              { %>
                                                                            <td style="border-right: #cccccc 1px solid; border-top: #cccccc 1px solid; border-left: #cccccc 1px solid"
                                                                                align="left" bgcolor="#e1e1e1" height="25">
                                                                                <strong>Tax on Total Income</strong>
                                                                            </td>
                                                                            <%} %>
                                                                        </tr>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td align="left" style="width: 100%">
                                                                <%if (strMF == "M")
                                                                  {%>Male<%}
                                                                  else
                                                                  {%>Female<%}%>
                                                                <table class="mtt" cellspacing="1" cellpadding="5" width="100%" bgcolor="#c1c1c1"
                                                                    border="0">
                                                                    <tbody>
                                                                        <tr align="center" bgcolor="#ffffff">
                                                                            <td colspan="4" align="left">
                                                                                <asp:GridView ID="gvLimit" Width="100%" runat="server" OnRowDataBound="gvLimit_RowDataBound"
                                                                                    ShowFooter="True">
                                                                                </asp:GridView>
                                                                            </td>
                                                                        </tr>
                                                                        <tr align="middle" bgcolor="#ffffff">
                                                                            <td align="right" colspan="2" height="23" class="style1">
                                                                                <strong>TOTAL</strong>
                                                                            </td>
                                                                            <td align="center">
                                                                                &nbsp;
                                                                                <%=Math.Round(TotalIncomeAmt,0)%>
                                                                            </td>
                                                                            <td align="right">
                                                                                &nbsp;<%=Math.Round(TotalTax,0)%>
                                                                            </td>
                                                                        </tr>
                                                                    </tbody>
                                                                </table>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td align="left">
                                                                &nbsp;
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <% if (QueOE)
                                                               { %>
                                                            <td style="border-right: #cccccc 1px solid; border-top: #cccccc 1px solid; border-left: #cccccc 1px solid"
                                                                align="left" bgcolor="#e1e1e1" height="25">
                                                                <strong>Tax Liability </strong>
                                                            </td>
                                                            <%}
                                                               else
                                                               { %>
                                                            <td>
                                                            </td>
                                                            <%} %>
                                                        </tr>
                                                        <tr>
                                                            <td align="left">
                                                                <table class="mtt" cellspacing="1" cellpadding="5" width="100%" bgcolor="#c1c1c1"
                                                                    border="0">
                                                                    <tbody>
                                                                        <tr bgcolor="#ffffff">
                                                                            <td align="left">
                                                                                <b>Tax Payable</b>
                                                                            </td>
                                                                            <td align="right">
                                                                                &nbsp;<%=Math.Round(TotalTax,0)%>
                                                                            </td>
                                                                        </tr>
                                                                        <tr bgcolor="#ffffff">
                                                                            <td align="left">
                                                                                <b>Tax Rebate u/s 87a</b>
                                                                            </td>
                                                                            <td align="right">
                                                                                &nbsp;<%=Math.Round(FinalRebate,0)%>
                                                                            </td>
                                                                        </tr>
                                                                        <tr bgcolor="#ffffff">
                                                                            <td align="left">
                                                                                <b>Tax Payable After Rebate</b>
                                                                            </td>
                                                                            <td align="right">
                                                                                &nbsp;<%=Math.Round(TotalTax,0)%>
                                                                            </td>
                                                                        </tr>
                                                                        <tr align="left" bgcolor="#ffffff">
                                                                            <!--<td width=250 height=23>Add : Surcharge
                                            if income exceeds above 10000000 </td>-->
                                                                            <td width="250" height="23">
                                                                                <%=strDurchargeDesc%>
                                                                            </td>
                                                                            <td align="right">
                                                                                &nbsp;<%=Math.Round(intSurchargeAbovEeCrow,0)%>
                                                                            </td>
                                                                        </tr>
                                                                        <tr align="left" bgcolor="#ffffff">
                                                                            <td width="250" height="23">
                                                                                Add : Higher Tax @20% extra against tax payable if PAN number is not available
                                                                            </td>
                                                                            <td align="right">
                                                                                &nbsp;<%=Math.Round(intSurcharge,0)%>
                                                                            </td>
                                                                        </tr>
                                                                        <tr align="left" bgcolor="#ffffff">
                                                                            <td height="23">
                                                                                Add: Education Cess
                                                                                <%=Math.Round(intEduCess,0)%>%
                                                                            </td>
                                                                            <td align="right">
                                                                                &nbsp;<%=Math.Round(intEducation, 0)%>
                                                                            </td>
                                                                        </tr>
                                                                        <tr align="left" bgcolor="#ffffff">
                                                                            <td height="23">
                                                                                Total Tax Payble
                                                                            </td>
                                                                            <td align="right">
                                                                                &nbsp;<%=Math.Round(intTotalTaxPayable,0)%>
                                                                            </td>
                                                                        </tr>
                                                                        <tr align="left" bgcolor="#ffffff">
                                                                            <td height="23">
                                                                                Tax Recovered Till Date
                                                                            </td>
                                                                            <td align="right">
                                                                                &nbsp;<%=Math.Round(intTaxRecoveredTillDate, 0)%>
                                                                            </td>
                                                                        </tr>
                                                                        <tr align="left" bgcolor="#ffffff">
                                                                            <td height="23">
                                                                                Balance to be Recovered
                                                                            </td>
                                                                            <td align="right">
                                                                                &nbsp;<%=Math.Round(balancetoberecovered,0)%>
                                                                            </td>
                                                                        </tr>
                                                                        <tr align="left" bgcolor="#ffffff">
                                                                            <td height="23">
                                                                                Balance Months
                                                                            </td>
                                                                            <td align="right">
                                                                                &nbsp;<%=BalanceMonths%>
                                                                            </td>
                                                                        </tr>
                                                                        <tr align="left" bgcolor="#ffffff">
                                                                            <td height="23">
                                                                                <strong>Monthly Tax to be Deducted </strong>
                                                                            </td>
                                                                            <td align="right">
                                                                                &nbsp;<%=Math.Round(amt6,0)%>
                                                                            </td>
                                                                        </tr>
                                                                    </tbody>
                                                                </table>
                                                            </td>
                                                        </tr>
                                                        <%-- <%if (QueOE)
                                                          {%>--%>
                                                        <tr>
                                                            <td align="left" height="35">
                                                                <table cellspacing="0" cellpadding="0" width="100%" border="0">
                                                                    <tbody>
                                                                        <tr>
                                                                            <td align="left" width="30">
                                                                                <a href="javascript:this.print();">
                                                                                    <img height="17" alt="Print" src="images/print_but.gif" width="21" border="0"></a>
                                                                                <%--  <asp:ImageButton runat="server" Height="17px" alt="Print" ImageUrl="images/print_but.gif"
                                                                                    ID="BtnExportToExcel" Width="21px" border="0" OnClick="BtnExportToExcel_Click">
                                                                                </asp:ImageButton>--%>
                                                                            </td>
                                                                            <td align="left">
                                                                                <%--  <a href="ComputationExcel.asp?O=E&empno=<%=decodeEmp%>&Year=<%=Fyear2%>">
                                                                                    <img height="17" alt="Excel" src="images/excel_but.gif" width="21" border="0">
                                                                                </a>--%>
                                                                                <asp:ImageButton runat="server" Height="17px" alt="Excel" ImageUrl="images/excel_but.gif"
                                                                                    ID="BtnExportToExcel" Width="21px" border="0" OnClick="BtnExportToExcel_Click">
                                                                                </asp:ImageButton>
                                                                            </td>
                                                                            <td align="right">
                                                                             <%--   <%if (strAdmin.Trim() == "sh")
                                                                                  {%>--%>
                                                                                <asp:Button runat="server" Text="Lock" ID="btnLock" Style="border-style: solid; height: 26px;"
                                                                                    OnClick="btnLock_Click"></asp:Button>
                                                                              <%--  <%}%>--%>
                                                                            </td>
                                                                        </tr>
                                                                    </tbody>
                                                                </table>
                                                            </td>
                                                        </tr>
                                        </tbody>
                                    </table>
                                </td>
                            </tr>
                            <%-- <%}%>--%>
                            <tr>
                                <td valign="top" align="middle" height="15">
                                </td>
                            </tr>
                        </tbody>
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
