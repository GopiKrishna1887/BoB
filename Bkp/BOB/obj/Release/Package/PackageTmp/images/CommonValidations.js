// -------------------------------------------------------------------
//  Purpose      :  To Check whether all the fields in the form are filled 
//					which are mandatory and if filled , whether they are filled
//					strictly according to the datatypes .
//  How to Call  :  fnCheckData(document.frmName)
//  Parameters   :  Form of the Document
//--------------------------------------------------------------------

function fnCheckData(this1,comp,Mesg)
{ 
 
 // The Declaration of all the Variables
 var strSentMesg=Mesg
 var lenth		// To Capture the no of elements in the form
 var ElemName   // To Capture the name of the element
 var i          // For general incrementation
 var DataType	// To capture the datatype, the Control accepts
 var Mandatory	// To identify whether the field is mandatory or not
 var FourthChar // To capture the 4th Character
 var FifthChar	// To Capture the 5th Character
 var Elem		// To capture the Control
 var ErrorElemList	// The List of all Error Elements 
 var ErrorMsg		// The List of all the Error Messages
 var FirstElem=new Array()
 var elemList= new Array()
 var j=0
 var mandatory=true
 var ElemID
 var IndOrgChar
 var MandatoryMsg=new String()
 var comp=comp
 
 var givenDate	// TO capture the date given in the field
 var dayValue	// to retrieve the date part of the given date
 var monValue	// to retrieve the month part of the given date	
 var yearValue	// to retrieve the year part of the given date
 
 lenth=this1.length
 ErrorMsg=""
 ErrorElemList=""
 MandatoryMsg=""
 
for (i=0;i<lenth;i++)
{
Elem=this1.elements(i)
ElemName= this1.elements(i).name
CtrlType=ElemName.substr(0,3)
ElemID=this1.elements(i).id
IndOrgChar=ElemID.charAt(0)
MandChar=ElemID.charAt(0)

//GridType=ElemName.substr(3,1)
//DataType=ElemName.substr(3,1)
//Mandatory=ElemName.substr(4,1)

		if  (  ( CtrlType!="hdn") && (CtrlType!="btn" )&& (CtrlType!="rad" )&& (CtrlType!="opt" ) && (IndOrgChar!='*')  )
		{
			
		  FourthChar=ElemName.charAt(3).toString()
		  FifthChar=ElemName.charAt(4).toString()
		  	if (FourthChar!='g')
			{
			   if ( (FifthChar=='m') || (MandChar=='.')  )
			   {
			     if (Elem.value.trim()=="")
			     {
					mandatory=false
					//MandatoryMsg=MandatoryMsg+"  "+ ElemID + "--" +CtrlType + " --> "+ElemName+"\n"
					MandatoryMsg=MandatoryMsg+"  " + ElemID.replace('.','').replace('*','') +"\n"
			     }
			   }   
				if (Elem.value!="") 
				{

				  if (FourthChar=='n')
					{	

						if (!isNumeric(Elem.value))
						{
						    ErrorMsg=ErrorMsg +"  "+ElemID.replace('.','').replace('*','') +  ":   Not a Numeric Value"+"\n"
						    elemList[j]=this1.elements(i)
						    j++
						 }										// If element is not numeric
					 }											// If Fouth Chracter represents numeric
				  else if(FourthChar=='e')
				   {	
						if (!isEMail(Elem.value))
						{
						   
						    ErrorMsg=ErrorMsg +"  "+ElemID.replace('.','').replace('*','') +  ":   Not a valid EMail Address"+"\n"
						    elemList[j]=this1.elements(i)
						    j++
						 }						// If element is not valid EMail Address
					 }							// If Fouth Chracter is "e" --> Email Address
				  else if(FourthChar=='d')
				   {	
				        dateval=Elem.value
				        dateval=dateval.trim()
						givenDate=(dateval).split("/")
						dayValue=givenDate[0]
						monValue=givenDate[1]
						yearValue=givenDate[2]
						if (!fnValidateDate(dayValue,monValue,yearValue))
						{
						   
						    ErrorMsg=ErrorMsg +"  "+ElemID.replace('.','').replace('*','')  +  ":   Not a Valid Date"+"\n"
						    elemList[j]=this1.elements(i)
						    j++
						 }						// If element is not valid Date
					 }							// If Fouth Chracter is "d" --> Date Type
					  
				   /*else if (FourthChar=='a')
				      {
				        if (!isAlphaNumeric(Elem.value))
				        {
				            ErrorMsg=ErrorMsg +"  "+ElemID +  ":   Invalid Characters Entered "+"\n"
						    elemList[j]=this1.elements(i)
						    j++
						  
				        }
				      }
					*/	
				
				  }								// If Field is not empty
				}								// If Fourth Character is not "g" --> Grid
		}										// End of hidden Type or Button Type
	}											// End of For Loop
	if ( ErrorMsg!="" )
		 {
		   alert (" List of all Errors !"+"\n" +ErrorMsg)
	
		  // Setting Focus to First Erroneous Element
		  elemList[0].focus()
		  return ("")
		 }										// If ErrorMsg is not Empty
	else			// If Error Message is Empty
	{  
		if ((mandatory==false)||(comp=='I'))				// If all the mandatory fields are not filled-
		{
		 sub= confirm (" The Form is incomplete. Do you still Want to Continue?")
			if (sub)
			{ 
				 return ("I");
			}
			else
			{
			  //var strSentMesg=new String()
			  //strMesg=" Individual/ Organisation details \n  are not Completely Provided \n"
			  //strMesg=strMesg+"\t Or \n Grid Values are not Filled "
			  //if (comp=='I')
				//alert (strMesg)
				strSentMesg=strSentMesg.replace('/\./','')
				strSentMesg=strSentMesg.replace('/*/','')
				MandatoryMsg=MandatoryMsg.replace('.','')
				MandatoryMsg=MandatoryMsg.replace('*','')
				//this.replace(/(^\s+)|(\s+$)/g, '')
			 if (	(MandatoryMsg!="")||(strSentMesg!="")	)
			  alert (" Following Fields are not Filled :\n \n"+strSentMesg + MandatoryMsg)
			  return ("")
			}
		}
		else
		{
			return ("C")
		}
	}	 
}												// End of the Function  


