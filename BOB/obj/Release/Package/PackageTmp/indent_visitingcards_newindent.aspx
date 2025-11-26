<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="indent_visitingcards_newindent.aspx.cs"
    Inherits="Leave_Attendance.indent_visitingcards_newindent" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1" />
    <link href="images/style.css" rel="stylesheet" type="text/css" />
    <title>Welcome to HR Online</title>

    <script lang="javascript" src="includes/validate_Support.js"></script>

    <script lang="JavaScript" type="text/JavaScript">
        window.history.forward(-1)
    </script>

    <script lang="JavaScript" type="text/JavaScript">

        function fnSubmit() {

            if (form1.txtOfftelno.value == '') {
                alert("Please enter Board number");
                form1.txtOfftelno.focus();
                return false;
            }

            if (form1.cbmQntity.value == '') {
                alert("Please Select Quantity required");
                form1.cbmQntity.focus();
                return false;
            }

            if (form1.cbmAddrs.value == '') {
                alert("Please select office address");
                form1.cbmAddrs.focus();
                return false;
            }
            if (form1.cbmMobile.value == '') {
                alert("Please select display moblile number Yes/No");
                form1.cbmMobile.focus();
                return false;
            }
            //fnImgEnable()
            if (form1.hdnmode.value == "ADD") {
                form1.action = "indent_visitingcards_newindent.aspx?mode=ADD&tag=sub"
            }
            else {
                form1.action = "indent_visitingcards_newindent.aspx?mode=EDIT&tag=sub&vcidEdit=" + form1.hdnVC.value;
            }
            form1.submit();
        }

        function fnImgEnable() {
            var lSubmit = document.getElementById("lSubmit")

            if (lSubmit != null)
                lSubmit.style.visibility = "hidden"
        }
        function fnIndentC() {
            if (confirm("The Indent will be cancelled.Do you really want to cancel the Indent?")) {

                form1.action = "indent_visitingcards_newindent.aspx?ind=canl"
                form1.submit();
            }
        }
        function fnCancel() {
            form1.action = "indent_visitingcards_list.aspx"
            form1.submit();
        }
        function CardPreviewopen(txt) {
            var screenwidth = 50;
            var screenheight = 30;
            var strVCidcode

            var strURL
            if (txt == "vc")
                strURL = "vc_preview.aspx?id=<%=_strVCidcode%>";


            window.open(strURL, txt,
                "toolbar=no, location=no, directories=no, status=no, menubar=no, scrollbars=yes, resizable=no, top:10,left:10, width:" + screenwidth + ",height:" + screenheight);
            return false;
        }

        function textareaCheck(field, maxlimit, fname) {
            if (field.value.length > maxlimit) // if too long...trim it!
            {
                field.value = field.value.substring(0, maxlimit);
                alert("'" + fname + "' allows " + maxlimit + " characters only.");
                return;
                field.focus();
            }
        }

        function fnDmobile() {
            if (form1.cbmMobile.value == 'N') {
                document.getElementById("1").style.visibility = "hidden";
                document.getElementById("2").style.visibility = "hidden";
            }
            if (form1.cbmMobile.value == 'Y') {
                document.getElementById("1").style.visibility = "visible";
                document.getElementById("2").style.visibility = "visible";
            }
        }



        function fnReset() {
            if (form1.hdnmode.value == "ADD") {
                form1.txtOfftelno.value = "";
                form1.txtExtno.value = "";
                form1.txtresno.value = "";
                form1.txtFaxno.value = "";
                form1.cbmQntity.value = "";
                form1.txtmoble.value = "";
                form1.txtdirectno.value = "";
                form1.txtremarks.value = "";
                form1.cbmAddrs.selectedIndex = 0;
                form1.cbmMobile.selectedIndex = 0;
            }
        }

        function alphaNumCheckTest(txt, msg) {
            string1 = "ABCDEFGHIJKLMNOPQRSTUVWXYZ., -_0123456789+():;/\n\r";
            if (emptyCheck(txt)) return true;
            //if (!isNaN(txt.value)) return(clearText1(txt,msg));
            string2 = txt.value.toUpperCase();
            for (i = 0; i < string2.length; i++) {
                if (string1.indexOf(string2.charAt(i)) < 0)
                    return (clearText1(txt, msg));
            }
            return true;
        }


        //-->
    </script>

