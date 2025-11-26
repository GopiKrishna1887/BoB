
/* -------------------------------------------------------------------------------------------------
	hasSpaces()
	    Parameters
		value	-	Input paameter, This is a string paramter.
	Description: This functoin checks whether the given string has any space character or not. If
		     yes, then returns ture otherwise false.
  ------------------------------------------------------------------------------------------------- */
function hasSpaces(value) {
var blnIsSafe = false;
var Count;

	for (Count = 0; Count < value.length; Count++) {
		if (value.substring(Count, Count + 1) == " ") {
			blnIsSafe = true;
			break
		}
	}

	return(blnIsSafe);
}


/* -------------------------------------------------------------------------------------------------
	hasOnlySpaces()
	    Parameters
		value	-	Input paameter, This is a string paramter.
	Description: This functoin checks whether the given string has any characters other than space. If
		     yes, then returns flase otherwise true.
  ------------------------------------------------------------------------------------------------- */
function hasOnlySpaces(value) {
var blnIsSafe = true;

	for (var Count = 0; Count < value.length; Count++) {
		if (value.substring(Count, Count + 1) != " ") {
			blnIsSafe = false;
			break
		}
	}
	return(blnIsSafe);
}

/* -------------------------------------------------------------------------------------------
	left()
		Prameters
			Source		-	Input parameter. This is string input. 
			len			-	Input parameter. Numeric character.
		Description: This function gives a part of the source string of lenght specified from left.
		Ex: If Source = "Application" and len = 4 then output id "Appl"
 ------------------------------------------------------------------------------------------ */

function left(source, len) {
var strImage;

	if (isNaN(len)) {
		strImage = source;
	} else {
		strImage = source.substring(0, len);
	}

	return(strImage);
}


/* -------------------------------------------------------------------------------------------
	right()
		Prameters
			Source		-	Input parameter. This is string input. 
			len			-	Input parameter. Numeric character.
		Description: This function gives a part of the source string of lenght specified from right.
		Ex: If Source = "Application" and len = 4 then output id "tion"
 ------------------------------------------------------------------------------------------ */

function right(source, len) {
var strImage;

	if (isNaN(len)) {
		strImage = strImage = source;
	} else {
		strImage = source.substring(source.length - len, source.length);
	}

	return(strImage);
}

/* -------------------------------------------------------------------------------------------
  Method trim()
  This method will be added as prototype method to String object.
  This method is used for trimming a string.
  Eg : txtCLMN.value = txtCLMN.value.trim()
 ------------------------------------------------------------------------------------------ */
String.prototype.trim = function() 
{
  return this.replace(/(^\s+)|(\s+$)/g, '');
}

/* -------------------------------------------------------------------------------------------
	lTrim()
		Prameters
			Source	-	Input parameter. This is string input. 
			Target	-	Input parameter. 
		Description: This function trims all The target character on the left edge of 
					 the source parameter. 
		Ex: If Source = "CATT" and Target = "T" then the out put is "CA" Like wise same for
			any character.				
 ------------------------------------------------------------------------------------------ */
function lTrim(source, target) {
var Count = 0;
var strTrim;
var retVal;

	if (source.length < 2) {
		return(source);
	} else if (target.length > 1) {
		return(target);
	} else if (left(source, 1) != target) {
		return(source);
	}   

	// Trim the left side of string
	while (source.substring(Count, Count + 1) == target || Count == source.length) {
		Count = Count + 1
	}

	return(source.substring(Count, source.length));
}
  
/* -------------------------------------------------------------------------------------------
	rTrim()
		Prameters
			Source	-	Input parameter. This is string input. 
			Target	-	Input parameter. 
		Description: This function trims all the Target character on the right edge of 
					 the source parameter. 
		Ex: If Source = "SSAND" and Target = "S" then the out put is "AND" Like wise same for
			any character.				
 ------------------------------------------------------------------------------------------ */