//---------------------------------------------------------------------------
//   Purpose		  :	 Validates whether the element is EMail Type
//   Parameters		  :  Control value
//   How to call	  :  isEMail("yourname@Yourdomian.com")
//---------------------------------------------------------------------------

//-------------------------------------------------------------------------------
//  |-------   Here are some more Regular Expressions for Valid EMail  -----------|
//  |                                                                             |
//  |			^[\w\-\.']@[a-zA-Z0-9\-]+(\.[a-zA-Z0-9\-]+)*?\.[a-zA-Z]{2,4}$     |
//  |			/^[a-z][a-z_0-9\_\.]+@[a-z_0-9\.\-|_]*\.[a-z]{2,4}$/i	          |
//  |                                                                             |
//  |-----------------------------------------------------------------------------|
function isEMail(strMail) 
{
  
   strMailvalue=strMail.trim()
	
	//if (/^[\w\-\.']@[a-zA-Z0-9\-]+(\.[a-zA-Z0-9\-]+)*?\.[a-zA-Z]{2,4}$/.test(strMailvalue))
//-- This was the previous one --	//if (/^\w+([\.-]?\w+)*@\w+([\.-]?\w+)*(\.\w{2,4})+$/.test(strMailvalue))  
	if (/^[a-zA-Z][a-zA-Z_0-9\_\.]+@[a-zA-Z_0-9\.\-|_]*\.[a-zA-Z]{2,4}$/.test(strMailvalue))
	{
		//alert ("true")
		return (true)
	}
	if(  (strMail.value=="")||(strMailvalue=="") )
	{
		//alert ("true")
		return (true)
	}
		//alert("Enter valid Email Address (Yourname@yourdomain.com)");
		//strMail.value="";
		//strMail.focus();
		//alert ("False")
		return (false)
}









//---------------------------------------------------------------------------
//   Purpose		  :	 Validates all the GRID Elements by their datatypes.
//   Parameters		  :  tbody id
//   How to call	  :  fnValidateGridElems('Location_Det')
//---------------------------------------------------------------------------

function fnRetValidMsg(ctrl)
{
	var strReturn=new String()
	strReturn=""
	if(ctrl.type=="text")
	{
		strReturn="Please Enter "
	
	}
	if(ctrl.type=="select-one")
	{
		strReturn="Please Select "
	}
 return strReturn
}

