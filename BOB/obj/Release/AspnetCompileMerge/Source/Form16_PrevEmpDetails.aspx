<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Form16_PrevEmpDetails.aspx.cs"
    Inherits="Leave_Attendance.Form16_PrevEmpDetails" EnableEventValidation="false" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="cc1" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html>
<head runat="server">
    <title>Previous Employer Details</title>
    <meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1" />
    <link href="includes/style.css" type="text/css" rel="stylesheet" />

    <script src="includes/Validate_support.js"></script>

    <script src="includes/CommonGrid.js"></script>

    <script src="includes/CommonValidations.js"></script>

    <script language="JavaScript" type="text/JavaScript">
function fnMessage(t)
{
 if(t=='Bank Fixed Deposits')
  {
   alert("Bank Fixed Deposits should be more than 5yrs and fullfill the norms of IT act")
  }
}
function fnChargeTM(tbody1,tbody2,Pkeylist,trlno,mode,type)
{
var strTempID

if(document.FrmPrevEmp.gAmt.value =='')
	{
	  alert("Please enter Gross Amount first")
	  document.FrmPrevEmp.gAmt.focus();
	  return
	 } 
strTempID=document.FrmPrevEmp.hdngamId.value   
	
	if(mode=="a")
	{	
	   updatemode=""
	  	updatemode=GetGridState(tbody1,type)
		
	  	
		if(updatemode==false || typeof(updatemode)=="undefined")
		{	
			
			if(fnBeforeAdd(tbody1,type))
					{					
				
			if (fnValidateRWGrid(tbody1,tbody2,Pkeylist,trlno,mode,type)==false)
			{		
				if (fnValidateGridElems(tbody2,type)) 
				{		
							
					if(fnBeforeAdd(tbody1,type))
					{				
						
						funAdd(tbody1,tbody2,'','');						
						fnInitialValue(tbody1,type);
						//alert(value1)
					    //alert(value2)
					    
					    
		alert("Please click on submit button to save the record")
	
 
					}
				}
			}
			else
			{ 
			    alert(" Duplicate Entries not allowed. ")		
			}	
			}
	   }
	   else if(updatemode==true)
	   {
			alert("A row is in Edit Mode.Cannot add a new Row")
	   }				
	}
	if(mode=="e")
	{
	  fnBillAmt('CONTACT_DET')  // SURESH IS ADDED ON 09/05 FOR EDID MODE VALIDATEION
	   
	  if(fnGetCurrRowNo(tbody1)!=-1 && fnGetCurrRowNo(tbody1)!=parseInt(fnGetNoOfRows(tbody1))-parseInt(1))
	  {
		updatemode=GetGridState(tbody1)
		
		 if (updatemode==true)
		 {
			
		     if(fnValidateRWGrid(tbody1,tbody2,Pkeylist,trlno,mode)==false)
				{	
				  if (fnValidateGridElems(tbody2,type)) 
					{	
						if(fnBeforeAdd(tbody1,type))
						{								
							fnCalc1(type);  // Suresh is Added this function for cal of Total 
							funDel(tbody1,tbody2,trlno,mode)							
							
							
		alert("Please click on submit button to save the record")
	
							
						}
					}
				}
				else
				{   
					alert ("Duplicate Entries not allowed")		
				}
		}   
		else
		{		
		 		fnDelValues(tbody1,type);
		 		funDel(tbody1,tbody2,trlno,mode)
		 		 // set focus to bill number field
				document.FrmPrevEmp.txtgnoSlno.focus()
		}
	 }
	 else
	 {
		if(fnGetCurrRowNo(tbody1)==parseInt(fnGetNoOfRows(tbody1))-parseInt(1))
		{
			alert("Default Row Cannot be Edited")
			return
		}
		alert("Please select  a row to Edit")
	 }
	}
	
	if(mode=="d")
	{
		
	 if(fnGetCurrRowNo(tbody1)!=-1 && fnGetCurrRowNo(tbody1)!=parseInt(fnGetNoOfRows(tbody1))-parseInt(1))
	  {	
		 
		updatemode=GetGridState(tbody1,type)
		if(updatemode==false || typeof(updatemode)=="undefined")
		{			 
			if (confirm("Are you sure you want to delete the selected record"))
			{
				fnDelValues(tbody1,type);   // suresh is added
				funDel(tbody1,tbody2,trlno,mode)			
				alert("Please click on submit button to save the record")
			}
		}
		
		if(updatemode==true)
		{
		  alert("A  record is  being edited. Cannot delete a  row")	 
		}
		
	  }
	  else
	  {
		if(fnGetCurrRowNo(tbody1)==parseInt(fnGetNoOfRows(tbody1))-parseInt(1))
		{
			alert("Default Row Cannot be Deleted")
			return
		}
		alert("Please Select  row to Delete")
	  }
	}
	
	if(updatemode==true)
	{
	//	alert("Please click on submit button to save the record")
	}
}

function fnBeforeAdd(tbody1,type)
{
 
	// check if the bill amount exceeded		
	var dblAmt = document.FrmPrevEmp.txtgamBillAmt.value		 
	var dblAdjAmt=document.FrmPrevEmp.txtTotBAmt.value

	//var dblAdpAmt = document.FrmPrevEmp.hdnPrvClaimAmt.value
	//alert(dblAdpAmt)
	if (dblAdjAmt=='') 
	  {dblAdjAmt=0;}
	
	//if(parseInt(document.FrmPrevEmp.txtNonTaxBalance.value,10) == parseInt(0,10))
	//{
	// alert("The balance amount available can be claimed as 'taxable' only")
	// document.FrmPrevEmp.cmbTaxable.focus(); 
	// return false;
//	}
	
	//alert(parseFloat(dblAmt))
	//alert(parseFloat(document.FrmPrevEmp.txtTotBAmt.value))
    //if (parseFloat(dblAmt) + parseFloat(dblAdjAmt)  > 100000 )
    if (parseFloat(dblAmt) + parseFloat(dblAdjAmt)  > 150000 )
       {
			//alert(" Bill amount cannot be greater than the 100000")
			alert(" Bill amount cannot be greater than the 150000")
			document.FrmPrevEmp.txtgamBillAmt.focus(); 
			return false;
	   }
		else
		{			
			 //if (parseFloat(dblAmt) + parseFloat(dblAdjAmt) > parseFloat(document.FrmPrevEmp.txtNonTaxBalance.value))			 
				//{						
					//alert("The balance amount available can be claimed as 'taxable' only")
				//	alert(" Amount above '15000.00' can be claimed as 'taxable' only")
				//	document.FrmPrevEmp.txtgamBillAmt.focus(); 
				//	return false;
				//}
			var PaySrlArr=new Array()
			var CurSrlNo=0
			var payTempStr= new String()
			
			if(type == "F")
			{
				PaySrlArr=fnGetGridValues('CONTACT_DET','2')
				var srlNoCtrl = document.FrmPrevEmp.txtgnoSlno1	
			//alert(PaySrlArr)
			}
			else
			{
				PaySrlArr=fnGetGridValues('CONTACT_DET1','2')
				var srlNoCtrl = document.FrmPrevEmp.txtgnoSlno	
				
			}
			
			if(PaySrlArr.length==parseInt(0,10))
			{
				payTempStr=PaySrlArr[0]
				if(typeof(payTempStr)!='undefined')
				payTempStr=payTempStr.trim()
				
				if((typeof(payTempStr)=='undefined')||(payTempStr.length==0)||((payTempStr.length==parseInt(1,10)&&((payTempStr.charAt[0]==String.fromCharCode(160)) || (payTempStr.charAt[0]==String.fromCharCode(32))))))
				{	
					srlNoCtrl.value=1
				}				
				return true;
			}
			else
			{
				payTempStr=PaySrlArr[PaySrlArr.length-1][0]
				payTempStr=payTempStr.trim()
				if ( !(isNaN(parseInt(srlNoCtrl.value,10))) && parseInt(srlNoCtrl.value,10) > parseInt(0,10))
				 {	
					srlNoCtrl.value=parseInt(srlNoCtrl.value,10)
				 }
				 else
				 {
					srlNoCtrl.value=parseInt(payTempStr,10)+parseInt(1,0)
				 }	
				return true;
			}
			return true;
		}
		
//else
  // {
//	alert("Taxable is Yes .Cannot enter bill details.")
 //  }
}

// function called on adding a row
function fnInitialValue(tbody1,type)
{
	var dblAmt
	dblAmt =0
	if(type == "T")
	{
		var poDetArr=fnGetGridValues('CONTACT_DET1','6')
		 dblAmt=poDetArr[poDetArr.length-1][0]
	}
	
	
  
 var dblAdjAmt=document.FrmPrevEmp.txtTotBAmt.value
 //var dblAdjAmt=document.FrmPrevEmp.hdnPrvClaimAmt.value
 
  if (dblAdjAmt=='') 
  {	
	dblAdjAmt=0;}  
  
   if (fnRoundAssign(parseFloat(dblAdjAmt) + parseFloat(dblAmt),2) == "NaN.00")
   {
		document.FrmPrevEmp.txtTotBAmt.value="0.00"
		
   }
   else
	{
		document.FrmPrevEmp.txtTotBAmt.value = fnRoundAssign(parseFloat(dblAdjAmt) + parseFloat(dblAmt),2)
    }
    
 //document.FrmPrevEmp.txtClaimAmt.value = document.FrmPrevEmp.txtTotBAmt.value
 //document.FrmPrevEmp.txtBillTot.value = document.FrmPrevEmp.txtTotBAmt.value 
 
 // set focus to bill number field
 //document.FrmPrevEmp.txtgamBNo.focus(); 
}
function fnCalc1(type)
{ 
 var dblAdjAmt = document.FrmPrevEmp.txtgamBillAmt.value;  
 var dblAmt =0
		
		if ( type == "T")
		{
			var poDetArr=fnGetGridValues('CONTACT_DET1','6')
			dblAmt=poDetArr[poDetArr.length-1][0]
	
			if (dblAdjAmt=='')
			{	dblAdjAmt=0;}  	
			//alert(fnRoundAssign(parseFloat(dblAdjAmt) + parseFloat(document.FrmPrevEmp.txtTotBAmt.value),2))
			document.FrmPrevEmp.txtTotBAmt.value = fnRoundAssign(parseFloat(dblAdjAmt) + parseFloat(document.FrmPrevEmp.txtTotBAmt.value),2)
	   }
 //document.FrmPrevEmp.txtClaimAmt.value = document.FrmPrevEmp.txtTotBAmt.value
 //document.FrmPrevEmp.txtBillTot.value = document.FrmPrevEmp.txtTotBAmt.value 
 
 // set focus to bill number field
 //document.FrmPrevEmp.txtgamBNo.focus(); 
}
// function called on edit and delete a row
function fnDelValues(tbody1,type)
{
	var currValue=0
	var dblAdjAmt=0
	if(type =="T")
	{    
		// currValue=fnGetKeyValue('CONTACT_DET','CONTACT_ENT',6,2) 
		 //dblAdjAmt=document.FrmPrevEmp.txtTotBAmt.value
	//}
//	else
//	{ 
		
		 currValue=fnGetKeyValue('CONTACT_DET1','CONTACT_ENT1',6,2) 
		 dblAdjAmt=document.FrmPrevEmp.txtTotBAmt.value
		if (dblAdjAmt=='') 
		{	dblAdjAmt=0;}  
  	
		document.FrmPrevEmp.txtTotBAmt.value =fnRoundAssign(parseFloat(parseFloat(dblAdjAmt) - parseFloat(currValue)),2) 
  
	}
  //alert(currValue)
 // alert(dblAdjAmt)
  //document.FrmPrevEmp.txtClaimAmt.value = fnRoundAssign(parseFloat(parseFloat(dblAdjAmt) - parseFloat(currValue)),2) 
  //document.FrmPrevEmp.txtBillTot.value = fnRoundAssign(parseFloat(parseFloat(dblAdjAmt) - parseFloat(currValue)),2)
}
 function WithCurrDate1(fDate,tDate,msg1)
{
	
	// Get day,month and year of fDate
	var d1=parseInt(fDate.value.substring(0,2),10);	
	var m1=parseInt(fDate.value.substring(3,5),10);
	var y1=parseInt(fDate.value.substring(6,10),10);
	var message1=msg1;
	var message2='Date of join';
	// Get day,month and year of tDate
	
	var d2=parseInt(tDate.value.substring(0,2),10);	
	var m2=parseInt(tDate.value.substring(3,5),10);
	var y2=parseInt(tDate.value.substring(6,10),10);
	
	var msg;
	var fld;
	//msg=""+fDate.value+" should be less than or equal to "+d2+"/"+m2+"/"+y2;
	msg=""+ message1+" ( " +fDate.value +" ) should be less than  "+ message2 + "( " +d2+"/"+m2+"/"+y2 +" )";
	fld=fDate;			

	if (y1>y2) return(warnInvalid(fld ,msg));
	else if (y1==y2)
	{
	  if (m1>m2) return(warnInvalid(fld,msg));
	  else if (m1==m2)
	  {
	    if (d1>=d2) return(warnInvalid(fld,msg));
	  }
	}
	return true;
}//end of function 