function rTrim(source, target) {
var Count;
var clone;
      

	if (source.length < 2) {
		return(source);
	} else if (target.length > 1) {
		return(target);
	} else if (right(source, 1) != target) {
		return(source);
	}

	// Trim the right side of string
	for (Count = source.length; Count > 0; Count--) {
		if (source.substring(Count, Count - 1) == target) {
			clone = source.substring(0, Count - 1);
		} else {
			break
		}
	}

	return(clone);
}


function afterDeci(strValue,digitsAfterDecimal) 
//This function checks max no of digits that are to be permitted after the decimal point.
//This function returns false if the no of digits after the decimal point exceeds the limit i.e. digitsAfterDecimal

{
var intDeci; //To store the position of decimal point in the Input value i.e.strValue
var intLen; // To store the length of the Input value i.e.strValue
var blnVal=true;

intDeci=strValue.indexOf(".");
intLen=strValue.length;
	if(intDeci != "-1")
	{
		if((intLen-intDeci <= digitsAfterDecimal+1))
		{
			blnVal=true;;
		}
		else
		{
		
			blnVal=false;
		}
	}
return (blnVal);

}


function beforeDeci(strValue,digitsBeforeDecimal) 
//This function checks max no of digits that are to be permitted before the decimal point.
//This function returns true if the no of digits before the decimal point exceeds the limit i.e. digitsBeforeDecimal

{
var intDeci; //To store the position of decimal point in the Input value i.e.strValue
var intLen; // To store the length of the Input value i.e.strValue

intDeci=strValue.indexOf(".");
intLen=strValue.length;

	if(intDeci>=(digitsBeforeDecimal+1) || (intDeci=="-1" && intLen>digitsBeforeDecimal))
	{
	
		return true;
	}
	else
	{
		return false;
	}

}


function NoDeci(strValue)
//This function restricts inputting the Decimal point.
//This funct returns true if the Input value consists a decimal point.
{
	strValue=strValue.toString();
	if (strValue.indexOf(".")=="-1")
	{
		return true;
	}
	else
	{
		return false;
	}

}


function isNumericdot(vChar) // This functions allows to enter only Numeric Values with a dot.

{
	if(vChar.length!=0)
	{
		for (i=0;i<vChar.length;i++)
		{
			if ((vChar.charCodeAt(i) >= 48) && (vChar.charCodeAt(i) <= 57) ||(vChar.charCodeAt(i) == 46))
			{	
				vChar.value = vChar.value;
				
			}
			else
			{
				return false;
			}
		}	 	
	}
	
}


function isAlphaNumeric(vChar) // This functions allows to enter only alpha numeric value.

{
	if(vChar.length!=0)
	{
		for (i=0;i<vChar.length;i++)
		{
			if (vChar.charCodeAt(i) == 32 || vChar.charCodeAt(i) == 40||vChar.charCodeAt(i) == 41||vChar.charCodeAt(i) == 47|| vChar.charCodeAt(i) == 63|| vChar.charCodeAt(i) == 46 || (vChar.charCodeAt(i) >= 48) && (vChar.charCodeAt(i) <= 57) ||(vChar.charCodeAt(i) >= 65) && (vChar.charCodeAt(i) <= 90) || (vChar.charCodeAt(i) >= 97) && (vChar.charCodeAt(i) <= 122))
			{	
				vChar.value = vChar.value;
				
			}
			else
			{
				return false;
			}
		}	 	
	}
	
}

// function to check for the "'" and '"' char within the data entered
function chkjunk(compval)
{
	if((compval.value.indexOf("'") != -1) || (compval.value.indexOf('"') != -1) || (compval.value.indexOf('`') != -1)) {
		alert("Please enter proper value");
		compval.focus();
		compval.select();
		return false;
	}
	else return true;
}