function fnValidateGridElems(tbody1)
{
    
	var tbody=document.getElementById(tbody1)
	var t=0
	var ctrlArr=new Array()
	var i=0
	for(i=0;i<tbody.all.length;i++)
	{
		if(tbody.all(i).tagName=="INPUT" || tbody.all(i).tagName=="SELECT")
		{
			ctrlArr[t]=tbody.all(i)
			t++
		}
	}
	
	ErrorMsg=""
	MandatoryMsg=""
	var elemList=new Array()
	j=0
	mandatory=true
	for(i=0;i<ctrlArr.length;i++)
	{
	    ctrl=ctrlArr[i]
	    ctrlid=ctrlArr[i].id
		ctrlname=(ctrlArr[i].name) 
		ctrlvalue=(ctrlArr[i].value).trim()
		FifthChar=ctrlname.charAt(5)
		FourthChar=ctrlname.charAt(4)
	    
		if ((FifthChar=="m") && (ctrlvalue==""))
		{ 
			mandatory=false;
			MandatoryMsg=MandatoryMsg+""+fnRetValidMsg(ctrlArr[i])+ctrlid.replace('.','').replace('*','') +  "\n "
		    elemList[j]=ctrl
		    j++
		}
	
		if (mandatory!=false)	
   		{
   			if (ctrlvalue!="") 
				{

				  if (FourthChar=='n')
					{	

						if (!isNumeric(ctrlvalue))
						{
						    ErrorMsg=ErrorMsg +"  "+ctrlid.replace('.','').replace('*','') +  ":   Not a Numeric Value"+"\n"
						    elemList[j]=ctrl
						    j++
						 }										// If element is not numeric
					 }											// If Fouth Chracter represents numeric
				  else if(FourthChar=='e')
				   {	
						if (!isEMail(ctrlvalue))
						{
						   
						    ErrorMsg=ErrorMsg +"  "+ctrlid.replace('.','').replace('*','') +  ":   Not a valid EMail Address"+"\n"
						    elemList[j]=ctrl
						    j++
						 }						// If element is not valid EMail Address
					 }							// If Fouth Chracter is "e" --> Email Address
				  else if(FourthChar=='i')
				   {	
						if (!isValidIP(ctrlvalue))
						{
						   
						    ErrorMsg=ErrorMsg +"  "+ctrlid.replace('.','').replace('*','') +  ":   Not a valid IP Address"+"\n"
						    elemList[j]=ctrl
						    j++
						 }						// If element is not valid IP Address
					 }							// If Fouth Chracter is "i" --> IP Address
				  else if(FourthChar=='d')
				   {	
						givenDate=ctrlvalue.split("/")
						dayValue=givenDate[0]
						monValue=givenDate[1]
						yearValue=givenDate[2]
						if (!fnValidateDate(dayValue,monValue,yearValue))
						{
						   
						    ErrorMsg=ErrorMsg +"  "+ctrlid.replace('.','').replace('*','')  +  ":   Not a Valid Date"+"\n"
						    elemList[j]=ctrl
						    j++
						 }						// If element is not valid Date
					 }							// If Fouth Chracter is "d" --> Date Type
				   /* 
				   else if (FourthChar=='a')
				      {
				        if (!isAlphaNumeric(ctrlvalue))
				        {
				          ErrorMsg=ErrorMsg +"  "+ctrlid.replace('.','').replace('*','')  +  ":   Invalid Characters Entered"+"\n"
						  elemList[j]=ctrl
						  j++
				        }
				      }
					*/				
				  }								// If Field is not empty
			}									// Condition for Mandatory Fields	  
      }											// End of For Loop 
     
       if (mandatory==false)
         {
           alert (" Please Complete the following to proceed. \n "+"_________________________________\n\n" + MandatoryMsg )
          elemList[0].focus()
          
         }
       else if ( ErrorMsg!="" )
		 {
		   alert (" List of all Errors !"+"\n" +ErrorMsg)
		  elemList[0].focus()
		  return (false)
		 }										// If ErrorMsg is not Empty
		else			// If Error Message is Empty
		{
			return (true)
		}
	
}					//  End of Function

//-------------------------------------------------------------------
//  Purpose		: To add the elements to a grid after checking with datatypes and
//				  and also that a combination should not match
//	How to Call : fnGenGridAdd ('Contact_det','Contact_Ent','3,4,8',0,'a')			
//
//-------------------------------------------------------------------
function fnGenGridAdd(Det,Ent,ColList,NoofRows,mode)
{
				//if (fnValidateGridElems('Contact_Ent')) funAdd('Contact_Det','Contact_Ent','','');
    
		if (fnValidateRWGrid(Det,Ent,ColList,NoofRows,mode)==false)
		{	
		
		if (fnValidateGridElems(Ent)) 
				{
				
				funAdd(Det,Ent,'','');
				}
		}
		else
		   {   alert (" Duplicate Entries not allowed ")		}
}
//-------------------------------------------------------------------
//  Purpose		: To update the elements to a grid after checking with datatypes and
//					and also that a combination should not match
//	How to Call : fnGenGridUpdate ('Contact_det','Contact_Ent','3,4,8',0,'a')			
//
//-------------------------------------------------------------------