function fnTotalBAmt()
{
	var totBAmt=0
	var HrsArray=fnGetMultiColValues('CONTACT_DET1','CONTACT_ENT1','6',2)
	for(HrsArrayLen=0;HrsArrayLen<HrsArray.length;HrsArrayLen++)
	{
		totBAmt=parseFloat(totBAmt)+parseFloat(HrsArray[HrsArrayLen][0])	
	}	
	return totBAmt
}

var bool=true;

function fnCheckBAmt(this1)
{
	if ( this1.value != '')
	{
		if ( parseFloat(this1.value) == parseFloat(0))
		{
			alert("Bill Amount cannot be zero")
			document.FrmPrevEmp.txtgamBillAmt.value='';
			document.FrmPrevEmp.txtgamBillAmt.focus();  //suresh is commient
			return false;		
		}
		else
		{
		 document.FrmPrevEmp.txtgamBillAmt.value=fnRoundAssign(this1.value,2)	
		 //alert(document.FrmPrevEmp.txtgamBillAmt.value)
		 return true;
		}
	}
	else
	{
	 return false;
	}	
}
function fnGO()
{
	//if (document.FrmPrevEmp.txtgamBNo.value != '' && document.FrmPrevEmp.txtgdmBDt.value != '' && document.FrmPrevEmp.cmbgamRelation.value != '' && document.FrmPrevEmp.txtgamName.value != '' && document.FrmPrevEmp.txtgamBillAmt.value != '')
	//{
		var strupdatemode
		strupdatemode = GetGridState('CONTACT_DET1')
		if(strupdatemode == false || typeof(strupdatemode)=="undefined")
		{
		  fnChargeTM('CONTACT_DET1','CONTACT_ENT1','3,4',2,'a','T');
		} 
		else
		{
		  fnChargeTM('CONTACT_DET1','CONTACT_ENT1','3,4',2,'e');
		}
   //}	
}

function fnPopulateValues1(prmDept)
{
	var strVert=document.FrmPrevEmp.txtgamSschema1.value
	var strDept = prmDept
	var k=1
	var intSelIndex=0;
	
	// Here we clear all the items of the Department list box
	
		document.FrmPrevEmp.txtgamMaxlimit.value= ''
	 if (document.FrmPrevEmp.hdnList.value != "" || document.FrmPrevEmp.hdnList.value != null)
	 {
	    //alert(document.FrmPrevEmp.hdnList.value);
	    //alert(strVert)
		var ARRlist=document.FrmPrevEmp.hdnList.value.split("~");
			for(i=1;i<ARRlist.length ;i++)
			{
				var tmp=ARRlist[i].split("|");
				
				if(tmp[0]==strVert)
				{
						//alert(tmp[1])	
						document.FrmPrevEmp.txtgamMaxlimit.value = tmp[1];
						//document.FrmPrevEmp.txtgamIno.focus();
				}
			}
		}
	}	// End of function fnPopulateValues

function fnClear()
{


	document.FrmPrevEmp.txtgamSschema1.value=""
	document.FrmPrevEmp.txtgamIno1.value=""
	document.FrmPrevEmp.txtgamIdate1.value=""
	document.FrmPrevEmp.txtgamMaxlimit.value=""
	document.FrmPrevEmp.txtgamBillAmt1.value=""
	
	document.FrmPrevEmp.txtgamSschema.value=""
	document.FrmPrevEmp.txtgamIno.value=""
	document.FrmPrevEmp.txtgamIdate.value=""
	document.FrmPrevEmp.txtgamBillAmt.value=""

	
}
function SpaceCheck(clt)
{
		
		var strUserId = clt.value
		
		
        if (hasSpaces(strUserId)) 
		{
			alert("Spaces are not allowed")
			clt.value=""     
			clt.focus()     
			return false;
		}
		return true;
}

function fnGC1()
{
    var intTotal
	if(document.FrmPrevEmp.gAmt.value =='')
	{
	  alert("Please enter Gross Amount first")
	  document.FrmPrevEmp.gAmt.focus();
	  return
	 } 
	 
	/* if(document.FrmPrevEmp.ITAmt.value !='NaN && document.FrmPrevEmp.ITAmt.value !='')
		{	
		 
		}*/
	//	ITAmt + txtSurcharge + txtEduCess txtTotalTax
	 
}

function fncheckexc()
{
if(document.FrmPrevEmp.gAmt11.value =='')
 {
	document.FrmPrevEmp.gAmt11.value =0
 } 
 
 if(document.FrmPrevEmp.gAmt2.value =='')
 {
	document.FrmPrevEmp.gAmt2.value =0
 }
 
 if(document.FrmPrevEmp.gAmt11.value==0 &&  document.FrmPrevEmp.gAmt2.value>0) 
 {
 
	 alert("You cannot enter HRA without entering Gross earnings Excluding HRA")
	 document.FrmPrevEmp.gAmt2.value =''
	 document.FrmPrevEmp.gAmt.value=''
	return
 }

  
 document.FrmPrevEmp.gAmt.value = parseFloat(document.FrmPrevEmp.gAmt2.value,10) +parseFloat(document.FrmPrevEmp.gAmt11.value,10)
 
}
function fnGC()
{
	if(document.FrmPrevEmp.gAmt.value =='')
	{
	 	if(document.FrmPrevEmp.AIamt.value!='' && document.FrmPrevEmp.AIamt.value=='0')
		{
		 alert("Please enter Gross Amount first")
		 document.FrmPrevEmp.gAmt.focus();
		 document.FrmPrevEmp.AIamt.value =''
		 return
		}
		
		if(document.FrmPrevEmp.ITAmt.value !='' && document.FrmPrevEmp.ITAmt.value =='0')
		{
		 alert("Please enter Gross Amount first")
		 document.FrmPrevEmp.ITAmt.value =''
		 document.FrmPrevEmp.gAmt.focus();
		 return
		}
										
		if(document.FrmPrevEmp.PTamt.value !='' && document.FrmPrevEmp.PTamt.value =='0')
		{
		 alert("Please enter Gross Amount first")
		 document.FrmPrevEmp.gAmt.focus();
		 document.FrmPrevEmp.PTamt.value =''
		 return
		}
	}
}

function fnGetvalues()
{
  document.FrmPrevEmp.action = "Form16_PrevEmpDetails.aspx?empno="+document.FrmPrevEmp.txtAid.value
  document.FrmPrevEmp.submit(); 
}


function openWindow(url)
 {
   var browser_type=navigator.appName
   var browser_version=parseInt(navigator.appVersion)
   var wd = 700;//screen.width;
   var ht = 445;//screen.height;	
       
   if (browser_type=="Microsoft Internet Explorer" && browser_version>=4) {
		           // alert("in iff")
		window.open(url,"","scrollbars=yes,resizable=yes,external.maximized=yes,ControlBox=no,top=40,left=40 width="+wd+",height="+ht)
   } else if (browser_type=="Netscape" && browser_version>=4) {
        windowFeatures='width='+wd+',height='+ht+',ControlBox=no,ControlBox=no,toolbar=0,location=0,directories=0,status=0,menuBar=0,titlebar=0,scrollBars=0,resizable=0,screenx=0,screeny=0';
        //alert("in else")
        return window.open( url, "win", windowFeatures)
   }
}

function fnTot()
{
  var intTotal = 0
  if(document.FrmPrevEmp.ITAmt.value!='')
     {  
		intTotal = parseFloat(document.FrmPrevEmp.ITAmt.value)
	 }			 
  if(document.FrmPrevEmp.txtSurcharge.value!='')
     {  
		if(parseFloat(document.FrmPrevEmp.txtSurcharge.value)!='NaN')
		   {
				intTotal = parseFloat(intTotal)+parseFloat(document.FrmPrevEmp.txtSurcharge.value)
		   }	
	 }
  if(document.FrmPrevEmp.txtEduCess.value!='')
     {  
        if(parseFloat(document.FrmPrevEmp.txtEduCess.value)!='NaN')
          {
			intTotal = parseFloat(intTotal)+parseFloat(document.FrmPrevEmp.txtEduCess.value)
		  }	
	 }		
	 if(intTotal!='NaN')
	   {	    	  	 			    	  
			document.FrmPrevEmp.txtTotalTax.value  = intTotal
	   }	
}

<!--
function MM_preloadImages() { //v3.0
  var d=document; if(d.images){ if(!d.MM_p) d.MM_p=new Array();
    var i,j=d.MM_p.length,a=MM_preloadImages.arguments; for(i=0; i<a.length; i++)
    if (a[i].indexOf("#")!=0){ d.MM_p[j]=new Image; d.MM_p[j++].src=a[i];}}
}