/* -----------------------------------------------------------------------------------
	function		  :isSEmail(cntrl)
	Parameters(input) :form control(text box cntrl)
    Description		  : This will checks whether the given string is a valid email id or not
 	eg				  : for the input type text onblur="isSEmail(this)"
----------------------------------------------------------------------------------- */
function isSEmail(strMail) 
{
	if (/^\w+([\.-]?\w+)*@\w+([\.-]?\w+)*(\.\w{2,4})+$/.test(strMail.value))
	{
		return (true)
	}
	if(strMail.value=="")
	{
		return (true)
	}
		alert("Enter valid Email Address (Yourname@yourdomain.com)");
		strMail.value="";
		strMail.focus();
		return (false)
}

/* -----------------------------------------------------------------------------------
	function		  :phoneCheck()
	Parameters(input) :control-Input parameter
 	Description		  :This will checks for numbers and - and + only(-+0123456789)
 					   charcaters and specialchatacters are not allowed	
	eg				  : for the input type text onblur="phoneCheck(this)"
----------------------------------------------------------------------------------- */
function phoneCheck(txt)
{
if(txt.value=="")
{
	return (true)
}	
  string1="-/()& -+0123456789";
  string2=txt.value.toUpperCase();  
   for (i=0;i<string2.length;i++)
   {
      if (string1.indexOf(string2.charAt(i))<0)
      {
		alert("Enter valid Phone No.") 
		txt.value=""
		txt.focus()
		return false
	  }	
   }
}

/* -----------------------------------------------------------------------------------
	function		  :fnValidateDate(day, month, year)
	Parameters(input) :day,month,year values
 	Description		  :This will checks for valid date and format i.e (dd/mm/yyyy)
 					   and leap year and days w.r.to months(30 or 31)
	eg				  : call function like fnvalidate(day,motnh,year)
----------------------------------------------------------------------------------- */
function fnValidateDate(day, month, year)                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                   
{                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            
	var DayArray = new Array(31,28,31,30,31,30,31,31,30,31,30,31);                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                          
	var MonthArray = new Array("01","02","03","04","05","06","07","08","09","10","11","12");                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                       
	var inpDate = day + month + year;   
	                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            
	var filter=/^[0-9]{2}[0-9]{2}[0-9]{4}$/;                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                          
	if (! filter.test(inpDate))                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                           
	{                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                          
		return false;                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                    
	}                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                     
	filter=/01|02|03|04|05|06|07|08|09|10|11|12/ ;                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        
	if (! filter.test(month))                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                         
	{                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                               
	return false;                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                      
	}                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                         
	var N = Number(year);                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                   
	if ( ( N%4==0 && N%100 !=0 ) || ( N%400==0 ) )                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        
  	{                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                     
		DayArray[1]=29;                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                     
  	}                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                       
	for(var ctr=0; ctr<=11; ctr++)                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        
  	{                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                     
		if (MonthArray[ctr]==month)                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                      
   		{                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                    
			if (day<= DayArray[ctr] && day >0 )                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                       
			{
				//inpDate = day + '/' + month + '/' + year;       
				//alert(inpDate)
				return true;
			}                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                 
			else                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                             
			{                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                          
				return false;                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                
			}                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                
   		}                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                   
   }                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                      
}

/* -----------------------------------------------------------------------------------
	functon			  :DateComparision(fd,fm,fy,td,tm,ty)
	Parameters(input) :fromday,frommonth,fromyear,today,tomonth,toyear values
 						Description:used for date comparision(< or >)b/n 2 dates
 						here checking for todate > fromdate	
	Exapmle			  :call function like DateComparision(fromday,frommonth,fromyear,today,tomonth,toyear)
----------------------------------------------------------------------------------- */
function DateComparision(fd,fm,fy,td,tm,ty)
{
	var d1=parseInt(fd);	
	var m1=parseInt(fm);
	var y1=parseInt(fy);
	var d2=parseInt(td);	
	var m2=parseInt(tm);	
	var y2=parseInt(ty);	
	if (y1>y2) 
	return false;
	else if (y1==y2)
		{
			if (m1>m2) return false;
			else if (m1==m2)
			{
				if (d1>d2) return false;
			}
		}
	if (y1==y2 && m1==m2 && d1==d2)
	return false
		
return true;
}//end of function