function fnGenGridUpdate(Det,Ent,ColList,NoofRows,mode)
{
  var updatemode
	//if (fnValidateGridElems('Contact_Ent')) funDel('Contact_Det','Contact_Ent',2,'e')"
   
      updatemode=GetGridState(Det)
      //alert ("Mode is:"+updatemode)
      if (updatemode==true)
      {
		if (fnValidateRWGrid(Det,Ent,ColList,NoofRows,mode)==false)
		{	
		  if (fnValidateGridElems(Ent)) 
			{
			funDel(Det,Ent,NoofRows,mode)
			}
		}
		else
		   {   alert (" Duplicate Entries not allowed ")		}
	   }   
	   else
	   {
	   	funDel(Det,Ent,NoofRows,mode)
	   }
}

//----------------------------------------------------------------------------------
//	Function Name	:	This function is mainly used to check 
//						whether the correct data is given according to the datatypes
//	Parameters		:	The Control which invoked the function
//	How to Call		:	fnElementChecker1(this) (or) fnElementChecker1(document.frm.txtname)
//-----------------------------------------------------------------------------------						
function fnElementChecker(this1,typechecker)  
{
	fnElementChecker1(this1,typechecker)  
}

function fnElementChecker1(this1,typechecker)  
{
   
   var elemval
   var FourthChar
   var FifthChar
   var ErrorMsg
   var elemname=this1.name
   var ElemID=this1.id
   var typecheck=typechecker
   this1.value=this1.value.trim()  
   elemval=this1.value.trim() 
   var debg=true
   if (elemval!="")
   {
		if (typecheck=='d')	// Check if it is a Date Type
		{
		 
				dateval=this1.value
				dateval=dateval.trim()
				givenDate=(dateval).split("/")
				dayValue=givenDate[0]
				monValue=givenDate[1]
				yearValue=givenDate[2]
				if (!fnValidateDate(dayValue,monValue,yearValue))
				{
								   
				    ErrorMsg=ElemID.replace('.','').replace('*','')  +  ":   Not a Valid Date"+"\n"
				    ErrorMsg=ErrorMsg+"\n Enter Date in (DD/MM/YYYY) Format \n"
				    alert (ErrorMsg)
				    this1.value=""
				    this1.focus()
				    debg=false
				  
				 }						// Invalid Date
		 }	// End if For Date Type
    else if (typecheck=='n')
			{
			    if (!isNumeric(elemval))   //|| (parseInt(elemval,10)==0)
			    {
					ErrorMsg=ElemID.replace('.','').replace('*','')  +  ":   Not a Valid Number"+"\n"
				    alert (ErrorMsg)
				    this1.value=""
				    this1.focus()
				    debg=false
			     }				//Invalid Number
			 }					//  End If for Numeric Check
			 
	else if (typecheck=='a')
	{
			if (!IsValidExpression(elemval))
			{
				ErrorMsg=ElemID.replace('.','').replace('*','')  +  ":   Invalid Characters are Entered "+"\n"
				alert (ErrorMsg)
				this1.value=""
				this1.focus()
				
				debg=false
			}
	}	
	else if(typecheck=='e')
	{	
	 	if (!isEMail(elemval))
	 	{
						   
	 	    ErrorMsg=ElemID.replace('.','').replace('*','')  +  ":   Invalid EMail ID "+"\n"
			alert (ErrorMsg)
			this1.value=""
			this1.focus()
			debg=false
	 	 }						// If element is not valid EMail Address
	  }
	else if(typecheck=='p')
	{	
	 	if (!isValidNetworkPrefix(elemval))
	 	{
						   
	 	    ErrorMsg=ElemID.replace('.','').replace('*','')  +  ":   Invalid Network Prefix "+"\n"
			alert (ErrorMsg)
			this1.value=""
			this1.focus()
			debg=false
	 	 }						// If element is not valid EMail Address
	  }		 		 
	else if(typecheck=='i')
	{	
	 	if (!isValidIP(elemval))
	 	{
						   
	 	    ErrorMsg=ElemID.replace('.','').replace('*','')  +  ":   Invalid IP Address "+"\n"
			alert (ErrorMsg)
			this1.value=""
			this1.focus()
			debg=false
	 	 }						// If element is not valid EMail Address
	  }		
			 
  }					//    If the Element Value is ""(NULL)
  
  return (debg)
}