function MM_findObj(n, d) { //v4.01
  var p,i,x;  if(!d) d=document; if((p=n.indexOf("?"))>0&&parent.frames.length) {
    d=parent.frames[n.substring(p+1)].document; n=n.substring(0,p);}
  if(!(x=d[n])&&d.all) x=d.all[n]; for (i=0;!x&&i<d.forms.length;i++) x=d.forms[i][n];
  for(i=0;!x&&d.layers&&i<d.layers.length;i++) x=MM_findObj(n,d.layers[i].document);
  if(!x && d.getElementById) x=d.getElementById(n); return x;
}

function MM_swapImgRestore() { //v3.0
  var i,x,a=document.MM_sr; for(i=0;a&&i<a.length&&(x=a[i])&&x.oSrc;i++) x.src=x.oSrc;
}

function MM_swapImage() { //v3.0
  var i,j=0,x,a=MM_swapImage.arguments; document.MM_sr=new Array; for(i=0;i<(a.length-2);i+=3)
   if ((x=MM_findObj(a[i]))!=null){document.MM_sr[j++]=x; if(!x.oSrc) x.oSrc=x.src; x.src=a[i+2];}
}
//-->
    </script>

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
        .submitClass
        {
            background-image: url('/images/b_submit1.gif');
        }
        .submitClass:hover
        {
            background-image: url('/images/b_submit_over.gif');
        }
        .cancelClass
        {
            background-image: url('/images/b_cancel1.gif');
        }
        .cancelClass:hover
        {
            background-image: url('/images/b_cancel_over.gif');
        }
        .resetClass
        {
            background-image: url('/images/b_reset1.gif');
        }
        .resetClass:hover
        {
            background-image: url('/images/b_reset_over.gif');
        }
        .addClass
        {
            background-image: url('/images/new_add_but1.gif');
        }
        .addClass : hover
        {
            background-image: url('/images/new_add_but2.gif');
        }
        .modifyClass
        {
            background-image: url('/images/new_modify_but.gif');
        }
        .modifyClass : hover
        {
            background-image: url('/images/new_modify_but2.gif');
        }
        .deleteClass
        {
            background-image: url('/images/n_delete_but.gif');
        }
        .deleteClass : hover
        {
            background-image: url('/images/n_delete_but1.gif');
        }
        .form-control
        {
            height: 22px;
        }
    </style>
    <meta content="MSHTML 6.00.2800.1528" name="GENERATOR" />