/* -----------------------------------------------------------------------------------
	functon			  :DateCompareEqLess(fd,fm,fy,td,tm,ty)
	Parameters(input) :fromday,frommonth,fromyear,today,tomonth,toyear values
 						Description:used for date comparision(< or >)b/n 2 dates
 						here checking for todate > fromdate
 				   if fromdate > ToDate then returns false else returns true 			
	Exapmle			  :call function like DateCompareEqLess(fromday,frommonth,fromyear,today,tomonth,toyear)
	Added on		  : 17-Mar-2003.  	
----------------------------------------------------------------------------------- */
function DateCompareEqLess(fd,fm,fy,td,tm,ty)
{
	var d1=parseInt(fd);	
	var m1=parseInt(fm);
	var y1=parseInt(fy);
	var d2=parseInt(td);	
	var m2=parseInt(tm);	
	var y2=parseInt(ty);	
	if (y1>y2) 
	return false;
	else if (y1==y2)
		{
			if (m1>m2) return false;
			else if (m1==m2)
			{
				if (d1>d2) return false;
			}
		}
	if (y1==y2 && m1==m2 && d1==d2)
	return true
		
return true;
}//end of function

/* -----------------------------------------------------------------------------------
	function		  :fnOptval(optCntrl)
	Parameters(input) :pass radio button control arrray
 	Description		  :one radio button must be selected for update or deletion of records
	eg				  :call function like fnOptVal(document.form.radiobuttoncontrol)
----------------------------------------------------------------------------------- */
function fnOptval(optCntrl)
{
 var i				//counter variable
 var intOpt			//holds radio butttons length	
 var blnChecked		//checks whether radio button is selected or not
 
 blnChecked=false
  intOpt=optCntrl.length
  
	if (typeof(intOpt)=="undefined" && optCntrl.checked==true)
	{
		blnChecked=true		
	}
	else
	{
		for (i=0;i<=intOpt-1;i++)
		{
			if (optCntrl[i].checked==true)
			{
				blnChecked=true
				intOpti=i
				break;
			}	 
		} 
	}		
	if (blnChecked)	
		return true
	else
		return false 
}//funtion close

/* Alpha Numeric Check  */

function alphaNumCheck(txt)
{
  string1="ABCDEFGHIJKLMNOPQRSTUVWXYZ., -_0123456789#*+@():;'`/\n\r";  // set of charecters allowed
  string2=txt.toUpperCase();
  if(string2.length!=0)
   {
     for (i=0;i<string2.length;i++)
      {
	if (string1.indexOf(string2.charAt(i))>=0)
	 {	
	   txt = txt;
	 }
	else
	 {
		return false;
	 }
       }	 	
   }
}	
 
/* end of function */

function fnPrintDoc()
{
document.home.src="images/sfc_dot.gif"
document.cancel1.src="images/sfc_dot.gif"
document.prnt.src="images/sfc_dot.gif"

printFrame(window.main)

document.home.src="images/ic_home.gif"
document.cancel1.src="images/b_cancel1.gif"
document.prnt.src="images/b_print.gif"
}

