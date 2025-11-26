<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="visitingcards_process.aspx.cs"
    Inherits="Leave_Attendance.visitingcards_process" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="cc1" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1" />
    <link href="images/style.css" rel="stylesheet" type="text/css" />
    <title>Welcome to HR Online</title>

    <script lang="javascript" type="text/javascript" src="includes/validate_Support.js"></script>

    <script lang="JavaScript1.2" type="text/javascript" fptype="dynamicanimation" src="animate.js">
    </script>

    <script lang="JavaScript" type="text/JavaScript">
        window.history.forward(-1)
    </script>

    <link href="css/custom.css" rel="stylesheet" type="text/css" />

    <script lang="JavaScript" type="text/JavaScript">
<!--
        function fnVert() {
            //document.FrmViscardsprocess.action = "visitingcards_process.asp"
            //document.FrmViscardsprocess.submit();

            formVisitingCards.action = "visitingcards_process.aspx"
            formVisitingCards.submit();
        }
        function fnGo() {

            if (formVisitingCards.cmbVert.value == '') {
                alert("Please select Vertical")
                formVisitingCards.cmbVert.focus();
                return false;
            }
            if (formVisitingCards.cmbDept.value == '') {
                alert("Please select Department")
                formVisitingCards.cmbDept.focus();
                return false;
            }
            if (formVisitingCards.cmbLoc.value == '') {
                alert("Please select Location")
                formVisitingCards.cmbLoc.focus();
                return false;
            }
            if (formVisitingCards.cmbstatus.value == '') {
                alert("Please select Status")
                formVisitingCards.cmbstatus.focus();
                return false;
            }


            formVisitingCards.action = "visitingcards_process.aspx?tag=GO"
            formVisitingCards.submit();

        }
        function verticalChange(vert) {
            formVisitingCards.action = "visitingcards_process.aspx?vert=vert";
            formVisitingCards.submit();

        }
        function fnEdit(VC_ID) {
            formVisitingCards.action = "visitingcard_application.aspx?mode=EDIT&s=y&VC_ID=" + VC_ID
            formVisitingCards.submit();
        }

        function fnExcel() {

            formVisitingCards.action = "visitingcards_process_Excel.aspx?exel=GO"
            formVisitingCards.submit();
        }
        function fnIssue() {

            if (onSelect()) {
                formVisitingCards.action = "visitingcards_process.aspx?sel=issue&tag=GO"
                formVisitingCards.submit();
            }
        }
        function fnPrinting() {
            if (onSelect()) {
                formVisitingCards.action = "visitingcards_process.aspx?sel=Print&tag=GO"
                formVisitingCards.submit();
            } 
        }
        function fnService() {
            onSelect()
            if (onSelect()) {
                formVisitingCards.action = "visitingcards_process.aspx?sel=Serv&tag=GO"
                formVisitingCards.submit();
            }
           
        }
        function fnSelect1() {

            var i

            for (i = 0; i < formVisitingCards.length; i++) {
                if (formVisitingCards[i].type == "checkbox") {
                    formVisitingCards[i].checked = true;
                }

            }
            if (typeof (formVisitingCards.chkAll.length) != 'undefined') {
                if (formVisitingCards.chkAll.checked == true) {
                    for (i = 0; i < formVisitingCards.length; i++) {
                        if (formVisitingCards[i].type == "checkbox") {
                            formVisitingCards[i].checked = false;
                        }

                    }
                }
            }
            return;
        }



        //--
        function fnChkAll() {
            var j = 0

            var inputs = document.getElementsByTagName('input');

            if (typeof (inputs.length) != 'undefined') {

                for (var i = 0; i < inputs.length; i++) {
                    if (formVisitingCards.chkAll.checked == true) {
                        if (inputs[i].type.toLowerCase() == 'checkbox') {
                            j = i + 1
                            inputs[i].checked = true
                        }
                    }
                    else {
                        if (inputs[i].type.toLowerCase() == 'checkbox') {
                            j = i + 1
                            inputs[i].checked = false;
                        }
                    }
                }
            }
            else {
                j = 1;
                if (formVisitingCards.chkAll.checked == true) {
                    formVisitingCards.chkStatus.checked = true

                }
                else {
                    formVisitingCards.chkStatus.checked = false
                }
            }
        }

        function onSelect() {

            var j = 0
            var inputs = document.getElementsByTagName('input');
            if (typeof (inputs.length) != 'undefined') {

                for (var i = 0; i < inputs.length; i++) {

                    if (inputs[i].type.toLowerCase() == 'checkbox') {

                        if (inputs[i].checked == true) {
                            j = i + 1;
                            break;
                        }
                    }
                }

                //                if (typeof (formVisitingCards.chkStatus.length) != 'undefined') {
                //                    for (var i = 0; i < formVisitingCards.chkStatus.length; i++) {
                //                        if (formVisitingCards.chkStatus[i].checked == true) {
                //                            j = j + 1

                //                            //document.FrmViscardsprocess.hdnAssDtls.value  =document.FrmViscardsprocess.hdnAssociates.value + j + "#" + document.FrmViscardsprocess.chkStatus[i].value + "|"
                //                        }
                //                    }
                //                }
            }
            if (j == 0) {
                //  if (formVisitingCards.Recnt.value > 1) {
                alert("Please Select Atleast One Indent")
                return false;
                // }
            }
            else {
                return true;
            }

        }
        function fnChkWithFromDate(fDate, fMsg) {
            var d1 = parseInt(fDate.value.substring(0, 2), 10);
            var m1 = parseInt(fDate.value.substring(3, 5), 10);
            var y1 = parseInt(fDate.value.substring(6, 10), 10);
            var message1 = fMsg
            var message2 = '';
            var dtdummy1, dtdummy2

            if (fDate.value == "") {
                return
            }
            if (formVisitingCards.txtfromdate.value == "") {
                alert("Cannot enter 'To Date' without entering 'From Date'.")
                fDate.value = ""
                return
            }

            // Get day,month and year of tdate
            var dt2 = formVisitingCards.txtfromdate.value.split("/");
            //var d2="21"
            //var m2="06"
            //var y2="2004"
            var d2 = parseInt(dt2[0], 10);
            var m2 = parseInt(dt2[1], 10);
            var y2 = parseInt(dt2[2], 10);

            var msg;
            var fld;

            msg = message1 + " ( " + fDate.value + " ) should be Greater than or equal to From Date.";
            //msg = "Sorry, You can?t have expected date (" + fDate.value + ") referring old dates."
            fld = fDate;
            if (y1 < y2) return (warnInvalid(fld, msg));
            else if (y1 == y2) {
                if (m1 < m2) return (warnInvalid(fld, msg));
                else if (m1 == m2) {
                    if (d1 < d2) return (warnInvalid(fld, msg));
                }
            }
            return true;

        } //end of function 


    //-->
    </script>

    <style type="text/css">
        .emptyGrid
        {
            font-weight: bold;
            text-align: center;
            background-color: #FFFFFF;
            color: Red;
        }
    </style>