//------------------------------------------------------------------------------------
//	Purpose		:	This function is used to enable the OTHERs texy box only 
//					if Others in Combo Box is selected.
//	Parameters	:	CtrlName	-->	Invoking Control]
//					OthNo		-->	Other Elem No
//					CtrlAct		-->	Control to be Activated
//	How to Call	:	fnOthValidate(document.frm.cmbData,4,document.frm.txtdata)
//-------------------------------------------------------------------------------------

function fnOthChkValidate(CtrlName,OthNo,CtrlAct)
{
    var CtrlName=CtrlName
    var OthNo=parseInt(OthNo,10)
    var CtrlAct=CtrlAct
    
    if (CtrlName.selectedIndex==OthNo)
    {
      CtrlAct.disabled=false
    } 
    else
    {
      CtrlAct.disabled=true
      CtrlAct.value=""
    } 
 }   

//------------------------------------------------------------------------------------
//	Purpose		:	This function is used to enable the OTHERs texy box only 
//					if Others in radio Button is selected.
//	Parameters	:	CtrlName	-->	Invoking Control]
//					OthNo		-->	Other Elem No
//					CtrlAct		-->	Control to be Activated
//	How to Call	:	fnOthValidate(document.frm.cmbData,4,document.frm.txtdata)
//-------------------------------------------------------------------------------------
function fnOthRadValidate(CtrlName,OthNo,CtrlAct)
{
    var CtrlName=CtrlName
    var OthNo=parseInt(OthNo,10)
    var CtrlAct=CtrlAct
    var i		// For General Increamentation
    var Ind		// For identifying the index of the Radio Button Cliecked
   
   for (i=0;i<CtrlName.length;i++)
	{
	   if (CtrlName[i].checked==true)
	     {
	       Ind=i
	       break;
	     }  
	}
		
	if (parseInt(Ind,10)==parseInt(OthNo,10))
    {
      
      CtrlAct.disabled=false
    } 
    else
    {
    
      CtrlAct.disabled=true
      CtrlAct.value=""
    }
 }   // End of Function
 
//------------------------------------------------------------------------------------
//	Purpose		:	This function is used to enable the RIC Combobox only 
//					if RIC in radio Button is selected.
//	Parameters	:	CtrlName	-->	Invoking Control
//					OthNo		-->	RIC Elem No
//					CtrlAct		-->	Control to be Activated
//	How to Call	:	fnOthValidate(document.frm.cmbData,4,document.frm.txtdata)
//-------------------------------------------------------------------------------------
 
function fnOthRadCmbValidate(CtrlName,OthNo,CtrlAct)
{
    var CtrlName=CtrlName
    var OthNo=parseInt(OthNo,10)
    var CtrlAct=CtrlAct
    var i		// For General Increamentation
    var Ind		// For identifying the index of the Radio Button Cliecked
   
   for (i=0;i<CtrlName.length;i++)
	{
	   if (CtrlName[i].checked==true)
	     {
	       Ind=i
	       break;
	     }  
	}
		
	if (parseInt(Ind,10)==parseInt(OthNo,10))
    {
      
      CtrlAct.disabled=false
    } 
    else
    {
    
      CtrlAct.disabled=true
      //CtrlAct.value=""
      CtrlAct.selectedIndex=0
      
    }
 }   // End of Function

//------------------------------------------------------------------------------------
//	Purpose		:	This function is used to enable the Spare Fields only 
//					if corresponding radio Button is selected.
//	Parameters	:	CtrlName    --> Control which invoked the function (Radio Button)
//					CtrlSpare1	--> Control for Spare Field 1
//					CtrlSpare2	-->	Control for Spare Field 2		
//					
//	How to Call	:	fnSpareValidate(CtrlName,CtrlA,CtrlB)
//-------------------------------------------------------------------------------------

