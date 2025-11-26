<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Form16_Section80.aspx.cs"
    Inherits="Leave_Attendance.Form16_Section80" EnableEventValidation="false" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="cc1" %>
<!DOCTYPE html PUBLIC "-//W3C//Dtd XHTML 1.0 Transitional//EN" "http://www.w3.org/tr/xhtml1/Dtd/xhtml1-transitional.dtd">
<html>
<head runat="server">
    <title>Section80 Details</title>
    <meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1" />
    <link href="includes/style.css" type="text/css" rel="stylesheet" />

    <script language="javascript" type="text/JavaScript" src="includes/Validate_support.js"></script>

    <script language="javascript" type="text/JavaScript" src="includes/CommonGrid.js"></script>

    <script language="javascript" type="text/JavaScript" src="includes/CommonValidations.js"></script>

    <script language="javascript" type="text/JavaScript">

        // function to get Multicolumn values--
        // function returns an Array of values.

        function fnGetMultiColValues(tbody1, tbodyCtrls1, colNostr, tTrNo1) {
            tbody1 = "gvF16WithoutPAYSLIPGrid";
            var temp = tbody1
            var tempArr = new Array()
            var tempStr2 = ""
            var tempStr = ""
            tempStr = ""

            var tbody12 = document.getElementById(tbody1)
            var tbodyCtrls = document.getElementById(tbodyCtrls1)
            var ctrlArrValues = new Array()
            var k = 0
            var t = 0
            var i = 0

            var count1 = tbodyCtrls.getElementsByTagName("INPUT").length;
            var count2 = tbodyCtrls.getElementsByTagName("SELECT").length;

            var count = count1 + count2;

            for (i = 0; i < count; i++) {
                // if (tbodyCtrls.getElementsByTagName == "INPUT" || tbodyCtrls.getElementsByTagName == "SELECT") {


                if (tbodyCtrls.getElementsByTagName("SELECT")) {
                    ctrlArrValues[t] = tbodyCtrls.getElementsByTagName("SELECT")[i];
                }
                else {
                    ctrlArrValues[t] = "I"
                }
                t++;
                // }
            }


            var colstr = new String(colNostr)

            var colArray = colstr.split(",")
            var colLength = colArray.length

            var j = 0
            var count = 0
            var noTRL = tTrNo1
            var tempstr3 = new String()
            var ctrlText = new String()

            var trNodeList = tbody12.getElementsByTagName("TR")
            var j = 0

            var newOptValues = new Array()
            newOptValues.length = trNodeList.length - 1;  //noTRL - 1

            for (count = noTRL; count < trNodeList.length - 1; count++) {
                s = trNodeList(parseInt(count)).getElementsByTagName("TD")
                newOptValues[count - noTRL] = new Array()
                for (x = 0; x < colLength; x++) {

                    var colArrVal = parseInt(colArray[x])
                    temp = s(colArrVal - 1)
                    //alert(temp.tagName)
                    if (ctrlArrValues[colArrVal - 2] == "I") {
                        newOptValues[count - noTRL][x] = temp.childNodes(0).nodeValue

                    }
                    else {
                        var st
                        ctrlText = temp.childNodes(0).nodeValue
                        //alert(ctrlText)
                        ctrlTest = ctrlText.trim()

                        //alert(ctrlTest)
                        if (ctrlTest.length > 0) {
                            st = ctrlText.toString()
                            newOptValues[count - noTRL][x] = fnGetCmbValue(ctrlArrValues[colArrVal - 2], st)
                        }
                        else {
                            newOptValues[count - noTRL][x] = ""
                        }
                        //
                    }

                }
            } // end   of for

            return newOptValues

        }


        function fnGetNoOfRows(tbody1) {
            var count = 0;
            var row = null;

            if (tbody1.Rows == undefined) {
                count = 1;
            }
            else {

                for (i = 0; i < tbody1.Rows.Count; i++) {

                    row = tbody1.Rows[i];
                    if (row.type == "radio") {
                        count++;
                    }
                }
            }
            return count;
        }

        // to get  only grid values  as array
        function fnGetGridValues(tbody, colNostr) {

            var colstr = new String(colNostr)
            var colArray = colstr.split(",")
            var colLength = colArray.length
            var j = 0
            var count
            var tbody1 = document.getElementById(tbody)


            var tempstr = new String()


            var trNodeList = tbody1.getElementsByTagName("TR")
            var noTRL = parseInt(trNodeList.length) - parseInt(fnGetNoOfRows(tbody))

            var trNodeLength
            var newOptValues = new Array()
            var tt

            trNodeLength = trNodeList.length
            newOptValues.length = trNodeList.length - noTRL - 1

            for (count = noTRL; count < trNodeLength - 1; count++) {
                tt = trNodeList(parseInt(count))
                s = tt.getElementsByTagName("TD")

                newOptValues[count - noTRL] = new Array()
                for (x = 0; x < colLength; x++) {
                    var colArrVal = parseInt(colArray[x])
                    temp = s(colArrVal - 1)
                    tempstr = temp.childNodes(0).nodeValue
                    if (tempstr.length > 1)
                        tempstr = tempstr.trim()

                    newOptValues[count - noTRL][x] = tempstr
                } // end   of for
            }
            return newOptValues

        }
        function fnGetvalues() {

            FrmSection80.action = "Form16_Section80.aspx?empno=" + FrmSection80.txtAid.value;
            FrmSection80.submit();
        }

        function fnChargeTM(tbody1, tbody2, Pkeylist, trlno, mode) {
            var strTempID;
            strTempID = FrmSection80.hdngamId.value;

            if (mode == "a") {
                updatemode = "";
                updatemode = GetGridState(gvF16WithoutPAYSLIPGrid);
                if (updatemode == false || typeof (updatemode) == "undefined") {
                    if (fnBeforeAdd()) {

                        if (fnValidateRWGrid(tbody1, tbody2, Pkeylist, trlno, mode) == false) {
                            if (fnValidateGridElems(tbody2)) {

                                if (fnBeforeAdd()) {
                                    funAdd(tbody1, tbody2, '', '');
                                    fnInitialValue();

                                    alert("Please click on submit button to save the record");
                                }
                            }
                        }
                        else {
                            alert(" Duplicate Entries not allowed. ");
                        }
                    }
                }
                else if (updatemode == true) {

                    alert("A row is in Edit Mode.Cannot add a new Row");
                }
            }
            if (mode == "e") {

                if (fnGetCurrRowNo(tbody1) != -1 && fnGetCurrRowNo(tbody1) != parseInt(fnGetNoOfRows(tbody1)) - parseInt(1)) {
                    updatemode = GetGridState(tbody1);


                    if (updatemode == true) {

                        if (fnValidateRWGrid(tbody1, tbody2, Pkeylist, trlno, mode) == false) {
                            if (fnValidateGridElems(tbody2)) {
                                if (fnBeforeAdd()) {
                                    fnCalc1();  // Suresh is Added this function for cal of Total
                                    funDel(tbody1, tbody2, trlno, mode);
                                    alert("Please click on submit button to save the record");
                                }
                            }
                        }
                        else {
                            alert("Duplicate Entries not allowed");
                        }
                    }
                    else {
                        fnDelValues();
                        funDel(tbody1, tbody2, trlno, mode);
                        // set focus to bill number field
                        FrmSection80.txtgnoSlno.focus();
                    }
                }
                else {
                    if (fnGetCurrRowNo(tbody1) == parseInt(fnGetNoOfRows(tbody1)) - parseInt(1)) {
                        alert("Default Row Cannot be Edited");
                        return
                    }
                    alert("Please select  a row to Edit");
                }
            }

            if (mode == "d") {

                if (fnGetCurrRowNo(tbody1) != -1 && fnGetCurrRowNo(tbody1) != parseInt(fnGetNoOfRows(tbody1)) - parseInt(1)) {

                    updatemode = GetGridState(tbody1)
                    if (updatemode == false || typeof (updatemode) == "undefined") {
                        if (confirm("Are you sure you want to delete the selected record")) {
                            fnDelValues();
                            funDel(tbody1, tbody2, trlno, mode)
                            alert("A  record is  being edited. Cannot delete a  row")
                        }
                    }

                    if (updatemode == true) {
                        alert("A  record is  being edited. Cannot delete a  row")
                    }

                }
                else {
                    if (fnGetCurrRowNo(tbody1) == parseInt(fnGetNoOfRows(tbody1)) - parseInt(1)) {
                        alert("Default Row Cannot be Deleted")
                        return
                    }
                    alert("Please Select  row to Delete")
                }
            }


            if (updatemode == true) {
                //		alert("Please click on submit button to save the record")
            }

        }

        function fnBeforeAdd() {

            // check if the bill amount exceeded		
            var dblAmt = FrmSection80.txtgamBillAmt.value
            var dblAdjAmt = FrmSection80.txtTotBAmt.value
            var dblAdpAmt = FrmSection80.hdnPamt.value
            if (dblAdjAmt == '')
            { dblAdjAmt = 0; }



            //if(parseInt(document.FrmSection80.txtNonTaxBalance.value,10) == parseInt(0,10))
            //{
            // alert("The balance amount available can be claimed as 'taxable' only")
            // document.FrmSection80.cmbTaxable.focus(); 
            // return false;
            //	}
            //alert(parseFloat(dblAmt))
            //alert(parseFloat(dblAdjAmt))
            //alert(parseFloat(dblAdpAmt))

            /*if(parseFloat(dblAmt) + parseFloat(dblAdjAmt)    > 100000 )
            {
            alert(" Bill amount cannot be greater than the 100000")
            document.FrmSection80.txtgamBillAmt.focus(); 
            return false;
            }
            else
            { */
            //if (parseFloat(dblAmt) + parseFloat(dblAdjAmt) > parseFloat(document.FrmSection80.txtNonTaxBalance.value))			 
            //{						
            //alert("The balance amount available can be claimed as 'taxable' only")
            //	alert(" Amount above '15000.00' can be claimed as 'taxable' only")
            //	document.FrmSection80.txtgamBillAmt.focus(); 
            //	return false;
            //}
            var PaySrlArr = new Array();
            var CurSrlNo = 0;

            var payTempStr = new String();
            PaySrlArr = fnGetGridValues('CONTACT_DET', '2');
            var srlNoCtrl = FrmSection80.txtgnoSlno;
            if (PaySrlArr.length == parseInt(0, 10)) {
                payTempStr = PaySrlArr[0];
                if (typeof (payTempStr) != 'undefined')
                    payTempStr = payTempStr.trim();

                if ((typeof (payTempStr) == 'undefined') || (payTempStr.length == 0) || ((payTempStr.length == parseInt(1, 10) && ((payTempStr.charAt[0] == String.fromCharCode(160)) || (payTempStr.charAt[0] == String.fromCharCode(32)))))) {
                    srlNoCtrl.value = 1;
                }
                return true;
            }
            else {
                payTempStr = PaySrlArr[PaySrlArr.length - 1][0]
                payTempStr = payTempStr.trim()
                if (!(isNaN(parseInt(srlNoCtrl.value, 10))) && parseInt(srlNoCtrl.value, 10) > parseInt(0, 10)) {
                    srlNoCtrl.value = parseInt(srlNoCtrl.value, 10);
                }
                else {
                    srlNoCtrl.value = parseInt(payTempStr, 10) + parseInt(1, 0);
                }
                return true;
            }
            return true;
        }

        // function called on adding a row
        function fnInitialValue() {

            var poDetArr = fnGetGridValues('CONTACT_DET', '6')
            var dblAmt = poDetArr[poDetArr.length - 1][0]

            var dblAdjAmt = FrmSection80.txtTotBAmt.value
            if (dblAdjAmt == '')
            { dblAdjAmt = 0; }

            FrmSection80.txtTotBAmt.value = fnRoundAssign(parseFloat(dblAdjAmt) + parseFloat(dblAmt), 2)

        }
        function fnCalc1() {
            var dblAdjAmt = FrmSection80.txtgamBillAmt.value;
            if (dblAdjAmt == '')
            { dblAdjAmt = 0; }

            FrmSection80.txtTotBAmt.value = fnRoundAssign(parseFloat(dblAdjAmt) + parseFloat(FrmSection80.txtTotBAmt.value), 2)
        }
        // function called on edit and delete a row
        function fnDelValues() {

            var currValue = fnGetKeyValue('CONTACT_DET', 'CONTACT_ENT', 6, 2)

            var dblAdjAmt = FrmSection80.txtTotBAmt.value

            if (dblAdjAmt == '')
            { dblAdjAmt = 0; }

            FrmSection80.txtTotBAmt.value = fnRoundAssign(parseFloat(parseFloat(dblAdjAmt) - parseFloat(currValue)), 2)

        }
        function WithCurrDate1(fDate, tDate, msg1) {

            // Get day,month and year of fDate
            var d1 = parseInt(fDate.value.substring(0, 2), 10);
            var m1 = parseInt(fDate.value.substring(3, 5), 10);
            var y1 = parseInt(fDate.value.substring(6, 10), 10);
            var message1 = msg1;
            var message2 = 'Current Date';
            // Get day,month and year of tDate
            var d2 = parseInt(tDate.value.substring(0, 2), 10);
            var m2 = parseInt(tDate.value.substring(3, 5), 10);
            var y2 = parseInt(tDate.value.substring(6, 10), 10);

            var msg;
            var fld;
            msg = "" + message1 + " ( " + fDate.value + " ) should be less than  Financial Year ( " + d2 + "/" + m2 + "/" + y2 + " )";
            fld = fDate;

            if (y1 > y2) return (warnInvalid(fld, msg));
            else if (y1 == y2) {
                if (m1 > m2) return (warnInvalid(fld, msg));
                else if (m1 == m2) {
                    if (d1 >= d2) return (warnInvalid(fld, msg));
                }
            }
            return true;
        } //end of function 

        function fnTotalBAmt() {
            var totBAmt = 0
            var HrsArray = fnGetMultiColValues('CONTACT_DET', 'CONTACT_ENT1', '6', 2)
            for (HrsArrayLen = 0; HrsArrayLen < HrsArray.length; HrsArrayLen++) {
                totBAmt = parseFloat(totBAmt) + parseFloat(HrsArray[HrsArrayLen][0])
            }
            return totBAmt
        }



        function fnCheckBAmt(this1) {
            if (this1.value != '') {
                if (parseFloat(this1.value) == parseFloat(0)) {
                    alert("Bill Amount cannot be zero")
                    FrmSection80.txtAmount.value = '';
                    FrmSection80.txtAmount.focus();  //suresh is commient
                    return false;
                }
                else {
                    FrmSection80.txtAmount.value = fnRoundAssign(this1.value, 2)
                    //alert(document.FrmSection80.txtgamBillAmt.value)
                    return true;
                }
            }
            else {
                return false;
            }
        }

        //        function fnMaxlimit() {
        //            if (FrmSection80.Saving.value == "Long Term Infrastructure Bonds") {
        //                if (parseFloat("20000") < parseFloat(FrmSection80.txtgamBillAmt.value, 10)) {
        //                    alert("Long Term Infrastructure Bonds should not be greater than 20000 ")
        //                    FrmSection80.txtgamBillAmt.value = ""
        //                    FrmSection80.txtgamBillAmt.focus()
        //                    return
        //                }
        //            }
        //            if (FrmSection80.Saving.value == "PPF") {
        //                if (parseFloat("150000") < parseFloat(FrmSection80.txtgamBillAmt.value, 10)) {
        //                    alert("PPF should not be greater than 150000 ")
        //                    FrmSection80.txtgamBillAmt.value = ""
        //                    FrmSection80.txtgamBillAmt.focus()
        //                    return
        //                }
        //            }
        //            if (FrmSection80.Saving.value == "Sukanya Samriddhi Yojana") {
        //                if (parseFloat("150000") < parseFloat(FrmSection80.txtgamBillAmt.value, 10)) {
        //                    alert("Sukanya Samriddhi Yojana should not be greater than 150000 ")
        //                    FrmSection80.txtgamBillAmt.value = ""
        //                    FrmSection80.txtgamBillAmt.focus()
        //                    return
        //                }

        //                if (parseFloat("1000") > parseFloat(FrmSection80.txtgamBillAmt.value, 10)) {
        //                    alert("Sukanya Samriddhi Yojana should not be less than 1000 ")
        //                    FrmSection80.txtgamBillAmt.value = ""
        //                    FrmSection80.txtgamBillAmt.focus()
        //                    return
        //                }

        //            }

        //            if (FrmSection80.Saving.value == "NPS(80ccd1b)") {
        //                if (parseFloat("50000") < parseFloat(FrmSection80.txtgamBillAmt.value, 10)) {
        //                    alert("NPS(80ccd1b) should not be greater than 50000 ")
        //                    FrmSection80.txtgamBillAmt.value = ""
        //                    FrmSection80.txtgamBillAmt.focus()
        //                    return
        //                }
        //            }


        //            return
        //        }

        function fnGO() {
            var strupdatemode
            strupdatemode = GetGridState('CONTACT_DET')
            if (strupdatemode == false || typeof (strupdatemode) == "undefined") {
                fnChargeTM('CONTACT_DET', 'CONTACT_ENT', '3,4', 2, 'a');
            }
            else {
                fnChargeTM('CONTACT_DET', 'CONTACT_ENT', '3,4', 2, 'e');
            }
        }

        function fnFocus() {
            FrmSection80.txtgamStatus.focus();
            //return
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


        function fnAlert(t) {
            if (t == 'Children Education Fees') {
                alert("Please submit the same amount towards tution fees on letter head with stamp to finance department")
            }
            if (t == 'Bank Fixed Deposits (More than 5 years)') {
                alert("Tax-saving fixed deposits (FDs) with tenure of 5 years are entitled under section 80C.")
            }

        }


    </script>

    <meta content="Microsoft FrontPage 4.0" name="GENERATOR" />

    <script language="JavaScript" fptype="dynamicanimation">
<!--
    function dynAnimation() { }
    function clickSwapImg() { }
    //-->
    </script>

    <script language="JavaScript1.2" fptype="dynamicanimation" src="animate.js">
    </script>

    <style type="text/css">
        body {
            font-family: Effra, Helvetica Neue, Segoe UI !important;
        }

        .mtt {
            font-family: Effra, Helvetica Neue, Segoe UI !important;
            font-size: 10.5pt;
        }

        .submitClass {
            background-image: url('/images/b_submit1.gif');
        }

            .submitClass:hover {
                background-image: url('/images/b_submit_over.gif');
            }

        .cancelClass {
            background-image: url('/images/b_cancel1.gif');
        }

            .cancelClass:hover {
                background-image: url('/images/b_cancel_over.gif');
            }

        .resetClass {
            background-image: url('/images/b_reset1.gif');
        }

            .resetClass:hover {
                background-image: url('/images/b_reset_over.gif');
            }

        .addClass {
            background-image: url('/images/new_add_but1.gif');
        }

            .addClass : hover {
                background-image: url('/images/new_add_but2.gif');
            }

        .modifyClass {
            background-image: url('/images/new_modify_but.gif');
        }

            .modifyClass : hover {
                background-image: url('/images/new_modify_but2.gif');
            }

        .deleteClass {
            background-image: url('/images/n_delete_but.gif');
        }

            .deleteClass : hover {
                background-image: url('/images/n_delete_but1.gif');
            }
    </style>
</head>
<body oncontextmenu="return false" bottommargin="0" leftmargin="0" topmargin="0"
    rightmargin="0" onload="dynAnimation()" language="Javascript1.2">

    <script type="text/javascript" language="javascript"> 
    
        var bool = true;
        function fnSubmit() {
            if (!bool) return false;

            FrmSection80.hdnEduDet.value = fnBuildArray("CONTACT_DET", "CONTACT_ENT", 2)
            FrmSection80.hidArrVal.value = fnBuildArray("CONTACT_DET", "CONTACT_ENT", 2)

            FrmSection80.target = "_self"
            FrmSection80.action = "Form16_Section80.aspx?s=y&empno=" + <%=intempno%>;
            FrmSection80.submit();
        }
    </script>

    <table cellspacing="0" cellpadding="0" width="100%" border="0">
        <tbody>
            <tr>
                <td valign="top" width="100%">
                    <form name="FrmSection80" id="FrmSection80" runat="server">
                        <asp:ScriptManager ID="ScriptManager1" runat="server" AsyncPostBackTimeout="1200">
                        </asp:ScriptManager>
                        <table cellspacing="0" cellpadding="0" width="100%" border="0">
                            <tbody>
                                <tr>
                                    <td align="left" width="100%" bgcolor="#008c95" height="13">
                                        <table cellspacing="0" cellpadding="0" width="100%" border="0">
                                            <tbody>
                                                <tr>
                                                    <input type="hidden" name="txtAid" value="<%=intempno%>" />
                                                    <input type="hidden" value="<%=strAdmin%>" name="hdnAdmin" />
                                                    <input type="hidden" value="<%=FyDate%>" name="hdnFYDATE" />
                                                    <td width="22%" height="40" style="color: #fff; font-size: 14pt; font-family: arial">&nbsp;&nbsp;&nbsp;Section 80 Details
                                                    </td>
                                                    <td align="right" width="73%" height="30">
                                                        <marquee style="font-size: 8pt; color: #ffffff; font-family: Verdana" scrolldelay="150"
                                                            width="600" height="13">
                <%--  <%=strchk%>--%>
                  </marquee>
                                                    </td>
                                                    <td valign="middle" align="right" width="5%" height="30">
                                                        <a href="https://mysite.cyient.com" style="outline: none">
                                                            <img src="images/Home_icon.png" style="border: none"></a>&nbsp;&nbsp;
                                                    </td>
                                                </tr>
                                            </tbody>
                                        </table>
                                    </td>
                                </tr>
                                <tr>
                                    <td valign="top" align="middle" width="100%" bgcolor="#e1e1e1">
                                        <div align="center">
                                            <table class="mtt" cellspacing="0" cellpadding="6" width="100%" border="0">
                                                <tbody>
                                                    <tr>
                                                        <td width="30">&nbsp;
                                                        </td>
                                                        <td align="right" width="50">
                                                            <strong>DOJ:&nbsp;</strong>
                                                        </td>
                                                        <td class="dd" style="font-size: 10pt" align="left" width="200">
                                                            <%=Doj%>
                                                        </td>
                                                        <td align="right">
                                                            <strong>Financial Year: </strong>
                                                        </td>
                                                        <td align="left">
                                                            <asp:DropDownList ID="ddlFinacialYear" runat="server" OnSelectedIndexChanged="ddlFinacialYear_SelectedIndexChanged"
                                                                AutoPostBack="true">
                                                            </asp:DropDownList>
                                                            <%-- <select name="Year" onchange="fnGetvalues();" style="color: Blue; font-family: Verdana;
                                                            font-size: 8pt">
                                                            <% 
                                            StrSql ="SELECT DISTINCT '20'+substring(m_fin_year,3,2) as M_TO_DATE,M_Fin_year FROM F16_FIN_YEAR with(nolock) WHERE year(m_to_date)>2009   "
                                            RsFyear.Open strsql,objConn,3,3
                                            if(not RsFyear.EOF  or RsFyear.BOF) then 
                                               DO WHILE NOT RsFyear.EOF 
                                                            %>
                                                            <option value="<%=cdbl(RsFyear("M_TO_DATE"))%>" <%if(RsFyear("M_TO_DATE") = Request.Form("Year") or RsFyear("M_TO_DATE") = Request.QueryString("Year"))then%>selected<%end if%>>
                                                                <%=(cdbl(RsFyear("M_TO_DATE"))-1)%>-<%=RsFyear("M_TO_DATE")%></option>
                                                            <%RsFyear.MoveNext 
                                        loop
                                       end if 
                                     RsFyear.Close 
                                                            %>
                                                        </select>--%>
                                                        </td>
                                                        <td>&nbsp;
                                                        </td>
                                                        <td align="middle" width="200">&nbsp;
                                                        </td>
                                                        <td width="31" height="25">&nbsp;
                                                        </td>
                                                    </tr>
                                                </tbody>
                                            </table>
                                        </div>
                                    </td>
                                </tr>
                                <tr>
                                    <td valign="top" align="middle" bgcolor="#ffffff">&nbsp;&nbsp;
                                    <table cellspacing="0" cellpadding="2" width="98%">
                                        <tbody>
                                            <center>
                                                <tr>
                                                    <td align="left" bgcolor="#889da4" style="font-family: arial; font-size: 12pt; color: #fff">
                                                        <strong><span style="letter-spacing: 1pt">&nbsp;&nbsp;Section 88 </span></strong>
                                                    </td>
                                                    <td align="right" width="50%" bgcolor="#889da4" height="25">
                                                        <a title="Help" href="##" onclick="javascript:openWindow('documents/F16Manual.pdf')">
                                                            <img border="0" src="images/help_icon-min.png" id="Img1" name="fpAnimswapImgFP14"
                                                                dynamicanimation="fpAnimswapImgFP14" lowsrc="images/b_help_over.gif"></a>
                                                    </td>
                                                </tr>
                                                <%--<tr align="middle">
                                                    <td width="100%" colspan="2" height="1" class="mtt">
                                                        <%-- <%if (Request.QueryString["s"].ToString() == "y")
                                                          { %>--%>
                                                <%-- <%Response.Write("<strong><font color = green> Record Saved</font></strong>");%><%}%>
                                                        <asp:Label ID="lblRecordStatus" runat="server" Visible="False" Font-Bold="True" ForeColor="Green"></asp:Label>
                                                    </td>
                                                </tr>--%>
                                                <tr align="left" valign="top">
                                                    <td height="30" colspan="2" class="mtt" height="2" valign="middle">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                                                        <%if (strAdmin == "sh")
                                                            {%>
                                                        <strong>Associate ID :&nbsp;<a class="hl"><strong><%=intempno%></strong></a> &nbsp;&nbsp;&nbsp;&nbsp;<strong>Name
                                                            :</strong> &nbsp;&nbsp;&nbsp;&nbsp;<a class="hl"><strong>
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
                                                                                    {%><center>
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
                                                <%-- <%if (queryHStatus)
                                                  { %>--%>
                                                <tr align="center" valign="top">
                                                    <td colspan="2">
                                                        <table width="96%" border="0" cellspacing="0" cellpadding="0">
                                                            <tr>
                                                                <td align="left" valign="bottom">
                                                                    <%if (BlnFlg7 == false)
                                                                        { %>
                                                                    <table border="0" cellspacing="0" cellpadding="0">
                                                                        <% }
                                                                            else
                                                                            { %>
                                                                        <table border="0" cellspacing="0" cellpadding="0">
                                                                            <% } %>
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
                                                                                <% }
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
                                                                                <td width="100">
                                                                                    <a href="Form16_CurrentHRADetails.aspx?empno=<%=decodeEmp%>&Admin=<%=strAdmin%>&Year=<%=strSYear%>"
                                                                                        onmouseout="MM_swapImgRestore()" onmouseover="MM_swapImage('Image141','','images/new_cur_but2.gif',1)">
                                                                                        <img src="images/new_cur_but1.gif" name="Image141" width="100" height="23" border="0"
                                                                                            id="Image141"></a>
                                                                                </td>
                                                                                <td width="87">
                                                                                    <img src="images/new_sec80_but2.gif" width="87" height="23">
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
                                                                                <td>&nbsp;
                                                                                </td>
                                                                                <td width="146">&nbsp;
                                                                                </td>
                                                                            </tr>
                                                                            <tr align="left" valign="bottom">
                                                                                <td width="66" height="1" bgcolor="#84B0C7"></td>
                                                                                <td width="147" height="1" bgcolor="#84B0C7"></td>
                                                                                <%if (BlnFlg7 == false)
                                                                                    { %><td width="166" height="1" bgcolor="#84B0C7"></td>
                                                                                <%}%>
                                                                                <%if (strForm16 == false)
                                                                                    { %><td width="146" height="1" bgcolor="#84B0C7"></td>
                                                                                <%}%>
                                                                                <td width="100" height="1" bgcolor="#84B0C7"></td>
                                                                                <td width="87" height="1"></td>
                                                                                <td width="87" height="1" bgcolor="#84B0C7"></td>
                                                                                <td width="87" height="1" bgcolor="#84B0C7"></td>
                                                                                <td width="87" height="1" bgcolor="#84B0C7"></td>
                                                                                <td width="146" height="1" bgcolor="#84B0C7"></td>
                                                                            </tr>
                                                                        </table>
                                                                        <%Response.Write("<tr class =mtt align =center height = 25 valign = 'bottom'><td><font color = 'red'> " + strMsg + "</font></td></tr>");%>
                                                                        <%-- <%}%>--%>
                                                                        <tr>
                                                                            <td height="10"></td>
                                                                        </tr>
                                                                        <td valign="top" align="left">
                                                                            <table class="mtt" cellspacing="0" cellpadding="3" width="100%" border="0">
                                                                                <tbody>
                                                                                    <tr>
                                                                                        <td align="left" width="100%" bgcolor="#f4f4f4" style="border-left: 1px solid #CCCCCC; border-right: 1px solid #CCCCCC; border-top: 1px solid #CCCCCC">
                                                                                            <strong>PF & LIC Details</strong></strong>
                                                                                        </td>
                                                                                    </tr>
                                                                                    <tr>
                                                                                        <td valign="top" align="center" style="border: 1px solid #c1c1c1">
                                                                                            <asp:GridView ID="gvSection80" runat="server" class="mtt" CellSpacing="0" CellPadding="0"
                                                                                                Width="95%" BorderWidth="0" OnRowDataBound="gvSection80_RowDataBound">
                                                                                            </asp:GridView>
                                                                                            &nbsp;
                                                                                            <br />
                                                                                            <br />
                                                                                            <br />
                                                                                            <br />
                                                                                            <br />
                                                                                            <%-- <table class="mtt" cellspacing="0" cellpadding="0" width="95%" border="0">
                                                                                                <tbody>
                                                                                                    <tr>
                                                                                                        <td align="right" height="10">
                                                                                                        </td>
                                                                                                    </tr>
                                                                                                    <tr>
                                                                                                        <td valign="top" align="left">
                                                                                                            <table class="mtt" cellspacing="1" cellpadding="2" width="100%" bgcolor="#c1c1c1"
                                                                                                                border="0">
                                                                                                                <tbody>
                                                                                                                    <tr align="middle" bgcolor="#e1e1e1">
                                                                                                                        <td width="4%">
                                                                                                                            Sel
                                                                                                                        </td>
                                                                                                                        <td width="8%">
                                                                                                                            S.No
                                                                                                                        </td>
                                                                                                                        <td width="20%">
                                                                                                                            Saving Scheme
                                                                                                                        </td>
                                                                                                                        <td width="14%">
                                                                                                                            Instrument No.
                                                                                                                        </td>
                                                                                                                        <td width="19%">
                                                                                                                            Instrument Date
                                                                                                                        </td>
                                                                                                                        <td width="14%">
                                                                                                                            Amount
                                                                                                                        </td>
                                                                                                                        <td width="14%">
                                                                                                                            Status
                                                                                                                        </td>
                                                                                                                    </tr>
                                                                                                                    <%  Dim Slno
                                
                                    
                                    StrSql = " select l.lov_value,'PAYSLIP',convert(char(10),getDate(),103) as Cdate  ,isnull(sum(pay_earn_ded_amt),0)  as pay_earn_ded_amt from f16_mon_trans m with(nolock),lov_details l with(nolock)" & _
											 " where  m.pay_code=l.field1_value and CAST(m.ass_id AS NUMERIC)='"& intempno &"'  and lov_type='REBATESEC80'  and   " & _
											 "  fy_code = '"&Fyear2&"'  group by l.lov_value "
											
								
								
									RsShow.Open StrSql,ObjConn,3,3
									Slno=1
									dblClaimAmt=0
									
								do while not RsShow.EOF 	
								
										dblClaimAmt = cdbl(dblClaimAmt)  + cdbl( RsShow("pay_earn_ded_amt") )
                                                                                                                    %>
                                                                                                                    <tr align="middle" bgcolor="#ffffff">
                                                                                                                        <td width="4%">
                                                                                                                            <input type="radio" name="r1" id="r1">
                                                                                                                        </td>
                                                                                                                        <td width="8%">
                                                                                                                            <%= Slno %>
                                                                                                                        </td>
                                                                                                                        <td width="20%">
                                                                                                                            <%= RsShow.Fields(0) %>
                                                                                                                        </td>
                                                                                                                        <td width="14%">
                                                                                                                            <% = RsShow.Fields(1) %>
                                                                                                                        </td>
                                                                                                                        <td width="19%">
                                                                                                                            <% = RsShow.Fields(2) %>
                                                                                                                        </td>
                                                                                                                        <td width="14%">
                                                                                                                            <% = RsShow.Fields(3) %>
                                                                                                                        </td>
                                                                                                                        <td width="14%">
                                                                                                                            <select name="Status">
                                                                                                                                <option value="D" style="border-right: #666666 1px solid; border-top: #666666 1px solid;
                                                                                                                                    font-size: 8pt; border-left: #666666 1px solid; color: #010066; border-bottom: #666666 1px solid;
                                                                                                                                    font-family: Arial">Declared</option>
                                                                                                                            </select>
                                                                                                                        </td>
                                                                                                                    </tr>
                                                                                                                    <%  
										dim iType
										dim iCode
		
										
										StrSql ="SELECT LOV_TYPE,LOV_CODE FROM LOV_DETAILS with(nolock) WHERE lov_type='REBATESEC80' and loV_value = '"& RsShow.Fields(0) &"'  "
										
										if Rs.State =1 then Rs.Close 
										Rs.Open StrSql ,objConn,1,2
		
										if not( rs.EOF and rs.BOF ) then
											iType = Rs.Fields(0)
											icode = rs.Fields(1)
										
                                        //'StrSql ="delete  from  f16_savings_dtls where ass_id='"& intempno &"' and fy_code ='"& trim(fn_year)&"' and employer_type='C' AND INStrUMENT_NO='PAYSLIP' "
                                        // '        ObjConn.Execute StrSql	
								  	     else
								  	     StrSql  = " INSERT INTO f16_savings_dtls(ASS_ID,FY_CODE,EMPLOYER_TYPE,SEC_TYPE,SEC_CODE,INStrUMENT_NO,INStrUMENT_DATE,SEC_SAVINGS_AMT,APPROVE_STATUS,CREATED_USERID,CREATE_DATE,ACTIVE) " & _
								  	     " VALUES('"& intempno &"','"& trim(fn_year)&"','C','"& trim(itype) &"','"& trIM(ICODE) &"','"& RsShow.Fields(1) &"','"& formatDateTime(RsShow.Fields(2),vbShortDate) &"',"& RsShow.Fields(3) &",'D',"& CreateUser &",getdate(),'Y' ) "
								  	     
										
										ObjConn.Execute  strsql
                                	
                                		end if
                                	Slno = Slno + 1
								    RsShow.MoveNext 
								    
                                Loop
                             
								
								
                                                                                                                    %>
                                                                                                                    <tr align="middle" bgcolor="#ffffff">
                                                                                                                        <td>
                                                                                                                            &nbsp;
                                                                                                                        </td>
                                                                                                                        <td>
                                                                                                                            &nbsp;
                                                                                                                        </td>
                                                                                                                        <td>
                                                                                                                            &nbsp;
                                                                                                                        </td>
                                                                                                                        <td>
                                                                                                                            &nbsp;
                                                                                                                        </td>
                                                                                                                        <td align="right">
                                                                                                                        </td>
                                                                                                                        <td>
                                                                                                                            &nbsp;
                                                                                                                        </td>
                                                                                                                        <td>
                                                                                                                            &nbsp;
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
                                                                                                </tbody>
                                                                                            </table>--%>
                                                                                        </td>
                                                                                    </tr>
                                                                                    <tr>
                                                                                        <td height="20"></td>
                                                                                    </tr>
                                                                                    <td valign="top" align="left">
                                                                                        <% if (Doj == null || Doj == "")
                                                                                            {
                                                                                                Doj = ViewState["Doj"].ToString();
                                                                                            }

                                                                                            if (DateTime.ParseExact(Doj, "dd/MM/yyyy", null) >= DateTime.ParseExact(FDate, "dd/MM/yyyy", null) && DateTime.ParseExact(Doj, "dd/MM/yyyy", null) <= DateTime.ParseExact(Tdate, "dd/MM/yyyy", null))

                                                                                            //if (Convert.ToDateTime(Doj) >= Convert.ToDateTime(FDate) && Convert.ToDateTime(Doj) <= Convert.ToDateTime(Tdate))
                                                                                            {  %>
                                                                                        <table class="mtt" cellspacing="0" cellpadding="3" width="100%" border="0">
                                                                                            <tbody>
                                                                                                <tr>
                                                                                                    <td align="left" width="100%" bgcolor="#f4f4f4" style="border-left: 1px solid #CCCCCC; border-right: 1px solid #CCCCCC; border-top: 1px solid #CCCCCC">
                                                                                                        <strong>Previous Associate Details</strong>
                                                                                                    </td>
                                                                                                </tr>
                                                                                                <tr>
                                                                                                    <td valign="top" align="center" style="border: 1px solid #c1c1c1">
                                                                                                        <asp:GridView ID="gvPrevAssDtls" runat="server" class="mtt" CellSpacing="0" CellPadding="0"
                                                                                                            Width="95%" BorderWidth="0" OnRowDataBound="gvPrevAssDtls_RowDataBound" >
                                                                                                        </asp:GridView>
                                                                                                        <%--<table class="mtt" cellspacing="0" cellpadding="0" width="95%" border="0">
                                                                                                            <tbody>
                                                                                                                <tr>
                                                                                                                    <td align="right" height="10">
                                                                                                                    </td>
                                                                                                                </tr>
                                                                                                                <tr>
                                                                                                                    <td valign="top" align="left">
                                                                                                                        <table class="mtt" cellspacing="1" cellpadding="2" width="100%" bgcolor="#c1c1c1"
                                                                                                                            border="0">
                                                                                                                            <tbody>
                                                                                                                                <tr align="middle" bgcolor="#e1e1e1">
                                                                                                                                    <td width="4%">
                                                                                                                                        Sel
                                                                                                                                    </td>
                                                                                                                                    <td width="8%">
                                                                                                                                        S.No
                                                                                                                                    </td>
                                                                                                                                    <td width="20%">
                                                                                                                                        Saving Scheme
                                                                                                                                    </td>
                                                                                                                                    <td width="14%">
                                                                                                                                        Instrument No.
                                                                                                                                    </td>
                                                                                                                                    <td width="19%">
                                                                                                                                        Instrument Date
                                                                                                                                    </td>
                                                                                                                                    <td width="14%">
                                                                                                                                        Amount
                                                                                                                                    </td>
                                                                                                                                    <td width="14%">
                                                                                                                                        Status
                                                                                                                                    </td>
                                                                                                                                </tr>
                                                                                                                                <%  
								StrSql ="select isnull(sum(sec_savings_amt),0) as PAYSLIPAMT  from f16_savings_dtls with(nolock) where CAST(ass_id AS NUMERIC)='"& intempno &"' AND EMPLOYER_TYPE='P' AND FY_CODE='"& trim(Fyear2)&"' AND sec_type='REBATESEC80'  "			
								
									if rs.State =1 then rs.Close 
										rs.Open StrSql,objConn,1,2
									if not( rs.EOF and rs.BOF) then
										Pamt = rs.Fields(0)
										 dblClaimAmt = cdbl(dblClaimAmt)  + cdbl( Pamt )
									end if
									
								
								
								 
								 StrSql = " select l.lov_value,INStrUMENT_NO,convert(char(10),INStrUMENT_DATE,101),SEC_SAVINGS_AMT,APPROVE_STATUS " & _
										  " from  f16_savings_dtls s with(nolock),lov_details l with(nolock) where sec_type=lov_type and sec_code=lov_code and " & _
										  " CAST(ass_id AS NUMERIC) ='"& intempno &"' and lov_type='REBATESEC80' and employer_type='P' and FY_CODE='"&Fyear2&"' "
									
									if RsShow.State =1 then RsShow.Close 
									RsShow.Open StrSql,ObjConn,1,2
									Slno=1
								do while not RsShow.EOF 											 
                                                                                                                                %>
                                                                                                                                <tr align="middle" bgcolor="#ffffff">
                                                                                                                                    <td width="4%">
                                                                                                                                        <input type="radio" name="r1" id="Radio1">
                                                                                                                                    </td>
                                                                                                                                    <td width="8%">
                                                                                                                                        <%= Slno %>
                                                                                                                                    </td>
                                                                                                                                    <td width="20%">
                                                                                                                                        <%= RsShow.Fields(0) %>
                                                                                                                                    </td>
                                                                                                                                    <td width="14%">
                                                                                                                                        <% = RsShow.Fields(1) %>
                                                                                                                                    </td>
                                                                                                                                    <td width="19%">
                                                                                                                                        <% = RsShow.Fields(2) %>
                                                                                                                                    </td>
                                                                                                                                    <td width="14%">
                                                                                                                                        <% = RsShow.Fields(3) %>
                                                                                                                                    </td>
                                                                                                                                    <td width="14%">
                                                                                                                                        <select name="Status">
                                                                                                                                            <option value="D" style="border-right: #666666 1px solid; border-top: #666666 1px solid;
                                                                                                                                                font-size: 8pt; border-left: #666666 1px solid; color: #010066; border-bottom: #666666 1px solid;
                                                                                                                                                font-family: Arial">Declared</option>
                                                                                                                                        </select>
                                                                                                                                    </td>
                                                                                                                                </tr>
                                                                                                                                <%	Slno = Slno + 1
								    RsShow.MoveNext 
                                Loop %>
                                                                                                                                <tr align="middle" bgcolor="#ffffff">
                                                                                                                                    <td>
                                                                                                                                        &nbsp;
                                                                                                                                    </td>
                                                                                                                                    <td>
                                                                                                                                        &nbsp;
                                                                                                                                    </td>
                                                                                                                                    <td>
                                                                                                                                        &nbsp;
                                                                                                                                    </td>
                                                                                                                                    <td>
                                                                                                                                        &nbsp;
                                                                                                                                    </td>
                                                                                                                                    <td align="right">
                                                                                                                                    </td>
                                                                                                                                    <td>
                                                                                                                                        &nbsp;
                                                                                                                                    </td>
                                                                                                                                    <td>
                                                                                                                                        &nbsp;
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
                                                                                                            </tbody>
                                                                                                        </table>--%>
                                                                                                        <% } %>
                                                                                                    </td>
                                                                                                </tr>
                                                                                                <tr>
                                                                                                    <td height="10"></td>
                                                                                                    -
                                                                                                </tr>
                                                                                                <tr>
                                                                                                    <td height="1" align="right">*Unable to Add or Modify? then please set <font size="2">&nbsp;&nbsp;<a href="javascript:void(0)"
                                                                                                        class="alink" onclick="window.open('documents/browser compatibility.docx','mywindow','');">Browser
                                                                                                            Compatibility</a></font>
                                                                                                    </td>
                                                                                                </tr>
                                                                                                <tr>
                                                                                                    <td style="border-right: #cccccc 1px solid; border-left: #cccccc 1px solid" bgcolor="#f4f4f4">
                                                                                                        <strong>Deductions under  (Maximum Limit is Rs. (Maximum Limit
                                                                                                        is Rs.
                                                                                                        <%=intMaxSavLmt %>)
                                                                                                    </td>
                                                                                                </tr>
                                                                                                <tr>
                                                                                                    <td style="border-right: #cccccc 1px solid; border-top: #cccccc 1px solid; border-left: #cccccc 1px solid; border-bottom: #cccccc 1px solid"
                                                                                                        valign="top" align="middle">
                                                                                                        <table class="mtt" cellspacing="0" cellpadding="0" width="95%" border="0">
                                                                                                            <tbody>
                                                                                                                <tr>
                                                                                                                    <td align="right" height="25">
                                                                                                                        <table cellspacing="1" class="mtt" cellpadding="0" width="855" border="0" bgcolor="#c1c1c1">
                                                                                                                            <tbody id="CONTACT_DET">
                                                                                                                                <tr bgcolor="#ffffff">
                                                                                                                                    <%-- <td class="clsiconbg" align="right" width="849" colspan="7" height="30" valign="middle">
                                                                                                                                        <!--	<A onmouseover="document['fpAnimswapImgFP6'].imgRolln=document['fpAnimswapImgFP6'].src;document['fpAnimswapImgFP6'].src=document['fpAnimswapImgFP6'].lowsrc;" onclick="javascript:fnChargeTM('CONTACT_DET','CONTACT_ENT','3,4',2,'a');" onmouseout="document['fpAnimswapImgFP6'].src=document['fpAnimswapImgFP6'].imgRolln" href="javascript:void(0)"><IMG id=fpAnimswapImgFP6 alt=Add  src="imagesF16/new_add_but1.gif" lowsrc=imagesF16/new_add_but2.gif border=0 name=fpAnimswapImgFP6   dynamicanimation="fpAnimswapImgFP6"></A>  -->
                                                                                                                                        <a onmouseover="document['fpAnimswapImgFP6'].imgRolln=document['fpAnimswapImgFP6'].src;document['fpAnimswapImgFP6'].src=document['fpAnimswapImgFP6'].lowsrc;"
                                                                                                                                            onclick="javascript:fnChargeTM('CONTACT_DET','CONTACT_ENT','3,4',2,'a');" onmouseout="document['fpAnimswapImgFP6'].src=document['fpAnimswapImgFP6'].imgRolln"
                                                                                                                                            href="javascript:void(0)">
                                                                                                                                            <img id="fpAnimswapImgFP6" alt="Add" src="images/new_add_but1.gif" lowsrc="images/new_add_but2.gif"
                                                                                                                                                border="0" name="fpAnimswapImgFP6" dynamicanimation="fpAnimswapImgFP6"></a>
                                                                                                                                        <a onmouseover="document['fpAnimswapImgFP7'].imgRolln=document['fpAnimswapImgFP7'].src;document['fpAnimswapImgFP7'].src=document['fpAnimswapImgFP7'].lowsrc;"
                                                                                                                                            onclick="javascript:fnChargeTM('CONTACT_DET','CONTACT_ENT','3,4',2,'e');" onmouseout="document['fpAnimswapImgFP7'].src=document['fpAnimswapImgFP7'].imgRolln"
                                                                                                                                            href="javascript:void(0)">
                                                                                                                                            <img id="fpAnimswapImgFP7" alt="Modify" src="images/new_modify_but.gif" lowsrc="images/new_modify_but2.gif"
                                                                                                                                                border="0" name="fpAnimswapImgFP7" dynamicanimation="fpAnimswapImgFP7"></a>
                                                                                                                                        <a onmouseover="document['fpAnimswapImgFP8'].imgRolln=document['fpAnimswapImgFP8'].src;document['fpAnimswapImgFP8'].src=document['fpAnimswapImgFP8'].lowsrc;"
                                                                                                                                            onclick="javascript:fnChargeTM('CONTACT_DET','CONTACT_ENT','3,4',2,'d');" onmouseout="document['fpAnimswapImgFP8'].src=document['fpAnimswapImgFP8'].imgRolln"
                                                                                                                                            href="javascript:void(0)">
                                                                                                                                            <img id="fpAnimswapImgFP8" alt="Delete" src="images/n_delete_but.gif" lowsrc="images/n_delete_but1.gif"
                                                                                                                                                border="0" name="fpAnimswapImgFP8" dynamicanimation="fpAnimswapImgFP8"></a>
                                                                                                                                        &nbsp;&nbsp;
                                                                                                                                    </td>--%>
                                                                                                                                    <%--<td class="clsiconbg" align="right" width="849" height="30" valign="middle">
                                                                                                                                        <asp:Button ID="btnAdd" runat="server" CssClass="addClass" Height="21" Width="81"
                                                                                                                                            OnClientClick="javascript:fnSubmit();return false;" OnClick="btnAdd_Click" />
                                                                                                                                        <asp:Button ID="btnModify" runat="server" CssClass="modifyClass" Height="21" Width="81"
                                                                                                                                            OnClientClick="javascript:fnSubmit();return false;" />
                                                                                                                                        <asp:Button ID="btnDelete" runat="server" CssClass="deleteClass" Height="21" Width="81"
                                                                                                                                            OnClientClick="javascript:fnSubmit();return false;" />
                                                                                                                                    </td>--%>
                                                                                                                                </tr>
                                                                                                                                <tr align="middle" bgcolor="#e4e4e4" height="20">
                                                                                                                                    <asp:GridView ID="gvF16WithoutPAYSLIPGrid" runat="server" class="mtt" CellSpacing="0"
                                                                                                                                        CellPadding="0" Width="855" BorderWidth="0" OnRowDataBound="gvF16WithoutPAYSLIPGrid_RowDataBound"
                                                                                                                                        AutoGenerateColumns="false" ShowHeader="true" ShowHeaderWhenEmpty="true">
                                                                                                                                        <Columns>
                                                                                                                                            <asp:TemplateField HeaderText="S.No" ItemStyle-Width="110px" ItemStyle-CssClass="CustomerId">
                                                                                                                                                <ItemTemplate>
                                                                                                                                                    <asp:Label ID="lblSNo" Text='<%#Container.DataItemIndex+1 %>' runat="server" />
                                                                                                                                                </ItemTemplate>
                                                                                                                                            </asp:TemplateField>
                                                                                                                                            <asp:TemplateField HeaderText="Saving Scheme" ItemStyle-Width="110px" ItemStyle-CssClass="CustomerId">
                                                                                                                                                <ItemTemplate>
                                                                                                                                                    <asp:Label ID="lblSaving" Text='<%# Eval("Saving Scheme") %>' runat="server" />
                                                                                                                                                    <asp:TextBox ID="txtSaving" Text='<%# Eval("Saving Scheme") %>' runat="server" Style="display: none" />
                                                                                                                                                </ItemTemplate>
                                                                                                                                            </asp:TemplateField>
                                                                                                                                            <asp:TemplateField HeaderText="Instrument No." ItemStyle-Width="110px" ItemStyle-CssClass="CustomerId">
                                                                                                                                                <ItemTemplate>
                                                                                                                                                    <asp:Label ID="lblINo" Text='<%# Eval("InstrumentNo") %>' runat="server" />
                                                                                                                                                    <asp:TextBox ID="txtINo" Text='<%# Eval("InstrumentNo") %>' runat="server" Style="display: none" />
                                                                                                                                                </ItemTemplate>
                                                                                                                                            </asp:TemplateField>
                                                                                                                                            <asp:TemplateField HeaderText="Instrument Date" ItemStyle-Width="110px" ItemStyle-CssClass="CustomerId">
                                                                                                                                                <ItemTemplate>
                                                                                                                                                    <asp:Label ID="lblInstrmntDate" Text='<%# Eval("Instrument Date") %>' runat="server" />
                                                                                                                                                    <asp:TextBox ID="txtInstrmntDate" Text='<%# Eval("Instrument Date") %>' runat="server"
                                                                                                                                                        Style="display: none" />
                                                                                                                                                </ItemTemplate>
                                                                                                                                            </asp:TemplateField>
                                                                                                                                            <asp:TemplateField HeaderText="Amount" ItemStyle-Width="110px" ItemStyle-CssClass="CustomerId">
                                                                                                                                                <ItemTemplate>
                                                                                                                                                    <asp:Label ID="lblAmount" Text='<%# Eval("Amount") %>' runat="server" />
                                                                                                                                                    <asp:TextBox ID="txtAmount" Text='<%# Eval("Amount") %>' runat="server" Style="display: none" />
                                                                                                                                                </ItemTemplate>
                                                                                                                                            </asp:TemplateField>
                                                                                                                                            <asp:TemplateField HeaderText="Status" ItemStyle-Width="110px" ItemStyle-CssClass="CustomerId">
                                                                                                                                                <ItemTemplate>
                                                                                                                                                    <asp:Label ID="lblStatus" Text='<%# Eval("Status") %>' runat="server" />
                                                                                                                                                </ItemTemplate>
                                                                                                                                            </asp:TemplateField>
                                                                                                                                            <asp:TemplateField HeaderText="Action">
                                                                                                                                                <ItemTemplate>
                                                                                                                                                    <asp:Button ID="btnEdit" runat="server" Text="Edit" OnClick="btnEdit_Click" />
                                                                                                                                                    <asp:Button ID="btnDelete" runat="server" Text="Delete" OnClientClick="return confirm('Are you sure you want to delete the selected record...!');"
                                                                                                                                                        OnClick="btnDelete_Click" />
                                                                                                                                                </ItemTemplate>
                                                                                                                                            </asp:TemplateField>
                                                                                                                                        </Columns>
                                                                                                                                    </asp:GridView>
                                                                                                                                </tr>
                                                                                                                            </tbody>
                                                                                                                            <%--   <%if(Request.QueryString["H"] != "L"){%>
                                                                                                                                    <td width="34" align="center">
                                                                                                                                        Sel
                                                                                                                                    </td>
                                                                                                                                    <%}%>
                                                                                                                                    <td width="71" align="center" width="60">
                                                                                                                                        S.No
                                                                                                                                    </td>
                                                                                                                                    <td width="215" align="center" width="22%">
                                                                                                                                        Saving Scheme
                                                                                                                                    </td>
                                                                                                                                    <td width="89" align="center">
                                                                                                                                        Instrument No
                                                                                                                                    </td>
                                                                                                                                    <td width="170" align="center">
                                                                                                                                        Instrument Date
                                                                                                                                    </td>
                                                                                                                                    <td width="123" align="center">
                                                                                                                                        Amount
                                                                                                                                    </td>
                                                                                                                                    <td width="123" align="center">
                                                                                                                                        Status
                                                                                                                                    </td>
                                                                                                                                </tr>
                                                                                                                                <%
									 StrSql = " select l.lov_value,INStrUMENT_NO,convert(char(10),INStrUMENT_DATE,101),SEC_SAVINGS_AMT,APPROVE_STATUS " & _
										      " from  f16_savings_dtls s with(nolock),lov_details l with(nolock) where sec_type=lov_type and sec_code=lov_code and " & _
										      " CAST(ass_id AS NUMERIC) ='"& intempno &"' and lov_type='REBATESEC80' and employer_type='C' and s.INStrUMENT_NO <> 'PAYSLIP' and FY_CODE = '"&Fyear2&"' and sec_code <>'888'"
										      
									
									if RsShow.State =1 then RsShow.Close 
									RsShow.Open StrSql,ObjConn,1,2
									Slno=1
									do while not RsShow.EOF 
									dblClaimAmt = cdbl(dblClaimAmt)  + cdbl(RsShow("SEC_SAVINGS_AMT"))
                                                                                                                                %>
                                                                                                                                <tr bgcolor="#ffffff">
                                                                                                                                    <%if Request.QueryString("H")<>"L"  then%>
                                                                                                                                    <td align="center" width="34" height="16">
                                                                                                                                        &nbsp;<input type="radio" value="V1" name="R1">
                                                                                                                                    </td>
                                                                                                                                    <%end if%>
                                                                                                                                    <td align="middle" width="71" height="16">
                                                                                                                                        <%= Slno %>
                                                                                                                                    </td>
                                                                                                                                    <td align="middle" width="215" height="16">
                                                                                                                                        <%= RsShow.Fields(0) %>
                                                                                                                                    </td>
                                                                                                                                    <td align="middle" width="89" height="16">
                                                                                                                                        <% = RsShow.Fields(1) %>
                                                                                                                                    </td>
                                                                                                                                    <td align="middle" width="170" height="16">
                                                                                                                                        <% = RsShow.Fields(2) %>
                                                                                                                                    </td>
                                                                                                                                    <td align="middle" width="123" height="16">
                                                                                                                                        <% = RsShow.Fields(3) %>
                                                                                                                                    </td>
                                                                                                                                    <td align="middle" width="123" height="16">
                                                                                                                                        Declared
                                                                                                                                    </td>
                                                                                                                                </tr>
                                                                                                                                <% RsShow.MoveNext 
                                Slno = Slno + 1
                                Loop %>
                                                                                                                                <tr bgcolor="#ffffff">
                                                                                                                                    <%if Request.QueryString("H")<>"L"  then%>
                                                                                                                                    <td align="center" width="34" height="16">
                                                                                                                                        &nbsp;<input type="radio" value="V1" name="R1">
                                                                                                                                    </td>
                                                                                                                                    <%end if%>
                                                                                                                                    <td align="middle" width="71" height="16">
                                                                                                                                        &nbsp;
                                                                                                                                    </td>
                                                                                                                                    <td align="middle" width="215" height="16">
                                                                                                                                        &nbsp;
                                                                                                                                    </td>
                                                                                                                                    <td align="middle" width="89" height="16">
                                                                                                                                        &nbsp;
                                                                                                                                    </td>
                                                                                                                                    <td align="middle" width="170" height="16">
                                                                                                                                        &nbsp;
                                                                                                                                    </td>
                                                                                                                                    <td align="middle" width="123" height="16">
                                                                                                                                        &nbsp;
                                                                                                                                    </td>
                                                                                                                                    <td align="middle" width="123" height="16">
                                                                                                                                        &nbsp;
                                                                                                                                    </td>
                                                                                                                                </tr>
                                                                                                                            </tbody>--%>
                                                                                                                            <tbody>
                                                                                                                                <tr bgcolor="#ffffff">
                                                                                                                                    <td width="855">
                                                                                                                                        <table cellspacing="1" cellpadding="0" width="855" align="right" border="0" bgcolor="#c1c1c1"
                                                                                                                                            id="CONTACT_ENT">
                                                                                                                                            <tbody>
                                                                                                                                                <tr>
                                                                                                                                                    <%--  <%if (queryHStatus)
                                                                                                                                                              { %>--%>
                                                                                                                                                    <td width="34" bgcolor="#ffffff" height="30"></td>
                                                                                                                                                    <td width="73" bgcolor="#ffffff" class="clsbodytext" align="center" valign="middle">
                                                                                                                                                        <input readonly name="txtgnoSlno" id="SrlNO" maxlength="10" size="2" style="border-right: #666666 1px solid; border-top: #666666 1px solid; font-size: 8pt; border-left: #666666 1px solid; color: #010066; border-bottom: #666666 1px solid; font-family: Arial">
                                                                                                                                                    </td>
                                                                                                                                                    <td width="166" class="clsbodytext" bgcolor="#ffffff" align="center" valign="middle">
                                                                                                                                                        <asp:DropDownList ID="ddlSaving" runat="server" Style="border-right: #666666 1px solid; border-top: #666666 1px solid; font-size: 8pt; border-left: #666666 1px solid; color: #010066; border-bottom: #666666 1px solid; font-family: Arial"
                                                                                                                                                            onchange="javascript:fnAlert(this.value);">
                                                                                                                                                        </asp:DropDownList>
                                                                                                                                                    </td>
                                            </center>
                                            <td width="88" class="clsbodytext" bgcolor="#ffffff" align="center" valign="middle">
                                                <p align="left">
                                                    <asp:TextBox ID="txtINo" runat="server" onblur="alphaNumCheck(this,'enter alphanumeric only');"
                                                        Style="border-right: #666666 1px solid; border-top: #666666 1px solid; font-size: 8pt; border-left: #666666 1px solid; color: #010066; border-bottom: #666666 1px solid; font-family: Arial"
                                                        MaxLength="11" size="11" name="txtgamIno" />
                                                </p>
                                            </td>
                                            <center>
                                                <td width="212" colspan="3" bgcolor="#ffffff" align="center">
                                                    <%--<input size="10" onblur="convert_date1(txtgamIdate);WithCurrDate1(txtgamIdate,hdnFYDATE,'Instrument Date');DateComparision(hdnDateVal2,txtgamIdate,2,'L','Financial year','To Date');"
                                                        id="Instrument Date" style="border-right: #666666 1px solid; border-top: #666666 1px solid;
                                                        font-size: 8pt; border-left: #666666 1px solid; color: #010066; border-bottom: #666666 1px solid;
                                                        font-family: Arial" maxlength="11" name="txtgamIdate">&nbsp;<a href="javascript:void(0)"
                                                            onclick="calendar('txtgamIdate');"><img name="calendar1" id="calendar4" border="0"
                                                                alt="Click here for Calendar" src="images/calendar2.gif" lowsrc="images/calendar_over.gif"></a>--%>
                                                    <asp:TextBox ID="InstrumentDate" runat="server" MaxLength="10" CssClass="form-control"
                                                        ToolTip="Please enter 'Instrument Date' in 'mm/dd/yyyy' Format" autocomplete="off"
                                                        OnTextChanged="InstrumentDate_TextChanged" AutoPostBack="True" />
                                                    <cc1:CalendarExtender ID="ceFromDate" runat="server" TargetControlID="InstrumentDate"
                                                        CssClass="cal_Theme1" Format="MM/dd/yyyy">
                                                    </cc1:CalendarExtender>
                                                    <cc1:FilteredTextBoxExtender ID="FilteredTextBoxExtender1" runat="server" FilterType="Custom, Numbers"
                                                        ValidChars="/" TargetControlID="InstrumentDate">
                                                    </cc1:FilteredTextBoxExtender>
                                                </td>
                                                <td width="123" class="clsbodytext" bgcolor="#ffffff" align="center" height="16"
                                                    valign="middle">
                                                    <asp:TextBox ID="txtAmount" runat="server" onblur="Javascript:if(checkDecimal(8,2,this)){fnCheckBAmt(this);}"
                                                        Style="border-right: #666666 1px solid; border-top: #666666 1px solid; font-size: 8pt; border-left: #666666 1px solid; color: #010066; border-bottom: #666666 1px solid; font-family: Arial"
                                                        MaxLength="9" size="10" name="txtgamBillAmt" OnTextChanged="txtAmount_TextChanged" />
                                                </td>
                                                <td width="123" class="clsbodytext" bgcolor="#ffffff" align="center" height="16"
                                                    valign="middle">
                                                    <%-- <select name="txtgamStatus" class="mt">
                                                        <option value="D" style="border-right: #666666 1px solid; border-top: #666666 1px solid;
                                                            font-size: 8pt; border-left: #666666 1px solid; color: #010066; border-bottom: #666666 1px solid;
                                                            font-family: Arial">Declared</option>
                                                    </select>--%>
                                                    <asp:DropDownList ID="ddlDeclared" runat="server">
                                                        <asp:ListItem Text="Declared" Value="D" Selected="True"></asp:ListItem>
                                                    </asp:DropDownList>
                                                </td>
                                                <tr align="center">
                                                    <td colspan="10" align="center">
                                                        <asp:Button ID="btnSave" runat="server" Text="Add" OnClick="btnSave_Click" />
                                                        <asp:Button ID="btnUpdate" runat="server" Text="Update" OnClick="btnUpdate_Click"
                                                            Visible="false" />
                                                        <asp:Button ID="btnClear" runat="server" Text="Clear" OnClick="btnClear_Click" Visible="false" />
                                                    </td>
                                                </tr>
                                </tr>
                                <%--  <%}%>--%>
                            </tbody>
                        </table>
                </td>
            </tr>
        </tbody>
    </table>
    </td></tr>
    <tr>
        <td colspan="7">
            <table width="100%" align="center" bordercolorlight="#000000" cellspacing="0" cellpadding="0"
                bordercolordark="#FFFFFF">
                <tr>
                    <td class="clsbodytext" align="right" width="89%" height="16" colspan="6">
                        <p style="margin-right: 10">
                            <b>&nbsp;&nbsp;Total Rs. bsp;&nbsp;Total Rs. </b>
                    </td>
        </td>
        <td class="clsbodytext" align="right" width="11%" height="16">
            <input type="text" name="txtTotBAmt" value="<%=dblClaimAmt%> " readonly size="9"
                maxlength="10" style="font-size: 8pt; font-family: Arial; color: #010066; border: 1 solid #1851AD"></font>
        </td>
    </tr>
    </table> </td> </tr> </tbody></table></td></tr>
    <tr>
        <td>&nbsp;
        </td>
    </tr>
    </tbody></table></td></tbody></table></td>
    <tr valign="top" align="middle">
        <td colspan="2">&nbsp;
        </td>
        <tbody id="tbody1">
        </tbody>
        <tbody id="tbody2">
            <tr align="middle">
                <td colspan="2">
                    <%--   <%
                        if ((Convert.ToDouble(DTFinYr) == Convert.ToDouble(Fyear2) && strSubmit.Trim() == "Y" && strSaveAccess.Trim() == "Y") || (Convert.ToDouble(DTFinYr) == Convert.ToDouble(Fyear2) && strAdmin.Trim() == "sh" && strSaveAccess.Trim() == "Y"))
                        {%>
                    <a id="lSubmit" name="lSubmit1" onclick="javascript:fnSubmit();return false;" onmouseover="document['fpAnimswapImgFP22'].imgRolln=document['fpAnimswapImgFP22'].src;document['fpAnimswapImgFP22'].src=document['fpAnimswapImgFP22'].lowsrc;"
                        onmouseout="document['fpAnimswapImgFP22'].src=document['fpAnimswapImgFP22'].imgRolln"
                        href="javascript:fnSubmit()" />
                    <img id="fpAnimswapImgFP22" height="18" src="images/b_submit1.gif" width="77" lowsrc="images/b_submit_over1.gif"
                        border="0" name="fpAnimswapImgFP22" dynamicanimation="fpAnimswapImgFP22"></a>
                    <a onclick="return fnClear();" onmouseout="document['fpAnimswapImgFP17'].src=document['fpAnimswapImgFP17'].imgRolln"
                        onmouseover="document['fpAnimswapImgFP17'].imgRolln=document['fpAnimswapImgFP17'].src;document['fpAnimswapImgFP17'].src=document['fpAnimswapImgFP17'].lowsrc;"
                        href="javascript:void(0)">
                        <img border="0" height="18" id="fpAnimswapImgFP17" lowsrc="images/b_reset_over.gif"
                            name="fpAnimswapImgFP17" src="images/b_reset1.gif" width="77" dynamicanimation="fpAnimswapImgFP17"></a>
                    <a onmouseover="document['fpAnimswapImgFP21'].imgRolln=document['fpAnimswapImgFP21'].src;document['fpAnimswapImgFP21'].src=document['fpAnimswapImgFP21'].lowsrc;"
                        onmouseout="document['fpAnimswapImgFP21'].src=document['fpAnimswapImgFP21'].imgRolln"
                        <%if( intempno == Session["UserId"].ToString()){ %> href="body.aspx" target="main"
                        <%}else{%>href="Fn_Monthly_TaxDeductions.asp" <%}%>>
                        <img border="0" src="images/b_cancel1.gif" id="fpAnimswapImgFP21" name="fpAnimswapImgFP21"
                            dynamicanimation="fpAnimswapImgFP21" lowsrc="images/b_cancel_over.gif" width="77"
                            height="18" />
                    </a>
                    <br>
                    <%}%>--%>
                    <asp:Button ID="btnSubmit" runat="server" CssClass="submitClass" Height="21" Width="81"
                        Visible="false" OnClick="btnSubmit_Click" />
                    &nbsp;&nbsp;
                    <asp:Button ID="btnReset" runat="server" CssClass="resetClass" Height="21" Width="81"
                        Visible="false" />
                    &nbsp;&nbsp;
                    <asp:Button ID="btnCanel" runat="server" CssClass="cancelClass" Height="21" Width="81"
                        Visible="false" OnClick="btnCanel_Click" />
                </td>
            </tr>
            <tr align="middle">
                <td colspan="2">&nbsp;
                </td>
            </tr>
            </CENTER>
        </tbody>
        </table></td>
    </tr>
    <%			string strGValue;

        if (strMode == "ADD")
        {
            strGValue = "";
            strGValue = Request.Form["hdnEduDet"].Trim();
        }
        else
        {
            strGValue = "";
            if (Request.Form["hdnEduDet"] != null)
            {
                strGValue = Request.Form["hdnEduDet"].Trim();
            }
            else
            {
                strGValue = "";
            }
        }

    %>
    <input type="hidden" name="hdnDateVal" value="<%=strCurrDate%>" />
    <input type="hidden" name="hdnDateVal2" value="<%=FDate%>" />
    <input type="hidden" name="hdnEduDet" value="<%=strGValue.Trim()%>" />
    <input type="hidden" name="hdngamId" value="<%=dt%>" />
    <input type="hidden" name="hdnPrvClaimAmt" value="<%=dblClaimAmt%>" />
    <input type="hidden" name="hidArrVal" />
    <input type="hidden" name="hdngamId" />
    <input type="hidden" name="hdnMedDet" />
    <input type="hidden" name="hdnPamt" value="<% =Pamt %>" />
    <input type="hidden" runat="server" id="hidSNO" />
    <input type="hidden" runat="server" id="hdInsSNo" />
    <input type="hidden" runat="server" id="hdInsSavScheme" />
    <tr>
        <td valign="top" align="middle" bgcolor="#ffffff">&nbsp;
        </td>
    </tr>
    </table></FORM></td></tr></tbody></table>
    <div style="text-align: right; position: fixed; bottom: 0px; width: 100%; background-color: #666; color: #fff; font-family: arial; font-size: 10pt; padding: 5px">
        &copy; 2016 CYIENT, All rights reserved.&nbsp;&nbsp;
    </div>
</body>
</html>