</head>
<body style="margin-left: 0; margin-top: 0; margin-right: 0; margin-bottom: 0;" onload="fnDmobile()">
    <form name="FrmViscardsNewind" action="indent_visitingcards_newindent.aspx" id="form1"
    method="post">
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
                                                    <img src="images/hr_logo5.gif" style="width: 133px; height: 23px" />
                                                </td>
                                                <td style="width: 73%; height: 30px; text-align: right">
                                                    <marquee style="font-size: 8pt; color: #ffffff; font-family: Verdana; scrolldelay: 150;
                                                        width: 600px; height: 13px">
                      </marquee>
                                                </td>
                                                <td style="vertical-align: middle; text-align: center; width: 5%; height: 30px;">
                                                    <a href="body.aspx">
                                                        <img src="images/b_home.gif" alt="Home" name="Image2" style="width: 22px; height: 22px;
                                                            border: 0" /></a>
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
                                                <td style="width: 200px; text-align: left" class="dd">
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
                                                    <td style="width: 100%; height: 25; text-align: left; background-color: #50B2EA">
                                                        <p class="ss" style="margin-left: 24px">
                                                            <strong>Indent for Visiting Cards </strong>
                                                        </p>
                                                    </td>
                                                    <td style="text-align: right; width: 50%; background-color: #50B2EA; height: 25px">
                                                        <p style="margin-right: 15px">
                                                            &nbsp;</p>
                                                    </td>
                                                </tr>
                                                <tr style="text-align: center">
                                                    <td style="width: 100%; height: 1px;" colspan="2">
                                                    </td>
                                                </tr>
                                                <tr style="text-align: center; vertical-align: top">
                                                    <td colspan="2">
                                                        <table style="width: 95%; border: 0; padding: 0; border-spacing: 0" class="mtt">
                                                            <tr>
                                                                <td style="height: 20px; text-align: right; vertical-align: middle;">
                                                                    &nbsp;
                                                                </td>
                                                            </tr>
                                                            <tr>
                                                                <td style="text-align: center; vertical-align: top">
                                                                    <table style="width: 100%; border: 0; padding: 2; border-spacing: 1; background-color: #C1C1C1;"
                                                                        class="mtt">
                                                                        <tr style="text-align: center; background-color: #E1E1E1">
                                                                            <td>
                                                                                <strong>Emp No. </strong>
                                                                            </td>
                                                                            <td>
                                                                                <strong>Name</strong>
                                                                            </td>
                                                                            <td style="background-color: #E1E1E1">
                                                                                <strong>Vertical / Function </strong>
                                                                            </td>
                                                                            <td>
                                                                                <strong>Department</strong>
                                                                            </td>
                                                                        </tr>
                                                                        <tr style="text-align: center; background-color: #FFFFFF">
                                                                            <td>
                                                                                <%=_strempno%>
                                                                            </td>
                                                                            <td>
                                                                                <%=_strName%>
                                                                            </td>
                                                                            <td>
                                                                                <%=_strVertical%>
                                                                            </td>
                                                                            <td>
                                                                                <%=_strdept%>
                                                                            </td>
                                                                        </tr>
                                                                    </table>
                                                                </td>
                                                            </tr>
                                                            <tr>
                                                                <td style="text-align: center; vertical-align: top" class="mtt">
                                                                    &nbsp;
                                                                    <%if (_blnErr == true)
                                                                      { %>
                                                                    <font color="red">Indent is Created .Click on 'Card Preview' button to view the preview
                                                                        of the Visiting Card </font>
                                                                    <% }%>
                                                                    
                                                                    
                                                                    <%else if (_blnErrUpdate == true)
                                                                      { %>
                                                                    <font color="red">Indent is Updated .Click on 'Card Preview' button to view the preview
                                                                        of the Visiting Card </font>
                                                                    <% }%>
                                                                </td>
                                                            </tr>
                                                            <tr>
                                                                <td style="height: 30px; text-align: right; vertical-align: top">
                                                                    <% if (_strStatusGiven == "P")
                                                                       {%>
                                                                    <input name="btnCanIndt" type="button" value="Cancel Indent" class="newbut" onclick="javascript: fnIndentC();" />&nbsp;&nbsp;
                                                                    <%}%>
                                                                    <% if (_strStatusGiven == "P")
                                                                       {%>
                                                                    <input name="Submit" type="button" class="newbut" value="Card Preview" onclick="return CardPreviewopen('vc')" />
                                                                    <%}%>
                                                                </td>
                                                            </tr>
                                                            <tr>
                                                                <td style="text-align: center; vertical-align: top">
                                                                    <table style="width: 100%; border: 0; padding: 2px; border-spacing: 1px; background-color: #c1c1c1"
                                                                        class="mtt">
                                                                        <tr style="text-align: left">
                                                                            <td style="width: 150px; background-color: #e1e1e1">
                                                                                Designation:
                                                                            </td>
                                                                            <td style="text-align: left; background-color: #FFFFFF">
                                                                                <%=_strdesg%>
                                                                            </td>
                                                                            <td style="width: 170px; text-align: left; background-color: #e1e1e1">
                                                                                E-mail:
                                                                            </td>
                                                                            <td style="text-align: left; background-color: #FFFFFF">
                                                                                <%=_stremail%>
                                                                            </td>
                                                                        </tr>
                                                                        <tr style="text-align: left">
                                                                            <td style="background-color: #e1e1e1">
                                                                                Board Number:
                                                                            </td>
                                                                            <td style="text-align: left; background-color: #FFFFFF">
                                                                                <input type="text" name="txtOfftelno" class="textfield1" value="<%=_strofftelno%>"
                                                                                    maxlength="50" size="20" onblur="javascript:alphaNumCheckTest(this,'Enter Valid Characters');" />
                                                                            </td>
                                                                            <td style="text-align: left; background-color: #e1e1e1">
                                                                                Direct Number:
                                                                            </td>
                                                                            <td style="text-align: left; background-color: #FFFFFF">
                                                                                <input type="text" name="txtdirectno" class="textfield1" value="<%=_strDirectno%>"
                                                                                    maxlength="20" size="20" onblur="javascript:alphaNumCheckTest(this,'Enter Valid Characters');" />
                                                                            </td>
                                                                        </tr>
                                                                        <tr style="text-align: left">
                                                                            <td style="background-color: #e1e1e1">
                                                                                Extension Number:
                                                                            </td>
                                                                            <td style="text-align: left; background-color: #FFFFFF">
                                                                                <input type="text" name="txtExtno" class="textfield1" value="<%=_strExtno%>" size="20"
                                                                                    maxlength="20" onblur="javascript:alphaNumCheckTest(this,'Enter Valid Characters');" />
                                                                            </td>
                                                                            <td style="text-align: left; background-color: #e1e1e1">
                                                                                Residence Number:
                                                                            </td>
                                                                            <td style="text-align: left; background-color: #FFFFFF">
                                                                                <input type="text" name="txtresno" class="textfield1" value="<%=_strResno%>" size="20"
                                                                                    maxlength="20" onblur="javascript:alphaNumCheckTest(this,'Enter Valid Characters');" />
                                                                            </td>
                                                                        </tr>
                                                                        <tr style="text-align: left">
                                                                            <td style="background-color: #e1e1e1">
                                                                                Fax Number:
                                                                            </td>
                                                                            <td style="text-align: left; background-color: #FFFFFF">
                                                                                <input type="text" name="txtFaxno" class="textfield1" value="<%=_strFaxno%>" size="20"
                                                                                    maxlength="20" onblur="javascript:alphaNumCheckTest(this,'Enter Valid Characters');" />
                                                                            </td>
                                                                            <td style="text-align: left; background-color: #e1e1e1">
                                                                                Quantity Required:
                                                                            </td>
                                                                            <td style="text-align: left; background-color: #FFFFFF">
                                                                                <select name="cbmQntity" class="mtt">
                                                                                    <option value="">Select</option>
                                                                                    <option value="100" <% if (_strQty == "50")
                                    { %>>selected
                                                                                        <%}%>>50</option>
                                                                                </select>
                                                                            </td>
                                                                        </tr>
                                                                        <tr style="text-align: left">
                                                                            <td style="background-color: #e1e1e1">
                                                                                Display Mobile Number:
                                                                            </td>
                                                                            <td style="text-align: left; background-color: #FFFFFF">
                                                                                <select name="cbmMobile" class="mtt" onchange="fnDmobile()">
                                                                                    <option value="">Select</option>
                                                                                    <option value="Y" <%if (_strDisplayMobile == "Y") { Response.Write("selected"); }%>>
                                                                                        Yes</option>
                                                                                    <option value="N" <%if (_strDisplayMobile == "N") { Response.Write("selected"); }%>>
                                                                                        No</option>
                                                                                </select>
                                                                            </td>
                                                                            <td style="text-align: left; background-color: #e1e1e1" id="1">
                                                                                Mobile Number:
                                                                            </td>
                                                                            <td style="text-align: left; background-color: #FFFFFF" id="2">
                                                                                <input name="txtmoble" type="text" value="<%=_strmobile%>" maxlength="20" class="textfield1"
                                                                                    size="20" onblur="javascript:alphaNumCheckTest(this,'Valid Characters');" />
                                                                            </td>
                                                                        </tr>
                                                                        <tr style="text-align: left">
                                                                            <td style="background-color: #e1e1e1">
                                                                                Office Address:
                                                                            </td>
                                                                            <td colspan="8" style="background-color: #FFFFFF">
                                                                                <select id="cbmAddrs" name="cbmAddrs" class="mtt" runat="server">
                                                                                </select>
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
                                                                    <table style="width: 100%; border: 1px solid #c1c1c1; padding: 2; border-spacing: 0"
                                                                        class="mtt">
                                                                        <tr style="text-align: left">
                                                                            <td style="width: 150px; vertical-align: top; background-color: #e1e1e1">
                                                                                <strong>Remarks:</strong>
                                                                            </td>
                                                                            <td style="vertical-align: top; background-color: #FFFFFF">
                                                                                <textarea name="txtremarks" cols="52" rows="2" class="mtt" onblur="javascript:textareaCheck(this,200,'Suggested sources for filling the requirement');alphaNumCheckTest(this,'The entered text contains characters which are invalid')"><%=_strRemarks%></textarea>
                                                                            </td>
                                                                            <td style="vertical-align: top">
                                                                                <%if (_strStatusGiven == "R")
                                                                                  {%><strong>Reasons For Rejection</strong>
                                                                            </td>
                                                                            <td style="background-color: #ffffff">
                                                                                <textarea name="txtrejected" cols="52" rows="2" class="mtt" readonly="readonly"><%=_strRejRemarks%></textarea><% }%>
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
                                                        <% if (_strStatusGiven == "P" || _strMode == "ADD")
                                                           { %>
                                                        <a id="lsubmit" name="submit" onmouseover="document['fpAnimswapImgFP20'].imgRolln=document['fpAnimswapImgFP20'].src;
                 document['fpAnimswapImgFP20'].src=document['fpAnimswapImgFP20'].lowsrc;" onmouseout="document['fpAnimswapImgFP20'].src=document['fpAnimswapImgFP20'].imgRolln"
                                                            onclick="javascript:fnSubmit();return false;">
                                                            <img id="fpAnimswapImgFP20" height="18" alt="Submit" src="images/b_submit.gif" width="77"
                                                                lowsrc="images/b_submit_over.gif" border="0" name="fpAnimswapImgFP20" dynamicanimation="fpAnimswapImgFP20"></a>
                                                        <%}%>
                                                        &nbsp;&nbsp; <a onclick="return fnCancel()" onmouseout="document['fpAnimswapImgFP16'].src=document['fpAnimswapImgFP16'].imgRolln"
                                                            onmouseover="document['fpAnimswapImgFP16'].imgRolln=document['fpAnimswapImgFP16'].src;document['fpAnimswapImgFP16'].src=document['fpAnimswapImgFP16'].lowsrc;">
                                                            <img border="0" height="18" id="fpAnimswapImgFP16" lowsrc="images/b_cancel_over.gif"
                                                                name="fpAnimswapImgFP16" src="images/b_cancel.gif" width="77" dynamicanimation="fpAnimswapImgFP16"></a>
                                                        &nbsp;&nbsp;
                                                        <% if (_strMode == "ADD")
                                                           { %>
                                                        <a onclick="return fnReset()" onmouseout="document['fpAnimswapImgFP17'].src=document['fpAnimswapImgFP17'].imgRolln"
                                                            onmouseover="document['fpAnimswapImgFP17'].imgRolln=document['fpAnimswapImgFP17'].src;document['fpAnimswapImgFP17'].src=document['fpAnimswapImgFP17'].lowsrc;">
                                                            <img border="0" height="18" id="fpAnimswapImgFP17" lowsrc="images/b_reset_over.gif"
                                                                name="fpAnimswapImgFP17" src="images/b_reset.gif" width="77" dynamicanimation="fpAnimswapImgFP17"></a>
                                                    </td>
                                                    <% }%>
                                                </tr>
                                                <tr style="text-align: center">
                                                    <td colspan="2">
                                                        &nbsp;
                                                        <input type="hidden" name="hdnmode" value="<%=_strMode%>" />
                                                        <input type="hidden" name="hdnVC" value="<%=_strVCidcode%>" />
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
                        </tbody>
                    </table>
                </td>
            </tr>
        </tbody>
    </table>
    </form>
</body>
</html>
