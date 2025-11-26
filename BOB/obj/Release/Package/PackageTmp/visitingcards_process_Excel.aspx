<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="visitingcards_process_Excel.aspx.cs"
    Inherits="Leave_Attendance.visitingcards_process_Excel" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1" />
    <title>Welcome to HR Online</title>

    <script lang="javascript" type="text/javascript" src="includes/validate_Support.js"></script>

    <script lang="JavaScript1.2" type="text/javascript" fptype="dynamicanimation" src="animate.js">
    </script>

    <script lang="JavaScript" type="text/JavaScript">

        function fnVert() {
            document.FrmViscardsprocess.action = "visitingcards_process.aspx"
            document.FrmViscardsprocess.submit();
        }
        function fnGo() {

            if (document.FrmViscardsprocess.cmbVert.value == '') {
                alert("Please select Vertical")
                document.FrmViscardsprocess.cmbVert.focus();
                return false;
            }
            if (document.FrmViscardsprocess.cmbDept.value == '') {
                alert("Please select Department")
                document.FrmViscardsprocess.cmbDept.focus();
                return false;
            }
            if (document.FrmViscardsprocess.cmbLoc.value == '') {
                alert("Please select Location")
                document.FrmViscardsprocess.cmbLoc.focus();
                return false;
            }

            document.FrmViscardsprocess.action = "visitingcards_process.asp?tag=GO"
            document.FrmViscardsprocess.submit();

        }
        function fnEdit(VC_ID) {
            document.FrmViscardsprocess.action = "visitingcard_application.asp?mode=EDIT&s=y&VC_ID=" + VC_ID
            document.FrmViscardsprocess.submit();
        }

        function fnExcel() {
            document.FrmViscardsprocess.action = "visitingcards_process_Excel.asp?exel=GO"
            document.FrmViscardsprocess.submit();
        }
        function fnIssue() {
            document.FrmViscardsprocess.action = "visitingcards_process.asp?sel=issue"
            document.FrmViscardsprocess.submit();
        }
        function fnService() {
            document.FrmViscardsprocess.action = "visitingcards_process.asp?sel=Serv"
            document.FrmViscardsprocess.submit();
        }
        function fnSelect() {

            var i
            for (i = 0; i < document.FrmViscardsprocess.length; i++) {
                if (document.FrmViscardsprocess[i].type == "checkbox") {
                    document.FrmViscardsprocess[i].checked = true;
                }

            }
            return;
        }

    </script>

</head>
<body style="margin-left: 0; margin-top: 0; margin-right: 0; margin-bottom: 0">
    <form name="FrmViscardsprocess" id="form1" runat="server">
    <table style="border-spacing: 0; padding: 0; width: 100%; border: 0">
        <tbody>
            <tr>
                <td style="width: 100%; text-align: center; vertical-align: top; background-color: #ffffff">
                    <div style="text-align: center;">
                        <table style="width: 100%; border: 0; padding: 0; border-spacing: 0;" class="mtt">
                            <tr>
                                <td style="text-align: right">
                                    <span class="hl"><strong>
                                        <%=DateTime.Now.ToString("dddd, dd MMMM yyyy")%></strong></span>
                                </td>
                            </tr>
                        </table>
                    </div>
                </td>
            </tr>
            <tr>
                <td style="text-align: center; vertical-align: top; background-color: #ffffff">
                    <table style="border-spacing: 0; padding: 0; width: 94%">
                        <tbody>
                            <center>
                                <tr>
                                    <td style="width: 100%; height: 50; text-align: center">
                                        <p class="ss" style="margin-left: 24px">
                                            <strong>List of Approved Visitingcard Applications as on Current Date </strong>
                                        </p>
                                    </td>
                                </tr>
                                <tr>
                                    <td style="text-align: center; vertical-align: top;">
                                        <asp:Table ID="tblExcelData" runat="server" GridLines="Both" Style="width: 100%;
                                            border: 0; padding: 2px; border-spacing: 1px; background-color: #e1e1e1" class="mtt">
                                            <asp:TableRow Style="text-align: center; background-color: #ffffff">
                                                <asp:TableCell Style="width: 50px"><strong>Srl No</strong></asp:TableCell>
                                                <asp:TableCell><strong>App No</strong></asp:TableCell>
                                                <asp:TableCell><strong>Emp No</strong></asp:TableCell>
                                                <asp:TableCell><strong>Name</strong></asp:TableCell>
                                                <asp:TableCell><strong>Vertical</strong></asp:TableCell>
                                                <asp:TableCell><strong>Department</strong></asp:TableCell>
                                                <asp:TableCell><strong>Designation</strong></asp:TableCell>
                                                <asp:TableCell><strong>Email</strong></asp:TableCell>
                                                <asp:TableCell><strong>OfficeTel No</strong></asp:TableCell>
                                                <asp:TableCell><strong>Direct No</strong></asp:TableCell>
                                                <asp:TableCell><strong>Extn No</strong></asp:TableCell>
                                                <asp:TableCell><strong>Resedence No</strong></asp:TableCell>
                                                <asp:TableCell><strong>Fax No</strong></asp:TableCell>
                                                <asp:TableCell><strong>Mobile No</strong></asp:TableCell>
                                                <asp:TableCell><strong>Qty Required</strong></asp:TableCell>
                                                <asp:TableCell><strong>Address</strong></asp:TableCell>
                                                <asp:TableCell><strong>Application Date </strong></asp:TableCell>
                                                <asp:TableCell><strong>Approved - Date </strong></asp:TableCell>
                                                <asp:TableCell><strong>Associate Remarks</strong></asp:TableCell>
                                                <asp:TableCell Style="width: 150px"><strong>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Remarks&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</strong></asp:TableCell>
                                            </asp:TableRow>
                                        </asp:Table>
                                        <table>
                                            <tr style="text-align: center; background-color: #FFFFFF">
                                                <td colspan="19">
                                                    <%if (_blnFlag == false)
                                                      { %><font color="Red"><center>
                                                          No Record</center>
                                                      </font>
                                                    <%}%>
                                                </td>
                                            </tr>
                                        </table>
                                    </td>
                                </tr>
                            </center>
                        </tbody>
                    </table>
                </td>
            </tr>
        </tbody>
    </table>
    </form>
</body>
</html>
