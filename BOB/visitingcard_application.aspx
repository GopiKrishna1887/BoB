<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="visitingcard_application.aspx.cs"
    Inherits="Leave_Attendance.visitingcard_application" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1" />
    <link href="images/style.css" rel="stylesheet" type="text/css" />
    <title>Welcome to HR Online</title>

    <script lang="JavaScript" type="text/JavaScript">
        window.history.forward(-1)
    </script>

    <script lang="JavaScript" type="text/JavaScript">
<!--

        function fnSubmit() {
            if (form1.cmdStatus.value == '') {
                alert("Please select Status")
                form1.cmdStatus.focus();

                return false;
            }

            if (form1.cmdStatus.value == 'R') {
                if (form1.txtApprRemks.value == '') {
                    alert("Please Enter The Remarks")
                    form1.txtApprRemks.focus();
                    return false;
                }
            }

            form1.action = "visitingcard_application.aspx?tag=submit&s=y"
            form1.submit();
            //            if (form1.cmdStatus.value == 'R') {
            //                document.getElementById("tblStatus").style.visibility = "hidden";
            //                document.getElementById("btnSubmit").style.visibility = "hidden";
            //            }
        }
        function fnCancel() {
            form1.action = "visitingcard_application.aspx?Can=Can";
            form1.submit();
        }
        function fnonload() {
            document.getElementById("1").style.visibility = "hidden";

        }
        function fnDRemarks() {
            if (form1.cmdStatus.value == 'R') {
                document.getElementById("1").style.visibility = "visible";

            }
            else {
                document.getElementById("1").style.visibility = "hidden";
            }
        }
    //-->
    </script>

    <style>
        .submitClass
        {
            background-image: url('/images/b_submit.gif');
        }
        .submitClass:hover
        {
            background-image: url('/images/b_submit_over.gif');
        }
        .cancelClass
        {
            background-image: url('/images/b_cancel.gif');
        }
        .cancelClass:hover
        {
            background-image: url('/images/b_cancel_over.gif');
        }
    </style>