</head>
<body style="margin-left: 0; margin-top: 0; margin-right: 0; margin-bottom: 0;">
    <form id="formVisitingCards" runat="server" name="FrmViscardsprocess" action="visitingcards_process.aspx"
    method="post">
    <asp:ScriptManager ID="ScriptManager1" runat="server" AsyncPostBackTimeout="1200">
    </asp:ScriptManager>
    <table style="border-spacing: 0; padding: 0; width: 100%; border: 0">
        <tbody>
            <tr>
                <td style="width: 100%; vertical-align: top">
                    <table style="border-spacing: 0; padding: 0; width: 100%; border: 0">
                        <tbody>
                            <tr>
                                <td style="width: 100%; height: 13px; text-align: left; background-color: #528CAD">
                                    <table style="border-spacing: 0; padding: 0; width: 100%; border: 0">
                                        <tbody>
                                            <tr>
                                                <td style="width: 22%; height: 40px">
                                                    <img src="images/hr_logo5.gif" width="133" height="23" />
                                                </td>
                                                <td style="width: 73%; height: 30px; text-align: right">
                                                    <marquee style="font-size: 8pt; color: #ffffff; font-family: Verdana; scrolldelay=150;
                                                        width: 600px; height: 13px">
                      </marquee>
                                                </td>
                                                <td style="vertical-align: middle; text-align: center; width: 5%; height: 30px">
                                                    <a href="body.aspx">
                                                        <img src="images/b_home.gif" alt="Home" name="Image2" width="22" height="22" border="0" /></a>
                                                </td>
                                            </tr>
                                        </tbody>
                                    </table>
                                </td>
                            </tr>
                            <tr>
                                <td style="width: 100%; text-align: center; vertical-align: top; background-color: #ffffff">
                                    <div style="text-align: center">
                                        <table style="width: 1004px; border: 0; padding: 0; border-spacing: 0" class="mtt">
                                            <tr>
                                                <td style="width: 30px; background-color: #528CAD">
                                                    &nbsp;
                                                </td>
                                                <td style="width: 50px; text-align: right">
                                                    &nbsp;
                                                </td>
                                                <td style="width: 200px; text-align: left;" class="dd">
                                                    &nbsp;
                                                </td>
                                                <td style="width: 240px; text-align: right">
                                                    &nbsp;
                                                </td>
                                                <td style="text-align: left">
                                                    &nbsp;
                                                </td>
                                                <td>
                                                    &nbsp;
                                                </td>
                                                <td style="width: 200px; text-align: center">
                                                    <span class="hl"><strong>
                                                        <%=DateTime.Now.ToString("dddd, dd MMMM yyyy")%></strong></span>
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
                                <td style="text-align: center; vertical-align: top; background-color: #ffffff">
                                    <table style="border-spacing: 0; padding: 0; width: 94%; border-left: 1px solid #528CAD;
                                        border-right: 1px solid #528CAD; border-bottom: 1px solid #528CAD">
                                        <tbody>
                                            <center>
                                                <tr>
                                                    <td style="width: 100%; height: 25px; text-align: left; background-color: #50B2EA">
                                                        <p class="ss" style="margin-left: 24px">
                                                            <strong>Visiting Card Process </strong>
                                                        </p>
                                                    </td>
                                                    <td style="text-align: right; width: 50%; background-color: #50B2EA; height: 25px">
                                                        <p style="margin-right: 15px">
                                                            &nbsp;</p>
                                                    </td>
                                                </tr>
                                                <tr style="text-align: center">
                                                    <td colspan="2" style="width: 100%; height: 1">
                                                    </td>
                                                </tr>
                                                <tr style="text-align: center; vertical-align: top">
                                                    <td colspan="2">
                                                        <table style="width: 95%; border: 0; padding: 0; border-spacing: 0" class="mtt">
                                                            <tr>
                                                                <td style="height: 20px; text-align: right; vertical-align: middle">
                                                                    &nbsp;
                                                                </td>
                                                            </tr>
                                                            <tr>
                                                                <td style="text-align: center; vertical-align: top">
                                                                    <table style="width: 100%; border: 0; padding: 2; border-spacing: 1; background-color: #C1C1C1"
                                                                        class="mtt">
                                                                        <tr style="text-align: center; background-color: #E1E1E1">
                                                                            <td>
                                                                                <strong>Vertical</strong>
                                                                            </td>
                                                                            <td>
                                                                                <strong>Department</strong>
                                                                            </td>
                                                                            <td style="background-color: #E1E1E1">
                                                                                <strong>Location</strong>
                                                                            </td>
                                                                            <td>
                                                                                <strong>Status</strong>
                                                                            </td>
                                                                            <td>
                                                                                <strong>From - Date</strong>
                                                                            </td>
                                                                            <td>
                                                                                <strong>To - Date </strong>
                                                                            </td>
                                                                            <td>
                                                                                &nbsp;
                                                                            </td>
                                                                        </tr>
                                                                        <tr style="text-align: center; background-color: #FFFFFF">
                                                                            <td>
                                                                                <select id="cmbVert" name="cmbVert" runat="server" class="mtt" onchange="verticalChange(this)">
                                                                                </select>
                                                                            </td>
                                                                            <td>
                                                                                <select runat="server" id="cmbDept" name="cmbDept" class="mtt">
                                                                                </select>
                                                                            </td>
                                                                            <td>
                                                                                <select name="cmbLoc" id="cmbLoc" runat="server" class="mtt">
                                                                                </select>
                                                                            </td>
                                                                            <td class="mtt">
                                                                                <select id="cmbstatus" runat="server" name="cmbstatus" class="mtt">
                                                                                    <option value="">select</option>
                                                                                    <option value="P">Pending</option>
                                                                                    <option value="A">Sent For Printing</option>
                                                                                    <option value="I">Available For Issue</option>
                                                                                    <option value="S">Serviced</option>
                                                                                    <option value="R">Rejected</option>
                                                                                </select>
                                                                                <td>
                                                                                    <asp:UpdatePanel ID="updDate" runat="server">
                                                                                        <ContentTemplate>
                                                                                            <asp:TextBox ID="txtfromdate" runat="server" MaxLength="10" CssClass="form-control"
                                                                                                ToolTip="Please enter 'From Date'" />
                                                                                            <cc1:CalendarExtender ID="ceFromDate" runat="server" TargetControlID="txtfromdate"
                                                                                                CssClass="cal_Theme1" Format="dd/MM/yyyy">
                                                                                            </cc1:CalendarExtender>
                                                                                            <cc1:FilteredTextBoxExtender ID="FilteredTextBoxExtender1" runat="server" FilterType="Custom, Numbers"
                                                                                                ValidChars="/" TargetControlID="txtfromdate">
                                                                                            </cc1:FilteredTextBoxExtender>
                                                                                        </ContentTemplate>
                                                                                    </asp:UpdatePanel>
                                                                                </td>
                                                                                <td>
                                                                                    <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                                                                                        <ContentTemplate>
                                                                                            <asp:TextBox ID="txttodate" runat="server" MaxLength="10" CssClass="form-control"
                                                                                                onchange="javascript : fnChkWithFromDate(this,'To Date')" ToolTip="Please enter 'To Date'" />
                                                                                            <cc1:CalendarExtender ID="ceToDate" runat="server" TargetControlID="txttodate" CssClass="cal_Theme1"
                                                                                                Format="dd/MM/yyyy">
                                                                                            </cc1:CalendarExtender>
                                                                                            <cc1:FilteredTextBoxExtender ID="FilteredTextBoxExtender2" runat="server" FilterType="Custom, Numbers"
                                                                                                ValidChars="/" TargetControlID="txttodate">
                                                                                            </cc1:FilteredTextBoxExtender>
                                                                                        </ContentTemplate>
                                                                                    </asp:UpdatePanel>
                                                                                </td>
                                                                            </td>
                                                                </td>
                                                                <td>
                                                                    <input name="btngo" type="button" class="newbut" value="Go" onclick="javascript: fnGo();" />
                                                                </td>
                                                            </tr>
                                                        </table>
                                                    </td>
                                                </tr>
                            </tr>
                    </table>
                </td>
            </tr>
            <tr>
                <td style="height: 20px">
                    &nbsp;
                </td>
            </tr>
            <tr>
                <td style="text-align: left; vertical-align: middle; height: 30px" class="mtt">
                    <table style="width: 100%; padding: 0; border-spacing: 0; border: 0" class="mtt">
                        <tr>
                            <td style="text-align: left; width: 30%">
                                <% if (gvVCProcess.Rows.Count > 0)
                                   { %>
                                &nbsp; Select ALL<input type="checkbox" name="chkAll" value="ON" onclick="javascript: fnChkAll();" />
                                <% }%>
                            </td>
                            <td style="text-align: center">
                                <% if (_blnMsg == true)
                                   { %><font color="red">The Selected Records has been Processed</font><%} %>
                            </td>
                            <td style="width: 30%; text-align: right">
                                <input type="button" value="Excel Sent For Printing" id="btnexcel" name="btnexcel"
                                    class="newbut" onclick="javascript: fnExcel();" />&nbsp;&nbsp;
                                <input name="btnsent" runat="server" id="btnsent" type="button" value="Sent For Printing"
                                    class="newbut" onclick="javascript: fnPrinting();" />
                                <input name="btnIssue" runat="server" id="btnIssue" type="button" value="Issue" class="newbut"
                                    onclick="javascript: fnIssue();" />&nbsp;&nbsp;
                                <input name="btnserve" runat="server" id="btnserve" type="button" value="Serviced"
                                    class="newbut" onclick="javascript: fnService();" />
                            </td>
                        </tr>
                    </table>
                </td>
            </tr>
            <tr>
                <td style="text-align: center; vertical-align: top">
                    <asp:GridView ID="gvVCProcess" runat="server" AutoGenerateColumns="false" Style="width: 100%;
                        border: 0; padding: 2px; border-spacing: 1px; background-color: #C1C1C1" class="mtt"
                        OnRowDataBound="gvVCProcess_RowDataBound" EmptyDataRowStyle-CssClass="emptyGrid">
                        <Columns>
                            <asp:BoundField DataField="sno" HeaderText="SrlNo" />
                            <asp:TemplateField>
                                <ItemTemplate>
                                    <asp:CheckBox ID="chbVcProcess" runat="server" />
                                </ItemTemplate>
                                <HeaderTemplate>
                                    Sel</HeaderTemplate>
                            </asp:TemplateField>
                            <asp:BoundField DataField="ASS_ID" HeaderText="Emp No" />
                            <asp:BoundField DataField="name" HeaderText="Name" />
                            <asp:BoundField DataField="VC_ID" HeaderText=" App No" />
                            <asp:BoundField DataField="APPLDATE" HeaderText="Application Date " />
                            <asp:BoundField DataField="Dept_Desc" HeaderText="Department" />
                            <asp:BoundField DataField="email" HeaderText="Email-id" />
                            <asp:BoundField DataField="VC_APPROVED_BY" HeaderText="Approved By" />
                            <asp:BoundField DataField="APPRVDATE" HeaderText="Approved - Date" />
                            <asp:BoundField DataField="VC_REMARKS" HeaderText="Remarks" />
                            <asp:BoundField DataField="VC_STATUS" HeaderText="Status" />
                        </Columns>
                        <EmptyDataTemplate>
                            No Records found !</EmptyDataTemplate>
                    </asp:GridView>
                </td>
            </tr>
            <tr>
                <td style="height: 25">
                    &nbsp;
                </td>
            </tr>
            <tr>
                <td style="text-align: center; vertical-align: top">
                    &nbsp;
                </td>
            </tr>
            <tr>
                <td style="text-align: center; vertical-align: top">
                    &nbsp;
                    <input type="hidden" name="Recnt" value="<%=_intRecnt%>" />
                </td>
            </tr>
        </tbody>
    </table>
    <%-- </td> </tr>
    <tr style="text-align: center; vertical-align: top">
        <td colspan="2" style="height: 5">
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
    </center> </tbody> </table> </td> </tr>
    <tr>
        <td style="text-align: center; vertical-align: top; background-color: #ffffff">
            &nbsp;
        </td>
    </tr>
    </tbody> </table>--%>
    </form>
</body>
</html>