//function to open a new window with toolbar items enabled in order to Print.
function ReusableNewWin(Target,WinName,win_width,win_height,CallFeatures) 
{
  var StandardFeatures = ",resizable,scrollbars,status" ;
  var DisplayFeatures = StandardFeatures + ",menubar,toolbar" ;
  var sdFeatures = ",resizable,scrollbars" ;
  var HelpFeatures = StandardFeatures + ",toolbar" ;
  var Dimensions = "width=" + win_width + ",height=" + win_height ;
  var Features = "" ;
  if (CallFeatures != null) Features = "," + CallFeatures ;
// Creating an Array of Standard Windows (SW)
var SW = new Array() ;
 SW[0] = new Array('TourWin',528,448,StandardFeatures) ;
 SW[1] = new Array('HelpWin',500,500,HelpFeatures);
 SW[2] = new Array('DisplayWindow',640,280,DisplayFeatures) ;
 SW[3] = new Array('FreeNewsWin',800,500,sdFeatures) ;
 SW[4] = new Array('confirmWin',450,200,sdFeatures) ;
 SW[5] = new Array('AbTourWin',575,400,StandardFeatures) ;
// Running through them to see if one is being called
  var i = 0 ;
  for (i=0;i<SW.length;i++) {
   if (WinName == SW[i][0]) {
    Dimensions = "width=" + SW[i][1] + ",height=" + SW[i][2] ;
    Features = SW[i][3] ;
   } 
  }
var AllFeatures = Dimensions + Features ;
// alert('AllFeatures equals ' + AllFeatures) ;
var NewWindow = window.open(Target,WinName,AllFeatures);
if (NewWindow.focus!=null  &&  navigator.userAgent.indexOf('MSIE 4')<0) 
  {
   NewWindow.focus();
  }
}

// function to return decimal number
function digitsAfterDeci(strValue,digitsAfterDecimal)
{
var intDeci; //To store the position of decimal point in the Input value i.e.strValue
var intLen; // To store the length of the Input value i.e.strValue
var rtnVal; // To stroe the return value 
var deciLen // To store the length after decimal
strValue=strValue.toString()
digitsAfterDecimal=Number(digitsAfterDecimal) 
intDeci=strValue.indexOf(".");
intLen=strValue.length;
deciLen=(strValue.substr(intDeci+1,intLen)).length;

	if(intDeci != "-1")
	{	
		if (deciLen >=digitsAfterDecimal)
		{
			rtnVal=strValue.substr(0,intDeci)+'.'+ strValue.substr(intDeci+1,2);
		}else
		{
		 rtnVal=strValue;
		}  
	}else
	{	
		rtnVal=strValue
	}
return (rtnVal);
}

// date validations new addition for mm/dd/yyyy format. sathish 24/04/2003