</head>
<body style="margin-left: 0; margin-top: 0; margin-right: 0; margin-bottom: 0;" onload="fnonload()">
    <form name="FrmViscardsAppl" id="form1" runat="server">
    <table style="border-spacing: 0; padding: 0; width: 100%; border: 0">
        <tbody>
            <tr>
                <td style="width: 100%; vertical-align: top">
                    <table style="border-spacing: 0; padding: 0; width: 100%; border: 0">
                        <tbody>
                            <tr>
                                <td style="width: 100%; height: 13; text-align: left; background-color: #528CAD">
                                    <table style="border-spacing: 0; padding: 0; width: 100%; border: 0">
                                        <tbody>
                                            <tr>
                                                <td style="width: 22%; height: 40">
                                                    <img src="images/hr_logo5.gif" width="133" height="23">
                                                </td>
                                                <td style="width: 73%; height: 30; text-align: right">
                                                    <marquee style="font-size: 8pt; color: #ffffff; font-family: Verdana" scrolldelay="150"
                                                        width="600" height="13">
                      </marquee>
                                                </td>
                                                <td style="vertical-align: middle; text-align: center; width: 5%; height: 30">
                                                    <a href="body.aspx">
                                                        <img src="images/b_home.gif" alt="Home" name="Image2" style="width: 22; height: 22;
                                                            border: 0"></a>
                                                </td>
                                            </tr>
                                        </tbody>
                                    </table>
                                </td>
                            </tr>
                            <tr>
                                <td style="width: 100%; text-align: center; vertical-align: top; background-color: #ffffff">
                                    <div style="text-align: center">
                                        <table style="width: 1004; border: 0; padding: 0; border-spacing: 0;" class="mtt">
                                            <tr>
                                                <td style="width: 30; background-color: #528CAD">
                                                    &nbsp;
                                                </td>
                                                <td style="width: 50; text-align: right">
                                                    &nbsp;
                                                </td>
                                                <td style="width: 200; text-align: left" class="dd">
                                                    &nbsp;
                                                </td>
                                                <td style="width: 240; text-align: right">
                                                    &nbsp;
                                                </td>
                                                <td style="text-align: left">
                                                    &nbsp;
                                                </td>
                                                <td>
                                                    &nbsp;
                                                </td>
                                                <td style="width: 200; text-align: center">
                                                    <span class="hl"><strong>
                                                        <%= DateTime.Now.ToString("dddd, dd MMMM yyyy")%></strong></span>
                                                </td>
                                                <td style="width: 31; height: 25; background-color: #528CAD">
                                                    &nbsp;
                                                </td>
                                                <td>
                                                    <%--  <%
                                                            strQS = Request.Form["cmbstatus"];
                                                            strQV = Request.Form["cmbVert"];
                                                            strQD = Request.Form["cmbDept"];
                                                            strQL = Request.Form["cmbLoc"];
                                                        %>--%>
                                                    <input type="hidden" value="<%=Request.Form["cmbVert"]%>" name="cmbVert" />
                                                    <input type="hidden" value="<%=Request.Form["cmbDept"]%>" name="cmbDept" />
                                                    <input type="hidden" value="<%=Request.Form["cmbLoc"]%>" name="cmbLoc" />
                                                    <input type="hidden" value="<%=Request.Form["cmbstatus"]%>" name="cmbstatus" />
                                                </td>
                                            </tr>
                                        </table>
                                    </div>
                                </td>
                            </tr>
                            <tr>
                                <td style="text-align: center; vertical-align: top; background-color: #ffffff">
                                    <table style="border-spacing: 0; padding: 0; width: 94%; border-left: 1px solid #528CAD;
                                        border-right: 1px solid #528CAD; border-bottom: 1px solid #528CAD">
                                        <tbody>
                                            <center>
                                                <tr>
                                                    <td style="width: 100%; height: 25; text-align: left; background-color: #50B2EA">
                                                        <p class="ss" style="margin-left: 24px">
                                                            <strong>Visiting Card Application</strong></p>
                                                    </td>
                                                    <td style="text-align: right; width: 50%; background-color: #50B2EA; height: 25">
                                                        <p style="margin-right: 15px">
                                                            &nbsp;</p>
                                                    </td>
                                                </tr>
                                                <tr style="text-align: center">
                                                    <td style="width: 100%; height: 1;" colspan="2">
                                                    </td>
                                                </tr>
                                                <tr style="text-align: center; vertical-align: top">
                                                    <td colspan="2">
                                                        <table style="width: 95%; border: 0; padding: 0; border-spacing: 0" class="mtt">
                                                            <tr>
                                                                <td style="height: 20; text-align: right; vertical-align: middle">
                                                                    &nbsp;
                                                                </td>
                                                            </tr>
                                                            <tr>
                                                                <td style="text-align: center; vertical-align: top">
                                                                    <table style="width: 100%; border: 0; padding: 2; border-spacing: 1; background-color: #c1c1c1"
                                                                        class="mtt">
                                                                        <tr style="text-align: left">
                                                                            <td style="width: 150; background-color: #e1e1e1">
                                                                                Associate ID:
                                                                            </td>
                                                                            <td style="text-align: left; background-color: #FFFFFF">
                                                                                <%=_strempno%>
                                                                            </td>
                                                                            <td style="width: 170; text-align: left; background-color: #e1e1e1">
                                                                                Name:
                                                                            </td>
                                                                            <td style="text-align: left; background-color: #FFFFFF">
                                                                                <%=_strName%>
                                                                            </td>
                                                                        </tr>
                                                                        <tr style="text-align: left">
                                                                            <td style="background-color: #e1e1e1">
                                                                                Designation:
                                                                            </td>
                                                                            <td style="text-align: left; background-color: #FFFFFF">
                                                                                <%=_strdesg%>
                                                                            </td>
                                                                            <td style="text-align: left; background-color: #e1e1e1">
                                                                                Vertical:
                                                                            </td>
                                                                            <td style="text-align: left; background-color: #FFFFFF">
                                                                                <%=_strVertical%>
                                                                            </td>
                                                                        </tr>
                                                                        <tr style="text-align: left">
                                                                            <td style="background-color: #e1e1e1">
                                                                                E-mail ID:
                                                                            </td>
                                                                            <td style="text-align: left; background-color: #FFFFFF">
                                                                                <%=_stremail%>
                                                                            </td>
                                                                            <td style="text-align: left; background-color: #e1e1e1">
                                                                                Department:
                                                                            </td>
                                                                            <td style="text-align: left; background-color: #FFFFFF">
                                                                                <%=_strdept%>
                                                                            </td>
                                                                        </tr>
                                                                        <tr style="text-align: left">
                                                                            <td style="background-color: #e1e1e1">
                                                                                Office Tel No.:
                                                                            </td>
                                                                            <td style="text-align: left; background-color: #FFFFFF">
                                                                                <%=_strOfftelno%>
                                                                            </td>
                                                                            <td style="text-align: left; background-color: #e1e1e1">
                                                                                Direct No.:
                                                                            </td>
                                                                            <td style="text-align: left; background-color: #FFFFFF">
                                                                                <%=_strDirectno%>
                                                                            </td>
                                                                        </tr>
                                                                        <tr style="text-align: left">
                                                                            <td style="background-color: #e1e1e1">
                                                                                Ext No.:
                                                                            </td>
                                                                            <td style="text-align: left; background-color: #FFFFFF">
                                                                                <%=_strExtno%>
                                                                            </td>
                                                                            <td style="text-align: left; background-color: #e1e1e1">
                                                                                Mobile No.:
                                                                            </td>
                                                                            <td style="text-align: left; background-color: #FFFFFF">
                                                                                <%=_strmobile%>
                                                                            </td>
                                                                        </tr>
                                                                        <tr style="text-align: left">
                                                                            <td style="background-color: #e1e1e1">
                                                                                Residence No.:
                                                                            </td>
                                                                            <td style="text-align: left; background-color: #FFFFFF">
                                                                                <%=_strResno%>
                                                                            </td>
                                                                            <td style="text-align: left; background-color: #e1e1e1">
                                                                                Fax No.:
                                                                            </td>
                                                                            <td style="text-align: left; background-color: #FFFFFF">
                                                                                <%=_strFaxno%>
                                                                            </td>
                                                                        </tr>
                                                                        <tr style="text-align: left">
                                                                            <td style="background-color: #e1e1e1">
                                                                                Qty Required:
                                                                            </td>
                                                                            <td style="text-align: left; background-color: #FFFFFF">
                                                                                <%=_strQty%>
                                                                            </td>
                                                                            <td style="text-align: left; background-color: #e1e1e1">
                                                                                Indent Number:
                                                                            </td>
                                                                            <td style="text-align: left; background-color: #FFFFFF">
                                                                                <%=_strVCidcode%>
                                                                            </td>
                                                                        </tr>
                                                                        <tr style="text-align: left">
                                                                            <td style="background-color: #e1e1e1">
                                                                                Indentor Remarks
                                                                            </td>
                                                                            <td style="text-align: left; background-color: #FFFFFF">
                                                                                &nbsp;<%=_strRemarks%>
                                                                            </td>
                                                                            <td style="text-align: left; background-color: #e1e1e1">
                                                                                Indent Date:
                                                                            </td>
                                                                            <td style="text-align: left; background-color: #FFFFFF">
                                                                                <%=_strAplldate%>
                                                                            </td>
                                                                        </tr>
                                                                    </table>
                                                                </td>
                                                            </tr>
                                                            <tr>
                                                                <td style="text-align: center; vertical-align: top">
                                                                    &nbsp;
                                                                </td>
                                                            </tr>
                                                            <tr>
                                                                <td style="text-align: left; vertical-align: top">
                                                                    <table id="tblStatus" style="width: 100%; border: 0; padding: 2; border-spacing: 1;
                                                                        background-color: #c1c1c1" class="mtt">
                                                                        <tr style="text-align: left">
                                                                            <% if (_strStas != "R" && _strStas != "S")
                                                                               { %>
                                                                            <td style="width: 150; vertical-align: middle; background-color: #e1e1e1">
                                                                                <strong>Status:</strong>
                                                                                <%--  <td>
                                                                                <label runat="server" id="lblStatus" style="width: 150; vertical-align: middle; background-color: #e1e1e1">
                                                                                </label>--%>
                                                                            </td>
                                                                            <% }%>
                                                                            <% if (_strStas != "R" && _strStas != "S")
                                                                               { %>
                                                                            <td style="vertical-align: top; background-color: #FFFFFF">
                                                                                <select name="cmdStatus" class="mtt" id="cmdStatus" onchange="fnDRemarks()">
                                                                                    <option value="">Select</option>
                                                                                    <option value="<%=_strActStatus%>">
                                                                                        <%=_strStatusdesc%></option>
                                                                                    <%if (_strStas != "S")
                                                                                      { %>
                                                                                    <option value="R">Rejected</option>
                                                                                    <% }%>
                                                                                </select>
                                                                                <% } %>
                                                                            </td>
                                                                        </tr>
                                                                    </table>
                                                                </td>
                                                            </tr>
                                                            <tr>
                                                                <td style="text-align: center; vertical-align: top">
                                                                    &nbsp;
                                                                </td>
                                                            </tr>
                                                            <tr>
                                                                <td style="text-align: left; vertical-align: top">
                                                                    <table style="width: 100%; border: 0; padding: 2; border-spacing: 1; background-color: #c1c1c1"
                                                                        class="mtt" id="1">
                                                                        <tr style="text-align: left">
                                                                            <td style="width: 150; vertical-align: top; background-color: #e1e1e1">
                                                                                <strong>Remarks:</strong>
                                                                            </td>
                                                                            <td style="vertical-align: top; background-color: #FFFFFF">
                                                                                <textarea id="txtApprRemks" name="txtApprRemks" cols="52" rows="2" class="mtt"></textarea>
                                                                            </td>
                                                                        </tr>
                                                                    </table>
                                                                </td>
                                                            </tr>
                                                            <tr>
                                                                <td style="text-align: center; vertical-align: top">
                                                                    &nbsp;<input type="hidden" name="hdnmode" value="<%=_strMode%>" />
                                                                </td>
                                                            </tr>
                                                        </table>
                                                    </td>
                                                </tr>
                                                <tr style="text-align: center; vertical-align: top">
                                                    <td colspan="2">
                                                        &nbsp;
                                                    </td>
                                                </tr>
                                                <tr style="text-align: center">
                                                    <td colspan="2">
                                                        <% if (_strStas != "R" && _strStas != "S")
                                                           {%>
                                                        <a onmouseover="document['fpAnimswapImgFP20'].imgRolln=document['fpAnimswapImgFP20'].src;document['fpAnimswapImgFP20'].src=document['fpAnimswapImgFP20'].lowsrc;"
                                                            onmouseout="document['fpAnimswapImgFP20'].src=document['fpAnimswapImgFP20'].imgRolln"
                                                            onclick="javascript:fnSubmit();return false;">
                                                            <img id="fpAnimswapImgFP20" height="18" alt="Submit" src="images/b_submit.gif" width="77"
                                                                lowsrc="images/b_submit_over.gif" border="0" name="fpAnimswapImgFP20" dynamicanimation="fpAnimswapImgFP20"></a>
                                                        <% }%>
                                                        &nbsp;&nbsp;
                                                        <%--  <asp:Button ID="btnSubmit" runat="server" CssClass="submitClass" Height="21" Width="81"
                                                            OnClientClick="fnSubmit()" OnClick="btnSubmit_Click" Visible="false" />
                                                        &nbsp;&nbsp;--%>
                                                        <asp:Button ID="btnCancel" runat="server" Height="21" Width="81" CssClass="cancelClass" OnClientClick="fnCancel()"
                                                            OnClick="btnCancel_Click" />
                                                    </td>
                                                </tr>
                                                <tr style="text-align: center">
                                                    <td colspan="2">
                                                        &nbsp;
                                                    </td>
                                                </tr>
                                                <tr style="text-align: center">
                                                    <td colspan="2">
                                                        &nbsp;
                                                    </td>
                                                </tr>
                                                <tr style="text-align: center">
                                                    <td colspan="2">
                                                        &nbsp;
                                                    </td>
                                                </tr>
                                            </center>
                                    </table>
                                </td>
                            </tr>
                            <tr>
                                <td style="text-align: center; vertical-align: top; background-color: #ffffff">
                                    &nbsp;
                                </td>
                            </tr>
                    </table>
                    <input type="hidden" name="hdnVC" id="hdnVC" runat="server" value="<%=_strVCidcode%>" />
    </form>
    </td> </tr> </tbody> </table>
</body>
</> 