function fnSpareValidate(CtrlName,CtrlSpare1,CtrlSpare2)
{
  var Ind
  
for (i=0;i<CtrlName.length;i++)
	{
	   if (CtrlName[i].checked==true)
	     {
	       Ind=i
	       break;
	     }  
	}
							//   If Bill Type is HardCopy or Soft copy
			if ( (Ind==0)||(Ind==1) )
			{
			  CtrlSpare1.value=""
			  CtrlSpare1.disabled=true
			  
			  CtrlSpare2.value=""
			  CtrlSpare2.disabled=true
			  
			}
							//   If Bill Type is Spare1
			else if (Ind==2)
			{
				CtrlSpare1.disabled=false
			    
			    CtrlSpare2.value=""
			    CtrlSpare2.disabled=true
			  
			}
							//   If Bill Type is Spare2
			else if (Ind==3)
			{
				CtrlSpare1.value=""
				CtrlSpare1.disabled=true
				
				CtrlSpare2.disabled=false
			  
			}
}

//------------------------------------------------------------------------------------
//	Purpose		:	This function is used to enable the PAN/GIR No text box only 
//					if PAN / GIR No in Radio Button is selected.
//	Parameters	:	CtrlName	-->	Invoking Control]
//					OthNo		-->	Other Elem No
//					CtrlAct		-->	Control to be Activated
//	How to Call	:	fnPANValidate(document.frm.cmbData,2,document.frm.txtdata)
//-------------------------------------------------------------------------------------
function fnPANValidate(CtrlName,OthNo,CtrlAct)
{
    var CtrlName=CtrlName
    var OthNo=parseInt(OthNo,10)
    var CtrlAct=CtrlAct
    var i		// For General Increamentation
    var Ind		// For identifying the index of the Radio Button Cliecked
   
   for (i=0;i<CtrlName.length;i++)
	{
	   if (CtrlName[i].checked==true)
	     {
	       Ind=i
	       break;
	     }  
	}
		
	if (parseInt(Ind,10)!=parseInt(OthNo,10))
    {
      
      CtrlAct.disabled=false
    } 
    else
    {
    
      CtrlAct.disabled=true
      CtrlAct.value=""
    }
 }   // End of Function
 
//-------------------------------------------------------------------------------
//  Function Name		:	isNumeric()
//	Parameters			:	Value to check
//							
//  How to Call			:   isNumeric(25)
//-------------------------------------------------------------------------------
 function isNumeric(vChar) // This functions allows to enter only Numeric Values with a dot.
{
   var blnValid=true
	if(vChar.length!=0)
	{
		for (i=0;i<vChar.length;i++)
		{
		  
			if ((vChar.charCodeAt(i) >= 48) && (vChar.charCodeAt(i) <= 57) )
			{	
			}
			else
			{
				blnValid=false;
				break;
			}
		}	 	
	}
	if (blnValid)
	   return (true)
	else   
	  return (false)
}
//-------------------------------------------------------------------------------
//  Function Name		:	fnDateComparision
//	Parameters			:	Date Control
//							
//  How to Call			:   fnDateComparision(document.frmSCAF.txtDOB)
//-------------------------------------------------------------------------------
function fnDateComparision(givendate)
{
    var fromdate=givendate.value.trim()
    
    var thisdate
    var dateSplit=fromdate.split('/')
    var thisday
    var thismonth
    var thisyear
    var validdate=true
    
    thisdate=new Date()
	
	thisday=thisdate.getDate()
	thismonth=thisdate.getMonth()+1
	thisyear=thisdate.getYear()
    
	var d1=parseInt(dateSplit[0],10);	
	var m1=parseInt(dateSplit[1],10);
	var y1=parseInt(dateSplit[2],10);
	var d2=parseInt(thisday,10);	
	var m2=parseInt(thismonth,10);	
	var y2=parseInt(thisyear,10);	
	if (y1>y2) 
		validdate=false
	else if (y1==y2)
		{
			if (m1>m2) validdate=false;
			else if (m1==m2)
			{
				if (d1>d2)
				validdate=false;
				
			}
		}
	//if (y1==y2 && m1==m2 && d1==d2)
	//validdate=true
	
	if (!validdate)
	  {
	     alert (" Date cannot be greater than Today")
	    givendate.focus()
	     return (false)
	   }
	 else
	   return (true)
		
			
}		//end of function

//--------------------------------------------------------------------------------
//  Purpose     :	To Check mandatory condition for Individuals / Organisation   
//  Parameters  :   CtrlClicked	-->	Clicked Radio Button
//					Title		-->	Customer Title
//					FName		-->	First Name
//					MName		-->	Middle Name
//					LName		-->	Last Name
//					DOB			-->	Date of Birth
//					Nation		-->	Nationality
//					Organisation-->	Organisation Name
//					this1		-->	Form Name
//  How to Call :   
//	Return		:
//---------------------------------------------------------------------------------


