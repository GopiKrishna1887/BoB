<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="vc_preview.aspx.cs" Inherits="Leave_Attendance.vc_preview" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1" />
    <link href="images/style.css" rel="stylesheet" type="text/css" />
    <title>:: Visiting Card</title>
    <script lang="javascript" src="includes/validate_Support.js"></script>

    <script lang="JavaScript">

        document.onkeydown = function () {
            //alert(window.event.keyCode);
            if (window.event.ctrlKey == true && window.event.keyCode == 80) {

                window.event.keyCode = 0;
                window.event.returnValue = false;
                return false;
            }
            //for F11
            if (window.event.keyCode == 122) {

                window.event.keyCode = 0;
                window.event.returnValue = false;
                return false;
            }
        }
    </script>
</head>

<body style="margin-left: 0; margin-top: 0; margin-right: 0; margin-bottom: 0">
    <form name="vcpreview" method="post">
        <table>
            <tr>
                <td style="align-items: center; vertical-align: top;">
                    <table style="width: 95%; border: 0; border-spacing: 0; padding: 0">
                        <tr>
                            <td style="width: 160px; align-items: flex-end; vertical-align: top">
                                <table style="width: 100%; border: 0; padding: 0; border-spacing: 0" class="mtt">
                                    <tr>
                                        <td style="align-items: flex-start">
                                            <img src="images/visiting_card_logo.gif" style="width: 87px; height: 59px"></td>
                                    </tr>
                                    <tr>
                                        <td style="align-items: flex-start">&nbsp;</td>
                                    </tr>
                                    <tr>
                                        <td style="height: 130px; align-items: flex-start">&nbsp;</td>
                                    </tr>
                                    <tr>
                                        <td style="align-items: flex-start">CMMi Level 5 and<br>
                                            ISO 9001:2000 Company </td>
                                    </tr>
                                </table>
                            </td>
                            <td style="align-items: flex-start; vertical-align: top">
                                <table style="width: 100%; border: 0; padding: 0; border-spacing: 0" class="mtt">
                                    <tr>
                                        <td style="align-items: flex-start">&nbsp;</td>
                                    </tr>
                                    <tr>
                                        <td style="align-items: flex-start"><strong><%=_strName%></strong><br>
                                            <%=_strdesg%><br>
                                            <%=_strdept%> </td>
                                    </tr>
                                    <tr>
                                        <td style="align-items: flex-start; height: 5px"></td>
                                    </tr>
                                    <tr>
                                        <td style="align-items: flex-start"><%=_strofficeaddr%></td>
                                    </tr>
                                    <% string strlocation=string.Empty;
                                        if (_strLoc == "HYD")
                                        {
                                            strlocation = "40";
                                        }
                                        else if (_strLoc == "BGL")
                                        {
                                            strlocation = "80";
                                        }
                                    %>

                                    <tr>
                                        <td style="align-items: flex-start">Tel<%if (_strDirectno.Trim() != "")
                                                                                   { %> &nbsp;&nbsp;&nbsp;+91&nbsp;
                                            <%=strlocation%>&nbsp;<%=_strDirectno%>&nbsp;(Direct)<% }%>
              &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;+91&nbsp;<%=strlocation%>&nbsp;<%=_strofftelno%>&nbsp; 
                                             <% if (_strExtno != "")
            { %>Extn:<%=_strExtno%> <% }%>
                                        </td>
                                    </tr>

                                    <% if (_strDisplayMobile == "Y" && _strmobile != "")
                                        {%>
                                    <tr>
                                        <td style="align-items: flex-start">Cell&nbsp;&nbsp;+91&nbsp;&nbsp;<%=_strmobile%>  </td>
                                    </tr>
                                    <% }%>
                                    <% if (_strResno != "")
                                        {%>
                                    <tr>
                                        <td style="align-items: flex-start">Res&nbsp;&nbsp;+91&nbsp;<%=strlocation%>&nbsp;<%=_strResno%>  </td>
                                    </tr>
                                    <% }%>
                                    <% if (_strFaxno != "")
                                        {%>
                                    <tr>
                                        <td style="align-items: flex-start">Fax&nbsp;&nbsp;+91&nbsp;<%=strlocation%>&nbsp;<%=_strFaxno%> </td>
                                    </tr>
                                    <% }%>
                                    <tr>
                                        <td style="align-items: flex-start"><%=_stremail%></td>
                                    </tr>
                                    <tr>
                                        <% if (_strCompanyCode == "1100")
                                            { %>
                                        <td style="align-items: flex-start"><font style="background-color: #FF3300">www.infotechitservices.com</font></td>

                                        <%} %>
                                        <% else
                                            {
                                                if (_strCompanyCode == "1000")
                                                { %>
                                        <td style="align-items: flex-start"><font color="#FF3300">www.cyient.com</font></td>
                                        <% }%>
                                        <% }%>
                                        <input type="hidden" name="hdnVC" value="<%=_strVCidcode%>" />
                                    </tr>
                                </table>
                            </td>
                        </tr>
                    </table>
                </td>
            </tr>
        </table>
    </form>
</body>
</html>
