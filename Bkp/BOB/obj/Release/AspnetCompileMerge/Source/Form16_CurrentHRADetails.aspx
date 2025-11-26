<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Form16_CurrentHRADetails.aspx.cs"
    Inherits="Leave_Attendance.Form16_CurrentHRADetails" EnableEventValidation="false" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1">
    <link href="images/style.css" rel="stylesheet" type="text/css">
    <title>Current HRA Details</title>

    <script src="includes/Validate_support.js"></script>

    <script src="includes/CommonGrid.js"></script>

    <script src="includes/CommonValidations.js"></script>

    <script src="includes/Validate_js.js"></script>

    <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.2.1/jquery.min.js"></script>

    <script>
    </script>

    <script language="JavaScript" type="text/JavaScript" defer>

<!--

    $(window).on('load', function () {
        $("#coverScreen").hide();
    });


    $("#ddlRFMonth_SelectedIndexChanged").click(function () {
        $("#coverScreen").show();
    });



    function fnGetvalues() {

        //var e = document.getElementById("Year");
        //var value = e.options[e.selectedIndex].value
        //alert (value);
        document.frmCurrHRA.action = "Form16_CurrentHRADetails.aspx?empno=" + document.frmCurrHRA.txtAid.value
        document.frmCurrHRA.submit();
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
    //----- From Here

    function fnCalc1() {

        // var dblAdjAmt = txtgamFare.value;  
        // if (dblAdjAmt=='')
        //  {	dblAdjAmt=0;}  	

        // document.frmCurrHRA.txtTotBAmt.value = fnRoundAssign(parseFloat(dblAdjAmt) + parseFloat(document.frmCurrHRA.txtTotBAmt.value),2)

        var dblAdjAmt = txtgamTotalRent.value;
        if (dblAdjAmt == '')
        { dblAdjAmt = 0; }

        txtTotBAmtRent.value = fnRoundAssign(parseFloat(dblAdjAmt) + parseFloat(txtTotBAmtRent.value), 2)


    }


    function fnTotalBAmt() {
        var totBAmt = 0
        var HrsArray = fnGetMultiColValues('CONTACT_DET1', 'CONTACT_ENT1', '9', 2)
        for (HrsArrayLen = 0; HrsArrayLen < HrsArray.length; HrsArrayLen++) {
            //		totBAmt=parseFloat(HrsArray[HrsArrayLen])	

            //alert(totBAmt)
        }
        return totBAmt
    }
    function fnlimit() {



        //if(parseFloat(txtgamFare.value) >150000)
        if (parseFloat(txtgamFare.value) > 200000) {
 <%if (strAdmin != null)
        {
            if (strAdmin.Trim() != "sh")
            {%>
            alert("Entered amount cannot be more than 200000")
            txtgamFare.focus();
            txtgamFare.value = ''
            return;
 <%}
        }%>  
        }

        //For Admin starrt 09/04/15
        if (document.frmCurrHRA.OptOH[0].checked == true) {
            if (parseFloat(txtgamFare.value) > 250000) {
 <%if (strAdmin != null)
        {
            if (strAdmin.Trim() == "sh")
            {%>
                alert("Entered amount cannot be more than 250000")
                txtgamFare.focus();
                txtgamFare.value = ''
                return
 <%}
        }%>  
            }
        }
        //For Admin end 




        if (parseFloat(txtgamMode.value) > 150000) {

            alert("Entered amount cannot be more than 150000")
            txtgamMode.focus();
            txtgamMode.value = ''
            return

        }

    }

    function fnChargeTM(tbody1, tbody2, Pkeylist, trlno, mode, type) {
        //if (mode+'-'+type=='a-F')
        if (mode + '-' + type == "a-F" && tbody2 == "CONTACT_ENT" && tbody1 == "CONTACT_DET") {

            var HrsArray8 = fnGetMultiColValues('CONTACT_DET', 'CONTACT_ENT', '10', 2)   // from month
            var HrsArray = fnGetMultiColValues('CONTACT_DET', 'CONTACT_ENT', '5', 2)   // from month
            var HrsArray2 = fnGetMultiColValues('CONTACT_DET', 'CONTACT_ENT', '7', 2) // To month

            var HrsArray1 = fnGetMultiColValues('CONTACT_DET', 'CONTACT_ENT', '8', 2) // To year

            var HrsArray3 = fnGetMultiColValues('CONTACT_DET', 'CONTACT_ENT', '6', 2) //from year
            var totBAmt
            var totBAmt1

        }
        else {
            //		var HrsArray8  = fnGetMultiColValues('CONTACT_DET1','CONTACT_ENT1','9',2)   // from month
            //						var HrsArray  = fnGetMultiColValues('CONTACT_DET1','CONTACT_ENT1','4',2)   // from month
            //						var HrsArray2  = fnGetMultiColValues('CONTACT_DET1','CONTACT_ENT1','6',2) // To month
            //						
            //						var HrsArray1 =  fnGetMultiColValues('CONTACT_DET1','CONTACT_ENT1','7',2) // To year
            //						
            //						var HrsArray3 = fnGetMultiColValues('CONTACT_DET1','CONTACT_ENT1','5',2) //from year
            //						

            var HrsArray8 = fnGetMultiColValues('CONTACT_DET1', 'CONTACT_ENT1', '9', 2)   // from month
            var HrsArray = fnGetMultiColValues('CONTACT_DET1', 'CONTACT_ENT1', '6', 2)   // from month
            var HrsArray2 = fnGetMultiColValues('CONTACT_DET1', 'CONTACT_ENT1', '8', 2) // To month

            var HrsArray1 = fnGetMultiColValues('CONTACT_DET1', 'CONTACT_ENT1', '9', 2) // To year

            var HrsArray3 = fnGetMultiColValues('CONTACT_DET1', 'CONTACT_ENT1', '7', 2) //from year

            var totBAmt
            var totBAmt1
        }

        if (txtgamMonthlyRent.value >= 5000) {
            if (txtgaoPanNo.value == '') {
                //  alert("Please enter panno")
                //  txtgaoPanNo.focus()
                //  return
            }

        }



        if (mode != "d") {
            if (document.frmCurrHRA.cmbgamLoanType.value == 'Infotech') {
                if (document.frmCurrHRA.cmbgaoMonthO1.value == '') {
                    //  alert("Please enter Infotech loan taken date")
                    // document.frmCurrHRA.cmbgaoMonthO1.focus(); 
                    // return
                    //document.frmCurrHRA.cmbgaoMonthO1.focus();
                }

                if (document.frmCurrHRA.cmbgaoLTYear1.value == '') {
                    //alert("Please enter Infotech loan taken year")
                    //document.frmCurrHRA.cmbgaoLTYear1.focus(); 
                    //return
                    //document.frmCurrHRA.cmbgaoLTYear1.focus();
                }

                if (document.frmCurrHRA.cmbgaoMonthO.value != '') {
                    //alert("You cannot enter institution loan taken date")
                    //document.frmCurrHRA.cmbgaoMonthO.value =''
                    //return
                }

                if (document.frmCurrHRA.cmbgaoLTYear.value != '') {
                    //alert("You cannot enter institution loan taken date")
                    //document.frmCurrHRA.cmbgaoLTYear.value =''
                    //return
                }

            }


            //--

            if (document.frmCurrHRA.cmbgamLoanType.value == 'Institution') {
                if (document.frmCurrHRA.cmbgaoMonthO.value == '') {
                    //alert("Please enter Institution loan taken date")

                    //document.frmCurrHRA.cmbgaoMonthO.focus(); 
                    //return
                    //document.frmCurrHRA.cmbgaoMonthO.focus();
                }


                if (document.frmCurrHRA.cmbgaoMonthO1.value != '') {
                    //alert("You cannot enter Infotech loan taken date")
                    //document.frmCurrHRA.cmbgaoMonthO1.focus(); 
                    //document.frmCurrHRA.cmbgaoMonthO1.value =''
                    //return
                    //document.frmCurrHRA.cmbgaoMonthO1.focus();
                }


                if (document.frmCurrHRA.cmbgaoLTYear.value == '') {
                    //alert("Please enter Institution loan taken year")
                    //document.frmCurrHRA.cmbgaoLTYear.focus(); 
                    //return
                    //document.frmCurrHRA.cmbgaoLTYear.focus();
                }


                if (document.frmCurrHRA.cmbgaoLTYear1.value != '') {
                    //alert("You cannot enter Infotech loan taken date")
                    //document.frmCurrHRA.cmbgaoLTYear1.focus(); 
                    //document.frmCurrHRA.cmbgaoLTYear1.value= ''
                    //return
                    //document.frmCurrHRA.cmbgaoLTYear1.focus();
                }


            }



            //--

            //--
            /*
        
             if(document.frmCurrHRA.cmbgamLoanType.value =='Infotech&Institution')
            {
             if(document.frmCurrHRA.cmbgaoMonthO.value =='')
             {
              alert("Please enter Institution loan taken date")
              document.frmCurrHRA.cmbgaoMonthO.focus(); 
              return
              document.frmCurrHRA.cmbgaoMonthO.focus();
             }
            if(document.frmCurrHRA.cmbgaoLTYear.value =='')
             {
              alert("Please enter Institution loan taken year")
              document.frmCurrHRA.cmbgaoLTYear.focus(); 
              return
              document.frmCurrHRA.cmbgaoLTYear.focus();
             }
            } 
            
            if(document.frmCurrHRA.cmbgamLoanType.value =='Infotech&Institution')
            {
             if(document.frmCurrHRA.cmbgaoMonthO1.value =='')
             {
              alert("Please enter Infotech loan taken date")
              document.frmCurrHRA.cmbgaoMonthO1.focus(); 
              return
              document.frmCurrHRA.cmbgaoMonthO1.focus();
             }
            if(document.frmCurrHRA.cmbgaoLTYear1.value =='')
             {
              alert("Please enter Infotech loan taken year")
              document.frmCurrHRA.cmbgaoLTYear1.focus(); 
              return
              document.frmCurrHRA.cmbgaoLTYear1.focus();
             }
            } */

        }

        var strTempID
        strTempID = document.frmCurrHRA.hdngamId.value
        var Date1 = document.frmCurrHRA.cmbRFMonth.value
        var Year1 = document.frmCurrHRA.cmbRentedHouseYear.value
        var Year2
        var Date2

        //var date = '01''/'Date1'/'Year1
        //alert(date)
        if (mode == "a") {
            updatemode = ""

            totBAmt = 0
            totBAmt1 = 0
            if (txtgamFare.value != '') {
                totBAmt = parseFloat(totBAmt) + parseFloat(txtgamFare.value)

            }
            for (HrsArrayLen = 0; HrsArrayLen < HrsArray3.length; HrsArrayLen++) {
                //alert(txtgamFare.value)
                //alert(totBAmt)
                //  if(parseFloat(document.frmCurrHRA.cmbgaoLTYear.value) == parseFloat(HrsArray3[HrsArrayLen][0]) || parseFloat(document.frmCurrHRA.cmbgaoLTYear.value) == parseFloat(HrsArray1[HrsArrayLen][0]))

                //	if(parseFloat(document.frmCurrHRA.cmbgaoLTYear.value) == parseFloat(HrsArray3[HrsArrayLen][0])  )
                //  {
                totBAmt = parseFloat(totBAmt) + parseFloat(HrsArray8[HrsArrayLen][0])
						    <%if (strAdmin != null)
        {
            if (strAdmin.Trim() != "sh")
            {%>
                //if(parseFloat(totBAmt) > 150000)
                if (parseFloat(totBAmt) > 200000) {
                    alert("Interest amount cannot be greater than 200000")
                    return
                }
							<%}
        } %>  

                //For Admin starrt 09/04/15
                if (document.frmCurrHRA.OptOH[0].checked == true) {
                    if (parseFloat(totBAmt) > 250000) {
                             <%if (strAdmin != null)
        {
            if (strAdmin.Trim() == "sh")
            {%>
                    alert("Entered amount cannot be more than 2500001")
                    return
                             <%}
        }%>  
                }
            }
                //For Admin end 09/04/15

                //}
                //  alert(totBAmt)
            }


            totBAmt1 = parseFloat(totBAmt1) + parseFloat(txtgamFare.value)

            for (HrsArrayLen = 0; HrsArrayLen < HrsArray1.length; HrsArrayLen++) {
                if (parseFloat(document.frmCurrHRA.cmbgaoLTYear1.value) == parseFloat(HrsArray3[HrsArrayLen][0]) || parseFloat(document.frmCurrHRA.cmbgaoLTYear1.value) == parseFloat(HrsArray1[HrsArrayLen][0]))
                    //if(document.frmCurrHRA.cmbgaoLTYear1.value == parseFloat(HrsArray1[HrsArrayLen][0]))
                {
                    if (parseInt(radioSelected, 10) != parseInt(HrsArrayLen, 10)) {
                        totBAmt1 = parseFloat(totBAmt1) + parseFloat(HrsArray8[HrsArrayLen][0])
                    }
						<%if (strAdmin != null)
        {
            if (strAdmin.Trim() != "sh")
            {%>
                //if(parseFloat(totBAmt1) > 150000)
                if (parseFloat(totBAmt1) > 200000) {
                    alert("Interest amount cannot be greater than 200000")
                    return
                }
						<%}
        } %>		

                //For Admin starrt 09/04/15
                if (document.frmCurrHRA.OptOH[0].checked == true) {
                    if (parseFloat(totBAmt1) > 250000) {
                             <%if (strAdmin != null)
        {
            if (strAdmin.Trim() == "sh")
            {%>
	                    alert("Entered amount cannot be more than 2500001")
	                    return
                             <%}
        }%>  
	                }
	            }
                //For Admin end 09/04/15

            }

            //alert(totBAmt1)
        }



            updatemode = GetGridState(tbody1, type)
            if (updatemode == false || typeof (updatemode) == "undefined") {
                if (fnBeforeAdd(tbody1, type)) {


                    if (fnValidateRWGrid(tbody1, tbody2, Pkeylist, trlno, mode, type) == false) {

                        if (fnValidateGridElems(tbody2, type)) {

                            if (fnBeforeAdd(tbody1, type)) {
                                //For rent above 180000 start
                                //For rent above 100000 start
                                var dblAdjAmtAAA = txtTotBAmtRent.value

                                if (dblAdjAmtAAA == '')
                                { dblAdjAmtAAA = 0; }
                                //alert(dblAdjAmtAAA)

                                var dblAdjAmtBBB = txtgamTotalRent.value

                                if (dblAdjAmtBBB == '')
                                { dblAdjAmtBBB = 0; }

                                //alert(dblAdjAmtBBB)

                                var dblAdjAmtCCC = 0

                                dblAdjAmtCCC = parseFloat(dblAdjAmtAAA) + parseFloat(dblAdjAmtBBB)
                                //if ( (parseFloat(dblAdjAmtCCC))>180000)
                                if ((parseFloat(dblAdjAmtCCC)) > 100000) {
                                    //alert(dblAdjAmtCCC)

                                    if (txtgaoPanNo.value == '') {
                                        // alert("Annual rent exceeding 180000,Hence Please update owner PAN number.")
                                        alert("Annual rent exceeding 100000,Hence Please update owner PAN number.")

                                        txtgaoPanNo.focus()
                                        return false
                                    }

                                    if (txtgaoPanNo.value.length < 10) {
                                        alert("Annual rent exceeding 100000,Hence Please update owner PAN number")
                                        //alert("Annual rent exceeding 180000,Hence Please update owner PAN number")

                                        txtgaoPanNo.focus()
                                        return false
                                    }

                                }
                                //For rent above 180000 End	


                                //Monthly Rent greater than 8333 start 

                                var dblRecRent = txtgamMonthlyRent.value

                                if ((parseFloat(dblRecRent)) > 8333) {

                                    if (txtgaoPanNo.value == '') {

                                        alert("Monthly rent exceeding 8333,Hence Please update owner PAN number.")

                                        txtgaoPanNo.focus()
                                        return false
                                    }

                                }

                                //Monthly Rent greater than 8333 End 

                                funAdd(tbody1, tbody2, '', '');
                                fnInitialValue(tbody1, type);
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
            document.frmCurrHRA.tempctrl.value = mode
            var radioSelected1 = document.frmCurrHRA.R1.length
            var radioSelected = fnGetCurrRowNo(tbody1)

            if (fnGetCurrRowNo(tbody1) != -1 && fnGetCurrRowNo(tbody1) != parseInt(fnGetNoOfRows(tbody1)) - parseInt(1)) {
                updatemode = GetGridState(tbody1)

                //  	alert("inside")


                if (updatemode == true) {
                    //  fnDateRange(tbody1,updatemode)

                    document.frmCurrHRA.tempctrl.value = ''
                    if (fnValidateRWGrid(tbody1, tbody2, Pkeylist, trlno, mode, type) == false) {
                        if (fnValidateGridElems(tbody2, type)) {
                            if (fnBeforeAdd(tbody1, type)) {





                                //For rent above 180000 start
                                var dblAdjAmtAAA = txtTotBAmtRent.value

                                if (dblAdjAmtAAA == '')
                                { dblAdjAmtAAA = 0; }
                                //alert(dblAdjAmtAAA)

                                var dblAdjAmtBBB = txtgamTotalRent.value

                                if (dblAdjAmtBBB == '')
                                { dblAdjAmtBBB = 0; }

                                //alert(dblAdjAmtBBB)

                                var dblAdjAmtCCC = 0

                                dblAdjAmtCCC = parseFloat(dblAdjAmtAAA) + parseFloat(dblAdjAmtBBB)
                                //if ( (parseFloat(dblAdjAmtCCC))>180000)
                                if ((parseFloat(dblAdjAmtCCC)) > 100000) {
                                    //alert(dblAdjAmtCCC)
                                    if (txtgaoPanNo.value == '') {
                                        //alert("Annual rent exceeding 180000,Hence please update owner PAN number.")
                                        alert("Annual rent exceeding 100000,Hence please update owner PAN number.")
                                        txtgaoPanNo.focus()
                                        return false
                                    }
                                    if (txtgaoPanNo.value.length < 10) {
                                        //alert("Annual rent exceeding 180000,Hence Please update owner PAN number")
                                        alert("Annual rent exceeding 100000,Hence Please update owner PAN number")

                                        txtgaoPanNo.focus()
                                        return false
                                    }

                                }
                                //For rent above 180000 End	

                                //Monthly Rent greater than 8333 start 

                                var dblRecRent1 = txtgamMonthlyRent.value

                                //alert(dblRecRent1)

                                if ((parseFloat(dblRecRent1)) > 8333) {

                                    if (txtgaoPanNo.value == '') {

                                        alert("Monthly rent exceeding 8333,Hence Please update owner PAN number.")

                                        txtgaoPanNo.focus()
                                        return false
                                    }

                                }

                                //Monthly Rent greater than 8333 End 

                                fnCalc1();
                                //fnTotalBAmt();
                                //alert(fnBeforeAdd(tbody1,type))
                                funDel(tbody1, tbody2, trlno, mode)
                            }
                        }
                    }
                    else {
                        alert("Duplicate Entries not allowed")
                    }
                }
                else {
                    //alert("insideelse")



                    //alert(fnDelValues(tbody1,type))		 		
                    //Enabledddd 

                    if (type = "F") { fnDelValues(tbody1, type); }
                    funDel(tbody1, tbody2, trlno, mode)
                    //		 		 alert(document.frmCurrHRA.txtgnmSrlNO1.value)
                    //if(typeof(document.frmCurrHRA.txtgnmSrlNO1.value!='undefined'))
                    //{ 
                    //		 			document.frmCurrHRA.txtgnmSrlNO1.focus();
                    //		 		 }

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

                updatemode = GetGridState(tbody1, type)
                if (updatemode == false || typeof (updatemode) == "undefined") {
                    //fnDelValues();

                    if (confirm("Are you sure you want to delete the selected record")) {
                        if (type = "F") { fnDelValues(tbody1, type); }//For update total rent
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
            alert("Please click on submit button to save the record")
        }
    }

    function fnBeforeAdd(tbody1, type) {



        var dblAmt = txtgamTotalRent.value
        var dblAdjAmt = txtTotBAmtRent.value

        if (dblAdjAmt == '')
        { dblAdjAmt = 0; }


        var radioSelected1 = document.frmCurrHRA.R2.length
        var radioSelected = fnGetCurrRowNo(tbody1)
        //	    var HrsArray8  = fnGetMultiColValues('CONTACT_DET1','CONTACT_ENT1','9',2)   // from month
        //						var HrsArray  = fnGetMultiColValues('CONTACT_DET1','CONTACT_ENT1','4',2)   // from month
        //						var HrsArray2  = fnGetMultiColValues('CONTACT_DET1','CONTACT_ENT1','6',2) // To month
        //						var HrsArray1 =  fnGetMultiColValues('CONTACT_DET1','CONTACT_ENT1','7',2) // To year
        //						var HrsArray3 = fnGetMultiColValues('CONTACT_DET1','CONTACT_ENT1','5',2) //from year


        var HrsArray8 = fnGetMultiColValues('CONTACT_DET1', 'CONTACT_ENT1', '9', 2)   // from month
        var HrsArray = fnGetMultiColValues('CONTACT_DET1', 'CONTACT_ENT1', '6', 2)   // from month
        var HrsArray2 = fnGetMultiColValues('CONTACT_DET1', 'CONTACT_ENT1', '8', 2) // To month
        var HrsArray1 = fnGetMultiColValues('CONTACT_DET1', 'CONTACT_ENT1', '9', 2) // To year
        var HrsArray3 = fnGetMultiColValues('CONTACT_DET1', 'CONTACT_ENT1', '7', 2) //from year
        var totBAmt
        var totBAmt1
        totBAmt1 = 0



        totBAmt = 0
        if (txtgamFare.value != '') {
            totBAmt = parseFloat(totBAmt) + parseFloat(txtgamFare.value)


        }
        for (HrsArrayLen = 0; HrsArrayLen < HrsArray3.length; HrsArrayLen++) {

            //alert(txtgamFare.value)

            if (parseFloat(document.frmCurrHRA.cmbgaoLTYear.value) == parseFloat(HrsArray3[HrsArrayLen][0]) || parseFloat(document.frmCurrHRA.cmbgaoLTYear.value) == parseFloat(HrsArray3[HrsArrayLen][0]))
                //	if(parseFloat(document.frmCurrHRA.cmbgaoLTYear.value) == parseFloat(HrsArray3[HrsArrayLen][0]))
            {
                if (parseInt(radioSelected, 10) != parseInt(HrsArrayLen, 10)) {
                    totBAmt = parseFloat(totBAmt) + parseFloat(HrsArray8[HrsArrayLen][0])
                }

						<%if (strAdmin != null)
        {
            if (strAdmin.Trim() != "sh")
            {%>
            //if(parseFloat(totBAmt) > 150000)
            if (parseFloat(totBAmt) > 200000) {
                alert("Interest amount cannot be greater than 200000")
                return
            }
						<%}
        }%>	

            //For Admin starrt 09/04/15
            if (document.frmCurrHRA.OptOH[0].checked == true) {
                if (parseFloat(totBAmt) > 250000) {
                         <%if (strAdmin != null)
        {
            if (strAdmin.Trim() == "sh")
            {%>
                    alert("Entered amount cannot be more than 250000")
                    return
                         <%}
        } %>  
                }
            }
            //For Admin end

        }
        //  alert(totBAmt)
    }


    if (txtgamFare.value != '') {

        totBAmt1 = parseFloat(totBAmt1) + parseFloat(txtgamFare.value)

    }



    for (HrsArrayLen = 0; HrsArrayLen < HrsArray1.length; HrsArrayLen++) {
        if (parseFloat(document.frmCurrHRA.cmbgaoLTYear1.value) == parseFloat(HrsArray3[HrsArrayLen][0]) || parseFloat(document.frmCurrHRA.cmbgaoLTYear1.value) == parseFloat(HrsArray3[HrsArrayLen][0]))
            //if(document.frmCurrHRA.cmbgaoLTYear1.value == parseFloat(HrsArray1[HrsArrayLen][0]))
        {
            if (parseInt(radioSelected, 10) != parseInt(HrsArrayLen, 10)) {
                totBAmt1 = parseFloat(totBAmt1) + parseFloat(HrsArray8[HrsArrayLen][0])
            }
						<%if (strAdmin != null)
        {
            if (strAdmin.Trim() != "sh")
            {%>
            //if(parseFloat(totBAmt1) > 150000)
            if (parseFloat(totBAmt1) > 200000) {
                alert("Interest amount cannot be greater than 200000")
                return
            }
						<%}
        }%>	 


            //For Admin starrt 09/04/15
            if (document.frmCurrHRA.OptOH[0].checked == true) {
                if (parseFloat(totBAmt1) > 250000) {
                         <%if (strAdmin != null)
        {
            if (strAdmin.Trim() == "sh")
            {%>
                    alert("Entered amount cannot be more than 250000")
                    return
                         <%}
        }%>  
                }
            }
            //For Admin end


        }
        //  alert(totBAmt1)
    }







    var PaySrlArr = new Array()
    var CurSrlNo = 0
    var payTempStr = new String()
    if (type == "F") {
        PaySrlArr = fnGetGridValues('CONTACT_DET', '2')
        var srlNoCtrl = document.frmCurrHRA.txtgnmSrlNO
    }
    else {
        PaySrlArr = fnGetGridValues('CONTACT_DET1', '2')
        var srlNoCtrl = document.frmCurrHRA.txtgnmSrlNO1
    }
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
    }
    return true;
}


function fnInitialValue(tbody1, type) {





    if (type == "F") {



        //Totel rent start 
        var poDetArr = fnGetGridValues('CONTACT_DET', '10')
        var dblAmt = poDetArr[poDetArr.length - 1][0]
        //alert(dblAmt)
        var dblAdjAmt = txtTotBAmtRent.value
        if (dblAdjAmt == '')
        { dblAdjAmt = 0; }

        txtTotBAmtRent.value = fnRoundAssign(parseFloat(dblAdjAmt) + parseFloat(dblAmt), 2)

        // if ( txtTotBAmtRent.value>180000)
        // {
        // alert("above 180000")
        // 
        // }
        //Totel rent End 

        var poDetArr = fnGetGridValues('CONTACT_DET', '4')
        document.frmCurrHRA.txtgnmSrlNO.focus();

    }

    else {


        var poDetArr = fnGetGridValues('CONTACT_DET1', '4')


        if (document.frmCurrHRA.txtgnmSrlNO1.value != 'undefined') {
            document.frmCurrHRA.txtgnmSrlNO1.focus();
        }
    }

}


function fnDelValues(tbody1, type) {

    if (type == "F") {


        //To get total rent start

        var currValue = fnGetKeyValue('CONTACT_DET', 'CONTACT_ENT', 10, 2)

        //var currValue = document.FrmSection80.txtgamBillAmt.value
        //alert("currValue="+currValue)
        var dblAdjAmt = txtTotBAmtRent.value

        if (dblAdjAmt == '')
        { dblAdjAmt = 0; }

        txtTotBAmtRent.value = fnRoundAssign(parseFloat(parseFloat(dblAdjAmt) - parseFloat(currValue)), 2)


        //to get total rent end


        var currValue = fnGetKeyValue('CONTACT_DET', 'CONTACT_ENT', 4, 2)



    }
    else {
        var currValue = fnGetKeyValue('CONTACT_DET1', 'CONTACT_ENT1', 4, 2)
    }

}


//-----Till Here

function fnSubmit() {
    if (document.frmCurrHRA.cmbRentedHouseYear.value != '' || document.frmCurrHRA.cmbRentedHouseYear1.value != '' || document.frmCurrHRA.cmbRFMonth.value != '' || document.frmCurrHRA.cmbRTMonth.value != '' || ChkSel1.checked != false) {
        if (ChkSel1.checked == false) {
            alert("Please check on the rented house check box")
            return
        }
        if (document.frmCurrHRA.cmbRFMonth.value == '') {
            alert("Please select the rented house month")
            return
        }
        if (document.frmCurrHRA.cmbRentedHouseYear.value == '') {
            alert("Please select the rented house from year")
            return
        }
        if (document.frmCurrHRA.cmbRTMonth.value == '') {
            alert("Please select the rented house To month")
            return
        }
        if (document.frmCurrHRA.cmbRentedHouseYear1.value == '') {
            alert("Please select the rented house To Year")
            return
        }
    }

    //-------------------------------------------------------
    if (document.frmCurrHRA.cmbOwnHouseYear.value != '' || document.frmCurrHRA.cmbOwnHouseYear1.value != '' || document.frmCurrHRA.cmbOFMonth.value != '' || document.frmCurrHRA.cmbOTMonth.value != '' || ChkSel2.checked != false) {
        if (ChkSel2.checked == false) {
            alert("Please check on the own house check box")
            return
        }
        if (document.frmCurrHRA.cmbOFMonth.value == '') {
            alert("Please select the own house month")
            return
        }
        if (document.frmCurrHRA.cmbOwnHouseYear.value == '') {
            alert("Please select the own house from year")
            return
        }
        if (document.frmCurrHRA.cmbOTMonth.value == '') {
            alert("Please select the own house To month")
            return
        }
        if (document.frmCurrHRA.cmbOwnHouseYear1.value == '') {
            alert("Please select the own house To Year")
            return
        }
    }
    //-----------------------------------------------------
    //alert(document.frmCurrHRA.CmbCompanyYear.value)
    //alert(document.frmCurrHRA.cmbcompanyyear1)
    //alert(document.frmCurrHRA.cmbCFMonth.value)
    //alert(document.frmCurrHRA.cmbCTMonth.value)
    //alert(ChkSel3.checked)
    if (document.frmCurrHRA.CmbCompanyYear.value != '' || document.frmCurrHRA.cmbcompanyyear1.value != '' || document.frmCurrHRA.cmbCFMonth.value != '' || document.frmCurrHRA.cmbCTMonth.value != '' || ChkSel3.checked != false) {
        if (ChkSel3.checked == false) {
            //alert("Please check on the company house check box")
            //return
        }
        if (document.frmCurrHRA.cmbCFMonth.value == '') {
            // alert("Please select the company house month")
            //return
        }
        if (document.frmCurrHRA.CmbCompanyYear.value == '') {
            //alert("Please select the company house from year")
            //return
        }
        if (document.frmCurrHRA.cmbCTMonth.value == '') {
            //alert("Please select the company house To month")
            //return
        }
        if (document.frmCurrHRA.cmbcompanyyear1.value == '') {
            //alert("Please select the company house To Year")
            //return
        }
    }

    if (document.frmCurrHRA.OptOH[1].checked == true) {
        if (txtOHIncome.value == '') {
            alert("Please enter the Annual rent")
            txtOHIncome.value
            return
        }

    }

    /*if(typeof(document.frmCurrHRA.ChkOH.checked!='undefined'))
    {
    if(document.frmCurrHRA.ChkOH.checked ==true)
        {
           alert("Please enter the income from house")
           txtOHIncome.focus();     
           return
            txtOHIncome.focus();     
        }
     }*/

    if (fnGetMultiColValues('CONTACT_DET1', 'CONTACT_ENT1', '2', 2) == '') {
        if (txtNetAdjAmt.value != '' || txtOHName.value != '' || txtOHNo.value != '' || txtAddress.value != '' || txtcity.value != '' || txtpin.value != '') {
            alert("You cannot enter house details without entering values into the grid")
            return

        }
    }

    fnImgEnable()
    //------------------------------------------
    ChkSel1.value == '' && document

    document.frmCurrHRA.hdngamId.value = fnBuildArray("CONTACT_DET", "CONTACT_ENT", 2)
    document.frmCurrHRA.hdngamId1.value = fnBuildArray("CONTACT_DET1", "CONTACT_ENT1", 2)

    //alert(document.frmCurrHRA.hdngamId.value)
    document.frmCurrHRA.target = "_self"
    document.frmCurrHRA.action = "Form16_CurrentHRADetails.aspx?s=y&empno=<%=intempno%>"
    document.frmCurrHRA.submit();
}

// function to hide submit button
function fnImgEnable() {
    var lSubmit = document.getElementById("lSubmit")

    if (lSubmit != null) lSubmit.style.visibility = "hidden"

}




function fnRented() {

    if (ChkSel1.checked == true) {

        if (ChkSel2.checked == true) {
         <%if (Request.QueryString["Admin"].ToString() != "sh")
        {%>
            alert("You cannot go for a rented house when the own house is selected.\nPlease send a mail to Somnath.Alegav@cyient.com ( extn 1687) ")
            ChkSel1.checked = false
            return false;
            <%}%>
        }

        document.getElementById("1").style.visibility = "visible";
        document.getElementById("11").style.visibility = "visible";
        document.getElementById("123").style.visibility = "visible";
        document.getElementById("1234").style.visibility = "visible";
        document.getElementById("1").style.display = 'block';
        document.getElementById("Tr1").style.visibility = "visible";
        txtTotBAmtRent.value = 0

        document.getElementById("tblRentedRow").style.visibility = "visible";
        document.getElementById("tblRentedRow").style.display = 'block';



        //disabling owned house
        document.getElementById("6").style.visibility = "hidden";
        document.getElementById("66").style.visibility = "hidden";
        document.getElementById("trLine").style.visibility = "hidden";
        document.getElementById("trLine1").style.visibility = "hidden";
        document.getElementById("6").style.display = 'none';
        document.getElementById("tblHouse").style.display = 'none';
        document.getElementById("66").style.display = 'none';
        document.getElementById("trLine").style.display = 'none';
        document.getElementById("trLine1").style.display = 'none';

        //Disabling Company
        document.getElementById("12").style.visibility = "hidden";
        document.getElementById("144").style.visibility = "hidden";
        document.getElementById("12").style.display = 'none';


        document.getElementById("btnSubmit").style.visibility = "visible";
        document.getElementById("btnReset").style.visibility = "visible";
        document.getElementById("btnCanel").style.visibility = "visible";

    }
    else {
        document.getElementById("tblRentedRow").style.visibility = "hidden";
        document.getElementById("tblRentedRow").style.display = 'none';
        document.getElementById("1").style.visibility = "hidden";
        document.getElementById("11").style.visibility = "hidden";
        document.getElementById("123").style.visibility = "hidden";
        document.getElementById("1234").style.visibility = "hidden";
        document.getElementById("1").style.display = 'none';

        ddlRFMonth.SelectedValue = "Select";
        ddlRTMonth.SelectedValue = "Select";
        ddlRentedHouseYear.SelectedValue = "Select";
        ddlRentedHouseYear1.SelectedValue = "Select";
        document.getElementById("Tr1").style.visibility = "hidden";
        txtTotBAmtRent.value = 0

        //disabling owned house
        if (ChkSel2.checked != true) {
            document.getElementById("6").style.visibility = "hidden";
            document.getElementById("66").style.visibility = "hidden";
            document.getElementById("trLine").style.visibility = "hidden";
            document.getElementById("trLine1").style.visibility = "hidden";
            document.getElementById("6").style.display = 'none';
            document.getElementById("tblHouse").style.display = 'none';
            document.getElementById("66").style.display = 'none';
            document.getElementById("trLine").style.display = 'none';
            document.getElementById("trLine1").style.display = 'none';
        }

        //Disabling Company
        if (ChkSel3.checked != true) {
            document.getElementById("12").style.visibility = "hidden";
            document.getElementById("144").style.visibility = "hidden";
            document.getElementById("12").style.display = 'none';
        }

        if (ChkSel2.checked != true) {
            document.getElementById("btnSubmit").style.visibility = "hidden";
            document.getElementById("btnReset").style.visibility = "hidden";
            document.getElementById("btnCanel").style.visibility = "hidden";
        }
    }
}

function fnOwnHouse() {
    fnEnableDisable();

    if (ChkSel2.checked == true) {
        if (ChkSel1.checked == true) {
         <%if (Request.QueryString["Admin"].ToString() != "sh")
        { %>
            alert("You cannot go for a own house when the rented house is selected.\nPlease send a mail to Durga.Gangabathula@infotech-enterprises.com ( extn 1687) ")
            ChkSel2.checked = false
            return false
            <%}%>

        }


        document.getElementById("6").style.visibility = "visible";
        document.getElementById("66").style.visibility = "visible";
        document.getElementById("trLine").style.visibility = "visible";

        document.getElementById("trLine1").style.visibility = "visible";

        document.getElementById("tblRentedRow").style.visibility = "hidden";
        document.getElementById("tblRentedRow").style.display = 'none';

        //document.getElementById("tblHouse").style.visibility="visible";

        document.getElementById("6").style.display = 'block';
        document.getElementById("66").style.display = 'block';
        document.getElementById("trLine").style.display = 'block';
        document.getElementById("trLine1").style.display = 'block';
        //document.getElementById("tblHouse").style.display = 'block';

        if (ChkSel1.checked == true) {
            document.getElementById("tblRentedRow").style.visibility = "visible";
            document.getElementById("tblRentedRow").style.display = 'block';

        }

        //Disabling Rented House
        document.getElementById("123").style.visibility = "hidden";
        document.getElementById("11").style.visibility = "hidden";
        document.getElementById("Tr1").style.visibility = "hidden";

        //Disabling Company
        document.getElementById("12").style.visibility = "hidden";
        document.getElementById("144").style.visibility = "hidden";
        document.getElementById("12").style.display = 'none';

        document.getElementById("btnSubmit").style.visibility = "visible";
        document.getElementById("btnReset").style.visibility = "visible";
        document.getElementById("btnCanel").style.visibility = "visible";

    }
    else {
        document.getElementById("6").style.visibility = "hidden";
        document.getElementById("66").style.visibility = "hidden";
        document.getElementById("trLine").style.visibility = "hidden";
        document.getElementById("trLine1").style.visibility = "hidden";
        //document.getElementById("tblHouse").style.visibility="hidden";

        document.getElementById("6").style.display = 'none';
        document.getElementById("tblHouse").style.display = 'none';
        document.getElementById("66").style.display = 'none';
        document.getElementById("trLine").style.display = 'none';
        document.getElementById("trLine1").style.display = 'none';
        ddlOFMonth.SelectedValue = "Select";
        ddlOTMonth.SelectedValue = "Select";
        ddlOwnHouseYear.SelectedValue = "Select";
        ddlOwnHouseYear1.SelectedValue = "Select";

        txtOHName.Text = "";
        txtOHNo.Text = "";
        txtAddress.Text = "";
        txtcity.Text = "";
        txtpin.Text = "";
        txtOHIncome.Text = "";
        txttaxamount.Text = "";
        txtNetAmount.Text = "";
        txtrate30.Text = "";
        txtNetAdjAmt.Text = "";

        rblOwnHouse_0.checked = false
        rblOwnHouse_1.checked = false
        rblOwnHouse_2.checked = false

        //Disabling Company
        document.getElementById("12").style.visibility = "hidden";
        document.getElementById("144").style.visibility = "hidden";
        document.getElementById("12").style.display = 'none';


        ddlOFMonth.SelectedValue = "Select";
        ddlOwnHouseYear.SelectedValue = "Select";
        ddlOTMonth.SelectedValue = "Select";
        ddlOwnHouseYear1.SelectedValue = "Select";

        if (ChkSel1.checked != true) {
            document.getElementById("btnSubmit").style.visibility = "hidden";
            document.getElementById("btnReset").style.visibility = "hidden";
            document.getElementById("btnCanel").style.visibility = "hidden";
        }
    }
}





function fnCompany() {

    if (ChkSel3.checked == true) {
        document.getElementById("12").style.visibility = "visible";
        document.getElementById("144").style.visibility = "visible";
        document.getElementById("12").style.display = 'block';
        //document.getElementById("trLine").style.visibility="visible";
        //document.getElementById("1234").style.visibility="visible";


        document.getElementById("btnSubmit").style.visibility = "visible";
        document.getElementById("btnReset").style.visibility = "visible";
        document.getElementById("btnCanel").style.visibility = "visible";

    }
    else {
        document.getElementById("12").style.visibility = "hidden";
        document.getElementById("144").style.visibility = "hidden";
        document.getElementById("12").style.display = 'none';

        document.getElementById("btnSubmit").style.visibility = "hidden";
        document.getElementById("btnReset").style.visibility = "hidden";
        document.getElementById("btnCanel").style.visibility = "hidden";
        //document.getElementById("trLine").style.visibility="hidden";
        //document.getElementById("1234").style.visibility="hidden";

        document.frmCurrHRA.cmbCFMonth.value = ''
        document.frmCurrHRA.cmbCTMonth.value = ''
        document.frmCurrHRA.CmbCompanyYear.value = ''
        document.frmCurrHRA.cmbcompanyyear1.value = ''
    }
}
function fnROC() {
    if (ChkSel1.checked == true) {
        document.getElementById("1").style.visibility = "visible";
        document.getElementById("11").style.visibility = "visible";
        document.getElementById("123").style.visibility = "visible";
        document.getElementById("1234").style.visibility = "visible";
        document.getElementById("1").style.display = 'block';

        document.getElementById("12").style.visibility = "hidden";
        document.getElementById("12").style.visibility = "hidden";

    }
    else {
        document.getElementById("tblRentedRow").style.visibility = "hidden";
        document.getElementById("tblRentedRow").style.display = 'none';

        document.getElementById("Tr1").style.visibility = "hidden";
        document.getElementById("Tr1").style.display = "none";

        document.getElementById("1").style.visibility = "hidden";
        document.getElementById("11").style.visibility = "hidden";
        document.getElementById("123").style.visibility = "hidden";
        document.getElementById("1234").style.visibility = "hidden";
        document.getElementById("1").style.display = 'none';
    }
    if (ChkSel2.checked == true) {
        document.getElementById("6").style.visibility = "visible";
        document.getElementById("66").style.visibility = "visible";
        document.getElementById("trLine").style.visibility = "visible";
        document.getElementById("trLine1").style.visibility = "visible";
        //document.getElementById("tblHouse").style.visibility="visible";
        document.getElementById("6").style.display = 'block';
        document.getElementById("66").style.display = 'block';
        document.getElementById("trLine").style.display = 'block';
        document.getElementById("trLine1").style.display = 'block';
        // document.getElementById("tblHouse").style.display = 'block';


        fnEnableDisable();
    }
    else {
        document.getElementById("6").style.visibility = "hidden";
        document.getElementById("66").style.visibility = "hidden";
        document.getElementById("trLine").style.visibility = "hidden";
        document.getElementById("trLine1").style.visibility = "hidden";
        document.getElementById("tblHouse").style.visibility = "hidden";
        document.getElementById("6").style.display = 'none';
        document.getElementById("66").style.display = 'none';
        document.getElementById("trLine").style.display = 'none';
        document.getElementById("trLine1").style.display = 'none';
        document.getElementById("tblHouse").style.display = 'none';
    }

    if (ChkSel3.checked == true) {
        document.getElementById("12").style.visibility = "visible";
        document.getElementById("12").style.visibility = "visible";
        //document.getElementById("trLine").style.visibility="visible";
        //document.getElementById("1234").style.visibility="visible";

    }
    else {
        document.getElementById("12").style.visibility = "hidden";
        document.getElementById("12").style.visibility = "hidden";
        //document.getElementById("trLine").style.visibility="hidden";
        //document.getElementById("1234").style.visibility="hidden";
    }

}

//----------Month & Year Validation Starts Here-------------------


//----------For Rented House From Month

//fnCompGridDates






//FNY1
function fnToMonth2() {
    if (ChkSel1.checked == false) {
        alert("Please select the rented house check box")
        return
        document.frmCurrHRA.cmbRFMonth.value = ''
        document.frmCurrHRA.cmbRTMonth.value = ''


        document.frmCurrHRA.cmbRentedHouseYear.value = ''
        document.frmCurrHRA.cmbRentedHouseYear1.value = ''




    }

    if ((parseInt(document.frmCurrHRA.cmbRTMonth.value, 10) > 3) && (parseInt(document.frmCurrHRA.cmbRentedHouseYear1.value) == parseInt(document.frmCurrHRA.FNY.value))) {
        alert("Month cannot cross financial year")
        document.frmCurrHRA.cmbRTMonth.value = ''
        m = ""
        return

    }

    if ((parseInt(document.frmCurrHRA.cmbRTMonth.value, 10) < 4) && (parseInt(document.frmCurrHRA.cmbRentedHouseYear1.value) == parseInt(document.frmCurrHRA.FNY1.value))) {
        alert("Month cannot be lesser than  financial year")
        document.frmCurrHRA.cmbRTMonth.value = ''
        m = ""
        return

    }
}



function fnToMonth3() {

    if (ChkSel2.checked == false) {
        alert("Please select the ownhouse house check box")
        return
    }

    if ((parseInt(document.frmCurrHRA.cmbOFMonth.value, 10) > 3) && (document.frmCurrHRA.cmbOwnHouseYear.value == parseInt(document.frmCurrHRA.FNY.value))) {
        alert("Month cannot cross financial year")
        document.frmCurrHRA.cmbOFMonth.value = ''
        m = ""
        return

    }

    if ((parseInt(document.frmCurrHRA.cmbOFMonth.value, 10) < 4) && (parseInt(document.frmCurrHRA.cmbOwnHouseYear.value) == parseInt(document.frmCurrHRA.FNY1.value))) {
        alert("Month cannot be lesser than  financial year")
        document.frmCurrHRA.cmbOFMonth.value = ''
        m = ""
        return

    }
}


function fnToMonth4() {



    if (ChkSel2.checked == false) {
        alert("Please select the ownhouse house check box")
        return
    }

    if ((parseInt(document.frmCurrHRA.cmbOTMonth.value, 10) > 3) && (document.frmCurrHRA.cmbOwnHouseYear1.value == parseInt(document.frmCurrHRA.FNY.value))) {
        alert("Month cannot cross financial year")
        document.frmCurrHRA.cmbOTMonth.value = ''
        m = ""
        return

    }

    if ((parseInt(document.frmCurrHRA.cmbOTMonth.value, 10) < 4) && (document.frmCurrHRA.cmbOwnHouseYear1.value == parseInt(document.frmCurrHRA.FNY1.value))) {
        alert("Month cannot be lesser than  financial year")
        document.frmCurrHRA.cmbOTMonth.value = ''
        m = ""
        return

    }
}


function fnToMonth6() {



    if (ChkSel3.checked == false) {
        // alert("Please select the company house check box")
        //return
    }

    if ((parseInt(document.frmCurrHRA.cmbCTMonth.value, 10) > 3) && (document.frmCurrHRA.cmbcompanyyear1.value == parseInt(document.frmCurrHRA.FNY.value))) {
        alert("Month cannot cross financial year")
        m = ""
        document.frmCurrHRA.cmbCTMonth.value = ''
        return

    }
    if ((parseInt(document.frmCurrHRA.cmbCTMonth.value, 10) < 4) && (document.frmCurrHRA.cmbcompanyyear1.value == parseInt(document.frmCurrHRA.FNY1.value))) {
        alert("Month cannot be lesser than  financial year")
        m = ""
        document.frmCurrHRA.cmbCTMonth.value = ''
        return

    }
}



function fnToMonth5() {




    if (ChkSel3.checked == false) {
        //alert("Please select the company house check box")
        // return
    }

    if ((document.frmCurrHRA.cmbCFMonth.value > 3) && (document.frmCurrHRA.CmbCompanyYear.value == parseInt(document.frmCurrHRA.FNY.value))) {
        alert("Month cannot cross financial year")
        document.frmCurrHRA.cmbCFMonth.value = ''
        return

    }

    if ((parseInt(document.frmCurrHRA.cmbCFMonth.value, 10) < 4) && (document.frmCurrHRA.CmbCompanyYear.value == parseInt(document.frmCurrHRA.FNY1.value))) {
        alert("Month cannot be lesser than  financial year")
        document.frmCurrHRA.cmbCFMonth.value = ''
        return

    }
}

//-----------Checking between Dates
//function fnCompareDates(mr,mr1,mo1,mo2,cm1,cm2,yr,yr1,yo1,yo2,yc1,yc2)


function fnDelAll2(tbody1, trlno) {
    /*var tbody1Hndl=document.getElementById(tbody1)
	var trHndl=tbody1Hndl.getElementsByTagName("TR")
	var rowCont=trHndl.length
	if(tempv.value!= '')
	{
	if(rowCont>1)
	{
		for(trlen=trlno;trlen<rowCont-1;trlen++)
		{
			tbody1Hndl.removeChild(trHndl[trlno])	
		}
	}
	}	*/
}

function fnDelAll3(tbody1, trlno) {
    if (tempv.value != '') {
        var tbody1Hndl = document.getElementById(tbody1)
        var trHndl = tbody1Hndl.getElementsByTagName("TR")
        var rowCont = trHndl.length
        if (rowCont > 1) {
            for (trlen = trlno; trlen < rowCont - 1; trlen++) {
                tbody1Hndl.removeChild(trHndl[trlno])
            }
        }
    }

}



function fnDelAll1(tbody1, trlno) {
    var tbody1Hndl = document.getElementById(tbody1)
    var trHndl = tbody1Hndl.getElementsByTagName("TR")
    var rowCont = trHndl.length
    if (rowCont > 1) {
        for (trlen = trlno; trlen < rowCont - 1; trlen++) {
            tbody1Hndl.removeChild(trHndl[trlno])
        }
    }

}


function fnCompGridDates(type) {

    var RENTM1 = document.frmCurrHRA.cmbRFMonth.value
    var RENTY1 = document.frmCurrHRA.cmbRTMonth.value
    var RENTM2 = document.frmCurrHRA.cmbRentedHouseYear.value
    var RENTY2 = document.frmCurrHRA.cmbRentedHouseYear1.value


    if (document.frmCurrHRA.cmbgamLoanType.value == 'Infotech') {
        if (document.frmCurrHRA.cmbgaoMonthO1.value != '') {
            //	  document.frmCurrHRA.cmbgaoMonthO.value = document.frmCurrHRA.cmbgaoMonthO1.value
        }
        if (document.frmCurrHRA.cmbgaoLTYear1.value != '') {
            //	  document.frmCurrHRA.cmbgaoLTYear.value = document.frmCurrHRA.cmbgaoLTYear1.value
        }
    }


    if (type == 'R') {


        if (document.frmCurrHRA.cmbRentedHouseYear1.value == '' || document.frmCurrHRA.cmbRentedHouseYear.value == '' || document.frmCurrHRA.cmbRFMonth.value == '' || document.frmCurrHRA.cmbRTMonth.value == '') {
            alert("You cannot enter values into the grid without entering rented house details")
            document.frmCurrHRA.cmbgamYear1.value = ''
            document.frmCurrHRA.cmbgamYear.value = ''
            document.frmCurrHRA.cmbgamMonth1.value = ''
            document.frmCurrHRA.cmbgamMonth.value = ''
            return
        }


        if (document.frmCurrHRA.cmbgamYear1.value != '' && document.frmCurrHRA.cmbgamYear.value != '' && document.frmCurrHRA.cmbgamMonth.value != '' && document.frmCurrHRA.cmbgamMonth1.value != '') {
            if (parseInt(document.frmCurrHRA.cmbRentedHouseYear1.value, 10) < parseInt(document.frmCurrHRA.cmbgamYear1.value, 10)) {
                alert("Year cannot exceed +document.frmCurrHRA.cmbRentedHouseYear1.value+")
                document.frmCurrHRA.cmbgamYear1.value = ''
                return
            }

            if (parseInt(document.frmCurrHRA.cmbgamYear.value, 10) > parseInt(document.frmCurrHRA.cmbRentedHouseYear1.value, 10)) {
                alert("Year cannot exceed  than specified year ")
                document.frmCurrHRA.cmbgamYear.value = ''
                return
            }

            if (parseInt(document.frmCurrHRA.cmbgamYear.value, 10) < parseInt(document.frmCurrHRA.cmbRentedHouseYear.value, 10)) {
                alert("Rented house from year cannot be less than specified")
                document.frmCurrHRA.cmbgamYear.value = ''
                return
            }

            if (parseInt(document.frmCurrHRA.cmbgamYear.value, 10) == parseInt(document.frmCurrHRA.cmbRentedHouseYear.value, 10) && parseInt(document.frmCurrHRA.cmbRFMonth.value, 10) > parseInt(document.frmCurrHRA.cmbgamMonth.value, 10)) {
                //" +fDate.value +"
                alert("Rented house from month cannot be less than  specified month ")
                document.frmCurrHRA.cmbgamYear.value = ''
                document.frmCurrHRA.cmbgamMonth.focus();
                return
                document.frmCurrHRA.cmbgamMonth.focus();
            }
            //-------------------------Till here From Month     

            if (parseInt(document.frmCurrHRA.cmbRentedHouseYear1.value, 10) < parseInt(document.frmCurrHRA.cmbgamYear1.value, 10)) {
                alert("Year cannot exceed  than specified year ")
                document.frmCurrHRA.cmbgamYear1.value = ''
                return
            }


            if (parseInt(document.frmCurrHRA.cmbgamYear1.value, 10) == parseInt(document.frmCurrHRA.cmbRentedHouseYear1.value, 10) && parseInt(document.frmCurrHRA.cmbgamMonth1.value, 10) > parseInt(document.frmCurrHRA.cmbRTMonth.value, 10)) {
                alert("Rented house To month cannot be greater than specified month ")
                document.frmCurrHRA.cmbgamYear1.value = ''
                document.frmCurrHRA.cmbRTMonth.focus();
                return
                document.frmCurrHRA.cmbRTMonth.focus();
            }



            if (parseInt(document.frmCurrHRA.cmbgamYear.value, 10) == parseInt(document.frmCurrHRA.cmbRentedHouseYear1.value, 10) && parseInt(document.frmCurrHRA.cmbgamMonth.value, 10) > parseInt(document.frmCurrHRA.cmbRTMonth.value, 10)) {
                alert("Rented house From month cannot be greater than  specified month ")
                document.frmCurrHRA.cmbgamMonth.value = ''
                document.frmCurrHRA.cmbRTMonth.focus();
                return
                document.frmCurrHRA.cmbRTMonth.focus();
            }

        } //-------------------------Till here To Month     
    }
    else {
        if (document.frmCurrHRA.cmbOwnHouseYear1.value == '' || document.frmCurrHRA.cmbOwnHouseYear.value == '' || document.frmCurrHRA.cmbOFMonth.value == '' || document.frmCurrHRA.cmbOTMonth.value == '') {
            alert("You cannot enter values into the grid without entering own house details")
            document.frmCurrHRA.cmbgaoLTYear1.value = ''
            document.frmCurrHRA.cmbgaoLTYear1.value = ''
            document.frmCurrHRA.cmbgaoMonthO.value = ''
            document.frmCurrHRA.cmbgaoMonthO1.value = ''

            return
        }
        //	
        if (parseInt(document.frmCurrHRA.cmbgaoLTYear1.value, 0) < parseInt(document.frmCurrHRA.DOJY.value, 0)) {
            alert("Year should be greater than the DOJ year1")
            document.frmCurrHRA.cmbgaoLTYear1.focus();
            document.frmCurrHRA.cmbgaoLTYear1.value = ''
            return
            document.frmCurrHRA.cmbgaoLTYear1.value = ''
            document.frmCurrHRA.cmbgaoLTYear1.focus();
        }


        if (parseInt(document.frmCurrHRA.cmbgaoLTYear1.value, 0) == parseInt(document.frmCurrHRA.DOJY.value, 0)) {
            if (parseInt(document.frmCurrHRA.cmbgaoMonthO1.value, 0) < parseInt(document.frmCurrHRA.DOJM.value, 0)) {
                alert("Month should be greater than the DOJ1")
                document.frmCurrHRA.cmbgaoMonthO1.focus();
                document.frmCurrHRA.cmbgaoMonthO1.value = ''
                return
                document.frmCurrHRA.cmbgaoMonthO1.value = ''
                document.frmCurrHRA.cmbgaoMonthO1.focus();

            }
        }



        //

        if (parseInt(document.frmCurrHRA.cmbgaoLTYear1.value, 0) > parseInt(document.frmCurrHRA.hdny.value, 0)) {
            alert("Year cannnot be future date")
            document.frmCurrHRA.cmbgaoLTYear1.focus();
            document.frmCurrHRA.cmbgaoLTYear1.value = ''
            return
            document.frmCurrHRA.cmbgaoLTYear1.value = ''
            document.frmCurrHRA.cmbgaoLTYear1.focus();
        }



        if (document.frmCurrHRA.cmbgaoLTYear.value > document.frmCurrHRA.hdny.value) {
            alert("Year cannnot be future date")
            document.frmCurrHRA.cmbgaoLTYear.focus();
            document.frmCurrHRA.cmbgaoLTYear.value = ''
            return
            document.frmCurrHRA.cmbgaoLTYear.value = ''
            document.frmCurrHRA.cmbgaoLTYear.focus();
        }

        if (parseInt(document.frmCurrHRA.cmbgaoLTYear.value, 10) == parseInt(document.frmCurrHRA.hdny.value, 10)) {
            if (document.frmCurrHRA.cmbgaoMonthO.value != '') {
                if (parseInt(document.frmCurrHRA.cmbgaoMonthO.value, 10) >= parseInt(document.frmCurrHRA.hdnm.value, 10)) {
                    alert("month cannnot be future date")
                    document.frmCurrHRA.cmbgaoMonthO.value = ''
                    document.frmCurrHRA.cmbgaoMonthO.focus();

                    return

                }
            }
        }

        if (parseInt(document.frmCurrHRA.cmbgaoLTYear1.value, 10) == parseInt(document.frmCurrHRA.hdny.value, 10)) {
            if (document.frmCurrHRA.cmbgaoMonthO1.value != '') {
                //alert(parseInt(document.frmCurrHRA.cmbgaoMonthO1.value,0))
                //alert(parseInt(document.frmCurrHRA.hdnm.value,0))
                if (parseInt(document.frmCurrHRA.cmbgaoMonthO1.value, 10) >= parseInt(document.frmCurrHRA.hdnm.value, 10)) {
                    alert("month cannnot be future date")
                    document.frmCurrHRA.cmbgaoMonthO.value = ''
                    document.frmCurrHRA.cmbgaoMonthO.focus();
                    //alert("a")
                    return

                }
            }

        }



        /*
         if(document.frmCurrHRA.cmbgaoLTYear1.value!='' && document.frmCurrHRA.cmbgaoLTYear.value!='' && document.frmCurrHRA.cmbgaoMonthO.value !='' && document.frmCurrHRA.cmbgaoMonthO1.value!='')
         {
         if(parseInt(document.frmCurrHRA.cmbOwnHouseYear1.value,10) < parseInt(document.frmCurrHRA.cmbgaoLTYear1.value,10))
            {
             alert("Year cannot exceed +document.frmCurrHRA.cmbOwnHouseYear1.value+") 
             document.frmCurrHRA.cmbgaoLTYear1.value=''
             return
            }
         //2
         
         if(parseInt(document.frmCurrHRA.cmbgaoLTYear.value,10) > parseInt(document.frmCurrHRA.cmbOwnHouseYear1.value,10))
              {
                alert("Year cannot exceed +document.frmCurrHRA.cmbOwnHouseYear1.value+") 
                document.frmCurrHRA.cmbgaoLTYear1.value =''
                return
              }
              
              if(parseInt(document.frmCurrHRA.cmbgaoLTYear.value,10) < parseInt(document.frmCurrHRA.cmbOwnHouseYear.value,10))
                {
                 alert("own house from year cannot be less than +document.frmCurrHRA.cmbOwnHouseYear.value+")
                 document.frmCurrHRA.cmbgaoLTYear.value=''
                 return
                }
              
              if(parseInt(document.frmCurrHRA.cmbgaoLTYear.value,10) == parseInt(document.frmCurrHRA.cmbOwnHouseYear.value,10) && parseInt(document.frmCurrHRA.cmbOFMonth.value,10) > parseInt(document.frmCurrHRA.cmbgaoMonthO.value,10))
                {
                 //" +fDate.value +"
                 alert("Own house house from month cannot be less than "+document.frmCurrHRA.cmbgaoMonthO.value+" month ")
                 document.frmCurrHRA.cmbgaoMonthO.value=''
                 document.frmCurrHRA.cmbgaoMonthO.focus();
                 return
                 document.frmCurrHRA.cmbgaoMonthO.focus();
                } 
                
            
            
            if(parseInt(document.frmCurrHRA.cmbgaoLTYear.value,10) == parseInt(document.frmCurrHRA.cmbOwnHouseYear1.value,10) && parseInt(document.frmCurrHRA.cmbgaoMonthO.value,10) > parseInt(document.frmCurrHRA.cmbOTMonth.value,10))
                {
                 alert("Own house From month cannot be greater than "+parseInt(document.frmCurrHRA.cmbOTMonth.value,10)+" month ")
                 document.frmCurrHRA.cmbgaoMonthO.value=''
                 document.frmCurrHRA.cmbgaoMonthO.focus();
                 return
                 document.frmCurrHRA.cmbgaoMonthO.focus();
                }      
            
               //----------------
               
                        if(parseInt(document.frmCurrHRA.cmbOwnHouseYear1.value,10) < parseInt(document.frmCurrHRA.cmbgaoLTYear1.value,10))
            {
             alert("Year cannot exceed +document.frmCurrHRA.cmbOwnHouseYear1.value+") 
             document.frmCurrHRA.cmbOwnHouseYear1.value=''
             return
            }
          
           
            if(parseInt(document.frmCurrHRA.cmbgaoLTYear1.value,10) == parseInt(document.frmCurrHRA.cmbOwnHouseYear1.value,10) && parseInt(document.frmCurrHRA.cmbgaoMonthO1.value,10) > parseInt(document.frmCurrHRA.cmbOTMonth.value,10))
                {
                 alert("Own house To month cannot be greater than "+parseInt(document.frmCurrHRA.cmbOTMonth.value,10)+" month ")
                 document.frmCurrHRA.cmbgaoLTYear1.value=''
                 return
                }      
                
            
            if(parseInt(document.frmCurrHRA.cmbgaoLTYear1.value,10) < parseInt(document.frmCurrHRA.cmbOwnHouseYear1.value,10) && parseInt(document.frmCurrHRA.cmbgaoMonthO1.value,10) < parseInt(document.frmCurrHRA.cmbOFMonth.value,10))
                {
                 alert("Own house To month cannot be lesser than "+parseInt(document.frmCurrHRA.cmbOFMonth.value,10)+" month ")
                 document.frmCurrHRA.cmbgaoMonthO1.value=''
                 document.frmCurrHRA.cmbgaoMonthO1.focus(); 
                 return
                 document.frmCurrHRA.cmbgaoMonthO1.focus();
                }      
                
          
         //------------------------------------------------
         }*/
    }
}




//-----------------------

function fnChkWithFromDate(fDate, fMsg) {
    var d1 = "1"
    var m1 = parseInt(document.frmCurrHRA.cmbRTMonth.value);
    var y1 = parseInt(document.frmCurrHRA.cmbRentedHouseYear1.value);
    var message1 = fMsg
    var message2 = '';
    var dtDummy1, dtDummy2


    var d2 = "1"
    var m2 = parseInt(document.frmCurrHRA.cmbRFMonth.value);
    var y2 = parseInt(document.frmCurrHRA.cmbRentedHouseYear.value);
    var msg;
    var fld;
    if (document.frmCurrHRA.cmbRFMonth.value != '' && document.frmCurrHRA.cmbRentedHouseYear.value != '' && document.frmCurrHRA.cmbRTMonth.value != '' && document.frmCurrHRA.cmbRentedHouseYear1.value !== '') {
        msg = "To date should be Greater than or equal to From Date.";
        //msg = "Sorry, You can't have expected date (" + fDate.value + ") referring old dates."
        fld = fDate;
        if (y1 < y2) return (warnInvalid(fld, msg));
        else if (y1 == y2) {
            if (m1 < m2) return (warnInvalid(fld, msg));
            else if (m1 == m2) {
                if (d1 < d2) return (warnInvalid(fld, msg));
            }
        }
        return true;
    }

}//end of function 


function fnChkWithFromDate1(fDate, fMsg) {
    var d1 = "1"
    var m1 = parseInt(document.frmCurrHRA.cmbOTMonth.value);
    var y1 = parseInt(document.frmCurrHRA.cmbOwnHouseYear1.value);
    var message1 = fMsg
    var message2 = '';
    var dtDummy1, dtDummy2


    var d2 = "1"
    var m2 = parseInt(document.frmCurrHRA.cmbOFMonth.value);
    var y2 = parseInt(document.frmCurrHRA.cmbOwnHouseYear.value);
    var msg;
    var fld;
    if (document.frmCurrHRA.cmbOFMonth.value != '' && document.frmCurrHRA.cmbOwnHouseYear.value != '' && document.frmCurrHRA.cmbOTMonth.value != '' && document.frmCurrHRA.cmbOwnHouseYear1.value !== '') {
        msg = "To date should be Greater than or equal to From Date.";
        //msg = "Sorry, You can't have expected date (" + fDate.value + ") referring old dates."
        fld = fDate;
        if (y1 < y2) return (warnInvalid(fld, msg));
        else if (y1 == y2) {
            if (m1 < m2) return (warnInvalid(fld, msg));
            else if (m1 == m2) {
                if (d1 < d2) return (warnInvalid(fld, msg));
            }
        }
        return true;
    }

}//end of function 



function fnChkWithFromDate3(fDate, fMsg) {
    var d1 = "1"
    var m1 = parseInt(document.frmCurrHRA.cmbCTMonth.value);
    var y1 = parseInt(document.frmCurrHRA.cmbcompanyyear1.value);
    var message1 = fMsg
    var message2 = '';
    var dtDummy1, dtDummy2


    var d2 = "1"
    var m2 = parseInt(document.frmCurrHRA.cmbCFMonth.value);
    var y2 = parseInt(document.frmCurrHRA.CmbCompanyYear.value);
    var msg;
    var fld;
    if (document.frmCurrHRA.cmbCFMonth.value != '' && document.frmCurrHRA.CmbCompanyYear.value != '' && document.frmCurrHRA.cmbCTMonth.value != '' && document.frmCurrHRA.cmbcompanyyear1.value !== '') {
        msg = "To date should be Greater than or equal to From Date.";
        //msg = "Sorry, You can't have expected date (" + fDate.value + ") referring old dates."
        fld = fDate;
        if (y1 < y2) return (warnInvalid(fld, msg));
        else if (y1 == y2) {
            if (m1 < m2) return (warnInvalid(fld, msg));
            else if (m1 == m2) {
                if (d1 < d2) return (warnInvalid(fld, msg));
            }
        }
        return true;
    }

}//end of function 

function fnloadmonths() {
    /*
        var d1="1"
        var m1=parseInt(document.frmCurrHRA.cmbgamMonth1.value);
        var y1=parseInt(document.frmCurrHRA.cmbgamYear1.value);
        var d2= "1"
        var m2=parseInt(document.frmCurrHRA.cmbgamMonth.value);
        var y2=parseInt(document.frmCurrHRA.cmbgamYear.value);
        
        if(document.frmCurrHRA.cmbgamMonth.value !='' &&	document.frmCurrHRA.cmbgamYear.value!= '' && document.frmCurrHRA.cmbgamMonth1.value != '' && document.frmCurrHRA.cmbgamYear1.value !=='')
         {
            var curDate=new Date();
            startDate=y2+'-'+m2+'-'+d2;
            endDate=y1+'-'+m1+'-'+d1;
            curDate.DateDiff({interval:"m",date1:startDate,date2:endDate});
            //alert(curDate.difference);
            document.frmCurrHRA.txtgamNo.value = curDate.difference +1
        }
    
    */
}




function fnChkWithFromDate4(fDate, fMsg) {



    var d1 = "1"
    var m1 = parseInt(document.frmCurrHRA.cmbgamMonth1.value);
    var y1 = parseInt(document.frmCurrHRA.cmbgamYear1.value);
    var message1 = fMsg
    var message2 = '';
    var dtDummy1, dtDummy2


    var d2 = "1"
    var m2 = parseInt(document.frmCurrHRA.cmbgamMonth.value);
    var y2 = parseInt(document.frmCurrHRA.cmbgamYear.value);
    var msg;
    var fld;




    if (document.frmCurrHRA.cmbgamMonth.value != '' && document.frmCurrHRA.cmbgamYear.value != '' && document.frmCurrHRA.cmbgamMonth1.value != '' && document.frmCurrHRA.cmbgamYear1.value !== '') {

        //var curDate=new Date();
        //startDate=y2+'-'+m2+'-'+d2;
        //endDate=y1+'-'+m1+'-'+d1;
        //curDate.DateDiff({interval:"m",date1:startDate,date2:endDate});
        //alert(curDate.difference);
        //document.frmCurrHRA.txtgamNo.value = curDate.difference +1
        //txtgamMonthlyRent  txtgamNo  txtgamTotalRent

        msg = "To date should be Greater than or equal to From Date.";
        //msg = "Sorry, You can't have expected date (" + fDate.value + ") referring old dates."
        fld = fDate;
        if (y1 < y2) return (warnInvalid(fld, msg));
        else if (y1 == y2) {
            if (m1 < m2) return (warnInvalid(fld, msg));
            else if (m1 == m2) {
                if (d1 < d2) return (warnInvalid(fld, msg));
            }
        }
        return true;

    }

}//end of function 

function fnChkWithFromDate6(fDate, fMsg) {
    var d1 = "1"
    var m1 = parseInt(document.frmCurrHRA.cmbgaoMonthO1.value);
    var y1 = parseInt(document.frmCurrHRA.cmbgaoLTYear1.value);
    var message1 = fMsg
    var message2 = '';
    var dtDummy1, dtDummy2


    var d2 = "1"
    var m2 = parseInt(document.frmCurrHRA.cmbgaoMonthO.value);
    var y2 = parseInt(document.frmCurrHRA.cmbgaoLTYear.value);
    var msg;
    var fld;
    if (document.frmCurrHRA.cmbgaoMonthO.value != '' && document.frmCurrHRA.cmbgaoLTYear.value != '' && document.frmCurrHRA.cmbgaoMonthO1.value != '' && document.frmCurrHRA.cmbgaoLTYear1.value !== '') {
        msg = "To date should be Greater than or equal to From Date.";
        //msg = "Sorry, You can't have expected date (" + fDate.value + ") referring old dates."
        fld = fDate;
        if (y1 < y2) return (warnInvalid(fld, msg));
        else if (y1 == y2) {
            if (m1 < m2) return (warnInvalid(fld, msg));
            else if (m1 == m2) {
                if (d1 < d2) return (warnInvalid(fld, msg));
            }
        }
        return true;
    }

}//end of function 


function fnDateRange(tbody1) {
    var Lvalue = parseInt(document.frmCurrHRA.cmbgamMonth.value, 10)   //from month
    var Lvalue2 = parseInt(document.frmCurrHRA.cmbgamMonth1.value, 10)   //to month
    var Lvalue1 = parseInt(document.frmCurrHRA.cmbgamYear.value, 10)     //toyear grid
    var Flag = 0
    //4,5,6,7
    var HrsArray = fnGetMultiColValues('CONTACT_DET', 'CONTACT_ENT', '3', 2)   // from month
    var HrsArray2 = fnGetMultiColValues('CONTACT_DET', 'CONTACT_ENT', '5', 2) // To month
    var HrsArray1 = fnGetMultiColValues('CONTACT_DET', 'CONTACT_ENT', '6', 2) // To year
    var HrsArray3 = fnGetMultiColValues('CONTACT_DET', 'CONTACT_ENT', '4', 2) //from year
    var radioSelected1 = document.frmCurrHRA.R1.length
    var radioSelected = fnGetCurrRowNo(tbody1)

    if (document.frmCurrHRA.cmbgamMonth.value != '' && document.frmCurrHRA.cmbgamYear.value != '') {
        for (HrsArrayLen = 0; HrsArrayLen < HrsArray.length; HrsArrayLen++) {


            if (parseInt(radioSelected, 10) != parseInt(HrsArrayLen, 10)) {
                if (parseInt(document.frmCurrHRA.cmbgamYear1.value, 10) == parseFloat(HrsArray1[HrsArrayLen][0])) {
                    if (Lvalue == parseFloat(HrsArray2[HrsArrayLen][0])) {
                        document.frmCurrHRA.cmbgamMonth.value = ''
                        document.frmCurrHRA.cmbgamMonth.focus();
                        return
                        document.frmCurrHRA.cmbgamMonth.value = ''
                        document.frmCurrHRA.cmbgamMonth.focus();
                    }
                }
                var FinYear1 = parseInt(document.frmCurrHRA.FNY1.value, 10)
                var FinYear2 = parseInt(document.frmCurrHRA.FNY.value, 10)


                if (document.frmCurrHRA.cmbgamYear.value != '' && document.frmCurrHRA.cmbgamYear1.value != '') {
                    if (parseFloat(HrsArray3[HrsArrayLen][0]) == parseInt(FinYear1, 10) && parseInt(document.frmCurrHRA.cmbgamYear1.value, 10) == parseInt(FinYear2, 10)) {

                        if (parseInt(document.frmCurrHRA.cmbgamYear1.value, 10) > parseFloat(HrsArray3[HrsArrayLen][0])) {
                            //  alert("Dates has to be in the specified range1")
                            //return
                        }
                    }

                    //alert(parseInt(document.frmCurrHRA.cmbgamYear.value,10))
                    //alert(parseFloat(HrsArray1[HrsArrayLen][0]))
                    //alert(parseInt(document.frmCurrHRA.cmbgamMonth.value,10))
                    //alert(parseFloat(HrsArray[HrsArrayLen][0]))
                    //alert(parseFloat(HrsArray3[HrsArrayLen][0]))



                    if (parseInt(document.frmCurrHRA.cmbgamYear.value, 10) < parseFloat(HrsArray1[HrsArrayLen][0])) {
                        if (parseInt(document.frmCurrHRA.cmbgamYear.value, 10) <= parseFloat(HrsArray3[HrsArrayLen][0])) {

                            if (parseInt(document.frmCurrHRA.cmbgamMonth.value, 10) < parseFloat(HrsArray[HrsArrayLen][0])) {
                                //  alert(parseInt(document.frmCurrHRA.cmbgamYear.value,10))
                                //alert(parseFloat(HrsArray3[HrsArrayLen][0])) 
                                alert("Dates has to be in the specified Range1")
                                document.frmCurrHRA.cmbgamMonth.value = ''
                                document.frmCurrHRA.cmbgamYear.value = ''
                                document.frmCurrHRA.cmbgamMonth.focus();

                                return
                            }
                        }

                    }



                    //--
                    if (parseFloat(HrsArray3[HrsArrayLen][0]) == parseInt(FinYear1, 10) && parseInt(document.frmCurrHRA.cmbgamYear1.value, 10) == parseInt(FinYear2, 10)) {
                        if (parseInt(Lvalue, 10) < parseFloat(HrsArray[HrsArrayLen][0]) && parseInt(Lvalue2, 10) >= parseFloat(HrsArray1[HrsArrayLen][0])) {
                            alert("Dates has to be in the specified range")
                            return
                        }
                    }
                }

                //1	                    
                if (document.frmCurrHRA.cmbgamYear.value != '' && document.frmCurrHRA.cmbgamYear1.value != '') {
                    //To year [Cmb]            2007                               Gridd array2                      2007 
                    if (parseInt(Lvalue1, 10) == parseInt(FinYear1, 10) && parseFloat(HrsArray1[HrsArrayLen][0]) == parseInt(FinYear2, 10)) {

                        if (parseInt(Lvalue, 10) < parseFloat(HrsArray[HrsArrayLen][0]) && parseInt(Lvalue2, 10) >= parseFloat(HrsArray[HrsArrayLen][0])) {
                            document.frmCurrHRA.cmbgamMonth.value = ''
                            document.frmCurrHRA.cmbgamMonth.focus();
                            alert("Dates has to be in the specified range")
                            return
                            document.frmCurrHRA.cmbgamMonth.value = ''
                            document.frmCurrHRA.cmbgamMonth.focus();
                        }
                    }
                }

                //2		
                if (document.frmCurrHRA.cmbgamYear.value != '' && document.frmCurrHRA.cmbgamYear1.value != '') {
                    if (parseInt(Lvalue1, 10) == parseFloat(HrsArray1[HrsArrayLen][0]) && parseFloat(HrsArray1[HrsArrayLen][0]) == parseFloat(HrsArray3[HrsArrayLen][0])) {
                        if (parseInt(Lvalue, 10) < parseFloat(HrsArray[HrsArrayLen][0]) && parseInt(Lvalue2, 10) >= parseFloat(HrsArray2[HrsArrayLen][0]) || parseInt(Lvalue2, 10) == parseFloat(HrsArray[HrsArrayLen][0])) {
                            alert("Dates has to be in the specified range")
                            document.frmCurrHRA.cmbgamMonth.value = ''
                            document.frmCurrHRA.cmbgamMonth.focus();
                            return
                            document.frmCurrHRA.cmbgamMonth.value = ''
                            document.frmCurrHRA.cmbgamMonth.focus();
                        }
                    }

                }
                //3	

                //var Lvalue  = parseInt(document.frmCurrHRA.cmbgamMonth.value,10)   //from month
                //var Lvalue2  = parseInt(document.frmCurrHRA.cmbgamMonth1.value,10)   //to month
                //var Lvalue1 = parseInt(document.frmCurrHRA.cmbgamYear.value,10)     //toyear grid
                //var Flag=0
                //4,5,6,7
                //var HrsArray  = fnGetMultiColValues('CONTACT_DET','CONTACT_ENT','3',2)   // from month
                //var HrsArray2  = fnGetMultiColValues('CONTACT_DET','CONTACT_ENT','5',2) // To month
                //var HrsArray1 =  fnGetMultiColValues('CONTACT_DET','CONTACT_ENT','6',2) // To year
                //var HrsArray3 = fnGetMultiColValues('CONTACT_DET','CONTACT_ENT','4',2) //from year
                //var Lvalue  = parseInt(document.frmCurrHRA.cmbgamMonth.value,10)
                //alert(parseFloat(HrsArray1[HrsArrayLen][0]))
                //alert(parseInt(document.frmCurrHRA.cmbgamYear.value,10))



                if (parseFloat(HrsArray1[HrsArrayLen][0]) > parseInt(document.frmCurrHRA.cmbgamYear.value, 10)) {
                    if (parseInt(Lvalue, 10) > parseFloat(HrsArray[HrsArrayLen][0])) {

                        //      alert("Dates has to be in the specified range5")
                        //    document.frmCurrHRA.cmbgamMonth.value =''
                        //    document.frmCurrHRA.cmbgamMonth.focus();
                        // return
                        //document.frmCurrHRA.cmbgamMonth.value =''
                        // document.frmCurrHRA.cmbgamMonth.focus();
                    }
                }


                //4	  


                if (parseFloat(HrsArray1[HrsArrayLen][0]) == parseInt(document.frmCurrHRA.cmbgamYear.value, 10) && parseInt(document.frmCurrHRA.cmbgamYear.value, 10) != parseFloat(HrsArray3[HrsArrayLen][0])) {
                    if (parseInt(Lvalue, 10) <= parseFloat(HrsArray[HrsArrayLen][0]) && parseInt(Lvalue, 10) <= parseFloat(HrsArray2[HrsArrayLen][0])) {
                        document.frmCurrHRA.cmbgamMonth.value = ''
                        document.frmCurrHRA.cmbgamMonth.focus();
                        alert("Dates has to be in the specified range")
                        return

                    }
                }
                //5		
                if (parseInt(Lvalue1, 10) == parseFloat(HrsArray3[HrsArrayLen][0])) {
                    if (parseInt(Lvalue, 10) >= parseFloat(HrsArray[HrsArrayLen][0]) && parseInt(Lvalue, 10) <= parseFloat(HrsArray2[HrsArrayLen][0])) {
                        alert("Dates has to be in the specified range")
                        document.frmCurrHRA.cmbgamMonth.value = ''
                        document.frmCurrHRA.cmbgamMonth.focus();
                        return
                        document.frmCurrHRA.cmbgamMonth.value = ''
                        document.frmCurrHRA.cmbgamMonth.focus();
                    }
                }

            }
        }
    }
}


//-----------------------------------------------------------
function fnDateRange1(tbody1) {


    var Lvalue = parseInt(document.frmCurrHRA.cmbgaoMonthO.value, 10)   //from month
    var Lvalue2 = parseInt(document.frmCurrHRA.cmbgaoMonthO1.value, 10)   //to month
    var Lvalue1 = parseInt(document.frmCurrHRA.cmbgaoLTYear.value, 10)     //toyear grid
    var Flag = 0
    //4,5,6,7
    //	var HrsArray  = fnGetMultiColValues('CONTACT_DET1','CONTACT_ENT1','4',2)   // from month
    //	var HrsArray2  = fnGetMultiColValues('CONTACT_DET1','CONTACT_ENT1','6',2) // To month
    //	var HrsArray1 =  fnGetMultiColValues('CONTACT_DET1','CONTACT_ENT1','7',2) // To year
    //	var HrsArray3 = fnGetMultiColValues('CONTACT_DET1','CONTACT_ENT1','5',2) //from year
    //	

    var HrsArray = fnGetMultiColValues('CONTACT_DET1', 'CONTACT_ENT1', '6', 2)   // from month
    var HrsArray2 = fnGetMultiColValues('CONTACT_DET1', 'CONTACT_ENT1', '8', 2) // To month
    var HrsArray1 = fnGetMultiColValues('CONTACT_DET1', 'CONTACT_ENT1', '9', 2) // To year
    var HrsArray3 = fnGetMultiColValues('CONTACT_DET1', 'CONTACT_ENT1', '7', 2) //from year


    var radioSelected1 = document.frmCurrHRA.R2.length
    var radioSelected = fnGetCurrRowNo(tbody1)






    if (document.frmCurrHRA.cmbgaoMonthO.value != '' && document.frmCurrHRA.cmbgaoLTYear.value != '') {
        for (HrsArrayLen = 0; HrsArrayLen < HrsArray.length; HrsArrayLen++) {
            if (parseInt(radioSelected, 10) != parseInt(HrsArrayLen, 10)) {
                if (parseInt(document.frmCurrHRA.cmbgaoLTYear1.value, 10) == parseFloat(HrsArray1[HrsArrayLen][0])) {
                    if (Lvalue == parseFloat(HrsArray2[HrsArrayLen][0])) {

                        //	        document.frmCurrHRA.cmbgaoMonthO.value =''
                        //	        document.frmCurrHRA.cmbgaoMonthO.focus();
                        ////	        return
                        //        document.frmCurrHRA.cmbgaoMonthO.value =''
                        //      document.frmCurrHRA.cmbgaoMonthO.focus();
                    }
                }
                var FinYear1 = parseInt(document.frmCurrHRA.FNY1.value, 10)
                var FinYear2 = parseInt(document.frmCurrHRA.FNY.value, 10)

                if (document.frmCurrHRA.cmbgaoLTYear.value == parseFloat(HrsArray3[HrsArrayLen][0])) {
                    if (document.frmCurrHRA.cmbgaoMonthO.value == parseFloat(HrsArray[HrsArrayLen][0])) {
                    }
                }

                if (document.frmCurrHRA.cmbgaoLTYear.value == parseFloat(HrsArray1[HrsArrayLen][0])) {
                    if (document.frmCurrHRA.cmbgaoMonthO1.value == parseFloat(HrsArray2[HrsArrayLen][0])) {
                    }
                }


                if (document.frmCurrHRA.cmbgaoLTYear.value != '' && document.frmCurrHRA.cmbgaoLTYear1.value != '') {
                    if (parseFloat(HrsArray3[HrsArrayLen][0]) == parseInt(FinYear1, 10) && parseInt(document.frmCurrHRA.cmbgaoLTYear1.value, 10) == parseInt(FinYear2, 10)) {

                        if (parseInt(document.frmCurrHRA.cmbgaoLTYear1.value, 10) > parseFloat(HrsArray3[HrsArrayLen][0])) {

                        }
                    }

                    //--
                    if (parseFloat(HrsArray3[HrsArrayLen][0]) == parseInt(FinYear1, 10) && parseInt(document.frmCurrHRA.cmbgaoLTYear1.value, 10) == parseInt(FinYear2, 10)) {
                        if (parseInt(Lvalue, 10) < parseFloat(HrsArray[HrsArrayLen][0]) && parseInt(Lvalue2, 10) >= parseFloat(HrsArray1[HrsArrayLen][0])) {

                        }
                    }
                }

                //1	                    
                if (document.frmCurrHRA.cmbgaoLTYear.value != '' && document.frmCurrHRA.cmbgaoLTYear1.value != '') {
                    //To year [Cmb]            2007                               Gridd array2                      2007 
                    if (parseInt(Lvalue1, 10) == parseInt(FinYear1, 10) && parseFloat(HrsArray1[HrsArrayLen][0]) == parseInt(FinYear2, 10)) {

                        if (parseInt(Lvalue, 10) < parseFloat(HrsArray[HrsArrayLen][0]) && parseInt(Lvalue2, 10) >= parseFloat(HrsArray[HrsArrayLen][0])) {
                        }
                    }
                }

                //2		
                if (document.frmCurrHRA.cmbgaoLTYear.value != '' && document.frmCurrHRA.cmbgaoLTYear1.value != '') {
                    if (parseInt(Lvalue1, 10) == parseFloat(HrsArray1[HrsArrayLen][0]) && parseFloat(HrsArray1[HrsArrayLen][0]) == parseFloat(HrsArray3[HrsArrayLen][0])) {
                        if (parseInt(Lvalue, 10) < parseFloat(HrsArray[HrsArrayLen][0]) && parseInt(Lvalue2, 10) >= parseFloat(HrsArray2[HrsArrayLen][0]) || parseInt(Lvalue2, 10) == parseFloat(HrsArray[HrsArrayLen][0])) {
                        }
                    }

                }
                //3		

                if (parseFloat(HrsArray1[HrsArrayLen][0]) > parseInt(document.frmCurrHRA.cmbgaoLTYear.value, 10)) {
                    if (parseInt(Lvalue, 10) > parseFloat(HrsArray[HrsArrayLen][0])) {
                    }
                }
                //4	  

                if (parseFloat(HrsArray1[HrsArrayLen][0]) == parseInt(document.frmCurrHRA.cmbgaoLTYear.value, 10) && parseInt(document.frmCurrHRA.cmbgaoLTYear.value, 10) != parseFloat(HrsArray3[HrsArrayLen][0])) {
                    if (parseInt(Lvalue, 10) <= parseFloat(HrsArray[HrsArrayLen][0]) && parseInt(Lvalue, 10) <= parseFloat(HrsArray2[HrsArrayLen][0])) {
                    }
                }
                //5		
                if (parseInt(Lvalue1, 10) == parseFloat(HrsArray3[HrsArrayLen][0])) {
                    if (parseInt(Lvalue, 10) >= parseFloat(HrsArray[HrsArrayLen][0]) && parseInt(Lvalue, 10) <= parseFloat(HrsArray2[HrsArrayLen][0])) {
                    }
                }

            }
        }
    }
}


/* Alpha Numeric Check  */

function alphaNumCheckold(txt, msg) {
    string1 = "ABCDEFGHIJKLMNOPQRSTUVWXYZ., -_0123456789*+@():;/\n\r";
    if (emptyCheck(txt)) return true;
    //if (!isNaN(txt.value)) return(clearText1(txt,msg));
    string2 = txt.value.toUpperCase();
    for (i = 0; i < string2.length; i++) {
        if (string1.indexOf(string2.charAt(i)) < 0)
            return (clearText1(txt, msg));
    }
    if (txt.name == "txtgaoPanNo") {
        var pan = /^([A-Z a-z]{5})+([0-9]{4})+([A-Z a-z]{1})$/;
        if (!(txtgaoPanNo.value.match(pan))) {
            alert("PAN no. should be in correct format");
            txtgaoPanNo.focus();
            return false;
        }
        //    alert(txt.name)
    }

    //30/12/16

    if (txt.name == "txtgamLenPAn") {
        var pan1 = /^([A-Z a-z]{5})+([0-9]{4})+([A-Z a-z]{1})$/;

        if (!(document.frmCurrHRA.txtgamLenPAn.value.match(pan1))) {
            alert("PAN no. should be in correct format");
            document.frmCurrHRA.txtgamLenPAn.focus();
            return false;
        }
    }


    return true;
}
/* end of function */

/* end of function */

function fngetfocus() {
    var HrsArray = fnGetMultiColValues('CONTACT_DET', 'CONTACT_ENT', '3', 2)
  	<%if (BlnRecord == false)
        {%>
    if (HrsArray == '') {
        document.frmCurrHRA.cmbgamMonth.value = document.frmCurrHRA.cmbRFMonth.value
        document.frmCurrHRA.cmbgamYear.value = document.frmCurrHRA.cmbRentedHouseYear.value
        document.frmCurrHRA.cmbgamMonth1.value = document.frmCurrHRA.cmbRTMonth.value
        document.frmCurrHRA.cmbgamYear1.value = document.frmCurrHRA.cmbRentedHouseYear1.value


        var d1 = "1"
        var m1 = parseInt(document.frmCurrHRA.cmbgamMonth1.value);
        var y1 = parseInt(document.frmCurrHRA.cmbgamYear1.value);
        var d2 = "1"
        var m2 = parseInt(document.frmCurrHRA.cmbgamMonth.value);
        var y2 = parseInt(document.frmCurrHRA.cmbgamYear.value);
        if (document.frmCurrHRA.cmbgamMonth.value != '' && document.frmCurrHRA.cmbgamYear.value != '' && document.frmCurrHRA.cmbgamMonth1.value != '' && document.frmCurrHRA.cmbgamYear1.value !== '') {
            //var curDate=new Date();
            //startDate=y2+'-'+m2+'-'+d2;
            //endDate=y1+'-'+m1+'-'+d1;
            //curDate.DateDiff({interval:"m",date1:startDate,date2:endDate});
            //document.frmCurrHRA.txtgamNo.value = curDate.difference +1
        }





    }
	<%}%>
    var HrsArray1 = fnGetMultiColValues('CONTACT_DET1', 'CONTACT_ENT1', '6', 2)
<%if (BlnRecord1 == false)
        {%>
    if (HrsArray == '') {
        //document.frmCurrHRA.cmbgaoMonthO.value = document.frmCurrHRA.cmbOFMonth.value
        //document.frmCurrHRA.cmbgaoLTYear.value = document.frmCurrHRA.cmbOwnHouseYear.value
        //document.frmCurrHRA.cmbgaoMonthO1.value = document.frmCurrHRA.cmbOTMonth.value 
        //document.frmCurrHRA.cmbgaoLTYear1.value = document.frmCurrHRA.cmbOwnHouseYear1.value  
    }
    <%}%>
<%if (Request.QueryString["s"] == "y")
        {%>
    document.getElementById("lSubmit").focus()
<%}%>

    /*if(document.frmCurrHRA.ChkOH.checked ==true)
    {
        txtOHIncome.disabled =false
    }
    else
    {
        txtOHIncome.disabled = true
    } */
}

        function fnCheckOwnHouseAmt() {
            //ChkOHtxtOHIncome
            if (document.frmCurrHRA.ChkOH.checked == true) {
                txtOHIncome.disabled = false
            }
            else {
                txtOHIncome.value = ''
                txtOHIncome.disabled = true


            }
        }
        function fnGrossSal() {
            var GS
            if (txtGrossSalary.value != '') {
                GS = 10 / 100 * parseInt(txtGrossSalary.value, 10)

                txtRentPaid.value = GS
            }

        }
        //-->
        function fnTemp() {
            if (document.frmCurrHRA.OptOH[1].value != 'O') {
                // alert("Not possible")
            }
        }

        function fncheckD() {
            if (txtOHIncome.value == '' && txttaxamount.value != '') {
                if (txttaxamount.value != '0') {
                    alert("Annual rent cannot be lesser than municipal tax")
                    txtOHIncome.focus();
                    return
                    txtOHIncome.focus();
                }
            }

            if (txtOHIncome.value == '') {
                txtNetAmount.value = ''
                txtrate30.value = ''
                txtNetAdjAmt.value = ''
            }

            if (txtOHIncome.value != '') {
                if (txttaxamount.value == '') {
                    txttaxamount.value = '0'
                }




                if (parseFloat(txtOHIncome.value) < parseFloat(txttaxamount.value)) {
                    alert("Annual rent cannot be lesser than municipal tax")
                    txtOHIncome.focus();
                    return
                    txtOHIncome.focus();
                }

                //	else
                //	if (parseFloat(txttaxamount.value)>30000)
                //	{
                //	    
                //	    alert("Municipal tax amount should not greater than 300001")
                //	    //txttaxamount.value=''
                //	   txtNetAmount.value=''
                //		txtrate30.value=''
                //		txtNetAdjAmt.value=''
                //		
                //	    txtOHIncome.focus();
                //	    return 
                //	    txtOHIncome.focus();
                //	 
                //	}
                //	 
                var d = parseFloat(txttaxamount.value)
                if (txttaxamount.value == 'NaN') {
                    d = 0
                }



                var e = parseFloat(txtNetAmount.value)
                if (txtNetAmount.value == 'NaN') {
                    e = 0
                }

                var a = parseFloat(txtOHIncome.value) - parseFloat(d)
                var b = (parseFloat(e) * 30 / 100)

                //var c  = parseFloat(txtNetAmount.value)-parseFloat(b)  
                var c = parseFloat(e) - (parseFloat(e) * 30 / 100)


                txtNetAmount.value = a
                txtNetAdjAmt.value = c
                txtrate30.value = b
            }

        }
        function fnAnnualHouseAmt() {



            if (txtOHIncome.value == '' && txttaxamount.value != '') {
                if (txttaxamount.value != '0') {
                    //alert("Annual rent cannot be lesser than municipal tax")
                    //txtOHIncome.focus();
                    //return
                    //txtOHIncome.focus();
                }
            }

            if (txtOHIncome.value != '') {
                if (txttaxamount.value == '') {
                    txttaxamount.value = '0'
                }
                if (parseFloat(txtOHIncome.value) < parseFloat(txttaxamount.value)) {
                    //alert("Annual rent cannot be lesser than municipal tax")
                    //txtOHIncome.focus();
                    //return
                    //txtOHIncome.focus();
                }

                var d = parseFloat(txttaxamount.value)
                if (txttaxamount.value == 'NaN') {
                    d = 0
                }

                //    if (d>30000)
                //	{
                //	    
                //	    alert("Municipal tax amount should not greater than 30000")
                //	        
                //	    //txttaxamount.value='';
                //	   txtNetAmount.value='0';
                //		txtrate30.value='0';
                //		txtNetAdjAmt.value='0';
                //		
                //	    txttaxamount.focus();
                //	    return 
                //	    txttaxamount.focus();
                //	 
                //	}


                var e = parseFloat(txtNetAmount.value)
                if (txtNetAmount.value == 'NaN') {
                    e = 0
                }

                var a = parseFloat(txtOHIncome.value) - parseFloat(d)
                var b = (parseFloat(e) * 30 / 100)

                //var c  = parseFloat(txtNetAmount.value)-parseFloat(b)  
                var c = parseFloat(e) - (parseFloat(e) * 30 / 100)


                txtNetAmount.value = Math.round(a)
                txtNetAdjAmt.value = Math.round(c)
                txtrate30.value = Math.round(b)
            }
        }


        function fncalcTotRent() {
            if (txtgamMonthlyRent.value >= 10000) {
                alert("Please submit your rental agreement")
            }
            var a = txtgamNo.value * parseFloat(txtgamMonthlyRent.value)
            txtgamTotalRent.value = a
            hdnTotRent.value = a;
            if (txtgamTotalRent.value == 'NaN') {
                txtgamTotalRent.value = 0
                hdnTotRent.value = 0;
            }

        }

        function fnEnableDisable() {

            if (ChkSel2.checked == false)
            {

            }
           else if (ChkSel2.checked == false && (rblOwnHouse_0.checked == true || rblOwnHouse_1.checked == true || rblOwnHouse_2.checked == true)) {
                rblOwnHouse_0.checked = false;
                rblOwnHouse_1.checked = false;
                rblOwnHouse_2.checked = false;
                alert("Please select OwnHouse before selecting Self Occupied/Given for Rent/Out of Station");
            }
            else {
                if (rblOwnHouse_1.checked == true || rblOwnHouse_2.checked == true) {
                    tempv.value = 'A';
                    document.getElementById("tblHouse").style.display = 'block';
                    document.getElementById("tblHouse").style.visibility = "visible";
                }
                else {
                    document.getElementById("tblHouse").style.display = 'none';
                    document.getElementById("tblHouse").style.visibility = "hidden";
                    tempv.value = 'A';
                }
            }

            //   if(document.frmCurrHRA.OptOH[1].checked==true || document.frmCurrHRA.OptOH[2].checked==true)
            //	{
            //		tempv.value ='A'
            //		document.getElementById("tblHouse").style.display = 'block';
            //	}
            //	else
            //	{
            //	document.getElementById("tblHouse").style.display = 'none';
            //		tempv.value ='A'	
            //		//document.frmCurrHRA.cmbRFMonth.value =''
            //		//document.frmCurrHRA.cmbRTMonth.value =''
            //		
            ////		document.frmCurrHRA.cmbOTMonth.value =''
            ////		document.frmCurrHRA.cmbCFMonth.value =''
            ////		document.frmCurrHRA.cmbCTMonth.value =''
            ////		document.frmCurrHRA.cmbRentedHouseYear.value=''
            ////		document.frmCurrHRA.cmbRentedHouseYear1.value  =''
            //		
            ////		document.frmCurrHRA.cmbcompanyyear1.value= ''
            ////		document.frmCurrHRA.CmbCompanyYear.value = ''
            //	//	document.frmCurrHRA.cmbOwnHouseYear1.value= ''
            //	//	document.frmCurrHRA.cmbOwnHouseYear.value= ''
            //	  

            //  }
        }

        function fnClickHouse() {
            if (rblOwnHouse_0.checked == true || rblOwnHouse_1.checked == true || rblOwnHouse_2.checked == true) {
                ddlOwnHouseYear1.SelectedValue = "Select";
                ddlOwnHouseYear.SelectedValue = "Select";
                ddlOTMonth.SelectedValue = "Select";
                ddlOFMonth.SelectedValue = "Select";

                //alert(document.getElementById("OptOH").contains)

            }
        }
        function fnPrompt() {
            if (rblOwnHouse_0.checked == false && rblOwnHouse_1.checked == false && rblOwnHouse_2.checked == false) {
                alert("Please select self occupied / rented / Out of station")
                return
            }
            fnOwnHouse();

        }

        function SpaceCheck(clt) {

            var strUserId = clt.value


            if (hasSpaces(strUserId)) {
                alert("Spaces are not allowed")
                clt.value = ""
                clt.focus()
                return false;
            }
            return true;
        }

        function zerocheck(ctrl) {
            if (ctrl.value == 0 && ctrl.value != '') {
                alert("entered number should be greater than zero")
                ctrl.value == ''
                ctrl.focus();
                return
                ctrl.value == ''
                ctrl.focus();
            }
        }

        function fnClearHeaderDtls() {
            if (document.frmCurrHRA.hdnCTag.value == 'Y') {
                txtGrossSalary.value = ''
                txtRentPaid.value = ''
                ChkSel3.checked = false
                document.frmCurrHRA.cmbCFMonth.value = ''
                document.frmCurrHRA.CmbCompanyYear.value = ''
                document.frmCurrHRA.cmbcompanyyear1.value = ''
                document.frmCurrHRA.cmbCTMonth.value = ''
            }
            if (document.frmCurrHRA.hdnRTag.value == 'Y') {

                ChkSel1.checked = false
                document.frmCurrHRA.cmbRFMonth.value = ''
                document.frmCurrHRA.cmbRTMonth.value = ''
                document.frmCurrHRA.cmbRentedHouseYear.value = ''
                document.frmCurrHRA.cmbRentedHouseYear1.value = ''
            }
            //if(document.frmCurrHRA.OptOH[0].checked == false && document.frmCurrHRA.OptOH[1].checked == false && document.frmCurrHRA.OptOH[2].checked == false)
            //	{
            //		ChkSel2.checked =false
            //		document.frmCurrHRA.cmbOFMonth.value =''
            //		document.frmCurrHRA.cmbOwnHouseYear.value =''
            //		document.frmCurrHRA.cmbOTMonth.value =''
            //		document.frmCurrHRA.cmbOwnHouseYear1.value =''
            //	}
        }



        function openWindow(url) {
            var browser_type = navigator.appName
            var browser_version = parseInt(navigator.appVersion)
            var wd = 700;//screen.width;
            var ht = 445;//screen.height;	

            if (browser_type == "Microsoft Internet Explorer" && browser_version >= 4) {
                // alert("in iff")
                window.open(url, "", "scrollbars=yes,resizable=yes,external.maximized=yes,ControlBox=no,top=40,left=40 width=" + wd + ",height=" + ht)
            } else if (browser_type == "Netscape" && browser_version >= 4) {
                windowFeatures = 'width=' + wd + ',height=' + ht + ',ControlBox=no,ControlBox=no,toolbar=0,location=0,directories=0,status=0,menuBar=0,titlebar=0,scrollBars=0,resizable=0,screenx=0,screeny=0';
                //alert("in else")
                return window.open(url, "win", windowFeatures)
            }
        }


        //New Funtion for Finding the Month a year Difference to support IE.5.0

        function fnCalMonths(m1, m2, y1, y2) {

            var e = document.getElementById(m1);
            m1 = e.options[e.selectedIndex].value;


            var e1 = document.getElementById(m2);
            m2 = e1.options[e1.selectedIndex].value;

            var e2 = document.getElementById(y1);
            y1 = e2.options[e2.selectedIndex].value;

            var e3 = document.getElementById(y2);
            y2 = e3.options[e3.selectedIndex].value;


            var V
            var V1
            var V2
            var d1 = 1
            var d2 = 1

            if (m1 != '' && m2 != '' && y1 != '' && y2 != '') {
                if (parseInt(y1, 10) == parseInt(y2, 10)) {
                    V1 = parseInt(m2, 10) - parseInt(m1, 10)
                    V = parseInt(V1, 10) + 1;
                }
                else {
                    V1 = 12 - parseInt(m1, 10)
                    V = parseInt(V1, 10) + 1 + parseInt(m2, 10)
                }
                txtgamNo.value = V;
                txtgamNo.Text = V;
                hdnNoMonths.value = V;
            }
        }



    </script>

    <script type="text/javascript" language="javascript">


        function fnDelRemObjects() {
            document.getElementById("11").style.visibility = "hidden";
            document.getElementById("123").style.visibility = "hidden";
            document.getElementById("tblRentedRow").style.visibility = "hidden";
            document.getElementById("tblRentedRow").style.display = 'none';

            //disabling owned house
            document.getElementById("6").style.visibility = "hidden";
            document.getElementById("66").style.visibility = "hidden";
            document.getElementById("trLine").style.visibility = "hidden";
            document.getElementById("trLine1").style.visibility = "hidden";
            document.getElementById("6").style.display = 'none';
            document.getElementById("tblHouse").style.display = 'none';
            document.getElementById("66").style.display = 'none';
            document.getElementById("trLine").style.display = 'none';
            document.getElementById("trLine1").style.display = 'none';

            //Disabling Company
            document.getElementById("12").style.visibility = "hidden";
            document.getElementById("144").style.visibility = "hidden";
            document.getElementById("12").style.display = 'none';

            document.getElementById("btnSubmit").style.visibility = "visible";
            document.getElementById("btnReset").style.visibility = "visible";
            document.getElementById("btnCanel").style.visibility = "visible";
        }


        function fnDelRentCompHouses() {
            document.getElementById("11").style.visibility = "hidden";
            document.getElementById("123").style.visibility = "hidden";
            document.getElementById("tblRentedRow").style.visibility = "hidden";
            document.getElementById("tblRentedRow").style.display = 'none';
            document.getElementById("Tr1").style.visibility = "hidden";
            document.getElementById("Tr1").style.display = 'none';

            //disabling tblHouse
            document.getElementById("tblHouse").style.display = 'none';
            document.getElementById("tblHouse").style.visibility = "hidden";

            //disabling  Company house
            document.getElementById("12").style.visibility = "hidden";
            document.getElementById("144").style.visibility = "hidden";
            document.getElementById("144").style.display = "none";
            document.getElementById("12").style.display = 'none';

            document.getElementById("btnSubmit").style.visibility = "visible";
            document.getElementById("btnReset").style.visibility = "visible";
            document.getElementById("btnCanel").style.visibility = "visible";
        }


        function fnDelOwnCompHouse() {
            //disabling owned house
            document.getElementById("6").style.visibility = "hidden";
            document.getElementById("66").style.visibility = "hidden";
            document.getElementById("trLine").style.visibility = "hidden";
            document.getElementById("trLine1").style.visibility = "hidden";
            document.getElementById("6").style.display = 'none';
            document.getElementById("tblHouse").style.display = 'none';
            document.getElementById("66").style.display = 'none';
            document.getElementById("trLine").style.display = 'none';
            document.getElementById("trLine1").style.display = 'none';

            //disabling  Company house
            document.getElementById("12").style.visibility = "hidden";
            document.getElementById("144").style.visibility = "hidden";
            document.getElementById("144").style.display = "none";
            document.getElementById("12").style.display = 'none';

            document.getElementById("btnSubmit").style.visibility = "visible";
            document.getElementById("btnReset").style.visibility = "visible";
            document.getElementById("btnCanel").style.visibility = "visible";
        }

        function fnDelRentOwnHouses() {
            //Disabling Rent
            document.getElementById("11").style.visibility = "hidden";
            document.getElementById("123").style.visibility = "hidden";
            document.getElementById("tblRentedRow").style.visibility = "hidden";
            document.getElementById("tblRentedRow").style.display = 'none';

            //disabling owned house
            document.getElementById("6").style.visibility = "hidden";
            document.getElementById("66").style.visibility = "hidden";
            document.getElementById("trLine").style.visibility = "hidden";
            document.getElementById("trLine1").style.visibility = "hidden";
            document.getElementById("6").style.display = 'none';
            document.getElementById("tblHouse").style.display = 'none';
            document.getElementById("66").style.display = 'none';
            document.getElementById("trLine").style.display = 'none';
            document.getElementById("trLine1").style.display = 'none';

            document.getElementById("btnSubmit").style.visibility = "visible";
            document.getElementById("btnReset").style.visibility = "visible";
            document.getElementById("btnCanel").style.visibility = "visible";
        }

    </script>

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

        .LockOn {
            display: block;
            visibility: visible;
            position: absolute;
            z-index: 999;
            top: 0px;
            left: 0px;
            width: 105%;
            height: 105%;
            background-color: white;
            vertical-align: bottom;
            padding-top: 20%;
            filter: alpha(opacity=75);
            opacity: 0.75;
            font-size: large;
            color: blue;
            font-style: italic;
            font-weight: 400;
            background-image: url("../Common/loadingGIF.gif");
            background-repeat: no-repeat;
            background-attachment: fixed;
            background-position: center;
        }
    </style>
</head>
<body oncontextmenu="return false" leftmargin="0" topmargin="0" rightmargin="0" bottommargin="0"
    onload="fnClearHeaderDtls();fnROC();fnAnnualHouseAmt();fnGrossSal();fngetfocus();fnAnnualHouseAmt();fnEnableDisable();fnCalMonths(document.frmCurrHRA.cmbgamMonth.value,document.frmCurrHRA.cmbgamMonth1.value,document.frmCurrHRA.cmbgamYear.value,document.frmCurrHRA.cmbgamYear1.value);"
    language="Javascript1.2">
    <div id="coverScreen" class="LockOn">
    </div>
    <table cellspacing="0" cellpadding="0" width="100%" border="0">
        <tbody>
            <tr>
                <td width="100%" valign="top">
                    <form name="frmCurrHRA" id="frmCurrHRA" runat="server">
                        <table cellspacing="0" cellpadding="0" width="100%" border="0">
                            <tbody>
                                <input type="hidden" name="hdnRTag" value="<%=hdnRTag%>" />
                                <input type="hidden" name="hdnCTag" value="<%=hdnCTag%>" />
                                <input type="hidden" name="txtAid" value="<%=intempno%>" />
                                <input type="hidden" value="<%=strAdmin%>" name="hdnAdmin" />
                                <tr>
                                    <input type="hidden" name="txtTotBAmt">
                                    <td width="100%" height="13" align="left" bgcolor="#008c95">
                                        <table cellspacing="0" cellpadding="0" width="100%" border="0">
                                            <tbody>
                                                <tr>
                                                    <td width="22%" height="40" style="color: #fff; font-size: 14pt; font-family: arial">&nbsp;&nbsp;&nbsp;Current HRA Details
                                                    </td>
                                                    <td width="73%" height="30" align="right">
                                                        <marquee style="font-size: 8pt; color: #ffffff; font-family: Verdana" scrolldelay="150"
                                                            width="600" height="13">
                    <%--  <%=strchk%>--%>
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
                                    <td width="100%" align="middle" valign="top" bgcolor="#e1e1e1">
                                        <div align="center">
                                            <table width="100%" border="0" cellpadding="6" cellspacing="0" class="mtt">
                                                <tr>
                                                    <td width="30">&nbsp;
                                                    </td>
                                                    <td width="50" align="right">
                                                        <strong>DOJ:</strong>
                                                    </td>
                                                    <td width="200" align="left" class="dd" style="font-size: 10pt">
                                                        <%=strDOJDay%>-<%=strDOJMonth%>-<%=strDOJYear%>
                                                    </td>
                                                    <td align="center">
                                                        <strong>Financial Year:&nbsp; </strong>
                                                    </td>
                                                    <td align="left">
                                                        <asp:DropDownList ID="ddlFinacialYear" runat="server" OnSelectedIndexChanged="ddlFinacialYear_SelectedIndexChanged"
                                                            AutoPostBack="true">
                                                        </asp:DropDownList>
                                                    </td>
                                                    <td align="left">
                                                        <!--<%=Fyear1%>-<%=Fyear2%>!-->
                                                    </td>
                                                    <td>&nbsp;
                                                    </td>
                                                    <td width="200" align="center">&nbsp;
                                                    </td>
                                                    <td width="31" height="25">&nbsp;
                                                    </td>
                                                </tr>
                                            </table>
                                        </div>
                                    </td>
                                </tr>
                                <tr>
                                    <td align="center" valign="top" bgcolor="#ffffff">&nbsp;&nbsp;<table cellspacing="0" cellpadding="2" width="98%">
                                        <tbody>
                                            <center>
                                                <tr>
                                                    <td align="left" bgcolor="#889da4" style="font-family: arial; font-size: 12pt; color: #fff">
                                                        <strong><span style="letter-spacing: 1pt">&nbsp;&nbsp;Current HRA Details </span>
                                                        </strong>
                                                    </td>
                                                    <td align="right" width="50%" bgcolor="#889da4" height="25">
                                                        <a title="Help" href="##" onclick="javascript:openWindow('documents/F16Manual.pdf')">
                                                            <img border="0" src="images_new/help_icon-min.png" id="Img4" name="fpAnimswapImgFP14"
                                                                dynamicanimation="fpAnimswapImgFP14" lowsrc="images/b_help_over.gif"></a>
                                                    </td>
                                                </tr>
                                                <tr align="center">
                                                    <td width="100%" height="1" colspan="2"></td>
                                                </tr>
                                                <tr align="left" valign="top">
                                                    <td colspan="2" class="mtt" height="30" valign="middle" align="left">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                                                        <%if (strAdmin == "sh")
                                                            {%>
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
                                                                                    {%><td width="146">
                                                                                        <a href="Fn_Prev_HRA_Det.asp?empno=<%=decodeEmp%>&Admin=<%=strAdmin%>&Year=<%=strSYear%>"
                                                                                            onmouseout="MM_swapImgRestore()" onmouseover="MM_swapImage('Image21','','images/new_preeh_but2.gif',1)">
                                                                                            <img src="images/new_preeh_but1.gif" name="Image21" width="146" height="23" border="0"></a>
                                                                                    </td>
                                                                                <%}%>
                                                                                <td width="100">
                                                                                    <img src="images/new_cur_but2.gif" width="100" height="23">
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
                                                                                <td>&nbsp;
                                                                                </td>
                                                                                <td width="146">&nbsp;
                                                                                </td>
                                                                            </tr>
                                                                            <tr align="left" valign="bottom">
                                                                                <td width="66" height="1" bgcolor="#84B0C7"></td>
                                                                                <td width="147" height="1" bgcolor="#84B0C7"></td>
                                                                                <%if (BlnFlg7 == false)
                                                                                    {%><td width="166" height="1" bgcolor="#84B0C7"></td>
                                                                                <%}%>
                                                                                <%if (strForm16 == false)
                                                                                    {%><td width="146" height="1" bgcolor="#84B0C7"></td>
                                                                                <%}%>
                                                                                <td width="100" height="1"></td>
                                                                                <td width="87" height="1" bgcolor="#84B0C7"></td>
                                                                                <td width="87" height="1" bgcolor="#84B0C7"></td>
                                                                                <td width="87" height="1" bgcolor="#84B0C7"></td>
                                                                                <td width="87" height="1" bgcolor="#84B0C7"></td>
                                                                                <td width="146" height="1" bgcolor="#84B0C7"></td>
                                                                            </tr>
                                                                        </table>
                                                                        <%

                                                                            Response.Write("<tr class =mtt align =center height = 25 valign = 'bottom'><td><font color = 'red'> " + strMsg + "</font></td></tr>");


                                                                        %>
                                                                        <%-- <tr>
                                                                            <td height="10" class="mtt">
                                                                                <%=strMsg1%>
                                                                                &nbsp;
                                                                                <asp:Label ID="lblRecordStatus" runat="server" Visible="False" Font-Bold="True" ForeColor="Green"
                                                                                    align="center"></asp:Label>
                                                                            </td>
                                                                        </tr>--%>
                                                                        <tr>
                                                                            <td align="left" valign="top">
                                                                                <table width="100%" border="0" cellpadding="0" cellspacing="0" class="mtt">
                                                                                    <tr>
                                                                                        <td height="25" bgcolor="#F4F4F4" style="border-right: 1px solid #CCCCCC; border-left: 1px solid #CCCCCC; border-top: 1px solid #CCCCCC">&nbsp;&nbsp;<strong>House Rent Declaration </strong>
                                                                                        </td>
                                                                                    </tr>
                                                                                    <tr>
                                                                                        <td height="160" align="center" valign="middle" style="border-right: 1px solid #CCCCCC; border-left: 1px solid #CCCCCC; border-top: 1px solid #CCCCCC; border-bottom: 1px solid #CCCCCC">
                                                                                            <table width="95%" border="0" cellpadding="3" cellspacing="1" bgcolor="#C1C1C1" class="mtt">
                                                                                                <tr bgcolor="#E4E4E4">
                                                                                                    <td colspan="2" align="left">
                                                                                                        <strong>House Type </strong>
                                                                                                    </td>
                                                                                                    <td colspan="2" align="left">
                                                                                                        <strong>Period</strong>
                                                                                                    </td>
                                                                                                </tr>
                                                                                                <tr bgcolor="#FFFFFF">
                                                                                                    <td width="46" align="center">&nbsp;
                                                                                                    </td>
                                                                                                    <td width="467">&nbsp;
                                                                                                    </td>
                                                                                                    <td width="150" align="left">From
                                                                                                    </td>
                                                                                                    <td width="150" align="left">To
                                                                                                    </td>
                                                                                                </tr>
                                                                                                <tr bgcolor="#FFFFFF">
                                                                                                    <td align="center">
                                                                                                        <asp:CheckBox runat="server" ID="ChkSel1" name="ChkSel1" value="R" onclick="javascript:fnRented();fnDelAll1('CONTACT_DET','2');" />
                                                                                                    </td>
                                                                                                    <td align="left">Rented House
                                                                                                    </td>
                                                                                                    <td align="left">
                                                                                                        <asp:DropDownList ID="ddlRFMonth" runat="server" AutoPostBack="true" OnSelectedIndexChanged="ddlRFMonth_SelectedIndexChanged">
                                                                                                        </asp:DropDownList>
                                                                                                        <asp:DropDownList ID="ddlRentedHouseYear" runat="server" AutoPostBack="true" OnSelectedIndexChanged="ddlRentedHouseYear_SelectedIndexChanged">
                                                                                                        </asp:DropDownList>
                                                                                                        &nbsp;
                                                                                                    </td>
                                                                                                    <td align="left">
                                                                                                        <asp:DropDownList ID="ddlRTMonth" runat="server" AutoPostBack="true" OnSelectedIndexChanged="ddlRTMonth_SelectedIndexChanged"
                                                                                                            Style="height: 22px" onChange="javascript:fnCalMonths('ddlMonth','ddlMonth1','ddlYear','ddlYear1');">
                                                                                                        </asp:DropDownList>
                                                                                                        <asp:DropDownList ID="ddlRentedHouseYear1" runat="server" AutoPostBack="true" OnSelectedIndexChanged="ddlRentedHouseYear1_SelectedIndexChanged"
                                                                                                            onChange="javascript:fnCalMonths('ddlMonth','ddlMonth1','ddlYear','ddlYear1');">
                                                                                                        </asp:DropDownList>
                                                                                                    </td>
                                                                                                </tr>
                                                                                                <tr bgcolor="#FFFFFF">
                                                                                                    <td align="center">
                                                                                                        <asp:CheckBox ID="ChkSel2" runat="server" value="O" OnCheckedChanged="ChkSel2_CheckedChanged"
                                                                                                            onclick="javascript:fnOwnHouse();" />
                                                                                                        <%--<%if (strHDOFM.Trim() != "" ){ %>checked<%end if%>>--%>
                                                                                                    </td>
                                                                                                    <td align="left">Own House &nbsp;&nbsp;&nbsp;&nbsp;
                                                                                                        <asp:RadioButtonList runat="server" ID="rblOwnHouse" RepeatDirection="Horizontal"
                                                                                                            onclick="javascript:fnEnableDisable()">
                                                                                                            <asp:ListItem Text="Self Occupied" Value="C"></asp:ListItem>
                                                                                                            <asp:ListItem Text="Given for Rent" Value="O"></asp:ListItem>
                                                                                                            <asp:ListItem Text="Out of Station" Value="S"></asp:ListItem>
                                                                                                        </asp:RadioButtonList>
                                                                                                    </td>
                                                                                                    <td align="left">
                                                                                                        <asp:DropDownList ID="ddlOFMonth" runat="server" AutoPostBack="true" OnSelectedIndexChanged="ddlOFMonth_SelectedIndexChanged">
                                                                                                        </asp:DropDownList>
                                                                                                        <asp:DropDownList ID="ddlOwnHouseYear" runat="server" AutoPostBack="true" OnSelectedIndexChanged="ddlOwnHouseYear_SelectedIndexChanged">
                                                                                                        </asp:DropDownList>
                                                                                                    </td>
                                                                                                    <td align="left">
                                                                                                        <asp:DropDownList ID="ddlOTMonth" runat="server" AutoPostBack="true" OnSelectedIndexChanged="ddlOTMonth_SelectedIndexChanged">
                                                                                                        </asp:DropDownList>
                                                                                                        <asp:DropDownList ID="ddlOwnHouseYear1" runat="server" AutoPostBack="true" OnSelectedIndexChanged="ddlOwnHouseYear1_SelectedIndexChanged">
                                                                                                        </asp:DropDownList>
                                                                                                    </td>
                                                                                                </tr>
                                                                                                <tr bgcolor="#FFFFFF">
                                                                                                    <td align="center">
                                                                                                        <asp:CheckBox runat="server" ID="ChkSel3" name="ChkSel3" value="C" Enabled="false"
                                                                                                            onclick="javascript:fnCompany()" OnCheckedChanged="ChkSel3_CheckedChanged" />
                                                                                                    </td>
                                                                                                    <td align="left">Company Provided
                                                                                                    </td>
                                                                                                    <td align="left">
                                                                                                        <asp:DropDownList ID="ddlCFMonth" runat="server" AutoPostBack="true" OnSelectedIndexChanged="ddlCFMonth_SelectedIndexChanged">
                                                                                                        </asp:DropDownList>
                                                                                                        <asp:DropDownList ID="ddlCompanyYear" runat="server" AutoPostBack="true" OnSelectedIndexChanged="ddlCompanyYear_SelectedIndexChanged">
                                                                                                        </asp:DropDownList>
                                                                                                    </td>
                                                                                                    <td align="left">
                                                                                                        <asp:DropDownList ID="ddlCTMonth" runat="server" AutoPostBack="true" OnSelectedIndexChanged="ddlCTMonth_SelectedIndexChanged">
                                                                                                        </asp:DropDownList>
                                                                                                        <asp:DropDownList ID="ddlcompanyyear1" runat="server" AutoPostBack="true" OnSelectedIndexChanged="ddlcompanyyear1_SelectedIndexChanged">
                                                                                                        </asp:DropDownList>
                                                                                                    </td>
                                                                                                </tr>
                                                                                            </table>
                                                                                        </td>
                                                                                    </tr>
                                                                                    <tr>
                                                                                        <td height="10"></td>
                                                                                    </tr>
                                                                                    <tr>
                                                                                        <td height="1" align="right">*Unable to Add or Modify? then please set <font size="2">&nbsp;&nbsp;<a href="javascript:void(0)"
                                                                                            class="alink" onclick="window.open('documents/browser compatibility.docx','mywindow','');">Browser
                                                                                                Compatibility</a></font>
                                                                                        </td>
                                                                                    </tr>
                                                                                    <tr id="11" visible="false">
                                                                                        <td height="25" align="left" bgcolor="#F4F4F4" style="border-right: 1px solid #CCCCCC; border-left: 1px solid #CCCCCC; border-top: 1px solid #CCCCCC">
                                                                                            <p align="center">
                                                                                                <strong><font size="3">&nbsp;&nbsp;Rented House</font></strong>
                                                                                            </p>
                                                                                        </td>
                                                                                    </tr>
                                                                                    <tr id="123" visible="false">
                                                                                        <td align="center" valign="top" style="border: 1px solid #CCCCCC">
                                                                                            <table width="95%" border="0" cellpadding="5" cellspacing="0" class="mtt" id="1234"
                                                                                                visible="false">
                                                                                                <table cellspacing="1" class="mtt" cellpadding="5" width="826" colspan="14" border="0"
                                                                                                    bgcolor="#c1c1c1" id="1" visible="false">
                                                                                                    <tbody id="CONTACT_DET">
                                                                                                        <tr bgcolor="#ffffff">
                                                                                                            <asp:GridView ID="gvRented" runat="server" AutoGenerateColumns="false" ShowHeader="true"
                                                                                                                OnRowDataBound="gvRented_RowDataBound" OnRowCreated="gvRented_RowCreated" ShowHeaderWhenEmpty="true">
                                                                                                                <Columns>
                                                                                                                    <asp:TemplateField HeaderText="S.No" ItemStyle-Width="110px" ItemStyle-CssClass="CustomerId">
                                                                                                                        <ItemTemplate>
                                                                                                                            <asp:Label ID="lblSNo" Text='<%#Container.DataItemIndex+1 %>' runat="server" />
                                                                                                                        </ItemTemplate>
                                                                                                                    </asp:TemplateField>
                                                                                                                    <asp:TemplateField HeaderText="Metro/Non Metro" ItemStyle-Width="110px" ItemStyle-CssClass="CustomerId">
                                                                                                                        <ItemTemplate>
                                                                                                                            <asp:Label ID="lblMetro" Text='<%# Eval("METRO_TYPE_DESC") %>' runat="server" />
                                                                                                                            <asp:TextBox ID="txtMetro" Text='<%# Eval("METRO_TYPE_DESC") %>' runat="server" Style="display: none" />
                                                                                                                        </ItemTemplate>
                                                                                                                    </asp:TemplateField>
                                                                                                                    <asp:TemplateField HeaderText="From Month/Year" ItemStyle-Width="110px" ItemStyle-CssClass="CustomerId">
                                                                                                                        <ItemTemplate>
                                                                                                                            <asp:Label ID="lblFromMonYear1" Text='<%# Eval("FromMonYear1") %>' runat="server" />
                                                                                                                            <asp:TextBox ID="txtFromMonYear1" Text='<%# Eval("FromMonYear1") %>' runat="server"
                                                                                                                                Style="display: none" />
                                                                                                                        </ItemTemplate>
                                                                                                                    </asp:TemplateField>
                                                                                                                    <asp:TemplateField HeaderText="From Month/Year" ItemStyle-Width="110px" ItemStyle-CssClass="CustomerId">
                                                                                                                        <ItemTemplate>
                                                                                                                            <asp:Label ID="lblFromMonYear2" Text='<%# Eval("FromMonYear2") %>' runat="server" />
                                                                                                                            <asp:TextBox ID="txtFromMonYear2" Text='<%# Eval("FromMonYear2") %>' runat="server"
                                                                                                                                Style="display: none" />
                                                                                                                        </ItemTemplate>
                                                                                                                    </asp:TemplateField>
                                                                                                                    <asp:TemplateField HeaderText="To Month/Year" ItemStyle-Width="110px" ItemStyle-CssClass="CustomerId">
                                                                                                                        <ItemTemplate>
                                                                                                                            <asp:Label ID="lblToMonYear1" Text='<%# Eval("ToMonYear1") %>' runat="server" />
                                                                                                                            <asp:TextBox ID="txtToMonYear1" Text='<%# Eval("ToMonYear1") %>' runat="server" Style="display: none" />
                                                                                                                        </ItemTemplate>
                                                                                                                    </asp:TemplateField>
                                                                                                                    <asp:TemplateField HeaderText="To Month/Year" ItemStyle-Width="110px" ItemStyle-CssClass="CustomerId">
                                                                                                                        <ItemTemplate>
                                                                                                                            <asp:Label ID="lblToMonYear2" Text='<%# Eval("ToMonYear2") %>' runat="server" />
                                                                                                                            <asp:TextBox ID="txtToMonYear2" Text='<%# Eval("ToMonYear2") %>' runat="server" Style="display: none" />
                                                                                                                        </ItemTemplate>
                                                                                                                    </asp:TemplateField>
                                                                                                                    <asp:TemplateField HeaderText="No of Months" ItemStyle-Width="110px" ItemStyle-CssClass="CustomerId">
                                                                                                                        <ItemTemplate>
                                                                                                                            <asp:Label ID="lblNOMONTHS" Text='<%# Eval("NOMONTHS") %>' runat="server" />
                                                                                                                            <asp:TextBox ID="txtNOMONTHS" Text='<%# Eval("NOMONTHS") %>' runat="server" Style="display: none" />
                                                                                                                        </ItemTemplate>
                                                                                                                    </asp:TemplateField>
                                                                                                                    <asp:TemplateField HeaderText="Monthly Rent" ItemStyle-Width="110px" ItemStyle-CssClass="CustomerId">
                                                                                                                        <ItemTemplate>
                                                                                                                            <asp:Label ID="lblMONTHLYRENT" Text='<%# Eval("MONTHLYRENT") %>' runat="server" />
                                                                                                                            <asp:TextBox ID="txtMONTHLYRENT" Text='<%# Eval("MONTHLYRENT") %>' runat="server"
                                                                                                                                Style="display: none" />
                                                                                                                        </ItemTemplate>
                                                                                                                    </asp:TemplateField>
                                                                                                                    <asp:TemplateField HeaderText="Total Rent" ItemStyle-Width="110px" ItemStyle-CssClass="CustomerId">
                                                                                                                        <ItemTemplate>
                                                                                                                            <asp:Label ID="lblTOTALRENTPAID" Text='<%# Eval("TOTALRENTPAID") %>' runat="server" />
                                                                                                                            <asp:TextBox ID="txtTOTALRENTPAID" Text='<%# Eval("TOTALRENTPAID") %>' runat="server"
                                                                                                                                Style="display: none" />
                                                                                                                        </ItemTemplate>
                                                                                                                    </asp:TemplateField>
                                                                                                                    <asp:TemplateField HeaderText="Employee Full Address" ItemStyle-Width="110px" ItemStyle-CssClass="CustomerId">
                                                                                                                        <ItemTemplate>
                                                                                                                            <asp:Label ID="lblEHA" Text='<%# Eval("EHA") %>' runat="server" />
                                                                                                                            <asp:TextBox ID="txtEHA" Text='<%# Eval("EHA") %>' runat="server" Style="display: none" />
                                                                                                                        </ItemTemplate>
                                                                                                                    </asp:TemplateField>
                                                                                                                    <asp:TemplateField HeaderText="Owner name" ItemStyle-Width="110px" ItemStyle-CssClass="CustomerId">
                                                                                                                        <ItemTemplate>
                                                                                                                            <asp:Label ID="lblHouOwnerName" Text='<%# Eval("House_Owner_Name") %>' runat="server" />
                                                                                                                            <asp:TextBox ID="txtHouOwnerName" Text='<%# Eval("House_Owner_Name") %>' runat="server"
                                                                                                                                Style="display: none" />
                                                                                                                        </ItemTemplate>
                                                                                                                    </asp:TemplateField>
                                                                                                                    <asp:TemplateField HeaderText="Owner Address" ItemStyle-Width="110px" ItemStyle-CssClass="CustomerId">
                                                                                                                        <ItemTemplate>
                                                                                                                            <asp:Label ID="lblHouOwnerAdd" Text='<%# Eval("House_Owner_Addrs") %>' runat="server" />
                                                                                                                            <asp:TextBox ID="txtHouOwnerAdd" Text='<%# Eval("House_Owner_Addrs") %>' runat="server"
                                                                                                                                Style="display: none" />
                                                                                                                        </ItemTemplate>
                                                                                                                    </asp:TemplateField>
                                                                                                                    <asp:TemplateField HeaderText="Owner Pan No." ItemStyle-Width="110px" ItemStyle-CssClass="CustomerId">
                                                                                                                        <ItemTemplate>
                                                                                                                            <asp:Label ID="lblHouOwnerPan" Text='<%# Eval("House_Owner_Pan_No") %>' runat="server" />
                                                                                                                            <asp:TextBox ID="txtHouOwnerPan" Text='<%# Eval("House_Owner_Pan_No") %>' runat="server"
                                                                                                                                Style="display: none" />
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
                                                                                                        <tr bgcolor="#ffffff">
                                                                                                            <td width="900">
                                                                                                                <table cellspacing="1" cellpadding="0" width="914" colspan="14" align="center" border="0"
                                                                                                                    bgcolor="#FFFFFF" visible="false" id="tblRentedRow">
                                                                                                                    <!--<input type="radio" value="V1"  name="R1">!-->
                                                                                                                    <tbody>
                                                                                                                        <tr>
                                                                                                                            <td width="50">
                                                                                                                                <p align="center">
                                                                                                                                </p>
                                                                                                                            </td>
                                                                                                                            <td width="20">
                                                                                                                                <p align="center">
                                                                                                                                    <input readonly name="txtgnmSrlNO" id="SrlNO" maxlength="50" size="1" style="border-right: #666666 1px solid; border-top: #666666 1px solid; font-size: 8pt; border-left: #666666 1px solid; color: #010066; border-bottom: #666666 1px solid; font-family: Arial">
                                                                                                                                </p>
                                                                                                                            </td>
                                            </center>
                                            <td width="55">
                                                <p align="left">
                                                    <asp:DropDownList runat="server" ID="ddlMetro" Style="width: 50px; border-right: #1851ad 1px solid; border-top: #1851ad 1px solid; font-size: 8pt; border-left: #1851ad 1px solid; color: #010066; border-bottom: #1851ad 1px solid; font-family: Arial">
                                                        <asp:ListItem Value="N" Selected="True">Non-Metro </asp:ListItem>
                                                        <asp:ListItem Value="M">Metro </asp:ListItem>
                                                    </asp:DropDownList>
                                                </p>
                                            </td>
                                            <td width="250">
                                                <p align="center">
                                                    <asp:DropDownList runat="server" ID="ddlMonth" AutoPostBack="true" OnSelectedIndexChanged="ddlMonth_SelectedIndexChanged"
                                                        Style="border-right: #1851ad 1px solid; border-top: #1851ad 1px solid; font-size: 8pt; border-left: #1851ad 1px solid; color: #010066; border-bottom: #1851ad 1px solid; font-family: Arial"
                                                        onChange="javascript:fnCalMonths('ddlMonth','ddlMonth1','ddlYear','ddlYear1');fncalcTotRent();">
                                                    </asp:DropDownList>
                                                    <asp:DropDownList ID="ddlYear" runat="server" AutoPostBack="true" Style="border-right: #1851ad 1px solid; border-top: #1851ad 1px solid; font-size: 8pt; border-left: #1851ad 1px solid; color: #010066; border-bottom: #1851ad 1px solid; font-family: Arial"
                                                        OnSelectedIndexChanged="ddlYear_SelectedIndexChanged"
                                                        onChange="javascript:fnCalMonths('ddlMonth','ddlMonth1','ddlYear','ddlYear1');fncalcTotRent();">
                                                    </asp:DropDownList>
                                                </p>
                                            </td>
                                            <td width="250">
                                                <p align="center">
                                                    <asp:DropDownList runat="server" ID="ddlMonth1" Style="border-right: #1851ad 1px solid; border-top: #1851ad 1px solid; font-size: 8pt; border-left: #1851ad 1px solid; color: #010066; border-bottom: #1851ad 1px solid; font-family: Arial"
                                                        OnSelectedIndexChanged="ddlMonth1_SelectedIndexChanged"
                                                        onChange="javascript:fnCalMonths('ddlMonth','ddlMonth1','ddlYear','ddlYear1');fncalcTotRent();"
                                                        AutoPostBack="true">
                                                    </asp:DropDownList>
                                                    <asp:DropDownList runat="server" ID="ddlYear1" AutoPostBack="true" Style="border-right: #1851ad 1px solid; border-top: #1851ad 1px solid; font-size: 8pt; border-left: #1851ad 1px solid; color: #010066; border-bottom: #1851ad 1px solid; font-family: Arial"
                                                        OnSelectedIndexChanged="ddlYear1_SelectedIndexChanged"
                                                        onChange="javascript:fnCalMonths('ddlMonth','ddlMonth1','ddlYear','ddlYear1');fncalcTotRent();">
                                                    </asp:DropDownList>
                                                </p>
                                            </td>
                                            <td width="81">
                                                <p align="right">
                                                    <asp:TextBox name="txtgamNo" size="1" runat="server" ID="txtgamNo" MaxLength="9"
                                                        ReadOnly="true" onblur="Javascript:if(checkDecimal(8,2,this));SpaceCheck(this);zerocheck(this);"
                                                        Style="border-right: #666666 1px solid; border-top: #666666 1px solid; font-size: 8pt; border-left: #666666 1px solid; color: #010066; border-bottom: #666666 1px solid; font-family: Arial" />
                                                </p>
                                            </td>
                                            <td width="83">
                                                <p align="right">
                                                    <asp:TextBox name="txtgamMonthlyRent" runat="server" ID="txtgamMonthlyRent" MaxLength="9"
                                                        size="6" onblur="Javascript:if(checkDecimal(8,2,this));SpaceCheck(this);zerocheck(this);fncalcTotRent();"
                                                        Style="border-right: #666666 1px solid; border-top: #666666 1px solid; font-size: 8pt; border-left: #666666 1px solid; color: #010066; border-bottom: #666666 1px solid; font-family: Arial" />
                                                </p>
                                            </td>
                                            <td width="87">
                                                <p align="right">
                                                    <asp:TextBox name="txtgamTotalRent" runat="server" ID="txtgamTotalRent" MaxLength="9"
                                                        size="6" ReadOnly Style="border-right: #666666 1px solid; border-top: #666666 1px solid; font-size: 8pt; border-left: #666666 1px solid; color: #010066; border-bottom: #666666 1px solid; font-family: Arial" />
                                                </p>
                                            </td>
                                            <td width="97">
                                                <p align="right">
                                                    <asp:TextBox name="txtgamEHA" runat="server" ID="txtgamEHA" MaxLength="500" size="7"
                                                        onblur="javascript:alphaNumCheckold(this,'enter valid characters')" Style="border-right: #666666 1px solid; border-top: #666666 1px solid; font-size: 8pt; border-left: #666666 1px solid; color: #010066; border-bottom: #666666 1px solid; font-family: Arial" />
                                                </p>
                                            </td>
                                            <td width="11">
                                                <p align="center">
                                                    &nbsp;
                                                </p>
                                            </td>
                                            <td width="109">
                                                <p align="center">
                                                    <asp:TextBox name="txtgamOwnerName" runat="server" ID="txtgamOwnerName" MaxLength="200"
                                                        size="10" onblur="javascript:alphaNumCheckold(this,'enter valid characters')"
                                                        Style="border-right: #666666 1px solid; border-top: #666666 1px solid; font-size: 8pt; border-left: #666666 1px solid; color: #010066; border-bottom: #666666 1px solid; font-family: Arial" />
                                                </p>
                                            </td>
                                            <td width="98">
                                                <p align="center">
                                                    <asp:TextBox name="txtgamAddress" runat="server" ID="txtgamAddress" MaxLength="400"
                                                        size="10" onblur="javascript:alphaNumCheckold(this,'enter valid characters')"
                                                        Style="border-right: #666666 1px solid; border-top: #666666 1px solid; font-size: 8pt; border-left: #666666 1px solid; color: #010066; border-bottom: #666666 1px solid; font-family: Arial" />
                                                </p>
                                            </td>
                                            <center>
                                                <td width="85">
                                                    <p align="center">
                                                        <asp:TextBox name="txtgaoPanNo" runat="server" ID="txtgaoPanNo" MaxLength="10" size="8"
                                                            onblur="javascript:alphaNumCheckold(this,'enter valid characters')" Style="border-right: #666666 1px solid; border-top: #666666 1px solid; font-size: 8pt; border-left: #666666 1px solid; color: #010066; border-bottom: #666666 1px solid; font-family: Arial" />
                                                    </p>
                                                </td>
                                </tr>
                                <tr align="center">
                                    <td colspan="15" align="center">
                                        <asp:Button ID="btnSave" runat="server" Text="Add" OnClick="btnSave_Click" />
                                        <asp:Button ID="btnUpdate" runat="server" Text="Update" OnClick="btnUpdate_Click"
                                            Visible="false" />
                                        <asp:Button ID="btnClear" runat="server" Text="Clear" OnClick="btnClear_Click" Visible="false" />
                                    </td>
                                </tr>
                            </tbody>
                        </table>
                    </center>
                </td>
            </tr>
        </tbody>
    </table>
    <tr id="Tr1" visible="false">
        <td>
            <table width="100%" align="center" bordercolorlight="#000000" cellspacing="0" cellpadding="0"
                bordercolordark="#FFFFFF">
                <tr>
                    <td class="clsbodytext" align="right" width="89%" height="16" colspan="6">
                        <p style="margin-right: 10">
                            <b>&nbsp;&nbsp;Total Rent Rs.</b>
                    </td>
                    <td class="clsbodytext" align="right" width="11%" height="16">
                        <asp:TextBox type="text" ID="txtTotBAmtRent" runat="server" name="txtTotBAmtRent"
                            ReadOnly size="9" MaxLength="10" Style="font-size: 8pt; font-family: Arial; color: #010066; border: 1 solid #1851AD" /></font>
                    </td>
                </tr>
            </table>
        </td>
    </tr>
    </table></td> </tr>
    <tr>
        <td height="10"></td>
    </tr>
    <tr id="trLine" visible="false">
        <td height="1" bgcolor="#CCCCCC"></td>
    </tr>
    <tr id="6" align="center" visible="false">
        <td height="25" bgcolor="#F4F4F4" align="center" style="border-right: 1px solid #CCCCCC; border-left: 1px solid #CCCCCC">
            <p align="center">
                <asp:Label ID="lblOwnHouse" runat="server" Visible="true" Font-Bold="True" Font-Size="Medium">Own House</asp:Label>
        </td>
    </tr>
    <tr id="trLine1" visible="false">
        <td align="center" valign="top" style="border: 1px solid #CCCCCC"></td>
    </tr>
    <tr>
        <td width="100%">&nbsp;
        </td>
    </tr>
    <tr>
        <td align="middle" width="100%">
            <table cellspacing="0" bordercolordark="#ffffff" class="mtt" cellpadding="0" width="98%"
                bordercolorlight="#000000" border="1" id="66" visible="false">
                <tbody id="CONTACT_DET1">
                    <tr>
                        <td>
                            <asp:GridView ID="gvOwnedHouse" runat="server" AutoGenerateColumns="false" ShowHeader="true" ShowHeaderWhenEmpty="true"
                                OnRowDataBound="gvOwnedHouse_RowDataBound">
                                <Columns>
                                    <asp:TemplateField HeaderText="S.No" ItemStyle-Width="110px" ItemStyle-CssClass="CustomerId">
                                        <ItemTemplate>
                                            <asp:Label ID="lblSNo1" Text='<%#Container.DataItemIndex+1 %>' runat="server" />
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Loan Taken" ItemStyle-Width="110px" ItemStyle-CssClass="CustomerId">
                                        <ItemTemplate>
                                            <asp:Label ID="lblLoanTaken" Text='<%# Eval("LOAN_FROM") %>' runat="server" />
                                            <asp:TextBox ID="txtLoanTaken" Text='<%# Eval("LOAN_FROM") %>' runat="server" Style="display: none" />
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Principal Name of the Lender" ItemStyle-Width="110px"
                                        ItemStyle-CssClass="CustomerId">
                                        <ItemTemplate>
                                            <asp:Label ID="lblPrinNameLender" Text='<%# Eval("LENDER_NAME") %>' runat="server" />
                                            <asp:TextBox ID="txtPrinNameLender" Text='<%# Eval("LENDER_NAME") %>' runat="server"
                                                Style="display: none" />
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Interest PAN number of the Lender" ItemStyle-Width="110px"
                                        ItemStyle-CssClass="CustomerId">
                                        <ItemTemplate>
                                            <asp:Label ID="lblIntPANLender" Text='<%# Eval("LENDER_PAN_NO") %>' runat="server" />
                                            <asp:TextBox ID="txtIntPANLender" Text='<%# Eval("LENDER_PAN_NO") %>' runat="server"
                                                Style="display: none" />
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Institution Loan taken Date" ItemStyle-Width="110px"
                                        ItemStyle-CssClass="CustomerId">
                                        <ItemTemplate>
                                            <asp:Label ID="lblInstLoantakenDate" Text='<%# Eval("FromMonYear1") %>' runat="server" />
                                            <asp:TextBox ID="txtInstLoantakenDate" Text='<%# Eval("FromMonYear1") %>' runat="server"
                                                Style="display: none" />
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Institution Loan taken Date" ItemStyle-Width="110px"
                                        ItemStyle-CssClass="CustomerId">
                                        <ItemTemplate>
                                            <asp:Label ID="lblInstLoantakenDate2" Text='<%# Eval("FromMonYear2") %>' runat="server" />
                                            <asp:TextBox ID="txtInstLoantakenDate2" Text='<%# Eval("FromMonYear2") %>' runat="server"
                                                Style="display: none" />
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Cyient Loan Taken Date" ItemStyle-Width="110px" ItemStyle-CssClass="CustomerId">
                                        <ItemTemplate>
                                            <asp:Label ID="lblCyientLoanTakDate" Text='<%# Eval("ToMonYear1") %>' runat="server" />
                                            <asp:TextBox ID="txtCyientLoanTakDate" Text='<%# Eval("ToMonYear1") %>' runat="server"
                                                Style="display: none" />
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Cyient Loan Taken Date" ItemStyle-Width="110px" ItemStyle-CssClass="CustomerId">
                                        <ItemTemplate>
                                            <asp:Label ID="lblCyientLoanTakDate2" Text='<%# Eval("ToMonYear2") %>' runat="server" />
                                            <asp:TextBox ID="txtCyientLoanTakDate2" Text='<%# Eval("ToMonYear2") %>' runat="server"
                                                Style="display: none" />
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Principal Amount Paid/Payable" ItemStyle-Width="110px"
                                        ItemStyle-CssClass="CustomerId">
                                        <ItemTemplate>
                                            <asp:Label ID="lblPrinAmntPaidPayable" Text='<%# Eval("PRINCIPLE_AMT") %>' runat="server" />
                                            <asp:TextBox ID="txtPrinAmntPaidPayable" Text='<%# Eval("PRINCIPLE_AMT") %>' runat="server"
                                                Style="display: none" />
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Interest Amount Paid/Payable" ItemStyle-Width="110px"
                                        ItemStyle-CssClass="CustomerId">
                                        <ItemTemplate>
                                            <asp:Label ID="lblIntAmntPaidPayable" Text='<%# Eval("INTEREST_AMT") %>' runat="server" />
                                            <asp:TextBox ID="txtIntAmntPaidPayable" Text='<%# Eval("INTEREST_AMT") %>' runat="server"
                                                Style="display: none" />
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Action">
                                        <ItemTemplate>
                                            <asp:Button ID="btnEdit1" runat="server" Text="Edit" OnClick="btnEdit1_Click" />
                                            <asp:Button ID="btnDelete1" runat="server" Text="Delete" OnClientClick="return confirm('Are you sure you want to delete the selected record...!');"
                                                OnClick="btnDelete1_Click" />
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                </Columns>
                            </asp:GridView>
                        </td>
                    </tr>
                    <%-- <tr>
                        <td class="clsiconbg" align="middle" width="3%" bgcolor="#E4E4E4" height="26" rowspan="1">
                            Sel<b><font face="Verdana" color="#ffffff" size="1">.</font></b>
                        </td>
                        <td class="clsiconbg" align="middle" width="5%" bgcolor="#E4E4E4" height="26" rowspan="1">
                            S.No
                        </td>
                        <td class="clsiconbg" align="middle" width="18%" height="26" rowspan="1" bgcolor="#E4E4E4">
                            Loan Taken
                        </td>
                        <td class="clsiconbg" align="middle" width="14%" bgcolor="#E4E4E4" height="26">
                            Principal Name of the Lender
                        </td>
                        <td class="clsiconbg" align="middle" width="8%" bgcolor="#E4E4E4" height="26">
                            Interest PAN number of the Lender
                        </td>
                        <td class="clsiconbg" align="middle" width="12%" height="26" rowspan="1" bgcolor="#E4E4E4"
                            colspan="2">
                            Institution Loan taken Date
                        </td>
                        <td class="clsiconbg" align="middle" width="16%" bgcolor="#E4E4E4" height="26" colspan="2">
                            Infotech Loan Taken Date
                        </td>
                        <td class="clsiconbg" align="middle" width="14%" bgcolor="#E4E4E4" height="26">
                            Principal Amount Paid/Payable
                        </td>
                        <td class="clsiconbg" align="middle" width="8%" bgcolor="#E4E4E4" height="26">
                            Interest Amount Paid/Payable
                        </td>
                    </tr>--%>
                    <%--  <%'dim Slno
								  Slno = 0
								  
								  
						 dim tempToMonth
						 dim BlnRecord1
						 dim HOUSE_INCOME_AMT
						 dim House_Owner_Name
						 dim HouseNo
						 dim City
						 dim Pinno
						 dim NETADJAMT
						 dim Address
						 dim MUNICIPALTAX
						 BlnRecord1 = false
                               strSql = "Select MUNICIPALTAX,HOUSE_OWNER_ADDRS,housetag,HOUSE_INCOME_AMT,House_Owner_Name,HouseNo,City,Pinno,NETADJAMT,substring(ToMonYear,1,4)  as ToMonYear2,substring(FromMonYear,1,4)  as FromMonYear2,substring(ToMonYear,5,2) as ToMonYear1,substring(FromMonYear,5,2)  as FromMonYear1,* from F16_HRA_DTLS with(nolock) where CAST(ASS_ID AS NUMERIC)="&intempno&"  and House_Type = 'O' and Employer_type= 'C' and FY_CODE ='"&ActFyear&"' order by FromMonYear2,FromMonYear1" 
                               
                                     objrs1.Open strSql,objConn,3,3
                                     if not(objrs1.EOF or objrs1.BOF) then
										HOUSE_INCOME_AMT =objrs1("HOUSE_INCOME_AMT")
										House_Owner_Name = objrs1("House_Owner_Name")
										HouseNo = objrs1("HouseNo")
										City = objrs1("City")
										Pinno = objrs1("Pinno")
										NETADJAMT = objrs1("NETADJAMT")
										housetag =objrs1("housetag")
										Address = objrs1("HOUSE_OWNER_ADDRS")
										MUNICIPALTAX = objrs1("MUNICIPALTAX")
                                     
                                     BlnActualAmt = objrs1("House_Income_Amt")
                                     BlnRecord1 = true
                                         do while not objrs1.EOF 
                                          strtempmonth1 = objrs1("FromMonYear1") 
                                          tempToMonth = objrs1("ToMonYear1")
                                          
                                          Slno = Slno +1
                    %>--%>
                    <%--   <tr bgcolor="#ffffff">
                        <td align="center" width="43" height="16">
                            <input type="radio" value="V1" name="R2">
                        </td>
                        <td align="middle" width="5%" height="16">
                            <%=slno%>
                        </td>
                        <td align="middle" width="18%" height="16">
                            <%=objrs1("LOAN_FROM")%>
                        </td>
                        <td align="middle" width="14%" height="16">
                            <%=objrs1("LENDER_NAME")%>
                        </td>
                        <td align="middle" width="8%" height="16">
                            <%=objrs1("LENDER_PAN_NO")%>
                        </td>
                        <td align="middle" width="6%" height="16">
                            <%if strtempmonth1 <> "" then%><%=UCase(MonthName(strtempmonth1,true))%><%else%>&nbsp;<%end if%>
                        </td>
                        <td align="middle" width="6%" height="16">
                            <%if strtempmonth1 <> "" then%><%=objrs1("FromMonYear2")%><%else%>&nbsp;<%end if%>
                        </td>
                        <td align="middle" width="8%" height="16">
                            <%if tempToMonth <> "" then%><%=UCase(MonthName(tempToMonth,true))%><%else%>&nbsp;<%end if%>
                        </td>
                        <td align="middle" width="8%" height="16">
                            <%if tempToMonth <> "" then%><%=objrs1("ToMonYear2")%><%else%>&nbsp;<%end if%>
                        </td>
                        <td align="middle" width="14%" height="16">
                            <%=objrs1("PRINCIPLE_AMT")%>
                        </td>
                        <td align="middle" width="8%" height="16">
                            <%=objrs1("INTEREST_AMT")%>
                        </td>
                    </tr>
                    <%
								objrs1.MoveNext
								loop
								end if
								objrs1.Close
                    %>--%>
                    <%-- <tr>
                        <td align="middle" width="3%" height="16">
                            &nbsp;<input type="radio" value="V1" name="R2">
                        </td>
                        <td align="middle" width="5%" height="16">
                            &nbsp;
                        </td>
                        <td align="middle" width="18%" height="16">
                            &nbsp;
                        </td>
                        <td align="middle" width="5%" height="16">
                            &nbsp;
                        </td>
                        <td align="middle" width="18%" height="16">
                            &nbsp;
                        </td>
                        <td align="middle" width="6%" height="16">
                            &nbsp;
                        </td>
                        <td align="middle" width="6%" height="16">
                            &nbsp;
                        </td>
                        <td align="middle" width="8%" height="16">
                            &nbsp;
                        </td>
                        <td align="middle" width="8%" height="16">
                            &nbsp;
                        </td>
                        <td align="middle" width="14%" height="16">
                            &nbsp;
                        </td>
                        <td align="middle" width="8%" height="16">
                            &nbsp;
                        </td>
                    </tr>--%>
                </tbody>
                <tbody id='CONTACT_ENT1'>
                    <tr>
                        <td>
                            <table width="85%">
                                <tr>
                                    <td align="middle" width="5%" height="21">
                                        <input id="Srl NO." name="txtgnmSrlNO1" id="txtgnmSrlNO1" readonly maxlength="2"
                                            size="1" style="border-right: #1851ad 1px solid; border-top: #1851ad 1px solid; font-size: 8pt; border-left: #1851ad 1px solid; color: #010066; border-bottom: #1851ad 1px solid; font-family: Arial">
                                    </td>
                                    <td align="middle" width="15%" height="21">
                                        <p align="center">
                                            <asp:DropDownList runat="server" ID="ddlLoanType" OnSelectedIndexChanged="ddlLoanType_SelectedIndexChanged">
                                                <asp:ListItem Value="" Selected="True">Select</asp:ListItem>
                                                <asp:ListItem Value="Cyient">Cyient</asp:ListItem>
                                                <asp:ListItem Value="Cyient&Institution">Cyient&Institution</asp:ListItem>
                                                <asp:ListItem Value="Institution">Institution</asp:ListItem>
                                            </asp:DropDownList>
                                        </p>
                                    </td>
                                    <td align="middle" width="14%" height="21">
                                        <p align="center">
                                            <asp:TextBox runat="server" ID="txtgamLenName" name="txtgamLenName" onblur="Javascript:SpaceCheck(this);fnlimit();"
                                                MaxLength="50" size="15" Style="border-right: #666666 1px solid; border-top: #666666 1px solid; font-size: 8pt; border-left: #666666 1px solid; color: #010066; border-bottom: #666666 1px solid; font-family: Arial" />
                                        </p>
                                    </td>
                                    <td align="right" width="8%" height="21">
                                        <p align="center">
                                            <asp:TextBox runat="server" ID="txtgamLenPAn" name="txtgamLenPAn" onblur="javascript:alphaNumCheckold(this,'enter valid characters')"
                                                MaxLength="10" size="8" Style="border-right: #666666 1px solid; border-top: #666666 1px solid; font-size: 8pt; border-left: #666666 1px solid; color: #010066; border-bottom: #666666 1px solid; font-family: Arial" />&nbsp;
                                        </p>
                                    </td>
                                    <td align="middle" width="30%" height="21">
                                        <p align="center">
                                            <asp:DropDownList runat="server" ID="ddlMonthO" Style="border-right: #1851ad 1px solid; border-top: #1851ad 1px solid; font-size: 8pt; border-left: #1851ad 1px solid; color: #010066; border-bottom: #1851ad 1px solid; font-family: Arial"
                                                AutoPostBack="true"
                                                OnSelectedIndexChanged="ddlMonthO_SelectedIndexChanged">
                                            </asp:DropDownList>
                                            <asp:DropDownList runat="server" ID="ddlLTYear" Style="font-size: 8pt; color: #010066; font-family: Verdana"
                                                OnSelectedIndexChanged="ddlLTYear_SelectedIndexChanged"
                                                AutoPostBack="true">
                                            </asp:DropDownList>
                                        </p>
                                    </td>
                                    <td align="middle" width="30%" height="21">
                                        <p align="center">
                                            <asp:DropDownList runat="server" ID="ddlMonthO1" Style="border-right: #1851ad 1px solid; border-top: #1851ad 1px solid; font-size: 8pt; border-left: #1851ad 1px solid; color: #010066; border-bottom: #1851ad 1px solid; font-family: Arial"
                                                AutoPostBack="true"
                                                OnSelectedIndexChanged="ddlMonthO1_SelectedIndexChanged">
                                            </asp:DropDownList>
                                            <asp:DropDownList runat="server" ID="ddlLTYear1" Style="font-size: 8pt; color: #010066; font-family: Verdana"
                                                OnSelectedIndexChanged="ddlLTYear1_SelectedIndexChanged"
                                                AutoPostBack="true">
                                            </asp:DropDownList>
                                        </p>
                                    </td>
                                    <td align="middle" width="14%" height="21">
                                        <p align="center">
                                            <asp:TextBox runat="server" ID="txtgamMode" name="txtgamMode" onblur="Javascript:if(checkDecimal(8,2,this));SpaceCheck(this);fnlimit();"
                                                MaxLength="9" size="15" Style="border-right: #666666 1px solid; border-top: #666666 1px solid; font-size: 8pt; border-left: #666666 1px solid; color: #010066; border-bottom: #666666 1px solid; font-family: Arial" />
                                        </p>
                                    </td>
                                    <td align="middle" width="8%" height="21">
                                        <p align="center">
                                            <asp:TextBox runat="server" ID="txtgamFare" name="txtgamFare" onblur="Javascript:if(checkDecimal(8,2,this));SpaceCheck(this);fnlimit();"
                                                MaxLength="9" size="10" Style="border-right: #666666 1px solid; border-top: #666666 1px solid; font-size: 8pt; border-left: #666666 1px solid; color: #010066; border-bottom: #666666 1px solid; font-family: Arial" />&nbsp;
                                        </p>
                                    </td>
                                </tr>
                                <tr align="center">
                                    <td colspan="15" align="center">
                                        <asp:Button ID="btnSave1" runat="server" Text="Add" OnClick="btnSave1_Click" />
                                        <asp:Button ID="btnUpdate1" runat="server" Text="Update" OnClick="btnUpdate1_Click"
                                            Visible="false" />
                                        <asp:Button ID="btnClear1" runat="server" Text="Clear" OnClick="btnClear1_Click" Visible="false" />
                                    </td>
                                </tr>
                            </table>
                        </td>
                    </tr>
                </tbody>
                <tbody>
                </tbody>
            </table>
        </td>
    </tr>
    <br>
    <tr>
        <td></td>
    </tr>
    <tr>
        <td>
            <table width="95%" bordercolordark="#ffffff" border="1" cellpadding="0" cellspacing="0"
                class="mtt" id="tblHouse" runat="server">
                <tr>
                </tr>
                <tr align="left">
                    <%--   <% Dim BlnAmt
								    Dim BlnActualAmt
    								BlnAmt = false
									strSql = "Select HOUSE_INCOME_AMT from F16_HRA_Dtls with(nolock) WHERE CAST(ASS_ID AS NUMERIC)="& intempno&"  AND FY_CODE = '"&ActFyear&"' and Employer_Type = 'C' and House_Type = 'O' "
									   objrs1.Open strsql,strconstring,3,3 
									   if not objrs1.EOF and objrs1.BOF then 
											BlnAmt = true
											BlnActualAmt = objrs1("HOUSE_INCOME_AMT")
									   end if 
									   objrs1.Close
            %>--%>
                    <td width="100" align="right">House Owner: use Owner:
                    </td>
                    <td>
                        <asp:TextBox name="txtOHName" ID="txtOHName" runat="server" type="text" onblur="javascript:fnTemp();"
                            MaxLength="150" size="15" Style="border-right: #666666 1px solid; border-top: #666666 1px solid; font-size: 8pt; border-left: #666666 1px solid; color: #010066; border-bottom: #666666 1px solid; font-family: Arial" />
                    </td>
                    <td width="100" align="right">House No:
                    </td>
                    <td>
                        <asp:TextBox name="txtOHNo" ID="txtOHNo" runat="server" onblur="javascript:fnTemp();"
                            MaxLength="50" size="15" Style="border-right: #666666 1px solid; border-top: #666666 1px solid; font-size: 8pt; border-left: #666666 1px solid; color: #010066; border-bottom: #666666 1px solid; font-family: Arial" />
                    </td>
                    <td width="100" align="right">Address:
                    </td>
                    <td>
                        <asp:TextBox name="txtAddress" ID="txtAddress" runat="server" type="text" onblur="javascript:fnTemp();"
                            MaxLength="500" size="15" Style="border-right: #666666 1px solid; border-top: #666666 1px solid; font-size: 8pt; border-left: #666666 1px solid; color: #010066; border-bottom: #666666 1px solid; font-family: Arial" />
                    </td>
                    <td width="100" align="right">City:
                    </td>
                    <td>
                        <asp:TextBox name="txtcity" ID="txtcity" runat="server" type="text" onblur="javascript:fnTemp();"
                            MaxLength="50" size="15" Style="border-right: #666666 1px solid; border-top: #666666 1px solid; font-size: 8pt; border-left: #666666 1px solid; color: #010066; border-bottom: #666666 1px solid; font-family: Arial" />
                    </td>
                    <td width="100" align="right">PinCode:
                    </td>
                    <td>
                        <asp:TextBox name="txtpin" ID="txtpin" runat="server" type="text" onblur="javascript:fnTemp();"
                            MaxLength="50" size="15" Style="border-right: #666666 1px solid; border-top: #666666 1px solid; font-size: 8pt; border-left: #666666 1px solid; color: #010066; border-bottom: #666666 1px solid; font-family: Arial" />
                    </td>
                </tr>
                <tr align="left">
                    <td width="100" align="right">Annual Rent:
                    </td>
                    <td>
                        <asp:TextBox name="txtOHIncome" ID="txtOHIncome" runat="server" type="text" onblur="javascript:fnAnnualHouseAmt();"
                            onchange="Javascript:if(checkDecimal(8,2,this));fnAnnualHouseAmt();fnTemp();SpaceCheck(this);zerocheck(this);fncheckD();"
                            MaxLength="9" size="15" Style="border-right: #666666 1px solid; border-top: #666666 1px solid; font-size: 8pt; border-left: #666666 1px solid; color: #010066; border-bottom: #666666 1px solid; font-family: Arial" />
                    </td>
                    <td width="100" align="right">Municipal Tax Amount:
                    </td>
                    <td>
                        <asp:TextBox name="txttaxamount" ID="txttaxamount" runat="server" type="text" onchange="Javascript:if(checkDecimal(8,2,this));fnAnnualHouseAmt();fnTemp();SpaceCheck(this);zerocheck(this);fncheckD();"
                            MaxLength="9" size="15" Style="border-right: #666666 1px solid; border-top: #666666 1px solid; font-size: 8pt; border-left: #666666 1px solid; color: #010066; border-bottom: #666666 1px solid; font-family: Arial" />
                    </td>
                    <td width="100" align="right">Net Amount:
                    </td>
                    <td>
                        <asp:TextBox name="txtNetAmount" ID="txtNetAmount" runat="server" type="text" ReadOnly
                            size="15" Style="border-right: #666666 1px solid; border-top: #666666 1px solid; font-size: 8pt; border-left: #666666 1px solid; color: #010066; border-bottom: #666666 1px solid; font-family: Arial" />
                    </td>
                    <td width="100" align="right">Rate at 30%:
                    </td>
                    <td>
                        <asp:TextBox name="txtrate30" ID="txtrate30" runat="server" type="text" ReadOnly
                            size="15" Style="border-right: #666666 1px solid; border-top: #666666 1px solid; font-size: 8pt; border-left: #666666 1px solid; color: #010066; border-bottom: #666666 1px solid; font-family: Arial" />
                    </td>
                    <td align="right">Net Adjustment Amt:
                    </td>
                    <td>
                        <asp:TextBox name="txtNetAdjAmt" ID="txtNetAdjAmt" runat="server" type="text" ReadOnly
                            size="15" Style="border-right: #666666 1px solid; border-top: #666666 1px solid; font-size: 8pt; border-left: #666666 1px solid; color: #010066; border-bottom: #666666 1px solid; font-family: Arial" />
                    </td>
                </tr>
            </table>
        </td>
    </tr>
    <tr>
        <td align="middle" width="100%" colspan="9">
            <table cellspacing="0" bordercolordark="#ffffff" cellpadding="0" width="98%" bordercolorlight="#ffffff"
                border="1" id="12" visible="false">
                <tbody>
                    <tr>
                        <td align="LEFT" width="100%" height="20"></td>
                    </tr>
                    <tr>
                        <td align="LEFT" width="100%" height="20">
                            <table width="100%" border="0" cellpadding="0" cellspacing="1" bgcolor="#DBDBDB"
                                class="mtt" id="144" visible="false">
                                <tr align="left" bgcolor="#F4F4F4">
                                    <td height="25" bgcolor="#FFFFFF">&nbsp;
                                    </td>
                                </tr>
                                <tr align="left" bgcolor="#F4F4F4">
                                    <td height="25">
                                        <p align="center">
                                            <strong>&nbsp;<font size="3">Company Provided</font></strong>
                                        </p>
                                    </td>
                                </tr>
                                <tr bgcolor="#FFFFFF">
                                    <td height="35" align="center">
                                        <table width="95%" border="0" cellpadding="0" cellspacing="0" class="mtt">
                                            <tr align="left">
                                                <td width="150">10% Gross Salary Amount:
                                                </td>
                                                <td width="200">
                                                    <asp:TextBox runat="server" ID="txtGrossSalary" name="txtGrossSalary" onchange="javascript:if(checkDecimal(8,2,this));fnGrossSal();SpaceCheck(this);zerocheck(this);"
                                                        onblur="javascript:if(checkDecimal(8,2,this));fnGrossSal();SpaceCheck(this);zerocheck(this);"
                                                        type="text" size="15" MaxLength="9" Style="border-right: #666666 1px solid; border-top: #666666 1px solid; font-size: 8pt; border-left: #666666 1px solid; color: #010066; border-bottom: #666666 1px solid; font-family: Arial" />
                                                </td>
                                                <td width="150">Rent Paid by Employer:
                                                </td>
                                                <td>
                                                    <asp:TextBox runat="server" ID="txtRentPaid" name="txtRentPaid" ReadOnly type="text"
                                                        size="15" MaxLength="9" Style="border-right: #666666 1px solid; border-top: #666666 1px solid; font-size: 8pt; border-left: #666666 1px solid; color: #010066; border-bottom: #666666 1px solid; font-family: Arial" />
                                                </td>
                                            </tr>
                                        </table>
                                    </td>
                                </tr>
                            </table>
                        </td>
                    </tr>
                    <tr>
                        <td height="32">
                </tbody>
            </table>
        </td>
    </tr>
    </table>
    <p align="left">
        &nbsp;</TD></TR>
        <tr id="trButtons" runat="server">
            <td align="middle" width="100%" height="20">
                <input type="hidden" name="hdngamId" />
                <input type="hidden" name="hdngamId1" />
                <input type="hidden" name="FNY" value="<%=Fyear2%>" />
                <input type="hidden" name="FNY1" value="<%=Fyear1%>" />
                <input type="hidden" name="DOJM" value="<%=strDOJMonth%>" />
                <input type="hidden" name="DOJY" value="<%=strDOJYear%>" />
                <input type="hidden" name="tempctrl" />
                <input type="hidden" name="tempv" id="tempv" runat="server" />
                <input type="hidden" name="hdny" value="<%=intCYear%>" />
                <input type="hidden" name="hdnm" value="<%=intmnth%>" />
                <input type="hidden" runat="server" id="hidSNO" />
                <input type="hidden" runat="server" id="hidSNO1" />
                <input type="hidden" runat="server" id="hdRentMon" />
                <input type="hidden" runat="server" id="hdRentMon1" />
                <input type="hidden" runat="server" id="hdRentYear" />
                <input type="hidden" runat="server" id="hdRentYear1" />
                <input type="hidden" runat="server" id="hdLenderNmae" />
                <input type="hidden" runat="server" id="hdLenderPan" />
                <input type="hidden" runat="server" id="hdnNoMonths" />
                <input type="hidden" runat="server" id="hdnTotRent" />
                <asp:Button ID="btnSubmit" runat="server" CssClass="submitClass" Height="21" Width="81"
                    Visible="false" OnClick="btnSubmit_Click" />
                &nbsp;&nbsp;
                <asp:Button ID="btnReset" runat="server" CssClass="resetClass" Visible="false" Height="21"
                    Width="81" />
                <asp:Button ID="btnCanel" runat="server" CssClass="cancelClass" Visible="false" Height="21"
                    Width="81" OnClick="btnCanel_Click" />
                </table> &nbsp;
            </td>
        </tr>
        </TABLE></TD></TR></TABLE></TD></TR></TBODY></TABLE></TD> </tr> </TBODY></TABLE>
        <div style="text-align: right; position: fixed; bottom: 0px; width: 100%; background-color: #666; color: #fff; font-family: arial; font-size: 10pt; padding: 5px">
            &copy; 2016 CYIENT, All rights reserved.&nbsp;&nbsp;
        </div>
    </FORM>
</body>
</html>