function fnCheckIndOrg(CtrlClicked,Titl,FName,MName,LName,DOB,Nation,OrgName,this1)
{
  var elem
  var ind
  var lent
  var compl='C'
  var blnNation=false
  var ln
  var CtrClicked
  var CtrTitl
  var CtrFName
  var CtrMName
  var CtrLName
  var CtrDOB
  var CtrNation
  var CtrOrgName
  
  CtrClicked=eval(this1 +"."+CtrlClicked )
  CtrTitl=eval(this1 +"."+Titl )
  CtrFName=eval(this1 +"."+FName )
  CtrMName=eval(this1 +"."+MName )
  CtrLName=eval(this1 +"."+LName )
  CtrDOB=eval(this1 +"."+DOB )
  CtrNation=eval(this1 +"."+Nation )
  CtrOrgName=eval(this1 +"."+OrgName )
  
  lent=CtrClicked.length
	 //		To retrieve the index of Entity Type radio button clicked 
  for (elem=0;elem<lent;elem++)
  {
    if ( CtrClicked[elem].checked==true )
    {
    	ind=elem
		break;
	}
  }
	
	//	If Individual is Clicked
  if (ind==0)
  {	
		ln=CtrNation.length
		
		for (i=0;i<ln;i++)
		{
		  if ( CtrNation[i].checked==true )
		  {
		  	blnNation=true
				break;
		  }
		}
		// Check if any of the mandatory fields are not filled for Individual
		if ( (CtrTitl.value=="")|| (CtrFName.value=="")|| (CtrMName.value=="")|| (CtrLName.value=="")|| (CtrDOB.value=="")||(!blnNation)	)
		{
			compl='I'
			
		}
	}
	// If Organisation is Clicked
	else if (ind==1)
	{ 
			// Check if any of the mandatory fields are not filled for Organisation
			if (CtrOrgName.value=="")
				{
					compl='I'
				
				}
	}

//alert (compl)
return(compl)
}

//--------------------------------------------------------------------------------
//  Purpose     :	To Check disable Organisation for individuals and 
//					individual details for organisations   
//  Parameters  :   CtrlClicked	-->	Clicked Radio Button
//					Title		-->	Customer Title
//					FName		-->	First Name
//					MName		-->	Middle Name
//					LName		-->	Last Name
//					DOB			-->	Date of Birth
//					Nation		-->	Nationality
//					Organisation-->	Organisation Name
//					this1		-->	Form Name
//  How to Call :   fnCheckEntity()
//	Return		:
//---------------------------------------------------------------------------------


function fnCheckEntity(CtrlClicked,Titl,FName,MName,LName,DOB,Nation,OrgName,this1)
{
  var elem
  var ind
  var lent
  var compl='C'
  var blnNation=false
  var ln
  var CtrClicked
  var CtrTitl
  var CtrFName
  var CtrMName
  var CtrLName
  var CtrDOB
  var CtrNation
  var CtrOrgName
  
  CtrClicked=eval(this1 +"."+CtrlClicked )
  CtrTitl=eval(this1 +"."+Titl )
  CtrFName=eval(this1 +"."+FName )
  CtrMName=eval(this1 +"."+MName )
  CtrLName=eval(this1 +"."+LName )
  CtrDOB=eval(this1 +"."+DOB )
  CtrNation=eval(this1 +"."+Nation )
  CtrOrgName=eval(this1 +"."+OrgName )
  
  lent=CtrClicked.length
  
//		To retrieve the index of Entity Type radio button clicked 
  for (elem=0;elem<lent;elem++)
  {
    if ( CtrClicked[elem].checked==true )
    {
    	ind=elem
		break;
	}
  }
	
	//	If Individual is Clicked
  if (ind==0)
  {	
	CtrTitl.disabled=false
	CtrFName.disabled=false
	CtrMName.disabled=false
	CtrLName.disabled=false
	CtrDOB.disabled=false
	CtrNation[0].disabled=false
	CtrNation[1].disabled=false
	CtrOrgName.disabled=true
				
  }
	// If Organisation is Clicked
	else if (ind==1)
	{ 
	CtrTitl.disabled=true
	CtrFName.disabled=true
	CtrMName.disabled=true
	CtrLName.disabled=true
	CtrDOB.disabled=true
	CtrNation[0].disabled=true
	CtrNation[1].disabled=true
	CtrOrgName.disabled=false
	}

}