var isNav4 = false, isNav5 = false, isIE4 = false
var strSeperator = "/"; 
var vDateType = 3; 
var vYearType = 4; 
var vYearLength = 2; 
var err = 0; 
if(navigator.appName == "Netscape") {
if (navigator.appVersion < "5") {
isNav4 = true;
isNav5 = false;
}
else
if (navigator.appVersion > "4") {
isNav4 = false;
isNav5 = true;
   }
}
else {
isIE4 = true;
}
function DateFormat(vDateName, vDateValue, e, dateCheck, dateType) {
vDateType = dateType;
//Enter a tilde sign for the first number and you can check the variable information.
if (vDateValue == "~") {
alert("AppVersion = "+navigator.appVersion+" \nNav. 4 Version = "+isNav4+" \nNav. 5 Version = "+isNav5+" \nIE Version = "+isIE4+" \nYear Type = "+vYearType+" \nDate Type = "+vDateType+" \nSeparator = "+strSeperator);
vDateName.value = "";
vDateName.focus();
return true;
}
var whichCode = (window.Event) ? e.which : e.keyCode;
// Check to see if a seperator is already present.
// bypass the date if a seperator is present and the length greater than 8
if (vDateValue.length > 8 && isNav4) {
if ((vDateValue.indexOf("-") >= 1) || (vDateValue.indexOf("/") >= 1))
return true;
}
//Eliminate all the ASCII codes that are not valid
var alphaCheck = " abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ/-";
if (alphaCheck.indexOf(vDateValue) >= 1) {
if (isNav4) {
vDateName.value = "";
vDateName.focus();
vDateName.select();
return false;
}
else {
vDateName.value = vDateName.value.substr(0, (vDateValue.length-1));
return false;
   }
}
if (whichCode == 8) //Ignore the Netscape value for backspace. IE has no value
return false;
else {
//Create numeric string values for 0123456789/
//The codes provided include both keyboard and keypad values
var strCheck = '47,48,49,50,51,52,53,54,55,56,57,58,59,95,96,97,98,99,100,101,102,103,104,105';
if (strCheck.indexOf(whichCode) != -1) {
if (isNav4) {
if (((vDateValue.length < 6 && dateCheck) || (vDateValue.length == 7 && dateCheck)) && (vDateValue.length >=1)) {
alert("Invalid Date\nPlease Re-Enter  in mm/dd/yyyy format");
vDateName.value = "";
vDateName.focus();
vDateName.select();
return false;
}
if (vDateValue.length == 6 && dateCheck) {
var mDay = vDateName.value.substr(2,2);
var mMonth = vDateName.value.substr(0,2);
var mYear = vDateName.value.substr(4,4)
//Turn a two digit year into a 4 digit year
if (mYear.length == 2 && vYearType == 4) {
var mToday = new Date();
//If the year is greater than 30 years from now use 19, otherwise use 20
var checkYear = mToday.getFullYear() + 30; 
var mCheckYear = '20' + mYear;
if (mCheckYear >= checkYear)
mYear = '19' + mYear;
else
mYear = '20' + mYear;
}
var vDateValueCheck = mMonth+strSeperator+mDay+strSeperator+mYear;
if (!dateValid(vDateValueCheck)) {
alert("Invalid Date\nPlease Re-Enter in mm/dd/yyyy format");
vDateName.value = "";
vDateName.focus();
vDateName.select();
return false;
}
return true;
}
else {
// Reformat the date for validation and set date type to a 1
if (vDateValue.length >= 8  && dateCheck) {
if (vDateType == 1) // mmddyyyy
{
var mDay = vDateName.value.substr(2,2);
var mMonth = vDateName.value.substr(0,2);
var mYear = vDateName.value.substr(4,4)
vDateName.value = mMonth+strSeperator+mDay+strSeperator+mYear;
}
if (vDateType == 2) // yyyymmdd
{
var mYear = vDateName.value.substr(0,4)
var mMonth = vDateName.value.substr(4,2);
var mDay = vDateName.value.substr(6,2);
vDateName.value = mYear+strSeperator+mMonth+strSeperator+mDay;
}
if (vDateType == 3) // ddmmyyyy
{
var mMonth = vDateName.value.substr(2,2);
var mDay = vDateName.value.substr(0,2);
var mYear = vDateName.value.substr(4,4)
vDateName.value = mDay+strSeperator+mMonth+strSeperator+mYear;
}
//Create a temporary variable for storing the DateType and change
//the DateType to a 1 for validation.
var vDateTypeTemp = vDateType;
vDateType = 1;
var vDateValueCheck = mMonth+strSeperator+mDay+strSeperator+mYear;
if (!dateValid(vDateValueCheck)) {
alert("Invalid Date\nPlease Re-Enter in mm/dd/yyyy format");
vDateType = vDateTypeTemp;
vDateName.value = "";
vDateName.focus();
vDateName.select();
return false;
}
vDateType = vDateTypeTemp;
return true;
}
else {
if (((vDateValue.length < 8 && dateCheck) || (vDateValue.length == 9 && dateCheck)) && (vDateValue.length >=1)) {
alert("Invalid Date\nPlease Re-Enter in mm/dd/yyyy format");
vDateName.value = "";
vDateName.focus();
vDateName.select();
return false;
         }
      }
   }
}
else {
// Non isNav Check
if (((vDateValue.length < 8 && dateCheck) || (vDateValue.length == 9 && dateCheck)) && (vDateValue.length >=1)) {
alert("Invalid Date\nPlease Re-Enter in mm/dd/yyyy format");
vDateName.value = "";
vDateName.focus();
return true;
}
// Reformat date to format that can be validated. mm/dd/yyyy
if (vDateValue.length >= 8 && dateCheck) {
// Additional date formats can be entered here and parsed out to
// a valid date format that the validation routine will recognize.
if (vDateType == 1) // mm/dd/yyyy
{
var mMonth = vDateName.value.substr(0,2);
var mDay = vDateName.value.substr(3,2);
var mYear = vDateName.value.substr(6,4)
}
if (vDateType == 2) // yyyy/mm/dd
{
var mYear = vDateName.value.substr(0,4)
var mMonth = vDateName.value.substr(5,2);
var mDay = vDateName.value.substr(8,2);
}
if (vDateType == 3) // dd/mm/yyyy
{
var mDay = vDateName.value.substr(0,2);
var mMonth = vDateName.value.substr(3,2);
var mYear = vDateName.value.substr(6,4)
}
if (vYearLength == 4) {
if (mYear.length < 4) {
alert("Invalid Date\nPlease Re-Enter  in mm/dd/yyyy format");
vDateName.value = "";
vDateName.focus();
return true;
   }
}
// Create temp. variable for storing the current vDateType
var vDateTypeTemp = vDateType;
// Change vDateType to a 1 for standard date format for validation
// Type will be changed back when validation is completed.
vDateType = 1;
// Store reformatted date to new variable for validation.
var vDateValueCheck = mMonth+strSeperator+mDay+strSeperator+mYear;
if (mYear.length == 2 && vYearType == 4 && dateCheck) {
//Turn a two digit year into a 4 digit year
var mToday = new Date();
//If the year is greater than 30 years from now use 19, otherwise use 20
var checkYear = mToday.getFullYear() + 30; 
var mCheckYear = '20' + mYear;
if (mCheckYear >= checkYear)
mYear = '19' + mYear;
else
mYear = '20' + mYear;
vDateValueCheck = mMonth+strSeperator+mDay+strSeperator+mYear;
// Store the new value back to the field.  This function will
// not work with date type of 2 since the year is entered first.
if (vDateTypeTemp == 1) // mm/dd/yyyy
vDateName.value = mMonth+strSeperator+mDay+strSeperator+mYear;
if (vDateTypeTemp == 3) // dd/mm/yyyy
vDateName.value = mDay+strSeperator+mMonth+strSeperator+mYear;
} 
if (!dateValid(vDateValueCheck)) {
alert("Invalid Date\nPlease Re-Enter  in mm/dd/yyyy format");
vDateType = vDateTypeTemp;
vDateName.value = "";
vDateName.focus();
return true;
}
vDateType = vDateTypeTemp;
return true;
}
else {
if (vDateType == 1) {
if (vDateValue.length == 2) {
vDateName.value = vDateValue+strSeperator;
}
if (vDateValue.length == 5) {
vDateName.value = vDateValue+strSeperator;
   }
}
if (vDateType == 2) {
if (vDateValue.length == 4) {
vDateName.value = vDateValue+strSeperator;
}
if (vDateValue.length == 7) {
vDateName.value = vDateValue+strSeperator;
   }
} 
if (vDateType == 3) {
if (vDateValue.length == 2) {
vDateName.value = vDateValue+strSeperator;
}
if (vDateValue.length == 5) {
vDateName.value = vDateValue+strSeperator;
   }
}
return true;
   }
}
if (vDateValue.length == 10&& dateCheck) {
if (!dateValid(vDateName)) {
// Un-comment the next line of code for debugging the dateValid() function error messages
//alert(err);  
alert("Invalid Date\nPlease Re-Enter in mm/dd/yyyy format");
vDateName.focus();
vDateName.select();
   }
}
return false;
}
else {
// If the value is not in the string return the string minus the last
// key entered.
if (isNav4) {
vDateName.value = "";
vDateName.focus();
vDateName.select();
return false;
}
else
{
vDateName.value = vDateName.value.substr(0, (vDateValue.length-1));
return false;
         }
      }
   }
}
function dateValid(objName) {
var strDate;
var strDateArray;
var strDay;
var strMonth;
var strYear;
var intday;
var intMonth;
var intYear;
var booFound = false;
var datefield = objName;
var strSeparatorArray = new Array("-"," ","/",".");
var intElementNr;
// var err = 0;
var strMonthArray = new Array(12);
strMonthArray[0] = "Jan";
strMonthArray[1] = "Feb";
strMonthArray[2] = "Mar";
strMonthArray[3] = "Apr";
strMonthArray[4] = "May";
strMonthArray[5] = "Jun";
strMonthArray[6] = "Jul";
strMonthArray[7] = "Aug";
strMonthArray[8] = "Sep";
strMonthArray[9] = "Oct";
strMonthArray[10] = "Nov";
strMonthArray[11] = "Dec";
//strDate = datefield.value;
strDate = objName;
if (strDate.length < 1) {
return true;
}
for (intElementNr = 0; intElementNr < strSeparatorArray.length; intElementNr++) {
if (strDate.indexOf(strSeparatorArray[intElementNr]) != -1) {
strDateArray = strDate.split(strSeparatorArray[intElementNr]);
if (strDateArray.length != 3) {
err = 1;
return false;
}
else {
strDay = strDateArray[0];
strMonth = strDateArray[1];
strYear = strDateArray[2];
}
booFound = true;
   }
}
if (booFound == false) {
if (strDate.length>5) {
strDay = strDate.substr(0, 2);
strMonth = strDate.substr(2, 2);
strYear = strDate.substr(4);
   }
}
//Adjustment for short years entered
if (strYear.length == 2) {
strYear = '20' + strYear;
}
strTemp = strDay;
strDay = strMonth;
strMonth = strTemp;
intday = parseInt(strDay, 10);
if (isNaN(intday)) {
err = 2;
return false;
}
intMonth = parseInt(strMonth, 10);
if (isNaN(intMonth)) {
for (i = 0;i<12;i++) {
if (strMonth.toUpperCase() == strMonthArray[i].toUpperCase()) {
intMonth = i+1;
strMonth = strMonthArray[i];
i = 12;
   }
}
if (isNaN(intMonth)) {
err = 3;
return false;
   }
}
intYear = parseInt(strYear, 10);
if (isNaN(intYear)) {
err = 4;
return false;
}
if (intMonth>12 || intMonth<1) {
err = 5;
return false;
}
if ((intMonth == 1 || intMonth == 3 || intMonth == 5 || intMonth == 7 || intMonth == 8 || intMonth == 10 || intMonth == 12) && (intday > 31 || intday < 1)) {
err = 6;
return false;
}
if ((intMonth == 4 || intMonth == 6 || intMonth == 9 || intMonth == 11) && (intday > 30 || intday < 1)) {
err = 7;
return false;
}
if (intMonth == 2) {
if (intday < 1) {
err = 8;
return false;
}
if (LeapYear(intYear) == true) {
if (intday > 29) {
err = 9;
return false;
   }
}
else {
if (intday > 28) {
err = 10;
return false;
      }
   }
}
return true;
}
function LeapYear(intYear) {
if (intYear % 100 == 0) {
if (intYear % 400 == 0) { return true; }
}
else {
if ((intYear % 4) == 0) { return true; }
}
return false;
}

/**************************************************************
 IsValidExpression: Returns a Boolean value indicating whether an 
         expression can be evaluated as a character (this 
         not only includes alpha chars but all symbols such as
         @#$%^&|\_+-/*="!?,.:;'(){}<>[]

 Parameters:
    - Expression = Variant containing a numeric expression or 
                   string expression.

 Returns: Boolean
***************************************************************/
function IsValidExpression(Expression)
{	
	//Expression = Expression.toLowerCase();
	RefString = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789.,' /-_@:`;";
	if (Expression.length < 1) 
		return (false);
	
	for (var i = 0; i < Expression.length; i++) 
	{
		var ch = Expression.substr(i, 1)
		var a = RefString.indexOf(ch, 0)
		if (a == -1)
			return (false); 
				
	}
	return(true);
}