<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="indent_visitingcards_list.aspx.cs"
    Inherits="Leave_Attendance.indent_visitingcards_list" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1" />
    <link href="images/style.css" rel="stylesheet" type="text/css" />
    <title>Welcome to HR Online</title>

    <script lang="JavaScript" type="text/JavaScript">
        function fnEdit(VC_ID) {

            form1.action = "indent_visitingcards_newindent.aspx?mode=EDIT&s=y&VC_ID=" + VC_ID
            form1.submit();
        }
        function fnGo(s) {

            if (s == 'Y') {
                alert('New indent cannot be raised as your previous indent is still under processing')//untill and unless the previous indent is serviced
                return
            }

            form1.action = "indent_visitingcards_newindent.aspx?mode=ADD"
            form1.submit();
        }
    </script>

</head>
<body style="margin-left: 0; margin-top: 0; margin-right: 0; margin-bottom: 0">
    <table style="border-spacing: 0; width: 100%; border: 0" runat="server">
        <tbody>
            <tr>
                <td style="width: 100%; vertical-align: top">
                    <form name="FrmViscardslist" action="indent_visitingcards_list.aspx" id="form1" method="post"
                    runat="server">
                    <table style="border-spacing: 0; width: 100%; border: 0" runat="server">
                        <tbody>
                            <tr>
                                <td style="width: 100%; height: 13px; align-items: inherit; background-color: #528CAD">
                                    <table style="border-spacing: 0; width: 100%" border="0" runat="server">
                                        <tbody>
                                            <tr>
                                                <td style="width: 22%; height: 40px">
                                                    <img src="images/hr_logo5.gif" style="width: 133px; height: 23px">
                                                </td>
                                                <td style="width: 73%; height: 30px; align-items: inherit">
                                                    <marquee style="font-size: 8pt; color: #ffffff; font-family: Verdana; scrolldelay: 150;
                                                        width: 600px; height: 13px">
                      </marquee>
                                                </td>
                                                <td style="vertical-align: middle; align-items: center; width: 5%; height: 30px">
                                                    <a href="body.aspx">
                                                        <img src="images/b_home.gif" alt="Home" name="Image2" style="width: 22px; height: 22px;
                                                            border: 0"></a>
                                                </td>
                                            </tr>
                                        </tbody>
                                    </table>
                                </td>
                            </tr>
                            <tr>
                                <td style="width: 100%; align-items: center; vertical-align: top; background-color: #ffffff">
                                    <div style="align-items: center">
                                        <table style="width: 1004px; border: 0; border: 0" class="mtt" runat="server">
                                            <tr>
                                                <td style="width: 30px; background-color: #528CAD">
                                                    &nbsp;
                                                </td>
                                                <td style="width: 50px; align-items: flex-end">
                                                    &nbsp;
                                                </td>
                                                <td style="width: 200px; align-items: flex-start" class="dd">
                                                    &nbsp;
                                                </td>
                                                <td style="width: 240px; align-items: flex-end">
                                                    &nbsp;
                                                </td>
                                                <td style="align-items: inherit">
                                                    &nbsp;
                                                </td>
                                                <td>
                                                    &nbsp;
                                                </td>
                                                <td style="width: 200px; align-items: center">
                                                    <span class="hl"><strong>
                                                        <%= DateTime.Now.ToString("dddd, dd MMMM yyyy")%></strong></span>
                                                </td>
                                                <td style="width: 31px; height: 25px; background-color: #528CAD">
                                                    &nbsp;
                                                </td>
                                            </tr>
                                        </table>
                                    </div>
                                </td>
                            </tr>
                            <tr>
                                <td style="align-items: center; vertical-align: top; background-color: #ffffff">
                                    <table style="border-spacing: 0; width: 94%; border-left: 1px solid #528CAD; border-right: 1px solid #528CAD;
                                        border-bottom: 1px solid #528CAD">
                                        <tbody>
                                            <center>
                                                <tr>
                                                    <td style="width: 100%; height: 25px; align-items: flex-start; background-color: #50B2EA">
                                                        <p class="ss" style="margin-left: 24px">
                                                            <strong>Indent for Visiting Cards </strong>
                                                        </p>
                                                    </td>
                                                    <td style="align-items: flex-end; width: 50%; background-color: #50B2EA; height: 25px">
                                                        <p style="margin-right: 15px">
                                                            &nbsp;</p>
                                                    </td>
                                                </tr>
                                                <tr style="align-items: center">
                                                    <td colspan="2" style="width: 100%; height: 1;">
                                                    </td>
                                                </tr>
                                                <tr style="align-items: center; vertical-align: top">
                                                    <td colspan="2">
                                                        <table runat="server" style="width: 95%; border: 0;" class="mtt">
                                                            <tr>
                                                                <td style="height: 35px; align-items: flex-end; vertical-align: central">
                                                                    <input name="Submit" type="button" class="newbut" value="New Indent" onclick="javascript:fnGo('<%=_strPopUpStatus%>');" />
                                                                </td>
                                                                <%--"javascript: fnGo(_strPopUpStatus)" /></td>--%>
                                                            </tr>
                                                            <tr>
                                                                <td style="align-items: center; vertical-align: top">
                                                                    <asp:Table ID="tblIndData" runat="server" GridLines="Both" Style="width: 100%; border: 0;
                                                                        padding: 2px; border-spacing: 1px; background-color: #C1C1C1" class="mtt">
                                                                        <asp:TableRow Style="align-items: center; background-color: #E1E1E1">
                                                                            <asp:TableCell><strong>Srl. No. </strong></asp:TableCell>
                                                                            <asp:TableCell><strong>Indent No. </strong></asp:TableCell>
                                                                            <asp:TableCell Style="background-color: #E1E1E1"><strong>Indent Date </strong></asp:TableCell>
                                                                            <asp:TableCell><strong>Approved by </strong></asp:TableCell>
                                                                            <asp:TableCell><strong>Approved&nbsp; Date</strong></asp:TableCell>
                                                                            <asp:TableCell><strong>Issued Date </strong></asp:TableCell>
                                                                            <asp:TableCell><strong>Status</strong></asp:TableCell>
                                                                        </asp:TableRow>
                                                                    </asp:Table>
                                                                </td>
                                                            </tr>
                                                        </table>
                                                    </td>
                                                </tr>
                                                <tr style="align-items: center; vertical-align: top">
                                                    <td style="height: 5" colspan="2">
                                                    </td>
                                                </tr>
                                                <tr style="align-items: center; vertical-align: top">
                                                    <td colspan="2">
                                                        &nbsp;
                                                    </td>
                                                </tr>
                                                <tr style="align-items: center">
                                                    <td colspan="2">
                                                        &nbsp;
                                                    </td>
                                                </tr>
                                                <tr style="align-items: center">
                                                    <td colspan="2">
                                                        &nbsp;
                                                    </td>
                                                </tr>
                                            </center>
                                        </tbody>
                                    </table>
                                </td>
                            </tr>
                            <tr>
                                <td style="align-items: center; vertical-align: top; background-color: #ffffff">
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
</html>