//--------------------------------------------------------------------------------
//  Purpose     :	To Check if Billing address Details are filled for C option
//
//  Parameters  :   Ctrl		-->	Clicked Radio Button
//					FormName	-->	Form Name
//					Addr1		-->	Address 1
//					Addr2		-->	Address 2
//					State		-->	State
//					City		-->	City
//					PIN			-->	PIN
//  How to Call :   fnAddrCompl(Ctrl,formName,Addr1,Addr2,State,City,PIN)
//	Return		:	true or false
//---------------------------------------------------------------------------------


function fnAddrCompl(Ctrl,formName,Addr1,Addr2,State,City,PIN,inde)
{
  var i		// For General Incrementation
  var ind	// For index of the radio button
  var blnAddrCompl=true		// Whether Address is complete

  Ctrl=eval(formName +"."+Ctrl )
  CtrAddr1=eval(formName +"."+Addr1 )
  CtrAddr2=eval(formName +"."+Addr2 )
  CtrState=eval(formName +"."+State )
  CtrCity=eval(formName +"."+City )
  CtrPIN=eval(formName +"."+PIN )
  
  
	for (i=0;i<Ctrl.length;i++)
	{
		if (Ctrl[i].checked==true)
     {
        ind=i
        break;
     }
	}

  Addr1=CtrAddr1.value.trim()
  Addr2=CtrAddr2.value.trim()
  State=CtrState.value.trim()
  City=CtrCity.value.trim()
  PIN=CtrPIN.value.trim()


  if (parseInt(ind)==parseInt(inde))
  {
    if (	(Addr1=="")||(Addr2=="")||(State=="")||(City=="")||(PIN=="")	)
    {
      blnAddrCompl=false
    }
  }
 
  return (blnAddrCompl)
}

//------------------------------------------------------------------
//	Function Name	:	isValidNetworkPrefix()
//	Parameters		:	Control  Name
//	How to Call		:	isValidNetworkPrefix(this)
//	Return value	:	true / false
//------------------------------------------------------------------

function isValidNetworkPrefix(ipaddr) 
{
  var re		// Variable for the Regular Expression
  
  var re = /^\d{1,3}\.\d{1,3}\.\d{1,3}\.\d{1,3}\\\d{1,2}$/;
   
   ipaddr=ipaddr
   ipaddr=ipaddr.replace("/","\\")
  
   if (re.test(ipaddr)) 
   { 
	var mask=ipaddr.split("\\")
	ipaddr1=mask[0]
    
    
      var parts = ipaddr1.split(".");
      if (parseInt(parseFloat(parts[0])) == 0)
       {
    
        return false; 
       }
      for (var i=0; i<parts.length; i++) 
      {
         if (parseInt(parseFloat(parts[i])) > 255) { return false; }
      }
      
      return true;
   }
    else
     {
      return false;
     }
}
//----------------------------------------------------------
//	Purpose	:	To Compare 2 IP addresses
//  Function Name	:fnCompareIPs(IPFrom,IPTo,this)
//	Parameters	: IP From ,IP To, and Invoking Control
//----------------------------------------------------------


function fnCompareIPs(IPFrom,IPTo,this1)
{
   var blnvalidity=false
   
  if ( (IPFrom.value=="") || (IPTo.value=="")  )
	return true;
  else if ((IPFrom.value!="")&&(IPTo.value!=""))
	{
		strFrom=IPFrom.value
		strTo=IPTo.value
		
		arrFrom=strFrom.split(".")
		arrTo=strTo.split(".")
		
		if (  parseInt(arrFrom[0],10) < parseInt(arrTo[0],10) )
			{
			  
			blnvalidity=true
			}
		else if (parseInt(arrFrom[0],10) == parseInt(arrTo[0],10))
		{
		    if (parseInt(arrFrom[1],10) < parseInt(arrTo[1],10))
				{
				blnvalidity=true
				}
		    else if (parseInt(arrFrom[1],10) == parseInt(arrTo[1],10))
		    {
		       if (parseInt(arrFrom[2],10) < parseInt(arrTo[2],10))
		       {
				blnvalidity=true
				}
			   else if (parseInt(arrFrom[2],10) == parseInt(arrTo[2],10))
			   {
					if (parseInt(arrFrom[3],10)	<=	parseInt(arrTo[3],10))
						{
						blnvalidity=true
						}
				}
			}
		}
	 }
	 
	 if (blnvalidity==false)
	 {
		alert ("From IP cannot be grater than To IP")
		this1.value=""
		this1.focus()
		return false
	 }
	 else
	 {
	   return true
	 }
}


