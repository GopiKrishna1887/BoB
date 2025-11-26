<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Form16_Section88.aspx.cs"
    Inherits="Leave_Attendance.Form16_Section88" EnableEventValidation="false" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="cc1" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html>
<head runat="server">
    <title>VI-A Details</title>
    <meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1">
    <link href="includes/style.css" type="text/css" rel="stylesheet">

    <script src="includes/Validate_support.js"></script>

    <script src="includes/CommonGrid.js"></script>

    <script src="includes/CommonValidations.js"></script>

    <script language="JavaScript" type="text/JavaScript">


        // for grid validation  based on key values
        // function returns true if  there is  an entry with same  values
        // else returns false

        function fnValidateRWGrid(tbody1, tbody2, strComp1, TRNo, mode) {
            var strComp = new String(strComp1)
            var strCompArr = strComp.split(",")
            var tbody = document.getElementById(tbody2)
            var ctrlArray = new Array()
            var str = new String()
            var evalStr = ""
            var tb = document.getElementById(tbody1)

            if (mode == "e") {
                var Counter = 0;
                var RowNo = 0;
            }

            var tbodyCtrls1 = tbody2
            var colNostr = strComp1
            var tTrNo1 = TRNo
            //tbody1,tbodyCtrls1,colNostr,tTrNo1
            var arrGridValues = fnGetMultiColValues(tbody1, tbodyCtrls1, colNostr, tTrNo1)
            var t = 0;
            var count1 = tbody.getElementsByTagName("INPUT").length;
            var count2 = tbody.getElementsByTagName("SELECT").length;

            var count = count1 + count2;

            for (i = 0; i < count; i++) {
                if (tbody.getElementsByTagName("INPUT")[i]) {
                    str = tbody.getElementsByTagName("INPUT")[i].value
                    str = str.trim()
                    ctrlArray[t] = str
                    t++
                }
                else if (tbody.getElementsByTagName("SELECT")[i]) {
                    str = tbody.getElementsByTagName("SELECT")[i].value
                    str = str.trim()
                    ctrlArray[t] = str
                    t++
                }
            }
            var str1 = new String()
            var str2 = new String()
            var test = false
            RowNo = parseInt(GetGridRow(tbody1), 10) - parseInt(TRNo, 10)
            for (i = 0; i < arrGridValues.length; i++) {
                if (mode == "e" && i == RowNo) {
                    //if(i==parseInt(fnGetNoOfRows(tbody1))-parseInt(1))
                    //test=true
                }
                else {
                    for (t = 0; t < arrGridValues[i].length; t++) {
                        str = ctrlArray[parseInt(strCompArr[t]) - parseInt(2)]
                        str = str.trim()
                        str2 = str2 + str

                        if (t != arrGridValues[i].length - 1)
                            str2 = str2 + "+"

                        str = arrGridValues[i][t]
                        str = str.trim()
                        str1 = str1 + str

                        if (t != arrGridValues[i].length - 1)
                            str1 = str1 + "+"
                    }


                    if (str1 == str2) {
                        test = true
                    }

                    if (test == true)
                        break
                    str1 = ""
                    str2 = ""
                }

            }
            return test
        }


        function fnGetMultiColValues(tbody1, tbodyCtrls1, colNostr, tTrNo1) {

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

            var count3 = count1 + count2;

            for (i = 0; i < count3; i++) {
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

        function fnChargeTM(tbody1, tbody2, Pkeylist, trlno, mode) {
            var strTempID
            strTempID = FrmSection88.hdngamId.value

            if (FrmSection88.txtgamSschema.value == 'Mediclaim Insurance') {
                var intAmt = parseInt(FrmSection88.txtgamBillAmt.value, 10)
                if (intAmt > 10000) {
                    //   alert("Mediclaim Insurance amount cannot exceed 10000")
                    // return
                }
            }

            if (mode == "a") {
                updatemode = ""
                updatemode = GetGridState(tbody1)
                if (updatemode == false || typeof (updatemode) == "undefined") {
                    if (fnBeforeAdd()) {

                        if (fnValidateRWGrid(tbody1, tbody2, Pkeylist, trlno, mode) == false) {
                            if (fnValidateGridElems(tbody2)) {

                                if (fnBeforeAdd()) {
                                    funAdd(tbody1, tbody2, '', '');
                                    fnInitialValue();

                                    alert("Please click on submit button to save the record")


                                }
                            }
                        }
                        else {
                            alert(" Duplicate Entries not allowed. ")
                        }
                    }
                }
                else if (updatemode == true) {

                    alert("A row is in Edit Mode.Cannot add a new Row")

                }
            }
            if (mode == "e") {

                fnBillAmt(tbody1)
                if (fnGetCurrRowNo(tbody1) != -1 && fnGetCurrRowNo(tbody1) != parseInt(fnGetNoOfRows(tbody1)) - parseInt(1)) {
                    updatemode = GetGridState(tbody1)


                    if (updatemode == true) {

                        if (fnValidateRWGrid(tbody1, tbody2, Pkeylist, trlno, mode) == false) {
                            if (fnValidateGridElems(tbody2)) {
                                if (fnBeforeAdd()) {
                                    //fnCalc1();  // Suresh is Added this function for cal of Total 
                                    funDel(tbody1, tbody2, trlno, mode)


                                    alert("Please click on submit button to save the record")


                                }
                            }
                        }
                        else {
                            alert("Duplicate Entries not allowed")
                        }
                    }
                    else {
                        fnDelValues();
                        funDel(tbody1, tbody2, trlno, mode)
                        // set focus to bill number field
                        FrmSection88.txtgnoSlno.focus()
                    }
                }
                else {
                    if (fnGetCurrRowNo(tbody1) == parseInt(fnGetNoOfRows(tbody1)) - parseInt(1)) {
                        alert("Default Row Cannot be Edited")
                        return
                    }
                    alert("Please select  a row to Edit")
                }
            }

            if (mode == "d") {



                if (fnGetCurrRowNo(tbody1) != -1 && fnGetCurrRowNo(tbody1) != parseInt(fnGetNoOfRows(tbody1)) - parseInt(1)) {

                    updatemode = GetGridState(tbody1)
                    if (updatemode == false || typeof (updatemode) == "undefined") {
                        if (confirm("Are you sure you want to delete the selected record")) {
                            fnDelValues();
                            funDel(tbody1, tbody2, trlno, mode)

                            alert("Please click on submit button to save the record")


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
                //alert("Please click on submit button to save the record")
            }

        }



        function fnBeforeAdd() {

            // check if the bill amount exceeded
            var dblAmt = FrmSection88.txtgamBillAmt.value;
            var dblAdjAmt = FrmSection88.txtTotBAmt.value;
            var dblAdpAmt = FrmSection88.hdnPamt.value;
            if (dblAdjAmt == '')
            { dblAdjAmt = 0; }

            var PaySrlArr = new Array();
            var CurSrlNo = 0;
            var payTempStr = new String();
            PaySrlArr = fnGetGridValues('CONTACT_DET', '2');
            var srlNoCtrl = FrmSection88.txtgnoSlno;
            if (PaySrlArr.length == parseInt(0, 10)) {
                payTempStr = PaySrlArr[0]
                if (typeof (payTempStr) != 'undefined')
                    payTempStr = payTempStr.trim()

                if ((typeof (payTempStr) == 'undefined') || (payTempStr.length == 0) || ((payTempStr.length == parseInt(1, 10) && ((payTempStr.charAt[0] == String.fromCharCode(160)) || (payTempStr.charAt[0] == String.fromCharCode(32)))))) {
                    srlNoCtrl.value = 1
                }
                return true;
            }
            else {
                payTempStr = PaySrlArr[PaySrlArr.length - 1][0]
                payTempStr = payTempStr.trim()
                if (!(isNaN(parseInt(srlNoCtrl.value, 10))) && parseInt(srlNoCtrl.value, 10) > parseInt(0, 10)) {
                    srlNoCtrl.value = parseInt(srlNoCtrl.value, 10)
                }
                else {
                    srlNoCtrl.value = parseInt(payTempStr, 10) + parseInt(1, 0)
                }
                return true;
                //}
                return true;
            }
        }

        // function called on adding a row
        function fnInitialValue() {

            var poDetArr = 0('CONTACT_DET', '7')
            var dblAmt = poDetArr[poDetArr.length - 1][0]

            var dblAdjAmt = FrmSection88.txtTotBAmt.value
            if (dblAdjAmt == '')
            { dblAdjAmt = 0; }

            FrmSection88.txtTotBAmt.value = fnRoundAssign(parseFloat(dblAdjAmt) + parseFloat(dblAmt), 2)

        }
        function fnCalc1() {
            var dblAdjAmt = FrmSection88.txtgamBillAmt.value;
            if (dblAdjAmt == '')
            { dblAdjAmt = 0; }

            document.FrmSection88.txtTotBAmt.value = fnRoundAssign(parseFloat(dblAdjAmt) + parseFloat(document.FrmSection88.txtTotBAmt.value), 2)

        }
        // function called on edit and delete a row
        function fnDelValues() {

            var currValue = fnGetKeyValue('CONTACT_DET', 'CONTACT_ENT', 7, 2)
            //var currValue = document.FrmSection88.txtgamBillAmt.value
            //alert("currValue="+currValue)
            var dblAdjAmt = FrmSection88.txtTotBAmt.value

            if (dblAdjAmt == '')
            { dblAdjAmt = 0; }

            FrmSection88.txtTotBAmt.value = fnRoundAssign(parseFloat(parseFloat(dblAdjAmt) - parseFloat(currValue)), 2)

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
            //msg=""+fDate.value+" should be less than or equal to "+d2+"/"+m2+"/"+y2;
            msg = "" + message1 + " ( " + fDate.value + " ) should be less than  Financial year ( " + d2 + "/" + m2 + "/" + y2 + " )";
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
            var HrsArray = fnGetMultiColValues('CONTACT_DET', 'CONTACT_ENT', '7', 2)
            for (HrsArrayLen = 0; HrsArrayLen < HrsArray.length; HrsArrayLen++) {
                totBAmt = parseFloat(totBAmt) + parseFloat(HrsArray[HrsArrayLen][0])
            }
            return totBAmt
        }


        var bool = true;

        function fnCheckBAmt(this1) {
            if (this1.value != '') {
                if (parseFloat(this1.value) == parseFloat(0)) {
                    alert("Bill Amount cannot be zero")
                    FrmSection88.txtgamBillAmt.value = '';
                    FrmSection88.txtgamBillAmt.focus();  //suresh is commient
                    return false;
                }
                else {
                    return true;
                }
            }
            else {
                return false;
            }
        }
        function fnGO() {
            //if (document.FrmSection88.txtgamBNo.value != '' && document.FrmSection88.txtgdmBDt.value != '' && document.FrmSection88.cmbgamRelation.value != '' && document.FrmSection88.txtgamName.value != '' && document.FrmSection88.txtgamBillAmt.value != '')
            //{
            var strupdatemode
            strupdatemode = GetGridState('CONTACT_DET')
            if (strupdatemode == false || typeof (strupdatemode) == "undefined") {
                fnChargeTM('CONTACT_DET', 'CONTACT_ENT', '3,4', 2, 'a');
            }
            else {
                fnChargeTM('CONTACT_DET', 'CONTACT_ENT', '3,4', 2, 'e');
            }
            //}	
        }

        function fnPopulateValues1() {
            var strVert = document.FrmSection88.txtgamSschema.value;

            var k = 1
            var intSelIndex = 0;

            // Here we clear all the items of the Department list box

            document.FrmSection88.txtgamMaxlimit.value = ''

            var ARRlist = document.FrmSection88.hdnList.value.split("~");
            for (i = 1; i < ARRlist.length; i++) {
                var tmp = ARRlist[i].split("|");

                if (tmp[0] == strVert) {
                    //alert(tmp[1])	
                    FrmSection88.txtgamMaxlimit.value = tmp[1];
                    FrmSection88.txtgamIno.focus();
                }
            }

        } // End of function fnPopulateValues


        function fnClear() {
            FrmSection88.txtgamSschema.value = "";
            FrmSection88.txtgamIno.value = "";
            FrmSection88.txtgamIdate.value = "";
            FrmSection88.txtgamMaxlimit.value = "";
            FrmSection88.txtgamBillAmt.value = "";
        }


        function fnGetvalues() {
            FrmSection88.action = "Form16_Section88.aspx?empno=" + document.FrmSection88.txtAid.value
            FrmSection88.submit();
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

            if (t == 'Mediclaim Insurance') {
                //alert("Up to Rs.15000/- either for the employee or his family and additional amount of Rs.15000/-for parents.")
                //alert("For Self, spouse and Children maximum up to 15000.\nTo update dependent parents Mediclaim insurance please call on Payroll Extn 1687.")
                alert("For Self, spouse and Children maximum up to 25000.\nTo update dependent parents Mediclaim insurance please call on Payroll Extn 1687.")

            }

            if (t == 'Mediclaim Insurance(Parents)') {
                alert("To update dependent  parents Mediclaim insurance  please send a mail to  Durga.Gangabathula@cyient.com ( extn 1687) with  parents individual premium amount and age details")
            }

            if (t == 'Interest on Education Loan') {
                alert("To update Interest on Education Loan  please send a mail to Durga.Gangabathula@cyient.com ( extn 1687) with details")
            }

            if (t == 'Physically Handicapped') {
                alert("To update Physically Handicapped  please send a mail to Durga.Gangabathula@cyient.com ( extn 1687) with details")
            }


        }

    </script>

    <meta content="MSHTML 6.00.2800.1528" name="GENERATOR" />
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
    rightmargin="0" language="Javascript1.2" onload="dynAnimation()">

    <script type="text/javascript" language="javascript">

        function fnreset() {
            ///*document.frmMR.txtFromDate.value =""
            //document.frmMR.txtToDate.value =""
            //document.frmMR.cmbPType.value="Select"
            //<%if (Request.QueryString["s"] != "y")
        {%>
         //	document.frmMR.cmbPType1.value="Select"
         //<%}%>
         //*/
     }


        function fnSubmit() {
            if (!bool) return false;

            document.FrmSection88.hdnEduDet.value = fnBuildArray("CONTACT_DET", "CONTACT_ENT", 2)
            document.FrmSection88.hidArrVal.value = fnBuildArray("CONTACT_DET", "CONTACT_ENT", 2)
            document.FrmSection88.target = "_self"
            document.FrmSection88.action = "Form16_Section88.aspx?s=y&empno=<%=intempno%>"
	document.FrmSection88.submit();
}


function fnMaxlimit() {
    <%if (strAdmin != null)
        {
            if (strAdmin.Trim() != "sh")
            { %>
    if (parseFloat(document.FrmSection88.txtgamMaxlimit.value, 10) < parseFloat(document.FrmSection88.txtgamBillAmt.value, 10)) {
        if (document.FrmSection88.Saving.value == "Mediclaim Insurance(Parents)")
            alert("To update Mediclaim Insurance(Parents), please call on Payroll Extn 1687")

        else if (document.FrmSection88.Saving.value == "Interest on Education Loan")
            alert("To update Interest on Education Loan, please call on Payroll Extn 1687")

        else if (document.FrmSection88.Saving.value == "Physically Handicapped")
            alert("To update Physically Handicapped, please call on Payroll Extn 1687")

        else
            alert("Bill amount should not be greater then Max limit ")
        document.FrmSection88.txtgamBillAmt.value = ""
        document.FrmSection88.txtgamBillAmt.focus()
        return
    }
<%}
        else
        {%>


    if (document.FrmSection88.Saving.value == "Interest on Education Loan") {
        if (parseFloat("250000") < parseFloat(document.FrmSection88.txtgamBillAmt.value, 10)) {
            alert("For Interest on Education Loan, Bill amount should not be greater then Max limit (250000 for admin) ")
            document.FrmSection88.txtgamBillAmt.value = ""
            document.FrmSection88.txtgamBillAmt.focus()
            return
        }
    }

        //	//////// Medical 09/04/2012 start
        //    else if (document.FrmSection88.Saving.value=="Mediclaim Insurance")
        //////// Medical 09/04/2013 start
    else if (document.FrmSection88.Saving.value == "Mediclaim Insurance(Self, Spouse and children)") {
        if (parseFloat("25000") < parseFloat(document.FrmSection88.txtgamBillAmt.value, 10)) //Added 08/04/15
        {
            alert("For Mediclaim Insurance(Self, Spouse and children), Bill amount should not be greater then Max limit (25000 for admin) ")
            document.FrmSection88.txtgamBillAmt.value = ""
            document.FrmSection88.txtgamBillAmt.focus()
            return
        }
    }
        //////// Medical 09/04/2012 End

        //// Medical 09/04/2013 start
    else if (document.FrmSection88.Saving.value == "Mediclaim Insurance(Parents)") {

        if (parseFloat("30000") < parseFloat(document.FrmSection88.txtgamBillAmt.value, 10)) //Added 08/04/15
        {
            alert("For Mediclaim Insurance(Parents), Bill amount should not be greater then Max limit (30000 for admin) ")
            document.FrmSection88.txtgamBillAmt.value = ""
            document.FrmSection88.txtgamBillAmt.focus()
            return
        }

    }
        //////// Medical 09/04/2012 End

        //Physical Handicapped start 08/04/14 starts

    else if (document.FrmSection88.Saving.value == "Physically Handicapped") {

        //if ( parseFloat("50000") < parseFloat(document.FrmSection88.txtgamBillAmt.value,10) ) //Added 23/feb/2013
        if (parseFloat("75000") < parseFloat(document.FrmSection88.txtgamBillAmt.value, 10)) //Added 23/feb/2013
        {
            alert("For Physically Handicapped, Bill amount should not be greater then Max limit (75000 for admin) ")
            document.FrmSection88.txtgamBillAmt.value = ""
            document.FrmSection88.txtgamBillAmt.focus()
            return
        }

    }

        //Physical Handicapped start 08/04/14 end

    else {
        if (parseFloat(document.FrmSection88.txtgamMaxlimit.value, 10) < parseFloat(document.FrmSection88.txtgamBillAmt.value, 10)) {

            alert("Bill amount should not be greater then Max limit ")
            document.FrmSection88.txtgamBillAmt.value = ""
            document.FrmSection88.txtgamBillAmt.focus()
            return
        }
    }

<%}
        }%>

    return
}



function fnBillAmt(tbody1) {
    var strarr = fnGetMultiColValues('CONTACT_DET', 'CONTACT_ENT', '3', 2)
    var bamtarr = fnGetMultiColValues('CONTACT_DET', 'CONTACT_ENT', '7', 2)
    var tAmt = 0
    var tPamt = 0

    //var radioSelected1 = document.FrmSection88.R2.length  
    var radioSelected = fnGetCurrRowNo(tbody1)


    if (radioSelected == -1) {
        radioSelected = 1
    }

    if (document.FrmSection88.txtgamSschema.value == "Dependent Handicaped")
        tPamt = document.FrmSection88.hdepH.value
    if (document.FrmSection88.txtgamSschema.value == "Donations")
        tPamt = document.FrmSection88.hdon.value
    if (document.FrmSection88.txtgamSschema.value == "Education Loan")
        tPamt = document.FrmSection88.hedu.value
    if (document.FrmSection88.txtgamSschema.value == "Medical Treatment Expns")
        tPamt = document.FrmSection88.hMte.value
    if (document.FrmSection88.txtgamSschema.value == "Mediclaim Insurance")
        tPamt = 0//document.FrmSection88.hmi.value
    if (document.FrmSection88.txtgamSschema.value == "Physically Handicapped")
        tPamt = document.FrmSection88.hph.value

    for (var i = 0 ; i < strarr.length ; i++) {

        if (strarr[i] == document.FrmSection88.txtgamSschema.value) {
            if (document.FrmSection88.R2[i].checked != true) {
                tAmt = parseFloat(tAmt) + parseFloat(bamtarr[i])
                //alert(tAmt)
            }
        }
        //alert(tAmt)

    }

    tAmt = parseFloat(tAmt) + parseFloat(document.FrmSection88.txtgamBillAmt.value) + parseFloat(tPamt)


            <%if (strAdmin != null)
        {
            if (strAdmin.Trim() != "sh")
            { %>
            if (document.FrmSection88.txtgamMaxlimit.value < tAmt) {
                if (document.FrmSection88.Saving.value == "Mediclaim Insurance(Parents)")
                    alert("To update Mediclaim Insurance(Parents), please call on Payroll Extn 1687")

                else if (document.FrmSection88.Saving.value == "Interest on Education Loan")
                    alert("To update Interest on Education Loan, please call on Payroll Extn 1687")

                else if (document.FrmSection88.Saving.value == "Physically Handicapped")
                    alert("To update Physically Handicapped, please call on Payroll Extn 1687")

                else
                    alert("Bill amount should not be greater then Max limit")

                document.FrmSection88.txtgamBillAmt.value = ""
                document.FrmSection88.txtgamBillAmt.focus()
                return
            }
            <%}
        else
        {%>

            if (document.FrmSection88.Saving.value == "Interest on Education Loan") {
                //if ( parseFloat("200000") < tAmt ) 
                if (parseFloat("250000") < tAmt) {
                    //alert("Bill amount should not be greater then Max limit ")
                    ////alert("For Interest on Education Loan, Bill amount should not be greater then Max limit (200000 for admin)")
                    alert("For Interest on Education Loan, Bill amount should not be greater then Max limit (250000 for admin)")
                    document.FrmSection88.txtgamBillAmt.value = ""
                    document.FrmSection88.txtgamBillAmt.focus()
                    return
                }

            }

                //	//Medical ins 09/04/2012 starts
                //	
                //	else if (document.FrmSection88.Saving.value=="Mediclaim Insurance")
                //	//Medical ins 09/04/2012 starts

            else if (document.FrmSection88.Saving.value == "Mediclaim Insurance(Self, Spouse and children)") {

                ////if ( parseFloat("30000") < tAmt ) 
                ////if ( parseFloat("35000") < tAmt ) //Added 22/Feb/2013
                //if ( parseFloat("15000") < tAmt ) //Added 22/Feb/2013
                if (parseFloat("25000") < tAmt) //Added 08/04/15
                {
                    alert("For Mediclaim Insurance(Self, Spouse and children), Bill amount should not be greater then Max limit (25000 for admin)")
                    document.FrmSection88.txtgamBillAmt.value = ""
                    document.FrmSection88.txtgamBillAmt.focus()
                    return
                }

            }
                //Medical ins 09/04/2012 ending

                //Medical ins 09/04/2013 starts

            else if (document.FrmSection88.Saving.value == "Mediclaim Insurance(Parents)") {

                ////if ( parseFloat("30000") < tAmt ) 
                ////if ( parseFloat("35000") < tAmt ) //Added 22/Feb/2013
                //if ( parseFloat("20000") < tAmt ) //Added 22/Feb/2013
                if (parseFloat("30000") < tAmt) //08/04/15
                {
                    alert("For Mediclaim Insurance(Parents), Bill amount should not be greater then Max limit (30000 for admin)")
                    document.FrmSection88.txtgamBillAmt.value = ""
                    document.FrmSection88.txtgamBillAmt.focus()
                    return
                }

            }
                //Medical ins 09/04/2013 ending


                //Physical Handicapped start 08/04/14 starts

            else if (document.FrmSection88.Saving.value == "Physically Handicapped") {

                //if ( parseFloat("50000") < tAmt ) //Added 23/feb/2013
                if (parseFloat("75000") < tAmt) //Added 23/feb/2013
                {
                    alert("For Physically Handicapped, Bill amount should not be greater then Max limit (75000 for admin) ")
                    document.FrmSection88.txtgamBillAmt.value = ""
                    document.FrmSection88.txtgamBillAmt.focus()
                    return
                }

            }

                //Physical Handicapped start 08/04/14 end


            else {
                if (document.FrmSection88.txtgamMaxlimit.value < tAmt) {
                    alert("Bill amount should not be greater then Max limit")
                    document.FrmSection88.txtgamBillAmt.value = ""
                    document.FrmSection88.txtgamBillAmt.focus()
                    return
                }
            }

            <%}
        } %>

            return false
        }

    </script>

    <table cellspacing="0" cellpadding="0" width="100%" border="0">
        <tbody>
            <tr>
                <td valign="top" width="100%">
                    <form name="FrmSection88" id="FrmSection88" runat="server">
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
                                                    <input type="HIDDEN" value="<%=strAdmin%>" name="hdnAdmin" />
                                                    <input type="hidden" value="<%=FyDate%>" name="hdnFYDATE" />
                                                    <td width="22%" height="40" style="color: #fff; font-size: 14pt; font-family: arial">&nbsp;&nbsp;&nbsp;Section 88 Details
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
                                                            <strong>DOJ:</strong>
                                                        </td>
                                                        <td class="dd" align="left" width="200" style="font-size: 10pt">
                                                            <%=Doj%>
                                                        </td>
                                                        <td align="right">
                                                            <strong>Financial Year: </strong>
                                                        </td>
                                                        <td align="left">
                                                            <asp:DropDownList ID="ddlFinacialYear" runat="server" OnSelectedIndexChanged="ddlFinacialYear_SelectedIndexChanged"
                                                                AutoPostBack="true">
                                                            </asp:DropDownList>
                                                            <%--  <select name="Year" onchange="fnGetvalues();" style="color: Blue; font-family: Verdana;
                                                            font-size: 8pt">
                                                            <% 
                            
                            
                            StrSql ="SELECT DISTINCT '20'+substring(m_fin_year,3,2) as M_TO_DATE,M_Fin_year FROM F16_FIN_YEAR with(nolock) WHERE year(m_to_date)>2009"
                            objrs7.Open strsql,objConn,3,3
                            if(not objrs7.EOF  or objrs7.BOF) then 
                               DO WHILE NOT objrs7.EOF 
                               if(trim(Request.Form("Year"))<>"" or trim(Request.QueryString("Year")) <>""  )then                       
                                                            %>
                                                            <option value="<%=cdbl(objrs7("M_TO_DATE"))%>" <%if(trim(objrs7("M_TO_DATE")) = trim(Request.Form("Year")) or trim(objrs7("M_TO_DATE")) = trim(Request.QueryString("Year")))then%>selected<%end if%>>
                                                                <%=(cdbl(objrs7("M_TO_DATE"))-1)%>-<%=objrs7("M_TO_DATE")%></option>
                                                            <%else%>
                                                            <option value="<%=cdbl(objrs7("M_TO_DATE"))%>" <%if(trim(objrs7("M_TO_DATE")) =Fyear2)then%>selected<%end if%>>
                                                                <%=(cdbl(objrs7("M_TO_DATE"))-1)%>-<%=objrs7("M_TO_DATE")%></option>
                                                            <%     end if
                            objrs7.MoveNext 
                        loop
                       end if 
                     objrs7.Close 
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
                                                        <strong><span style="letter-spacing: 1pt">&nbsp;&nbsp;Section 80 </span></strong>
                                                    </td>
                                                    <td align="right" width="50%" bgcolor="#889da4" height="25">
                                                        <a title="Help" href="##" onclick="javascript:openWindow('documents/F16Manual.pdf')">
                                                            <img border="0" src="images_new/help_icon-min.png" id="Img1" name="fpAnimswapImgFP14"
                                                                dynamicanimation="fpAnimswapImgFP14" lowsrc="images/b_help_over.gif"></a>
                                                    </td>
                                                </tr>
                                                <%--  <tr align="middle">
                                                    <td width="100%" colspan="2" height="1" class="mtt">
                                                        <%--  <%if Request.QueryString("s") = "y" then %>
                                                        <%Response.Write "<strong><font color = green> Record Saved</font></strong>"%><%end if%>
                                                        <asp:Label ID="lblRecordStatus" runat="server" Visible="False" Font-Bold="True" ForeColor="Green"></asp:Label>
                                                    </td>
                                                </tr>--%>
                                                <tr align="left" valign="top">
                                                    <td colspan="2" class="mtt" height="30" valign="middle">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                                                        <%if (strAdmin == "sh")
                                                            { %>
                                                        <strong>Associate ID :</strong> &nbsp;&nbsp;&nbsp;&nbsp;<a class="hl"><strong><%=intempno%></strong></a>
                                                        &nbsp;&nbsp;&nbsp;&nbsp;<strong>Name :</strong> &nbsp;&nbsp;&nbsp;&nbsp;<a class="hl"><strong>
                                                            <%=strName%></a><strong><a class="mtt">&nbsp;&nbsp;PanNo:&nbsp;&nbsp;</a><a class="hl"><strong><%=strFpanno%></a></strong></a><a
                                                                class="mtt">&nbsp;&nbsp;<strong>Period From :&nbsp;&nbsp;<a class="hl" style="font-size: 10pt"><strong>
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
                                                <tr align="center" valign="top">
                                                    <td colspan="2">
                                                        <table width="96%" border="0" cellspacing="0" cellpadding="0">
                                                            <%--  <%if (queryHStatus)
                                                              {%>--%>
                                                            <tr>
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
                                                                                        <img src="images/new_sal_but1.gif" name="Image19" width="66" height="23" border="0" /></a>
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
                                                                                    { %><td width="166">
                                                                                      <a href="Form16_PrevEmpDetails.aspx?empno=<%=decodeEmp%>&Admin=<%=strAdmin%>&Year=<%=strSYear%>"
                                                                                          onmouseout="MM_swapImgRestore()" onmouseover="MM_swapImage('Image20','','images/new_pre_but2.gif',1)">
                                                                                          <img src="images/new_pre_but1.gif" name="Image20" width="166" height="23" border="0" /></a>
                                                                                  </td>
                                                                                <%}%>
                                                                                <%if (strForm16 == false)
                                                                                    { %><td width="146">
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
                                                                                <td width="87">
                                                                                    <a href="Form16_Section80.aspx?empno=<%=decodeEmp%>&Admin=<%=strAdmin%>&Year=<%=strSYear%>"
                                                                                        onmouseout="MM_swapImgRestore()" onmouseover="MM_swapImage('Image17','','images/new_sec80_but2.gif',1)">
                                                                                        <img src="images/new_sec80_but1.gif" name="Image17" width="87" height="23" border="0" /></a>
                                                                                </td>
                                                                                <td width="87">
                                                                                    <img src="images/new_sec88_but2.gif" width="87" height="23">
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
                                                                                <td width="66" hight="1" bgcolor="#84B0C7"></td>
                                                                                <td width="147" hight="1" bgcolor="#84B0C7"></td>
                                                                                <%if (BlnFlg7 == false)
                                                                                    {%><td width="166" height="1" bgcolor="#84B0C7"></td>
                                                                                <%}%>
                                                                                <%if (strForm16 == false)
                                                                                    {%><td width="146" height="1" bgcolor="#84B0C7"></td>
                                                                                <%}%>
                                                                                <td width="100" height="1" bgcolor="#84B0C7"></td>
                                                                                <td width="87" height="1" bgcolor="#84B0C7"></td>
                                                                                <td width="87" height="1"></td>
                                                                                <td width="87" height="1" bgcolor="#84B0C7"></td>
                                                                                <td width="87" height="1" bgcolor="#84B0C7"></td>
                                                                                <td width="146" height="1" bgcolor="#84B0C7"></td>
                                                                            </tr>
                                                                        </table>
                                                                </td>
                                                            </tr>
                                                            <%Response.Write("<tr class =mtt align =center height = 25 valign = 'bottom'><td><font color = 'red'> " + strMsg + "</font></td></tr>");%>
                                                            <%--  <%}%>--%>
                                                            <tr>
                                                                <td height="10"></td>
                                                            </tr>
                                                            <td valign="top" align="left">
                                                                <table class="mtt" cellspacing="0" cellpadding="5" width="100%" border="0">
                                                                    <tbody>
                                                                        <tr>
                                                                            <td align="left" width="100%" bgcolor="#f4f4f4" style="border-left: 1px solid #CCCCCC; border-right: 1px solid #CCCCCC; border-top: 1px solid #CCCCCC">
                                                                                <strong>Mediclaim Premium Details</strong>
                                                                            </td>
                                                                        </tr>
                                                                        <tr>
                                                                            <td valign="top" align="center" style="border: 1px solid #c1c1c1">
                                                                                <table class="mtt" cellspacing="0" cellpadding="5" width="95%" border="0">
                                                                                    <tbody>
                                                                                        <tr>
                                                                                            <td align="right" height="10"></td>
                                                                                        </tr>
                                                                                        <tr>
                                                                                            <td valign="top" align="left">
                                                                                                <asp:GridView ID="gvSection88" runat="server" class="mtt" CellSpacing="1" CellPadding="5"
                                                                                                    Width="100%" border="0" BorderWidth="0" OnRowDataBound="gvSection88_RowDataBound" 
                                                                                                    bgcolor="#c1c1c1">
                                                                                                </asp:GridView>
                                                                                                <%--<table class="mtt" cellspacing="1" cellpadding="5" width="100%" bgcolor="#c1c1c1"
                                                                                                    border="0">
                                                                                                    <tbody>
                                                                                                        <tr align="middle" bgcolor="#e1e1e1">
                                                                                                            <%if Request.QueryString("H")<>"L"  then%>
                                                                                                            <td width="4%">
                                                                                                                Sel
                                                                                                            </td>
                                                                                                            <%end if%>
                                                                                                            <td width="8%">
                                                                                                                S.No
                                                                                                            </td>
                                                                                                            <td width="19%">
                                                                                                                Saving Scheme
                                                                                                            </td>
                                                                                                            <td width="13%">
                                                                                                                Instrument No.
                                                                                                            </td>
                                                                                                            <td width="18%">
                                                                                                                Instrument Date
                                                                                                            </td>
                                                                                                            <td width="12%">
                                                                                                                Maximum Limit
                                                                                                            </td>
                                                                                                            <td width="13%">
                                                                                                                Amount
                                                                                                            </td>
                                                                                                            <td width="13%">
                                                                                                                Status
                                                                                                            </td>
                                                                                                        </tr>
                                                                                                        <%  Dim Slno
									dim intMedical
                                
								
                                				
                                				
									StrSql = "select l.lov_value,'PAYSLIP',convert(char(10),getDate(),103) as Cdate  ,FIELD2_VALUE,sum(pay_earn_ded_amt) as pay_earn_ded_amt from f16_mon_trans m with(nolock) ,lov_details l with(nolock) " & _
											 " where m.pay_code=l.field1_value and CAST(m.ass_id AS NUMERIC)='"& intempno &"'  and lov_type='SAVSCH"&Fyear2&"'  and " & _
											 " not (lov_type='SAVSCH2011' and field1_value='D14' and ((fy_code='2012') or (p_month='06' and p_year='2010') or (p_month='01' and p_year='2011') ))  and " & _
											 " not (lov_type='SAVSCH2012' and field1_value='D14' and fy_code='2012') and " & _
											 " not (lov_type='SAVSCH2013' and field1_value='D14' and fy_code='2013') and " & _
											 "  lov_code in ('80D','80G') and " & _
											 " P_year+p_month >= '"& trim(fyear)&"'  and P_year+p_month <= '"& trim(tyear)&"' group by l.lov_value ,L.FIELD2_VALUE " 
                                                 
											  if (intempno=3 or  intempno=5 or intempno=15 or intempno=34 or intempno=35 or intempno=36 or intempno=70 or intempno=80 or intempno=81 or intempno=83 or intempno=104 or intempno=105 or intempno=125 or intempno=137 or intempno=140 or intempno=179 or intempno=229 or intempno=246 or intempno=874 or intempno=2360 or intempno=2748) then
    											 StrSql =StrSql+ "union select l.lov_value,'PAYSLIP',convert(char(10),getDate(),103) as Cdate  ,FIELD2_VALUE,isnull(sum(pay_earn_ded_amt),0) as pay_earn_ded_amt from f16_mon_trans m with(nolock) ,lov_details l with(nolock) " & _
                                                " where  m.pay_code=l.field1_value and CAST(m.ass_id AS NUMERIC)='"& intempno &"'  and lov_type='SAVSCH"&Fyear2&"'  and " & _
                                                "  lov_type='SAVSCH2012' and field1_value='D14' and fy_code='2012'  " & _
                                                " and P_year+p_month = '201111'  and  CAST(m.ass_id AS NUMERIC) in  " & _
                                                " (3,5,15,34,35,36,70,80,81,83,104,105,125,137,140,179,229,246,874,2360,2748) " & _
                                                " group by l.lov_value ,L.FIELD2_VALUE  " 
                                            end if
                                            if (intempno=1599) then
                                                StrSql =StrSql+ "union select l.lov_value,'PAYSLIP',convert(char(10),getDate(),103) as Cdate  ,FIELD2_VALUE,sum(pay_earn_ded_amt) as pay_earn_ded_amt from F16_OTHER_DONATIONS m with(nolock) ,lov_details l with(nolock) " & _
											    " where  m.pay_code=l.field1_value and CAST(m.ass_id AS NUMERIC)='"& intempno &"'  and lov_type='SAVSCH"&Fyear2&"'  and " & _
											    "  not (lov_type='SAVSCH2011' and field1_value='D14' and ((fy_code='2012') or (p_month='06' and p_year='2010') or (p_month='01' and p_year='2011') ))  and " & _
											    " P_year+p_month >= '2012'  and P_year+p_month <= '"& trim(tyear)&"' group by l.lov_value ,L.FIELD2_VALUE "
                                            end if
											 
								
									
									RsShow.Open StrSql,ObjConn,1,2
									
									
									Slno=1
								do while not RsShow.EOF 											 
								
							
								if RsShow("lov_value") =  "Mediclaim Insurance" then
									intMedical = RsShow("pay_earn_ded_amt")
								end if

                                                                                                        %>
                                                                                                        <tr align="middle" bgcolor="#ffffff">
                                                                                                            <%if Request.QueryString("H")<>"L"  then%>
                                                                                                            <td width="4%">
                                                                                                                <input type="radio" name="r1" id="r1">
                                                                                                            </td>
                                                                                                            <%end if%>
                                                                                                            <td width="8%">
                                                                                                                <%= Slno %>
                                                                                                            </td>
                                                                                                            <td width="19%">
                                                                                                                <%= RsShow.Fields(0) %>
                                                                                                            </td>
                                                                                                            <td width="13%">
                                                                                                                <% = RsShow.Fields(1) %>
                                                                                                            </td>
                                                                                                            <td width="18%">
                                                                                                                <% = RsShow.Fields(2) %>
                                                                                                            </td>
                                                                                                            <td width="12%">
                                                                                                                <% = RsShow.Fields(3)%>
                                                                                                            </td>
                                                                                                            <td width="13%">
                                                                                                                <% = round(RsShow.Fields(4),0) %>
                                                                                                            </td>
                                                                                                            <td width="13%">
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
		
										
										StrSql ="SELECT LOV_TYPE,LOV_CODE FROM LOV_DETAILS with(nolock) WHERE lov_type='SAVSCH"&Fyear2&"' and loV_value = '"& RsShow.Fields(0) &"' "
										    
										if Rs.State =1 then Rs.Close 
										Rs.Open StrSql ,objConn,1,2
		
										if not( rs.EOF and rs.BOF ) then
											iType = Rs.Fields(0)
											icode = rs.Fields(1)
									    else
									    
									    StrSql  = " INSERT INTO f16_savings_dtls(ASS_ID,FY_CODE,EMPLOYER_TYPE,SEC_TYPE,SEC_CODE,INSTRUMENT_NO,INSTRUMENT_DATE,SEC_SAVINGS_AMT,APPROVE_STATUS,CREATED_USERID,CREATE_DATE,ACTIVE) " & _
									     " VALUES('"& intempno &"','"& trim(fn_year)&"','C','"& trim(itype) &"','"& TRIM(ICODE) &"','"& RsShow.Fields(1) &"','"& formatDateTime(RsShow.Fields(2),vbShortDate) &"',"& RsShow.Fields(4) &",'D',"& CreateUser &",getdate(),'Y' ) "
										
										ObjConn.Execute  strsql
                                		end if
                                	Slno = Slno + 1
								    RsShow.MoveNext 
								    
                                Loop
                                
                             
                                                                                                        %>
                                                                                                        <tr align="middle" bgcolor="#ffffff">
                                                                                                            <%if Request.QueryString("H")<>"L"  then%>
                                                                                                            <td>
                                                                                                                &nbsp;
                                                                                                            </td>
                                                                                                            <%end if%>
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
                                                                                                            <td>
                                                                                                                &nbsp;
                                                                                                            </td>
                                                                                                        </tr>
                                                                                                    </tbody>
                                                                                                </table>--%>
                                                                                            </td>
                                                                                        </tr>
                                                                                        <tr>
                                                                                            <td>&nbsp;
                                                                                            </td>
                                                                                        </tr>
                                                                                    </tbody>
                                                                                </table>
                                                                            </td>
                                                                        </tr>
                                                                        <tr>
                                                                            <td height="20"></td>
                                                                        </tr>
                                                                        <td valign="top" align="left">
                                                                            <%    if (Doj == null || Doj == "")
                                                                                {
                                                                                    Doj = ViewState["Doj"].ToString();
                                                                                }

                                                                                if (DateTime.ParseExact(Doj, "dd/MM/yyyy", null) >= DateTime.ParseExact(FDate, "dd/MM/yyyy", null) && DateTime.ParseExact(Doj, "dd/MM/yyyy", null) <= DateTime.ParseExact(Tdate, "dd/MM/yyyy", null))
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
                                                                                                Width="95%" BorderWidth="0" OnRowDataBound="gvPrevAssDtls_RowDataBound">
                                                                                            </asp:GridView>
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
                                                                                                                            <%if Request.QueryString("H")<>"L"  then%>
                                                                                                                            <td width="4%">
                                                                                                                                Sel
                                                                                                                            </td>
                                                                                                                            <%end if%>
                                                                                                                            <td width="8%">
                                                                                                                                S.No
                                                                                                                            </td>
                                                                                                                            <td width="19%">
                                                                                                                                Saving Scheme
                                                                                                                            </td>
                                                                                                                            <td width="13%">
                                                                                                                                Instrument No.
                                                                                                                            </td>
                                                                                                                            <td width="18%">
                                                                                                                                Instrument Date
                                                                                                                            </td>
                                                                                                                            <td width="12%">
                                                                                                                                Maximum Limit
                                                                                                                            </td>
                                                                                                                            <td width="13%">
                                                                                                                                Amount
                                                                                                                            </td>
                                                                                                                            <td width="13%">
                                                                                                                                Status
                                                                                                                            </td>
                                                                                                                        </tr>
                                                                                                                        <%  
								
								 StrSql = " select l.lov_value,INSTRUMENT_NO,convert(char(10),INSTRUMENT_DATE,101),L.FIELD2_VALUE,SEC_SAVINGS_AMT,APPROVE_STATUS " & _
										  " from  f16_savings_dtls s with(nolock),lov_details l with(nolock) where sec_type=lov_type and sec_code=lov_code and " & _
										  " CAST(ass_id AS NUMERIC) ='"& intempno &"' and lov_type='SAVSCH"&Fyear2&"' and employer_type='P'and fy_code ='"& fn_year &"'  "
								    
									if RsShow.State =1 then RsShow.Close 
									RsShow.Open StrSql,ObjConn,1,2
									Slno=1
								do while not RsShow.EOF 											 
                                                                                                                        %>
                                                                                                                        <tr align="middle" bgcolor="#ffffff">
                                                                                                                            <%if Request.QueryString("H")<>"L"  then%>
                                                                                                                            <td width="4%">
                                                                                                                                <input type="radio" name="r1" id="Radio1">
                                                                                                                            </td>
                                                                                                                            <%end if%>
                                                                                                                            <td width="8%">
                                                                                                                                <% = Slno %>
                                                                                                                            </td>
                                                                                                                            <td width="19%">
                                                                                                                                <% = RsShow.Fields(0) %>
                                                                                                                            </td>
                                                                                                                            <td width="13%">
                                                                                                                                <% = RsShow.Fields(1) %>
                                                                                                                            </td>
                                                                                                                            <td width="18%">
                                                                                                                                <% = RsShow.Fields(2) %>
                                                                                                                            </td>
                                                                                                                            <td width="12%">
                                                                                                                                <% = RsShow.Fields(3) %>
                                                                                                                            </td>
                                                                                                                            <td width="13%">
                                                                                                                                <% = RsShow.Fields(4) %>
                                                                                                                            </td>
                                                                                                                            <td width="13%">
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
                                                                                                                            <%if Request.QueryString("H")<>"L"  then%>
                                                                                                                            <td>
                                                                                                                                &nbsp;
                                                                                                                            </td>
                                                                                                                            <%end if%>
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
                                                                                    </tr>
                                                                                    <tr>
                                                                                        <td bgcolor="#cccccc" height="1"></td>
                                                                                    </tr>
                                                                                    <tr>
                                                                                        <td style="border-right: #cccccc 1px solid; border-left: #cccccc 1px solid" bgcolor="#f4f4f4">
                                                                                            <strong>Deductions under VI-A Others </strong>
                                                                                        </td>
                                                                                    </tr>
                                                                                    <tr>
                                                                                        <td style="border-right: #cccccc 1px solid; border-top: #cccccc 1px solid; border-left: #cccccc 1px solid; border-bottom: #cccccc 1px solid"
                                                                                            valign="top" align="middle">
                                                                                            <table class="mtt" cellspacing="0" cellpadding="0" width="95%" border="0">
                                                                                                <tbody>
                                                                                                    <tr>
                                                                                                        <td align="right" height="25">
                                                                                                            <table cellspacing="1" class="mtt" cellpadding="0" width="100%" border="0" bgcolor="#c1c1c1">
                                                                                                                <tbody id="CONTACT_DET">
                                                                                                                    <%-- <%if (queryHStatus)
                                                                                                                          {%>--%>
                                                                                                                    <%-- <tr bgcolor="#ffffff">
                                                                                                                        <td class="clsiconbg" align="right" width="95%" height="30" valign="middle">
                                                                                                                            <!--  <A onmouseover="document['fpAnimswapImgFP6'].imgRolln=document['fpAnimswapImgFP6'].src;document['fpAnimswapImgFP6'].src=document['fpAnimswapImgFP6'].lowsrc;" onclick="javascript:fnChargeTM('CONTACT_DET','CONTACT_ENT','3,4',2,'a');" onmouseout="document['fpAnimswapImgFP6'].src=document['fpAnimswapImgFP6'].imgRolln" href="javascript:void(0)"><IMG id=fpAnimswapImgFP6  alt=Add  src="imagesF16/new_add_but1.gif" lowsrc=imagesF16/new_add_but2.gif border=0 name=fpAnimswapImgFP6   dynamicanimation="fpAnimswapImgFP6"></A> -->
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
                                                                                                                        </td>
                                                                                                                    </tr>--%>
                                                                                                                    <%-- <%}%>--%>
                                                                                                                    <tr align="middle" bgcolor="#e4e4e4" height="20">
                                                                                                                        <asp:GridView ID="gvDeductions" runat="server" class="mtt" CellSpacing="0" bgcolor="#c1c1c1"
                                                                                                                            CellPadding="0" Width="100%" BorderWidth="0" OnRowDataBound="gvDeductions_RowDataBound"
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
                                                                                                                                <asp:TemplateField HeaderText="Maximum Limit" ItemStyle-Width="110px" ItemStyle-CssClass="CustomerId">
                                                                                                                                    <ItemTemplate>
                                                                                                                                        <asp:Label ID="lblMaxLimit" Text='<%# Eval("Maximum Limit") %>' runat="server" />
                                                                                                                                        <asp:TextBox ID="txtMaxLimit" Text='<%# Eval("Maximum Limit") %>' runat="server"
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
                                                                                                                <tbody id="CONTACT_ENT">
                                                                                                                    <%--  <%end if%>--%>
                                                                                                                    <%--  <%if (queryHStatus)
                                                                                                                          {%>--%>
                                                                                                                    <tr bgcolor="#ffffff">
                                                                                                                        <td colspan="8">
                                                                                                                            <table cellspacing="1" cellpadding="0" width="100%" align="center" border="0" bgcolor="#c1c1c1">
                                                                                                                                <tbody>
                                                                                                                                    <tr>
                                                                                                                                        <td width="4%" bgcolor="#ffffff" height="30"></td>
                                                                                                                                        <td width="7%" bgcolor="#ffffff" class="clsbodytext" align="center" valign="middle">
                                                                                                                                            <input readonly name="txtgnoSlno" id="SrlNO" maxlength="10" size="2" style="border-right: #666666 1px solid; border-top: #666666 1px solid; font-size: 8pt; border-left: #666666 1px solid; color: #010066; border-bottom: #666666 1px solid; font-family: Arial" />
                                                                                                                                        </td>
                                                                                                                                        <td width="18%" class="clsbodytext" bgcolor="#ffffff" align="center" valign="middle">
                                                                                                                                            <%--   <select id="Saving" onblur="javascript:fnPopulateValues1();" style="border-right: #666666 1px solid;
                                                                                                                                                border-top: #666666 1px solid; font-size: 8pt; border-left: #666666 1px solid;
                                                                                                                                                color: #010066; border-bottom: #666666 1px solid; font-family: Arial" name="txtgamSschema"
                                                                                                                                                onchange="javascript:fnAlert(this.value);">
                                                                                                                                                <option value="Select" selected>Select</option>
                                                                                                                                                <%=strVertXML%>
                                                                                                                                            </select>--%>
                                                                                                                                            <asp:DropDownList ID="ddlSaving" runat="server" Style="border-right: #666666 1px solid; border-top: #666666 1px solid; font-size: 8pt; border-left: #666666 1px solid; color: #010066; border-bottom: #666666 1px solid; font-family: Arial"
                                                                                                                                                onchange="javascript:fnAlert(this.value);"
                                                                                                                                                OnSelectedIndexChanged="ddlSaving_SelectedIndexChanged" AutoPostBack="true">
                                                                                                                                            </asp:DropDownList>
                                                                                                                                        </td>
                                                                                                                                        <td width="11%" class="clsbodytext" bgcolor="#ffffff" align="center" valign="middle">
                                                                                                                                            <asp:TextBox ID="txtINo" runat="server" onblur="alphaNumCheck(this,'enter alphanumeric only');"
                                                                                                                                                Style="border-right: #666666 1px solid; border-top: #666666 1px solid; font-size: 8pt; border-left: #666666 1px solid; color: #010066; border-bottom: #666666 1px solid; font-family: Arial"
                                                                                                                                                MaxLength="10" size="10" name="txtgamIno" />
                                                                                                                                        </td>
                                                                                                                                        <td width="17%" class="clsbodytext" bgcolor="#ffffff" align="center" valign="middle"
                                                                                                                                            colspan="5">
                                                                                                                                            <%--<input size="10" onblur="convert_date1(txtgamIdate);WithCurrDate1(txtgamIdate,hdnFYDATE,'Instrument Date');DateComparision(hdnDateVal2,txtgamIdate,2,'L','Financial year','To Date');"
                                                                                                                                                    id="Instrument Date" style="border-right: #666666 1px solid; border-top: #666666 1px solid;
                                                                                                                                                    font-size: 8pt; border-left: #666666 1px solid; color: #010066; border-bottom: #666666 1px solid;
                                                                                                                                                    font-family: Arial" maxlength="10" name="txtgamIdate">
                                                                                                                                                <a href="javascript:void(0)" onclick="calendar('txtgamIdate');">
                                                                                                                                                    <img name="calendar1" id="calendar4" border="0" alt="Click here for Calendar" src="imagesF16/calendar2.gif"
                                                                                                                                                        lowsrc="imagesF16/calendar_over.gif"></a>--%>
                                                                                                                                            <asp:TextBox ID="InstrumentDate" runat="server" MaxLength="10" CssClass="form-control"
                                                                                                                                                ToolTip="Please enter 'From Date' in 'mm/dd/yyyy' Format" autocomplete="off"
                                                                                                                                                OnTextChanged="InstrumentDate_TextChanged" AutoPostBack="True" />
                                                                                                                                            <cc1:CalendarExtender ID="ceFromDate" runat="server" TargetControlID="InstrumentDate"
                                                                                                                                                CssClass="cal_Theme1" Format="MM/dd/yyyy">
                                                                                                                                            </cc1:CalendarExtender>
                                                                                                                                            <cc1:FilteredTextBoxExtender ID="FilteredTextBoxExtender1" runat="server" FilterType="Custom, Numbers"
                                                                                                                                                ValidChars="/" TargetControlID="InstrumentDate">
                                                                                                                                            </cc1:FilteredTextBoxExtender>
                                                                                                                                        </td>
                                                                                                                                        <td width="11%" class="clsbodytext" bgcolor="#ffffff" align="center" height="16"
                                                                                                                                            valign="middle">
                                                                                                                                            <%-- <input id="Maxlimit" style="border-right: #666666 1px solid; border-top: #666666 1px solid;
                                                                                                                                                    font-size: 8pt; border-left: #666666 1px solid; color: #010066; border-bottom: #666666 1px solid;
                                                                                                                                                    font-family: Arial" maxlength="10" size="8" readonly name="txtgamMaxlimit">--%>
                                                                                                                                            <asp:TextBox ID="txtMaxLimit" runat="server" Style="border-right: #666666 1px solid; border-top: #666666 1px solid; font-size: 8pt; border-left: #666666 1px solid; color: #010066; border-bottom: #666666 1px solid; font-family: Arial"
                                                                                                                                                MaxLength="10"
                                                                                                                                                size="8" ReadOnly />
                                                                                                                                        </td>
                                                                                                                                        <td width="12%" class="clsbodytext" bgcolor="#ffffff" align="center" height="16"
                                                                                                                                            valign="middle">
                                                                                                                                            <%-- <input onblur="Javascript:if(checkDecimal(8,2,this)){fnCheckBAmt(this);}; fnMaxlimit();fnBillAmt('CONTACT_DET');"
                                                                                                                                                    style="border-right: #666666 1px solid; border-top: #666666 1px solid; font-size: 8pt;
                                                                                                                                                    border-left: #666666 1px solid; color: #010066; border-bottom: #666666 1px solid;
                                                                                                                                                    font-family: Arial" maxlength="10" size="10" id="txtgamBillAmt" name="txtgamBillAmt">--%>
                                                                                                                                            <asp:TextBox ID="txtAmount" runat="server" onblur="Javascript:if(checkDecimal(8,2,this)){fnCheckBAmt(this);}"
                                                                                                                                                Style="border-right: #666666 1px solid; border-top: #666666 1px solid; font-size: 8pt; border-left: #666666 1px solid; color: #010066; border-bottom: #666666 1px solid; font-family: Arial"
                                                                                                                                                MaxLength="9" size="10" name="txtgamBillAmt" OnTextChanged="txtAmount_TextChanged"
                                                                                                                                                AutoPostBack="true" />
                                                                                                                                        </td>
                                                                                                                                        <td width="12%" class="clsbodytext" bgcolor="#ffffff" align="center" height="16"
                                                                                                                                            valign="middle">
                                                                                                                                            <%--<select name="Status">
                                                                                                                                                <option value="D" style="border-right: #666666 1px solid; border-top: #666666 1px solid;
                                                                                                                                                    font-size: 8pt; border-left: #666666 1px solid; color: #010066; border-bottom: #666666 1px solid;
                                                                                                                                                    font-family: Arial">Declared</option>
                                                                                                                                            </select>--%>
                                                                                                                                            <asp:DropDownList ID="ddlDeclared" runat="server">
                                                                                                                                                <asp:ListItem Text="Declared" Value="D" Selected="True"></asp:ListItem>
                                                                                                                                            </asp:DropDownList>
                                                                                                                                        </td>
                                                                                                                                        <tr align="center">
                                                                                                                                            <td colspan="15" align="center">
                                                                                                                                                <asp:Button ID="btnSave" runat="server" Text="Add" OnClick="btnSave_Click" />
                                                                                                                                                <asp:Button ID="btnUpdate" runat="server" Text="Update" OnClick="btnUpdate_Click"
                                                                                                                                                    Visible="false" />
                                                                                                                                                <asp:Button ID="btnClear" runat="server" Text="Clear" OnClick="btnClear_Click" Visible="false" />
                                                                                                                                            </td>
                                                                                                                                        </tr>
                                                                                                                                    </tr>
                                                                                                                                </tbody>
                                                                                                                            </table>
                                                                                                                        </td>
                                                                                                                    </tr>
                                                                                                                </tbody>
                                                                                                            </table>
                                                                                                        </td>
                                                                                                    </tr>
                                                                                                    <tr>
                                                                                                        <td colspan="7">
                                                                                                            <table width="100%" align="center" bordercolorlight="#000000" cellspacing="0" cellpadding="0"
                                                                                                                bordercolordark="#FFFFFF">
                                                                                                                <tr>
                                                                                                                    <td class="clsbodytext" align="right" width="89%" height="16" colspan="6">
                                                                                                                        <p style="margin-right: 10">
                                                                                                                            <b>&nbsp;<font face="Verdana" size="2">&nbsp;</font></b>
                                                                                                                    </td>
                                                                                                                    <td class="clsbodytext" align="Center" width="12%" height="16">
                                                                                                                        <input type="hidden" name="txtTotBAmt" value="<%=dblClaimAmt%>" readonly size="10"
                                                                                                                            maxlength="10" style="font-size: 8pt; font-family: Arial; color: #010066; border: 1 solid #1851AD"></font>
                                                                                                                    </td>
                                                                                                                </tr>
                                                                                                                <%--  <%}%>--%>
                                                                                                            </table>
                                                                                                        </td>
                                                                                                    </tr>
                                                                                                </tbody>
                                                                                            </table>
                                                                                        </td>
                                                                                    </tr>
                                                                                    <tr>
                                                                                        <td>&nbsp;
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
                                <tr valign="top" align="middle">
                                    <td colspan="2">&nbsp;
                                    </td>
                                    <tbody id="TBODY1">
                                    </tbody>
                                    <tbody id="TBODY2">
                                </tr>
                                <tr align="middle">
                                    <td colspan="2">
                                        <%--    <%
                                                            if ((Convert.ToDouble(DTFinYr) == Convert.ToDouble(Fyear2) && strSubmit.Trim() == "Y" && strSaveAccess.Trim() == "Y") || (Convert.ToDouble(DTFinYr) == Convert.ToDouble(Fyear2) && strAdmin.Trim() == "sh" && strSaveAccess.Trim() == "Y"))
                                                            {
                                                        %>--%>
                                        <%--  <a id="lSubmit" name="lSubmit1" onclick="javascript:fnSubmit();return false;" onmouseover="document['fpAnimswapImgFP22'].imgRolln=document['fpAnimswapImgFP22'].src;document['fpAnimswapImgFP22'].src=document['fpAnimswapImgFP22'].lowsrc;"
                                                            onmouseout="document['fpAnimswapImgFP22'].src=document['fpAnimswapImgFP22'].imgRolln"
                                                            href="javascript:fnSubmit()">
                                                            <img id="fpAnimswapImgFP22" height="18" src="images/b_submit1.gif" width="77" lowsrc="images/b_submit_over1.gif"
                                                                border="0" name="fpAnimswapImgFP22" dynamicanimation="fpAnimswapImgFP22"></a>
                                                        <a id="lReset" onclick="return fnClear();" onmouseout="document['fpAnimswapImgFP17'].src=document['fpAnimswapImgFP17'].imgRolln"
                                                            onmouseover="document['fpAnimswapImgFP17'].imgRolln=document['fpAnimswapImgFP17'].src;document['fpAnimswapImgFP17'].src=document['fpAnimswapImgFP17'].lowsrc;"
                                                            href="javascript:void(0)">
                                                            <img border="0" height="18" id="fpAnimswapImgFP17" lowsrc="images/b_reset_over.gif"
                                                                name="fpAnimswapImgFP17" src="images/b_reset1.gif" width="77" dynamicanimation="fpAnimswapImgFP17"></a>
                                                        <a id="lCancel" onmouseover="document['fpAnimswapImgFP21'].imgRolln=document['fpAnimswapImgFP21'].src;document['fpAnimswapImgFP21'].src=document['fpAnimswapImgFP21'].lowsrc;"
                                                            onmouseout="document['fpAnimswapImgFP21'].src=document['fpAnimswapImgFP21'].imgRolln"
                                                            <%if (intempno == Session["UserId"].ToString()){ %> href="body.aspx" target="main"
                                                            <%}else{%>href="Fn_Monthly_TaxDeductions.asp" <%}%>>
                                                            <img border="0" src="images/b_cancel1.gif" id="fpAnimswapImgFP21" name="fpAnimswapImgFP21"
                                                                dynamicanimation="fpAnimswapImgFP21" lowsrc="images/b_cancel_over.gif" width="77"
                                                                height="18"></a><br>--%>
                                        <asp:Button ID="btnSubmit" runat="server" CssClass="submitClass" Height="21" Width="81"
                                            Visible="false" OnClick="btnSubmit_Click" />
                                        &nbsp;&nbsp;
                                    <asp:Button ID="btnReset" runat="server" CssClass="resetClass" Visible="false" Height="21"
                                        Width="81" />
                                        <asp:Button ID="btnCanel" runat="server" CssClass="cancelClass" Visible="false" Height="21"
                                            Width="81" OnClick="btnCanel_Click" />
                                        <%--  <%}%>--%>
                                    </td>
                                </tr>
                                <tr align="middle">
                                    <td colspan="2">&nbsp;
                                    </td>
                                </tr>
                                </center>
                            </tbody>
                        </table>
                </td>
            </tr>
            <%
                string strGValue = "";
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
                }

            %>
            <%
                if (strPType1 != null && strPType1 != "")
                {
                    if (strPType1.Trim() != "")
                    { %>

            <script language="javascript">
                strValue = "<%=strPType1%>"
                               
            </script>

            <%}
                }%>
            <input type="hidden" name="hdnDateVal" value="<%=strCurrDate%>" />
            <input type="hidden" name="hdnDateVal2" value="<%=FDate%>" />
            <input type="hidden" name="hdnEduDet" value="<%=strGValue.Trim()%>" />
            <input type="hidden" name="hdngamId" value="<%=dt%>" />
            <input type="hidden" name="hdnPrvClaimAmt" value="<%=dblClaimAmt%>" />
            <input type="hidden" name="hidArrVal" />
            <input type="hidden" name="hdngamId" />
            <input type="hidden" name="hdnMedDet" />
            <input type="hidden" name="hdnPamt" value="<% =Pamt %>" />
            <input type="hidden" name="hdnList" value="<%=strList%>" />
            <input type="hidden" name="hdnMed" value="<%=intMedical %>" />
            <input type="hidden" name="hdepH" value="<%=depH %>" />
            <input type="hidden" name="hdon" value="<%=don %>" />
            <input type="hidden" name="hedu" value="<%=edu %>" />
            <input type="hidden" name="hMte" value="<%=Mte %>" />
            <input type="hidden" name="hmi" value="<%=mi %>" />
            <input type="hidden" name="hph" value="<%=ph %>" />
            <input type="hidden" runat="server" id="hidSNO" />
            <input type="hidden" runat="server" id="hdInsSNo" />
            <input type="hidden" runat="server" id="hdInsSavScheme" />
            <tr>
                <td valign="top" align="middle" bgcolor="#ffffff">&nbsp;
                </td>
            </tr>
        </tbody>
    </table>
    </form> </td> </tr> </tbody> </table>
    <div style="text-align: right; position: fixed; bottom: 0px; width: 100%; background-color: #666; color: #fff; font-family: arial; font-size: 10pt; padding: 5px">
        &copy; 2016 CYIENT, All rights reserved.&nbsp;&nbsp;
    </div>
</body>
</html>