</head>
<body bottommargin="0" leftmargin="0" topmargin="0" onload="MM_preloadImages('images/b_home_over.gif','images/b_submit_hover.gif','images/b_cancel_hover.gif','images/b_reset_hover.gif','images/new_preeh_but2.gif','images/new_cur_but2.gif','images/new_sec80_but2.gif','images/new_sec88_but2.gif','images/new_com_but2.gif','images/new_annual_but2.gif','images/new_sal_but2.gif','images/new_add_but2.gif','images/new_modify_but2.gif','images/n_delete_but1.gif','images/b_submit_over.gif','images/b_cancel_over.gif','images/b_reset_over.gif')"
    rightmargin="0">

    <script>

        function fnSubmit() {
            if (!bool) return false;

            document.FrmPrevEmp.hdnEduDet1.value = fnBuildArray("CONTACT_DET", "CONTACT_ENT", 2)

            document.FrmPrevEmp.hdnEduDet.value = fnBuildArray("CONTACT_DET1", "CONTACT_ENT1", 2)
            document.FrmPrevEmp.hidArrVal.value = fnBuildArray("CONTACT_DET1", "CONTACT_ENT1", 2)

            //if(emptyCheck(document.FrmPrevEmp.hdnEduDet)) return (clearText1(document.FrmPrevEmp.txtteam,'Please add the associate details into the Grid'));

            // suresh  is comment this  code for the empty grid
            //if(document.FrmPrevEmp.hdnEduDet.value =='')
            //{
            //alert("Please add the associate details into the Grid")
            //return
            //	}


            //if(emptyCheck(document.FrmPrevEmp.txtproject)) return (clearText1(document.FrmPrevEmp.txtproject,'Please enter the Project(s) that were considered for nominating the associate'));
            //if(emptyCheck(document.FrmPrevEmp.txtteam)) return (clearText1(document.FrmPrevEmp.txtteam,'Please enter the Team Contribution Details'));
            //if(emptyCheck(document.FrmPrevEmp.txtremarks)) return (clearText1(document.FrmPrevEmp.txtremarks,'Please enter the remarks/reason'));

            //if(document.FrmPrevEmp.hdnname1.value!= 'Y')
            //{

            //if(emptyCheck(document.FrmPrevEmp.cmbforwardto)) return (clearText1(document.FrmPrevEmp.cmbforwardto,'Please enter the forward to authority'));

            //if(emptyCheck(document.FrmPrevEmp.cmbforwardto)) return (clearText1(document.FrmPrevEmp.cmbforwardto,'Please forward to HR'));

            //}

            //alert(fnBuildArray("CONTACT_DET1","CONTACT_ENT1",2)) 

            //alert(document.FrmPrevEmp.hdnEduDet.value)
            //alert(srlNoCtrl)	
            //document.getElementById("lsubmit").style.visibility="hidden";
            //document.getElementById("lsubmit").disabled = true;
            //var xdt  
            //xdt =document.FrmPrevEmp.txtDate.value
            //document.frmIncome.hdnEduDet.value=fnBuildArray("CONTACT_DET1","CONTACT_ENT1",2) 
            document.FrmPrevEmp.target = "_self"
            document.FrmPrevEmp.action = "Form16_PrevEmpDetails.aspx?s=y&empno=<%=intempno%>"
            document.FrmPrevEmp.submit();
        }
    
  
    </script>

    <table cellspacing="0" cellpadding="0" width="100%" border="0">
        <tbody>
            <tr>
                <td valign="top" width="100%">
                    <form name="FrmPrevEmp" id="FrmPrevEmp" runat="server">
                    <asp:ScriptManager ID="ScriptManager1" runat="server" AsyncPostBackTimeout="1200">
                    </asp:ScriptManager>
                    <table cellspacing="0" cellpadding="0" width="100%" border="0">
                        <tbody>
                            <tr>
                                <td align="left" width="100%" bgcolor="#008c95" height="13">
                                    <table cellspacing="0" cellpadding="0" width="100%" border="0">
                                        <tbody>
                                            <tr>
                                                <td width="22%" height="40" style="color: #fff; font-size: 14pt; font-family: arial">
                                                    &nbsp;&nbsp;&nbsp;Previous Employer Income Details
                                                </td>
                                                <td align="right" width="73%" height="30">
                                                    <marquee style="font-size: 8pt; color: #ffffff; font-family: Verdana" scrolldelay="150"
                                                        width="600" height="13">
                                                        <%--<%=strchk%>--%>
                  </marquee>
                                                </td>
                                                <td valign="middle" align="right" width="5%" height="30">
                                                    <a href="body.aspx" onmouseout="MM_swapImgRestore()" onmouseover="MM_swapImage('Image2','','images/b_home_over.gif',1)">
                                                        <img src="images/b_home.gif" alt="Home" name="Image2" width="22" height="22" border="0" /></a>&nbsp;&nbsp;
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
                                                    <td width="30">
                                                        &nbsp;
                                                    </td>
                                                    <td align="right" width="50">
                                                        <strong>DOJ:</strong>
                                                    </td>
                                                    <td class="dd" align="left" width="200">
                                                        <%=Doj%>
                                                    </td>
                                                    <td align="right" width="240">
                                                        <strong>Financial Year: </strong>
                                                    </td>
                                                    <td align="left">
                                                        <asp:DropDownList ID="ddlFinacialYear" runat="server">
                                                        </asp:DropDownList>
                                                        <%-- <select name="Year" onchange="fnGetvalues();" style="color: Blue; font-family: Verdana;
                                                            font-size: 8pt">
                                                            <!--<option value = "<%=prevFin1%>"  <%if(prevFin1 = strSYear)then%>selected<%end if%>><%=200&(cdbl(prevFin1)-1)%>-<%=20&prevFin1%></option>!-->
                                                            <option value="<%=prevFin2%>" <%if(prevFin2 = strSYear)then%>selected<%end if%>>
                                                                <%=20&prevFin1%>-<%=20&prevFin2%></option>
                                                        </select>--%>
                                                    </td>
                                                    <td>
                                                        &nbsp;
                                                    </td>
                                                    <td align="middle" width="200">
                                                        &nbsp;
                                                    </td>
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
                                <td align="center" valign="top" bgcolor="#ffffff">
                                    &nbsp;&nbsp;
                                    <table cellspacing="0" cellpadding="2" width="98%">
                                        <tbody>
                                            <center>
                                                <tr>
                                                    <td align="left" bgcolor="#889da4" style="font-family: arial; font-size: 12pt; color: #fff">
                                                        <strong><span style="letter-spacing: 1pt">&nbsp;&nbsp;Section 80 </span></strong>
                                                    </td>
                                                    <td align="right" width="50%" bgcolor="#889da4" height="25">
                                                        &nbsp;
                                                    </td>
                                                </tr>
                                                <%--<tr align="center">
                                                    <td width="100%" height="1" colspan="2">
                                                        <%-- <%if trim(Request.QueryString("s")) = "y" then %><%Response.Write "<strong><font color = green> Record Saved</font></strong>"%><%end if%>
                                                        <asp:Label ID="lblRecordStatus" runat="server" Visible="False" Font-Bold="True" ForeColor="Green"></asp:Label>
                                                    </td>
                                                </tr>--%>
                                                <tr align="left" valign="top">
                                                    <td colspan="2" class="mtt" height="30" valign="middle">
                                                        &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                                                        <%if (strAdmin == "sh")
                                                          {%>
                                                        <strong>Associate ID :</strong> &nbsp;&nbsp;&nbsp;&nbsp;<a class="hl"><strong><%=intempno%></strong></a>
                                                        &nbsp;&nbsp;&nbsp;&nbsp;<strong>Name :</strong> &nbsp;&nbsp;&nbsp;&nbsp;<a class="hl"><strong>
                                                            <%=strName%></a><strong><a class="mtt">&nbsp;&nbsp;PanNo:&nbsp;&nbsp;</a><a class="hl"><strong><%=strFpanno%></a></strong></a><a
                                                                class="mtt">&nbsp;&nbsp;<strong>Period From :&nbsp;&nbsp;<a class="hl"><strong>
                                                                    <%if (BlnFlg7 == true)
                                                                      { %>1/04/<%=Fyear1%>-31/03/<%=Fyear2%><%}
                                                                      else
                                                                      {%><%=strDOJ%>-31/3/<%=Fyear2%><%}%>
                                                                    <%}
                                                          else
                                                          {%><center>
                                                              <a class="mtt"><strong>Period From :</strong>&nbsp;&nbsp; <a class="hl"><strong>
                                                                  <%if (BlnFlg7 == true)
                                                                    {%>
                                                                  1/04/<%=Fyear1%>
                                                                  - 31/03/<%=Fyear2%><%}
                                                                    else
                                                                    {%><%=strDOJ%>-31/3/<%=Fyear2%></a>
                                                                  <%}%><strong>&nbsp;&nbsp;<a class="mtt">PanNo:</a>&nbsp;<a class="hl"><strong><%=strFpanno%></a></strong></center>
                                                                    <%}%>
                                                    </td>
                                                </tr>
                                                <tr align="center" valign="top">
                                                    <td colspan="2">
                                                        <table width="96%" border="0" cellspacing="0" cellpadding="0">
                                                            <tr>
                                                                <td align="left" valign="bottom">
                                                                    <table border="0" cellspacing="0" cellpadding="0">
                                                                        <tr align="left" valign="bottom">
                                                                            <input type="HIDDEN" value="<%=strAdmin%>" name="hdnAdmin" />
                                                                            <td align="center" valign="top">
                                                                                <table border="0" cellspacing="0" cellpadding="0">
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
                                                                                          {%><td width="130">
                                                                                              <img src="images/new_pre_but2.gif" width="166" height="23">
                                                                                          </td>
                                                                                        <%}%>
                                                                                        <%if (strForm16 == false)
                                                                                          {%>
                                                                                        <td width="120">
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
                                                                                            <a href="Form16_Computation.aspx?empno=<%=decodeEmp%>&Admin=<%=strAdmin%>&Year=<%=strSYear%>"
                                                                                                onmouseout="MM_swapImgRestore()" onmouseover="MM_swapImage('Image11','','images/new_com_but2.gif',1)">
                                                                                                <img src="images/new_com_but1.gif" name="Image11" width="87" height="23" border="0"></a>
                                                                                        </td>
                                                                                        <td>
                                                                                            &nbsp;
                                                                                        </td>
                                                                                        <td width="146">
                                                                                            &nbsp;
                                                                                        </td>
                                                                                    </tr>
                                                                                    <tr align="left" valign="bottom">
                                                                                        <td width="66" height="1" bgcolor="#84B0C7">
                                                                                        </td>
                                                                                        <td width="147" height="1" bgcolor="#84B0C7">
                                                                                        </td>
                                                                                        <%if (BlnFlg7 == false)
                                                                                          {%><td width="166" height="1">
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
                                                                                        <td width="87" height="1" bgcolor="#84B0C7">
                                                                                        </td>
                                                                                        <td width="87" height="1" bgcolor="#84B0C7">
                                                                                        </td>
                                                                                        <td width="146" height="1" bgcolor="#84B0C7">
                                                                                        </td>
                                                                                    </tr>
                                                                                </table>
                                                                            </td>
                                                                        </tr>
                                                                        <%Response.Write("<tr class =mtt align =center height = 25 valign = 'bottom'><td><font color = 'red'> " + strMsg + "</font></td></tr>");%>
                                                                        <input type="hidden" name="txtAid" value="<%=intempno%>" />
                                                                        <tr>
                                                                            <td height="10" align="right" class="mtt">
                                                                                <strong><a href="##" onclick="javascript:openWindow('documents/F12-B.pdf')">Click Here
                                                                                    to view</a> &nbsp;Form 12-B</strong>
                                                                            </td>
                                                                        </tr>
                                                                        <tr>
                                                                            <td valign="top" align="left" width="100%">
                                                                                <table class="mtt" cellspacing="0" cellpadding="3" width="100%" border="0">
                                                                                    <tbody>
                                                                                        <tr>
                                                                                            <td style="border-right: #cccccc 1px solid; border-top: #cccccc 1px solid; border-left: #cccccc 1px solid"
                                                                                                bgcolor="#f4f4f4">
                                                                                                <strong>Earning Details </strong>
                                                                                            </td>
                                                                                        </tr>
                                                                                        <tr>
                                                                                            <td style="border-right: #cccccc 1px solid; border-top: #cccccc 1px solid; border-left: #cccccc 1px solid"
                                                                                                align="left" height="45">
                                                                                                <table class="mtt" cellspacing="0" cellpadding="2" width="95%" border="0">
                                                                                                    <tbody>
                                                                                                        <tr>
                                                                                                            <td align="right">
                                                                                                                Gross earnings Excluding HRA:
                                                                                                            </td>
                                                                                                            <td class="clsbodytext" bgcolor="#ffffff" height="16">
                                                                                                                <asp:TextBox onblur="Javascript:fncheckexc();if(checkDecimal(8,2,this)){ };return SpaceCheck(this);"
                                                                                                                    Style="border-right: #666666 1px solid; border-top: #666666 1px solid; font-size: 8pt;
                                                                                                                    border-left: #666666 1px solid; color: #010066; border-bottom: #666666 1px solid;
                                                                                                                    font-family: Arial" MaxLength="10" size="15" ID="gAmt11" runat="server" name="gAmt11" />
                                                                                                            </td>
                                                                                                            <td align="right">
                                                                                                                HRA:
                                                                                                            </td>
                                                                                                            <td class="clsbodytext" bgcolor="#ffffff" height="16">
                                                                                                                <asp:TextBox ID="gAmt2" runat="server" onblur="Javascript:fncheckexc();if(checkDecimal(8,2,this)){ };return SpaceCheck(this);"
                                                                                                                    Style="border-right: #666666 1px solid; border-top: #666666 1px solid; font-size: 8pt;
                                                                                                                    border-left: #666666 1px solid; color: #010066; border-bottom: #666666 1px solid;
                                                                                                                    font-family: Arial" MaxLength="10" size="15" name="gAmt2" />
                                                                                                            </td>
                                                                                                            <td align="right">
                                                                                                                &nbsp;&nbsp;&nbsp;Total Earnings:
                                                                                                            </td>
                                                                                                            <td class="clsbodytext" bgcolor="#ffffff" align="left" height="16">
                                                                                                                <asp:TextBox ID="gAmt" runat="server" onblur="Javascript:if(checkDecimal(8,2,this)){ };return SpaceCheck(this);"
                                                                                                                    Style="border-right: #666666 1px solid; border-top: #666666 1px solid; font-size: 8pt;
                                                                                                                    border-left: #666666 1px solid; color: #010066; border-bottom: #666666 1px solid;
                                                                                                                    font-family: Arial" MaxLength="10" size="15" ReadOnly name="gAmt" />
                                                                                                            </td>
                                                                                                        </tr>
                                                                                                        <tr>
                                                                                                            <td align="right">
                                                                                                                Any Other Income:
                                                                                                            </td>
                                                                                                            <td class="clsbodytext" bgcolor="#ffffff" height="16" valign="middle">
                                                                                                                <asp:TextBox ID="AIamt" runat="server" onblur="Javascript:fnGC();if(checkDecimal(8,2,this)){ };return SpaceCheck(this);"
                                                                                                                    Style="border-right: #666666 1px solid; border-top: #666666 1px solid; font-size: 8pt;
                                                                                                                    border-left: #666666 1px solid; color: #010066; border-bottom: #666666 1px solid;
                                                                                                                    font-family: Arial" MaxLength="10" size="15" name="AIamt" />
                                                                                                            </td>
                                                                                                            <td width="15%" align="right">
                                                                                                                Professional Tax:
                                                                                                            </td>
                                                                                                            <td align="left" colspan="3">
                                                                                                                <asp:TextBox ID="PTamt" runat="server" onblur="Javascript:fnTot();if(checkDecimal(8,2,this)){};return SpaceCheck(this);"
                                                                                                                    Style="border-right: #666666 1px solid; border-top: #666666 1px solid; font-size: 8pt;
                                                                                                                    border-left: #666666 1px solid; color: #010066; border-bottom: #666666 1px solid;
                                                                                                                    font-family: Arial" MaxLength="10" size="5" name="PTamt" />
                                                                                                            </td>
                                                                                                        </tr>
                                                                                                    </tbody>
                                                                                                </table>
                                                                                            </td>
                                                                                        </tr>
                                                                                        <tr>
                                                                                            <td style="border-right: #cccccc 1px solid; border-left: #cccccc 1px solid" bgcolor="#f4f4f4">
                                                                                                <strong>Deduction Details </strong>
                                                                                            </td>
                                                                                        </tr>
                                                                                        <tr>
                                                                                            <td style="border-right: #cccccc 1px solid; border-left: #cccccc 1px solid; border-bottom: #cccccc 1px solid"
                                                                                                valign="center" align="left">
                                                                                                <table class="mtt" cellspacing="0" cellpadding="0" width="95%" border="0">
                                                                                                    <tbody>
                                                                                                        <tr align="left">
                                                                                                            <td width="15%">
                                                                                                                Income Tax(TDS):
                                                                                                                <asp:TextBox id="ITAmt" runat="server" onblur="Javascript:fnTot();if(checkDecimal(8,2,this)){};return SpaceCheck(this);"
                                                                                                                    style="border-right: #666666 1px solid; border-top: #666666 1px solid; font-size: 8pt;
                                                                                                                    border-left: #666666 1px solid; color: #010066; border-bottom: #666666 1px solid;
                                                                                                                    font-family: Arial" maxlength="10" size="5" name="ITAmt" />
                                                                                                            </td>
                                                                                                            <td width="15%">
                                                                                                                Surcharge:
                                                                                                                <asp:TextBox id="txtSurcharge" runat="server" onblur="Javascript:fnTot();if(checkDecimal(8,2,this)){};return SpaceCheck(this);"
                                                                                                                    style="border-right: #666666 1px solid; border-top: #666666 1px solid; font-size: 8pt;
                                                                                                                    border-left: #666666 1px solid; color: #010066; border-bottom: #666666 1px solid;
                                                                                                                    font-family: Arial" maxlength="10" size="5" name="txtSurcharge" />
                                                                                                            </td>
                                                                                                            <td width="15%">
                                                                                                                EduCess:
                                                                                                                <asp:TextBox id="txtEduCess" runat="server" onblur="Javascript:fnTot();if(checkDecimal(8,2,this)){};return SpaceCheck(this);"
                                                                                                                    style="border-right: #666666 1px solid; border-top: #666666 1px solid; font-size: 8pt;
                                                                                                                    border-left: #666666 1px solid; color: #010066; border-bottom: #666666 1px solid;
                                                                                                                    font-family: Arial" maxlength="10" size="5" name="txtEduCess" />
                                                                                                            </td>
                                                                                                            <td width="15%">
                                                                                                                Total Tax:
                                                                                                                <asp:TextBox id="txtTotalTax" runat="server" onblur="Javascript:fnTot();if(checkDecimal(8,2,this)){};return SpaceCheck(this);"
                                                                                                                    style="border-right: #666666 1px solid; border-top: #666666 1px solid; font-size: 8pt;
                                                                                                                    border-left: #666666 1px solid; color: #010066; border-bottom: #666666 1px solid;
                                                                                                                    font-family: Arial" maxlength="10" size="5" name="txtTotalTax" readonly />
                                                                                                            </td>
                                                                                                        </tr>
                                                                                                    </tbody>
                                                                                                </table>
                                                                                            </td>
                                                                                        </tr>
                                                                                        <tr>
                                                                                            <td height="10">
                                                                                            </td>
                                                                                        </tr>
                                                                                        <tr>
                                                                                            <td style="border-right: #cccccc 1px solid; border-top: #cccccc 1px solid; border-left: #cccccc 1px solid"
                                                                                                align="left" bgcolor="#f4f4f4">
                                                                                                <strong>Deduction under other section of VI-A </strong>
                                                                                            </td>
                                                                                        </tr>
                                                                                        <tr>
                                                                                            <td style="border-right: #cccccc 1px solid; border-top: #cccccc 1px solid; border-left: #cccccc 1px solid;
                                                                                                border-bottom: #cccccc 1px solid" valign="top" align="middle">
                                                                                                <table class="mtt" cellspacing="0" cellpadding="0" width="95%" border="0">
                                                                                                    <tbody>
                                                                                                        <tr>
                                                                                                            <td align="right" height="25">
                                                                                                                <table cellspacing="1" class="mtt" cellpadding="0" width="100%" border="0" bgcolor="#c1c1c1">
                                                                                                                    <tbody id="CONTACT_DET">
                                                                                                                        <%-- <tr bgcolor="#ffffff">
                                                                                                                            <td class="clsiconbg" align="right" width="95%" colspan="8" height="30" valign="middle">
                                                                                                                                <a onmouseover="document['fpAnimswapImgFP6'].imgRolln=document['fpAnimswapImgFP6'].src;document['fpAnimswapImgFP6'].src=document['fpAnimswapImgFP6'].lowsrc;"
                                                                                                                                    onclick="javascript:fnChargeTM('CONTACT_DET','CONTACT_ENT','3,4',2,'a','F');"
                                                                                                                                    onmouseout="document['fpAnimswapImgFP6'].src=document['fpAnimswapImgFP6'].imgRolln"
                                                                                                                                    href="javascript:void(0)">
                                                                                                                                    <img id="fpAnimswapImgFP6" alt="Add" src="images/new_add_but1.gif" lowsrc="images/new_add_but2.gif"
                                                                                                                                        border="0" name="fpAnimswapImgFP6" dynamicanimation="fpAnimswapImgFP6"></a>
                                                                                                                                <a onmouseover="document['fpAnimswapImgFP7'].imgRolln=document['fpAnimswapImgFP7'].src;document['fpAnimswapImgFP7'].src=document['fpAnimswapImgFP7'].lowsrc;"
                                                                                                                                    onclick="javascript:fnChargeTM('CONTACT_DET','CONTACT_ENT','3,4',2,'e','F');"
                                                                                                                                    onmouseout="document['fpAnimswapImgFP7'].src=document['fpAnimswapImgFP7'].imgRolln"
                                                                                                                                    href="javascript:void(0)">
                                                                                                                                    <img id="fpAnimswapImgFP7" alt="Modify" src="images/new_modify_but.gif" lowsrc="images/new_modify_but2.gif"
                                                                                                                                        border="0" name="fpAnimswapImgFP7" dynamicanimation="fpAnimswapImgFP7"></a>
                                                                                                                                <a onmouseover="document['fpAnimswapImgFP8'].imgRolln=document['fpAnimswapImgFP8'].src;document['fpAnimswapImgFP8'].src=document['fpAnimswapImgFP8'].lowsrc;"
                                                                                                                                    onclick="javascript:fnChargeTM('CONTACT_DET','CONTACT_ENT','3,4',2,'d','F');"
                                                                                                                                    onmouseout="document['fpAnimswapImgFP8'].src=document['fpAnimswapImgFP8'].imgRolln"
                                                                                                                                    href="javascript:void(0)">
                                                                                                                                    <img id="fpAnimswapImgFP8" alt="Delete" src="images/n_delete_but.gif" lowsrc="images/n_delete_but1.gif"
                                                                                                                                        border="0" name="fpAnimswapImgFP8" dynamicanimation="fpAnimswapImgFP8"></a>
                                                                                                                                &nbsp;&nbsp;
                                                                                                                            </td>
                                                                                                                        </tr>--%>
                                                                                                                        <tr align="center" bgcolor="#e4e4e4" height="20">
                                                                                                                            <td>
                                                                                                                                <asp:GridView ID="gvPrevEmp" runat="server" class="mtt" CellSpacing="1" CellPadding="5"
                                                                                                                                    Width="100%" border="0" BorderWidth="0" OnRowDataBound="gvPrevEmp_RowDataBound"
                                                                                                                                    bgcolor="#c1c1c1" AutoGenerateColumns="false" ShowHeader="true" ShowHeaderWhenEmpty="true">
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
                                                                                                                            </td>
                                                                                                                        </tr>
                                                                                                                        <%--  &nbsp;
                                                                                                                            <td width="4%" align="center">
                                                                                                                                Sel
                                                                                                                            </td>
                                                                                                                            <td width="8%" align="center">
                                                                                                                                S.No
                                                                                                                            </td>
                                                                                                                            <td width="20%" align="center">
                                                                                                                                Saving Scheme
                                                                                                                            </td>
                                                                                                                            <td width="12%" align="center">
                                                                                                                                Instrument No
                                                                                                                            </td>
                                                                                                                            <td width="15%" align="center">
                                                                                                                                Instrument Date
                                                                                                                            </td>
                                                                                                                            <td width="12%" align="center">
                                                                                                                                Maximum Limit
                                                                                                                            </td>
                                                                                                                            <td width="13%" align="center">
                                                                                                                                Amount
                                                                                                                            </td>
                                                                                                                            <td width="13%" align="center">
                                                                                                                                Status
                                                                                                                            </td>
                                                                                                                        </tr>
                                                                                                                        <%
									// 'StrSql = " select l.lov_value,INSTRUMENT_NO,convert(char(10),INSTRUMENT_DATE,101),L.FIELD2_VALUE,SEC_SAVINGS_AMT,APPROVE_STATUS " & _
								//	'	      " from  f16_savings_dtls s,lov_details l where sec_type=lov_type and sec_code=lov_code and " & _
									//'	      " ass_id ='"& intempno &"' and lov_type='SAVSCH2010' and employer_type='P' and s.INSTRUMENT_NO <> 'PAYSLIP' and fy_code ='"& fn_year &"' and lov_code not in('80DDB','80G') "
									StrSql = " select l.lov_value,INSTRUMENT_NO,convert(char(10),INSTRUMENT_DATE,101),L.FIELD2_VALUE,SEC_SAVINGS_AMT,APPROVE_STATUS " & _
										      " from  f16_savings_dtls s,lov_details l where sec_type=lov_type and sec_code=lov_code and " & _
										      " ass_id ='"& intempno &"' and lov_type='SAVSCH2018' and employer_type='P' and s.INSTRUMENT_NO <> 'PAYSLIP' and fy_code ='"& fn_year &"' and lov_code not in('80DDB','80G') "
										      

								
									if RsShow.State =1 then RsShow.Close 
									RsShow.Open StrSql,ObjConn,1,2
									Slno=1
									do while not RsShow.EOF 
                                                                                                                        %>
                                                                                                                        <tr bgcolor="#ffffff">
                                                                                                                            <td align="center" width="4%" height="16">
                                                                                                                                &nbsp;<input type="radio" value="V1" name="R1">
                                                                                                                            </td>
                                                                                                                            <td align="middle" width="8%" height="16">
                                                                                                                                <%= Slno %>
                                                                                                                            </td>
                                                                                                                            <td align="middle" width="20%" height="16">
                                                                                                                                <%= RsShow.Fields(0) %>
                                                                                                                            </td>
                                                                                                                            <td align="middle" width="12%" height="16">
                                                                                                                                <% = RsShow.Fields(1) %>
                                                                                                                            </td>
                                                                                                                            <td align="middle" width="15%" height="16">
                                                                                                                                <% = RsShow.Fields(2) %>
                                                                                                                            </td>
                                                                                                                            <td align="middle" width="12%" height="16">
                                                                                                                                <% = RsShow.Fields(3) %>
                                                                                                                            </td>
                                                                                                                            <td align="middle" width="13%" height="16">
                                                                                                                                <% = RsShow.Fields(4) %>
                                                                                                                            </td>
                                                                                                                            <td align="middle" width="13%" height="16">
                                                                                                                                <% = RsShow.Fields(5) %>
                                                                                                                            </td>
                                                                                                                        </tr>
                                                                                                                        <% RsShow.MoveNext 
                                Slno = Slno + 1
                                Loop %>
                                                                                                                        <tr bgcolor="#ffffff">
                                                                                                                            <td align="center" width="4%" height="16">
                                                                                                                                &nbsp;<input type="radio" value="V1" name="R1" />
                                                                                                                            </td>
                                                                                                                            <td align="middle" width="8%" height="16">
                                                                                                                                &nbsp;
                                                                                                                            </td>
                                                                                                                            <td align="middle" width="20%" height="16">
                                                                                                                                &nbsp;
                                                                                                                            </td>
                                                                                                                            <td align="middle" width="12%" height="16">
                                                                                                                                &nbsp;
                                                                                                                            </td>
                                                                                                                            <td align="middle" width="15%" height="16">
                                                                                                                                &nbsp;
                                                                                                                            </td>
                                                                                                                            <td align="middle" width="12%" height="16">
                                                                                                                                &nbsp;
                                                                                                                            </td>
                                                                                                                            <td align="middle" width="13%" height="16">
                                                                                                                                &nbsp;
                                                                                                                            </td>
                                                                                                                            <td align="middle" width="13%" height="16">
                                                                                                                                &nbsp;
                                                                                                                            </td>
                                                                                                                        </tr>--%>
                                                                                                                    </tbody>
                                                                                                                    <tbody id="CONTACT_ENT">
                                                                                                                        <tr bgcolor="#ffffff">
                                                                                                                            <td colspan="8">
                                                                                                                                <table cellspacing="1" cellpadding="0" width="100%" align="center" border="0" bgcolor="#c1c1c1">
                                                                                                                                    <tbody>
                                                                                                                                        <tr>
                                                                                                                                            <td width="4%" bgcolor="#ffffff" height="30">
                                                                                                                                            </td>
                                                                                                                                            <td width="7%" bgcolor="#ffffff" class="clsbodytext" align="center" valign="middle">
                                                                                                                                                <input readonly name="txtgnoSlno1" id="SrlNO" maxlength="10" size="2" style="border-right: #666666 1px solid;
                                                                                                                                                    border-top: #666666 1px solid; font-size: 8pt; border-left: #666666 1px solid;
                                                                                                                                                    color: #010066; border-bottom: #666666 1px solid; font-family: Arial">
                                                                                                                                            </td>
                                                                                                                                            <td width="19%" class="clsbodytext" bgcolor="#ffffff" align="center" valign="middle">
                                                                                                                                                <%--  <select id="Saving" onblur="javascript:fnPopulateValues1();" style="border-right: #666666 1px solid;
                                                                                                                                                    border-top: #666666 1px solid; font-size: 8pt; border-left: #666666 1px solid;
                                                                                                                                                    color: #010066; border-bottom: #666666 1px solid; font-family: Arial" name="txtgamSschema1">
                                                                                                                                                    <option value="Select" selected>Select</option>
                                                                                                                                                    <%=strVertXML%>
                                                                                                                                                </select>--%>
                                                                                                                                                <asp:DropDownList ID="ddlSaving" runat="server" Style="border-right: #666666 1px solid;
                                                                                                                                                    border-top: #666666 1px solid; font-size: 8pt; border-left: #666666 1px solid;
                                                                                                                                                    color: #010066; border-bottom: #666666 1px solid; font-family: Arial" OnSelectedIndexChanged="ddlSaving_SelectedIndexChanged"
                                                                                                                                                    AutoPostBack="true">
                                                                                                                                                </asp:DropDownList>
                                                                                                                                            </td>
                                                                                                                                            <td width="11%" class="clsbodytext" bgcolor="#ffffff" align="center" valign="middle">
                                                                                                                                                <asp:TextBox ID="txtINo" runat="server" onblur="alphaNumCheck(this,'enter alphanumeric only');"
                                                                                                                                                    Style="border-right: #666666 1px solid; border-top: #666666 1px solid; font-size: 8pt;
                                                                                                                                                    border-left: #666666 1px solid; color: #010066; border-bottom: #666666 1px solid;
                                                                                                                                                    font-family: Arial" MaxLength="10" size="10" name="txtgamIno1" />
                                                                                                                                            </td>
                                                                                                                                            <td width="17%" class="clsbodytext" bgcolor="#ffffff" align="center" valign="middle"
                                                                                                                                                colspan="5">
                                                                                                                                                <%--<input size="10" onblur="convert_date1(txtgamIdate1);WithCurrDate1(txtgamIdate1,hdnDateVal1,'Instrument Date');DateComparision(hdnDateVal2,txtgamIdate1,2,'L','Financial Year','To Date');"
                                                                                                                                                    id="txtDate" style="border-right: #666666 1px solid; border-top: #666666 1px solid;
                                                                                                                                                    font-size: 8pt; border-left: #666666 1px solid; color: #010066; border-bottom: #666666 1px solid;
                                                                                                                                                    font-family: Arial" maxlength="10" name="txtgamIdate1">
                                                                                                                                                <a href="javascript:void(0)" onclick="calendar('txtgamIdate1');">
                                                                                                                                                    <img name="calendar1" id="calendar4" border="0" alt="Click here for Calendar" src="imagesF16/calendar2.gif"
                                                                                                                                                        lowsrc="imagesF16/calendar_over.gif"></a>--%>
                                                                                                                                                <asp:TextBox ID="InstrumentDate" runat="server" MaxLength="10" CssClass="form-control"
                                                                                                                                                    ToolTip="Please enter 'Instrument Date' in 'mm/dd/yyyy' Format" AutoPostBack="True"
                                                                                                                                                    OnTextChanged="InstrumentDate_TextChanged" autocomplete="off" />
                                                                                                                                                <cc1:CalendarExtender ID="ceFromDate" runat="server" TargetControlID="InstrumentDate"
                                                                                                                                                    CssClass="cal_Theme1" Format="MM/dd/yyyy">
                                                                                                                                                </cc1:CalendarExtender>
                                                                                                                                                <cc1:FilteredTextBoxExtender ID="FilteredTextBoxExtender1" runat="server" FilterType="Custom, Numbers"
                                                                                                                                                    ValidChars="/" TargetControlID="InstrumentDate">
                                                                                                                                                </cc1:FilteredTextBoxExtender>
                                                                                                                                            </td>
                                                                                                                                            <td width="11%" class="clsbodytext" bgcolor="#ffffff" align="center" height="16"
                                                                                                                                                valign="middle">
                                                                                                                                                <asp:TextBox ID="txtMaxlimit" runat="server" Style="border-right: #666666 1px solid;
                                                                                                                                                    border-top: #666666 1px solid; font-size: 8pt; border-left: #666666 1px solid;
                                                                                                                                                    color: #010066; border-bottom: #666666 1px solid; font-family: Arial" MaxLength="10"
                                                                                                                                                    size="8" ReadOnly name="txtgamMaxlimit" />
                                                                                                                                            </td>
                                                                                                                                            <td width="12%" class="clsbodytext" bgcolor="#ffffff" align="center" height="16"
                                                                                                                                                valign="middle">
                                                                                                                                                <asp:TextBox ID="txtAmount" runat="server" onblur="Javascript:if(checkDecimal(8,2,this)){ };fnMaxlimit();fnBillAmt('CONTACT_DET');"
                                                                                                                                                    Style="border-right: #666666 1px solid; border-top: #666666 1px solid; font-size: 8pt;
                                                                                                                                                    border-left: #666666 1px solid; color: #010066; border-bottom: #666666 1px solid;
                                                                                                                                                    font-family: Arial" MaxLength="9" size="10" name="txtgamBillAmt1" OnTextChanged="txtAmount_TextChanged" />
                                                                                                                                            </td>
                                                                                                                                            <td width="12%" class="mtt" bgcolor="#ffffff" align="center" height="16" valign="middle">
                                                                                                                                                <%--<select name="Status" class="mtt">
                                                                                                                                                    <option value="D">Declared</option>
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
                                                                                                                                                    <asp:Button ID="btnClear" runat="server" Text="Clear" OnClick="btnClear_Click" Visible="false"/>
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
                                                                                                                            <input type="hidden" name="txtTotBAmt1" value="<%=dblClaimAmt%>" readonly size="10"
                                                                                                                                maxlength="10" style="font-size: 8pt; font-family: Arial; color: #010066; border: 1 solid #1851AD"></font>
                                                                                                                        </td>
                                                                                                                    </tr>
                                                                                                                </table>
                                                                                                            </td>
                                                                                                        </tr>
                                                                                                    </tbody>
                                                                                                </table>
                                                                                            </td>
                                                                                        </tr>
                                                                                        <tr>
                                                                                            <td height="10">
                                                                                            </td>
                                                                                        </tr>
                                                                                        <tr>
                                                                                            <td bgcolor="#cccccc" height="1">
                                                                                            </td>
                                                                                        </tr>
                                                                                        <tr>
                                                                                            <td style="border-right: #cccccc 1px solid; border-left: #cccccc 1px solid" bgcolor="#f4f4f4">
                                                                                                <strong>Deductions under section 80C </strong>
                                                                                            </td>
                                                                                        </tr>
                                                                                        <tr>
                                                                                            <td style="border-right: #cccccc 1px solid; border-top: #cccccc 1px solid; border-left: #cccccc 1px solid;
                                                                                                border-bottom: #cccccc 1px solid" valign="top" align="middle">
                                                                                                <tr>
                                                                                                    <td style="border-right: #cccccc 1px solid; border-top: #cccccc 1px solid; border-left: #cccccc 1px solid;
                                                                                                        border-bottom: #cccccc 1px solid" valign="top" align="middle">
                                                                                                        <table class="mtt" cellspacing="0" cellpadding="0" width="95%" border="0">
                                                                                                            <tbody>
                                                                                                                <tr>
                                                                                                                    <td align="right" height="25">
                                                                                                                        <table cellspacing="1" class="mtt" cellpadding="0" width="100%" border="0" bgcolor="#c1c1c1">
                                                                                                                            <tbody id="CONTACT_DET1">
                                                                                                                                <%--<tr bgcolor="#ffffff">
                                                                                                                                    <td class="clsiconbg" align="right" width="95%" colspan="7" height="30" valign="middle">
                                                                                                                                        <a onmouseover="document['fpAnimswapImgFP6'].imgRolln=document['fpAnimswapImgFP6'].src;document['fpAnimswapImgFP6'].src=document['fpAnimswapImgFP6'].lowsrc;"
                                                                                                                                            onclick="javascript:fnChargeTM('CONTACT_DET1','CONTACT_ENT1','3,4',2,'a','T');"
                                                                                                                                            onmouseout="document['fpAnimswapImgFP6'].src=document['fpAnimswapImgFP6'].imgRolln"
                                                                                                                                            href="javascript:void(0)">
                                                                                                                                            <img id="fpAnimswapImgFP6" alt="Add" src="images/new_add_but1.gif" lowsrc="images/new_add_but2.gif"
                                                                                                                                                border="0" name="fpAnimswapImgFP6" dynamicanimation="fpAnimswapImgFP6"></a>
                                                                                                                                        <a onmouseover="document['fpAnimswapImgFP7'].imgRolln=document['fpAnimswapImgFP7'].src;document['fpAnimswapImgFP7'].src=document['fpAnimswapImgFP7'].lowsrc;"
                                                                                                                                            onclick="javascript:fnChargeTM('CONTACT_DET1','CONTACT_ENT1','3,4',2,'e','T');"
                                                                                                                                            onmouseout="document['fpAnimswapImgFP7'].src=document['fpAnimswapImgFP7'].imgRolln"
                                                                                                                                            href="javascript:void(0)">
                                                                                                                                            <img id="fpAnimswapImgFP7" alt="Modify" src="images/new_modify_but.gif" lowsrc="images/new_modify_but2.gif"
                                                                                                                                                border="0" name="fpAnimswapImgFP7" dynamicanimation="fpAnimswapImgFP7"></a>
                                                                                                                                        <a onmouseover="document['fpAnimswapImgFP8'].imgRolln=document['fpAnimswapImgFP8'].src;document['fpAnimswapImgFP8'].src=document['fpAnimswapImgFP8'].lowsrc;"
                                                                                                                                            onclick="javascript:fnChargeTM('CONTACT_DET1','CONTACT_ENT1','3,4',2,'d','T');"
                                                                                                                                            onmouseout="document['fpAnimswapImgFP8'].src=document['fpAnimswapImgFP8'].imgRolln"
                                                                                                                                            href="javascript:void(0)">
                                                                                                                                            <img id="fpAnimswapImgFP8" alt="Delete" src="images/n_delete_but.gif" lowsrc="images/n_delete_but1.gif"
                                                                                                                                                border="0" name="fpAnimswapImgFP8" dynamicanimation="fpAnimswapImgFP8"></a>
                                                                                                                                        &nbsp;&nbsp;
                                                                                                                                    </td>
                                                                                                                                </tr>--%>
                                                                                                                                <tr align="center" bgcolor="#e4e4e4" height="20">
                                                                                                                                    <td>
                                                                                                                                        <asp:GridView ID="gvDeduction" runat="server" class="mtt" CellSpacing="1" CellPadding="5"
                                                                                                                                            Width="100%" border="0" BorderWidth="0" OnRowDataBound="gvDeduction_RowDataBound"
                                                                                                                                            bgcolor="#c1c1c1" AutoGenerateColumns="false" ShowHeader="true" ShowHeaderWhenEmpty="true">
                                                                                                                                            <Columns>
                                                                                                                                                <asp:TemplateField HeaderText="S.No" ItemStyle-Width="110px" ItemStyle-CssClass="CustomerId">
                                                                                                                                                    <ItemTemplate>
                                                                                                                                                        <asp:Label ID="lblSNo1" Text='<%#Container.DataItemIndex+1 %>' runat="server" />
                                                                                                                                                    </ItemTemplate>
                                                                                                                                                </asp:TemplateField>
                                                                                                                                                <asp:TemplateField HeaderText="Saving Scheme" ItemStyle-Width="110px" ItemStyle-CssClass="CustomerId">
                                                                                                                                                    <ItemTemplate>
                                                                                                                                                        <asp:Label ID="lblSaving1" Text='<%# Eval("Saving Scheme") %>' runat="server" />
                                                                                                                                                        <asp:TextBox ID="txtSaving1" Text='<%# Eval("Saving Scheme") %>' runat="server" Style="display: none" />
                                                                                                                                                    </ItemTemplate>
                                                                                                                                                </asp:TemplateField>
                                                                                                                                                <asp:TemplateField HeaderText="Instrument No." ItemStyle-Width="110px" ItemStyle-CssClass="CustomerId">
                                                                                                                                                    <ItemTemplate>
                                                                                                                                                        <asp:Label ID="lblINo1" Text='<%# Eval("InstrumentNo") %>' runat="server" />
                                                                                                                                                        <asp:TextBox ID="txtINo1" Text='<%# Eval("InstrumentNo") %>' runat="server" Style="display: none" />
                                                                                                                                                    </ItemTemplate>
                                                                                                                                                </asp:TemplateField>
                                                                                                                                                <asp:TemplateField HeaderText="Instrument Date" ItemStyle-Width="110px" ItemStyle-CssClass="CustomerId">
                                                                                                                                                    <ItemTemplate>
                                                                                                                                                        <asp:Label ID="lblInstrmntDate1" Text='<%# Eval("Instrument Date") %>' runat="server" />
                                                                                                                                                        <asp:TextBox ID="txtInstrmntDate1" Text='<%# Eval("Instrument Date") %>' runat="server"
                                                                                                                                                            Style="display: none" />
                                                                                                                                                    </ItemTemplate>
                                                                                                                                                </asp:TemplateField>
                                                                                                                                                <asp:TemplateField HeaderText="Amount" ItemStyle-Width="110px" ItemStyle-CssClass="CustomerId">
                                                                                                                                                    <ItemTemplate>
                                                                                                                                                        <asp:Label ID="lblAmount1" Text='<%# Eval("Amount") %>' runat="server" />
                                                                                                                                                        <asp:TextBox ID="txtAmount1" Text='<%# Eval("Amount") %>' runat="server" Style="display: none" />
                                                                                                                                                    </ItemTemplate>
                                                                                                                                                </asp:TemplateField>
                                                                                                                                                <asp:TemplateField HeaderText="Status" ItemStyle-Width="110px" ItemStyle-CssClass="CustomerId">
                                                                                                                                                    <ItemTemplate>
                                                                                                                                                        <asp:Label ID="lblStatus1" Text='<%# Eval("Status") %>' runat="server" />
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
                                                                                                                                <%--  <tr align="middle" bgcolor="#e4e4e4" height="20">
                                                                                                                                    <td width="4%" align="center">
                                                                                                                                        Sel
                                                                                                                                    </td>
                                                                                                                                    <td width="8%" align="center" width="60">
                                                                                                                                        S.No
                                                                                                                                    </td>
                                                                                                                                    <td width="20%" align="center" width="22%">
                                                                                                                                        Saving Scheme
                                                                                                                                    </td>
                                                                                                                                    <td width="14%" align="center">
                                                                                                                                        Instrument No
                                                                                                                                    </td>
                                                                                                                                    <td width="19%" align="center">
                                                                                                                                        Instrument Date
                                                                                                                                    </td>
                                                                                                                                    <td width="14%" align="center">
                                                                                                                                        Amount
                                                                                                                                    </td>
                                                                                                                                    <td width="14%" align="center">
                                                                                                                                        Status
                                                                                                                                    </td>
                                                                                                                                </tr>
                                                                                                                                <%
									 StrSql = " select l.lov_value,INSTRUMENT_NO,convert(char(10),INSTRUMENT_DATE,101),SEC_SAVINGS_AMT,APPROVE_STATUS " & _
										      " from  f16_savings_dtls s,lov_details l where sec_type=lov_type and sec_code=lov_code and " & _
										      " ass_id ='"& intempno &"' and lov_type='REBATESEC80' and employer_type='P'  and s.INSTRUMENT_NO <> 'PAYSLIP' and fy_code ='"& fn_year &"' "
								
									if RsShow.State =1 then RsShow.Close 
									RsShow.Open StrSql,ObjConn,1,2
									Slno=1
									do while not RsShow.EOF 
                                                                                                                                %>
                                                                                                                                <tr bgcolor="#ffffff">
                                                                                                                                    <td align="center" width="4%" height="16">
                                                                                                                                        &nbsp;<input type="radio" value="V1" name="R1">
                                                                                                                                    </td>
                                                                                                                                    <td align="middle" width="8%" height="16">
                                                                                                                                        <%= Slno %>
                                                                                                                                    </td>
                                                                                                                                    <td align="middle" width="20%" height="16">
                                                                                                                                        <%= RsShow.Fields(0) %>
                                                                                                                                    </td>
                                                                                                                                    <td align="middle" width="14%" height="16">
                                                                                                                                        <% = RsShow.Fields(1) %>
                                                                                                                                    </td>
                                                                                                                                    <td align="middle" width="19%" height="16">
                                                                                                                                        <% = RsShow.Fields(2) %>
                                                                                                                                    </td>
                                                                                                                                    <td align="middle" width="14%" height="16">
                                                                                                                                        <% = RsShow.Fields(3) %>
                                                                                                                                    </td>
                                                                                                                                    <td align="middle" width="14%" height="16">
                                                                                                                                        <% = RsShow.Fields(4) %>
                                                                                                                                    </td>
                                                                                                                                </tr>
                                                                                                                                <% RsShow.MoveNext 
                                Slno = Slno + 1
                                Loop %>
                                                                                                                                <tr bgcolor="#ffffff">
                                                                                                                                    <td align="center" width="4%" height="16">
                                                                                                                                        &nbsp;<input type="radio" value="V1" name="R1">
                                                                                                                                    </td>
                                                                                                                                    <td align="middle" width="8%" height="16">
                                                                                                                                        &nbsp;
                                                                                                                                    </td>
                                                                                                                                    <td align="middle" width="20%" height="16">
                                                                                                                                        &nbsp;
                                                                                                                                    </td>
                                                                                                                                    <td align="middle" width="14%" height="16">
                                                                                                                                        &nbsp;
                                                                                                                                    </td>
                                                                                                                                    <td align="middle" width="19%" height="16">
                                                                                                                                        &nbsp;
                                                                                                                                    </td>
                                                                                                                                    <td align="middle" width="14%" height="16">
                                                                                                                                        &nbsp;
                                                                                                                                    </td>
                                                                                                                                    <td align="middle" width="14%" height="16">
                                                                                                                                        &nbsp;
                                                                                                                                    </td>
                                                                                                                                </tr>--%>
                                                                                                                            </tbody>
                                                                                                                            <tbody id="CONTACT_ENT1">
                                                                                                                                <tr bgcolor="#ffffff">
                                                                                                                                    <td colspan="7">
                                                                                                                                        <table cellspacing="1" cellpadding="0" width="100%" align="center" border="0" bgcolor="#c1c1c1">
                                                                                                                                            <tbody>
                                                                                                                                                <tr>
                                                                                                                                                    <td width="4%" bgcolor="#ffffff" height="30">
                                                                                                                                                    </td>
                                                                                                                                                    <td width="8%" bgcolor="#ffffff" class="clsbodytext" align="center" valign="middle">
                                                                                                                                                        <asp:TextBox ReadOnly name="txtgnoSlno" ID="SrlNO1" runat="server" MaxLength="10"
                                                                                                                                                            size="2" Style="border-right: #666666 1px solid; border-top: #666666 1px solid;
                                                                                                                                                            font-size: 8pt; border-left: #666666 1px solid; color: #010066; border-bottom: #666666 1px solid;
                                                                                                                                                            font-family: Arial" />
                                                                                                                                                    </td>
                                                                                                                                                    <td width="20%" class="clsbodytext" bgcolor="#ffffff" align="center" valign="middle">
                                                                                                                                                        <asp:DropDownList ID="ddlSaving1" runat="server" Style="border-right: #666666 1px solid;
                                                                                                                                                            border-top: #666666 1px solid; font-size: 8pt; border-left: #666666 1px solid;
                                                                                                                                                            color: #010066; border-bottom: #666666 1px solid; font-family: Arial" onchange="fnMessage(this.value);">
                                                                                                                                                        </asp:DropDownList>
                                                                                                                                                        <%-- <select id="Saving" style="border-right: #666666 1px solid; border-top: #666666 1px solid;
                                                                                                                                                            font-size: 8pt; border-left: #666666 1px solid; color: #010066; border-bottom: #666666 1px solid;
                                                                                                                                                            font-family: Arial" name="txtgamSschema" onchange="fnMessage(this.value);">
                                                                                                                                                            <%
										StrSql  = "SELECT DISTINCT LOV_VALUE FROM LOV_DETAILS WHERE lov_type='REBATESEC80'  and lov_code <> '896'"
										if RsShow.State =1 then RsShow.Close 
										RsShow.Open StrSql,ObjConn,1,2
                                                                                                                                                            %><option value="">Select</option>
                                                                                                                                                            <%
										do while not RsShow.EOF 
                                                                                                                                                            %>
                                                                                                                                                            <option value="<%=RsShow.Fields(0) %>">
                                                                                                                                                                <%=RsShow.Fields(0) %></option>
                                                                                                                                                            <% 
											RsShow.MoveNext 
										Loop
                                                                                                                                                            %>
                                                                                                                                                        </select>--%>
                                                                                                                                                    </td>
                                                                                                                                                    <td width="14%" class="clsbodytext" bgcolor="#ffffff" align="center" valign="middle">
                                                                                                                                                        <asp:TextBox ID="txtINo1" runat="server" onblur="alphaNumCheck(this,'enter alphanumeric only');"
                                                                                                                                                            Style="border-right: #666666 1px solid; border-top: #666666 1px solid; font-size: 8pt;
                                                                                                                                                            border-left: #666666 1px solid; color: #010066; border-bottom: #666666 1px solid;
                                                                                                                                                            font-family: Arial" MaxLength="11" size="11" name="txtgamIno" />
                                                                                                                                                    </td>
                                                                                                                                                    <td width="19%" colspan="3" bgcolor="#ffffff" align="center">
                                                                                                                                                        <%--<input size="10" onblur="convert_date1(txtgamIdate);WithCurrDate1(txtgamIdate,hdnDateVal1,'Instrument Date');DateComparision(hdnDateVal2,txtgamIdate,2,'L','Financial Year','To Date');"
                                                                                                                                                            id="txtDate" style="border-right: #666666 1px solid; border-top: #666666 1px solid;
                                                                                                                                                            font-size: 8pt; border-left: #666666 1px solid; color: #010066; border-bottom: #666666 1px solid;
                                                                                                                                                            font-family: Arial" maxlength="11" name="txtgamIdate">&nbsp; <a href="javascript:void(0)"
                                                                                                                                                                onclick="calendar('txtgamIdate');">
                                                                                                                                                                <img name="calendar1" id="calendar4" border="0" alt="Click here for Calendar" src="imagesF16/calendar2.gif"
                                                                                                                                                                    lowsrc="imagesF16/calendar_over.gif"></a>--%>
                                                                                                                                                        <asp:TextBox ID="InstrumentDate1" runat="server" MaxLength="10" CssClass="form-control"
                                                                                                                                                            ToolTip="Please enter 'Instrument Date' in 'mm/dd/yyyy' Format" AutoPostBack="True"
                                                                                                                                                            OnTextChanged="InstrumentDate1_TextChanged" autocomplete="off" />
                                                                                                                                                        <cc1:CalendarExtender ID="CalendarExtender1" runat="server" TargetControlID="InstrumentDate1"
                                                                                                                                                            CssClass="cal_Theme1" Format="MM/dd/yyyy">
                                                                                                                                                        </cc1:CalendarExtender>
                                                                                                                                                        <cc1:FilteredTextBoxExtender ID="FilteredTextBoxExtender2" runat="server" FilterType="Custom, Numbers"
                                                                                                                                                            ValidChars="/" TargetControlID="InstrumentDate1">
                                                                                                                                                        </cc1:FilteredTextBoxExtender>
                                                                                                                                                    </td>
                                                                                                                                                    <td width="14%" class="clsbodytext" bgcolor="#ffffff" align="center" height="16"
                                                                                                                                                        valign="middle">
                                                                                                                                                        <asp:TextBox ID="txtAmount1" runat="server" onblur="Javascript:if(checkDecimal(8,2,this)){fnCheckBAmt(this);}"
                                                                                                                                                            Style="border-right: #666666 1px solid; border-top: #666666 1px solid; font-size: 8pt;
                                                                                                                                                            border-left: #666666 1px solid; color: #010066; border-bottom: #666666 1px solid;
                                                                                                                                                            font-family: Arial" MaxLength="9" size="10" name="txtgamBillAmt" OnTextChanged="txtAmount1_TextChanged" />
                                                                                                                                                    </td>
                                                                                                                                                    <td width="14%" class="clsbodytext" bgcolor="#ffffff" align="center" height="16"
                                                                                                                                                        valign="middle">
                                                                                                                                                        <%-- <select name="txtgamStatus" class="mt" disable>
                                                                                                                                                            <option value="D" style="border-right: #666666 1px solid; border-top: #666666 1px solid;
                                                                                                                                                                font-size: 8pt; border-left: #666666 1px solid; color: #010066; border-bottom: #666666 1px solid;
                                                                                                                                                                font-family: Arial">Declared</option>
                                                                                                                                                        </select>--%>
                                                                                                                                                        <asp:DropDownList ID="ddlDeclared1" runat="server">
                                                                                                                                                            <asp:ListItem Text="Declared" Value="D" Selected="True"></asp:ListItem>
                                                                                                                                                        </asp:DropDownList>
                                                                                                                                                    </td>
                                                                                                                                                    <tr align="center">
                                                                                                                                                        <td colspan="15" align="center">
                                                                                                                                                            <asp:Button ID="btnSave1" runat="server" Text="Add" OnClick="btnSave1_Click" />
                                                                                                                                                            <asp:Button ID="btnUpdate1" runat="server" Text="Update" OnClick="btnUpdate1_Click"
                                                                                                                                                                Visible="false" />
                                                                                                                                                            <asp:Button ID="btnClear1" runat="server" Text="Clear" OnClick="btnClear1_Click" Visible="false"/>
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
                                                                                                                                <td class="mtt" align="right" width="89%" height="16" colspan="6">
                                                                                                                                    <p style="margin-right: 10">
                                                                                                                                        <b>&nbsp;&nbsp;Total Rs.</b>
                                                                                                                                </td>
                                                                                                                                <td class="clsbodytext" align="right" width="11%" height="16">
                                                                                                                                    <input type="text" name="txtTotBAmt" value="<%=dblClaimAmt1%>" readonly size="5"
                                                                                                                                        maxlength="10" style="font-size: 8pt; font-family: Arial; color: #010066; border: 1 solid #1851AD"></font>
                                                                                                                                </td>
                                                                                                                            </tr>
                                                                                                                        </table>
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
                                                                                </table>
                                                                            </td>
                                                                        </tr>
                                        </tbody>
                                    </table>
                                </td>
                            </tr>
                            <tr valign="top" align="middle">
                                <td colspan="2">
                                    &nbsp;
                                </td>
                                <tbody id="CONTACT_DET1">
                                </tbody>
                                <tbody id="CONTACT_ENT1">
                            </tr>
                            <tr align="middle">
                                <td colspan="2">
                                    <%
                                        //'response.Write strSubmit
                                        //'if strSubmit = "Y" or  strAdmin = "sh" then
                                        if ((strSubmit == "Y" || strAdmin == "sh") && strSaveAccess.Trim() == "Y")
                                        {%>
                                    <%--  <a id="lSubmit" name="lSubmit1" onclick="javascript:fnSubmit();return false;" onmouseover="document['fpAnimswapImgFP22'].imgRolln=document['fpAnimswapImgFP22'].src;document['fpAnimswapImgFP22'].src=document['fpAnimswapImgFP22'].lowsrc;"
                                        onmouseout="document['fpAnimswapImgFP22'].src=document['fpAnimswapImgFP22'].imgRolln"
                                        href="javascript:fnSubmit()">
                                        <img id="fpAnimswapImgFP22" height="18" src="images/b_submit1.gif" width="77" lowsrc="images/b_submit_over1.gif"
                                            border="0" name="fpAnimswapImgFP22" dynamicanimation="fpAnimswapImgFP22"></a>
                                    <a onclick="return fnClear();" onmouseout="document['fpAnimswapImgFP17'].src=document['fpAnimswapImgFP17'].imgRolln"
                                        onmouseover="document['fpAnimswapImgFP17'].imgRolln=document['fpAnimswapImgFP17'].src;document['fpAnimswapImgFP17'].src=document['fpAnimswapImgFP17'].lowsrc;"
                                        href="javascript:void(0)">
                                        <img border="0" height="18" id="fpAnimswapImgFP17" lowsrc="imagesF16/b_reset_over.gif"
                                            name="fpAnimswapImgFP17" src="imagesF16/b_reset1.gif" width="77" dynamicanimation="fpAnimswapImgFP17"></a>
                                    <a onmouseover="document['fpAnimswapImgFP21'].imgRolln=document['fpAnimswapImgFP21'].src;document['fpAnimswapImgFP21'].src=document['fpAnimswapImgFP21'].lowsrc;"
                                        onmouseout="document['fpAnimswapImgFP21'].src=document['fpAnimswapImgFP21'].imgRolln"
                                        <%if intempno = session("UserId") then %> href="body.aspx" target="main" <%else%>href="Fn_Monthly_TaxDeductions.asp"
                                        <%end if%>>
                                        <img border="0" src="imagesF16/b_cancel1.gif" id="fpAnimswapImgFP21" name="fpAnimswapImgFP21"
                                            dynamicanimation="fpAnimswapImgFP21" lowsrc="imagesF16/b_cancel_over.gif" width="77"
                                            height="18"></a><br>--%>
                                    <asp:Button ID="btnSubmit" runat="server" CssClass="submitClass" Height="21" Width="81"
                                        OnClick="btnSubmit_Click" Visible="false" />
                                    &nbsp;&nbsp;
                                    <asp:Button ID="btnReset" runat="server" CssClass="resetClass" Visible="false" Height="21"
                                        Width="81" />
                                    <asp:Button ID="btnCanel" runat="server" CssClass="cancelClass" Visible="false" OnClick="btnCanel_Click"
                                        Height="21" Width="81" />
                                    <%}%>
                                </td>
                            </tr>
                            <tr align="middle">
                                <td colspan="2">
                                    &nbsp;
                                </td>
                            </tr>
                            </CENTER></tbody></table>
                </td>
            </tr>
            <% 	string strGValue;

                if (strMode == "ADD")
                {
                    strGValue = "";
                    if (Request.Form["hdnEduDet"] != null)
                    {
                        strGValue = Request.Form["hdnEduDet"].ToString().Trim();
                    }
                }
                else
                {
                    strGValue = "";
                    if (Request.Form["hdnEduDet"] != null)
                    {
                        strGValue = Request.Form["hdnEduDet"].ToString().Trim();
                    }
                }
            %>
            <%
                string strGValue1;
                if (strMode == "ADD")
                {
                    strGValue1 = "";
                    if (Request.Form["hdnEduDet1"] != null)
                    {
                        strGValue1 = Request.Form["hdnEduDet1"].ToString().Trim();
                    }
                }
                else
                {
                    strGValue1 = "";
                    if (Request.Form["hdnEduDet1"] != null)
                    {
                        strGValue1 = Request.Form["hdnEduDet1"].ToString().Trim();
                    }
                }
            %>
            <%if (strPType1 != "")
              {%>

            <script language="javascript">
                strValue = strPType1.Trim();
                //strvalue="aaa"
                //fnPopulateValues1(strValue);
            </script>

            <%}%>
            <input type="hidden" name="hdnDateVal" value="<%=strCurrDate%>" />
            <input type="hidden" name="hdnDateVal1" value="<%=Doj%>" />
            <input type="hidden" name="hdnDateVal2" value="<%=FDate %>" />
            <input type="hidden" name="hdnEduDet" value="<%=strGValue.Trim()%>" />
            <input type="hidden" name="hdnEduDet1" value="<%=strGValue1.Trim()%>" />
            <input type="hidden" name="hdngamId" value="<%=dt%>" />
            <input type="hidden" name="hdnPrvClaimAmt" value="<%=dblClaimAmt1%>" />
            <input type="hidden" name="hidArrVal" />
            <input type="hidden" name="hdngamId" />
            <input type="hidden" name="hdnMedDet" />
            <input type="hidden" name="hdnPamt" value="<% =Pamt %>" />
            <input type="hidden" name="hdnList" value="<%=strlist%>" />
            <input type="hidden" name="hdngamId" value="<%=dt%>" />
            <input type="hidden" name="hidArrVal" />
            <input type="hidden" name="hdngamId" />
            <input type="hidden" name="hdngamId1" />
            <input type="hidden" name="hdnMedDet" />
            <input type="hidden" name="hdnPamt" value="<% =Pamt %>" />
            <input type="hidden" runat="server" id="hidSNO" />
            <input type="hidden" runat="server" id="hidSNO1" />
            <input type="hidden" runat="server" id="hdInsSNo" />
            <input type="hidden" runat="server" id="hdInsSavScheme" />
            <input type="hidden" runat="server" id="hdInsSNo1" />
            <input type="hidden" runat="server" id="hdInsSavScheme1" />
            <tr>
                <td valign="top" align="middle" bgcolor="#ffffff">
                    &nbsp;
                </td>
            </tr>
        </tbody>
    </table>
    </FORM></TD></TR></TBODY></TABLE></body></html>
