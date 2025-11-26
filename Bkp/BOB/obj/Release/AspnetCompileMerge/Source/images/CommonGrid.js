String.prototype.trim = function() {
		  return this.replace(/(^\s+)|(\s+$)/g, '');
		}


		String.prototype.ltrim = function() {
		  return this.replace(/^\s+/g, '');
		}


		String.prototype.rtrim = function() {
		  return this.replace(/\s+$/g, '');
		}   
		function trim(strText) {
		    // this will get rid of leading spaces
		    while (strText.substring(0,1) == ' ') {
		        strText = strText.substring(1, strText.length);
		    }
		        
		    // this will get rid of trailing spaces
		    while (strText.substring(strText.length-1,strText.length) == ' ') {
		        strText = strText.substring(0, strText.length - 1);
		    }
		        
		    return strText;
		}

// Array.shift() - Remove the first element of an array and return it
function isUndefined(property) {
  return (typeof property == 'undefined');
}

if (isUndefined(Array.prototype.shift) == true) {
  Array.prototype.shift = function() {
  	var firstItem = this[0];
  	for (var i = 0; i < this.length - 1; i++) {
  		this[i] = this[i + 1];
  	}
  	this.length--;
  	return firstItem;
  };
}



function funAdd(this1,this2,str1,tTrNo)
{

 var t1
  var noTRL=tTrNo
// t1=fnValidateRWGrid(this1,this2,'1,2',2)
 t1= true
 if(t1==true)
 {
 	var t=0 
	var tempobj= new Array()
	var tab=document.getElementById(this1)
	//tab=tab.parentNode
	var tab2=document.getElementById(this2)
	for (i=0;i<tab2.all.length;i++)
	{ if (tab2.all(i).tagName=="INPUT")
		{ 
			
			t++;
		}
	 }
	var node_name= new Array(t)
	var node_value= new Array(t)
	var j=0
	for (i=0;i<tab2.all.length;i++)
	{ if (tab2.all(i).tagName=="INPUT" || tab2.all(i).tagName=="SELECT")
		{ 
			temp=tab2.all(i)		
			if(tab2.all(i).tagName=="SELECT")
			{
				node_name[j] =temp.name
				node_value[j]=temp.options[temp.selectedIndex].text
			}
			else
			{
				node_name[j] =temp.name
				node_value[j]=temp.value
			} 
			j++
		}
	 }
	trNodes=tab.getElementsByTagName("TR")
	var lNode=trNodes(trNodes.length-1)
	var nNode=lNode.cloneNode(1)
	
	var temp45=document.getElementById(this1)

	var trNodLength
	 var tdNodLength = new Array()
	 var nodeStr= new String()
	tdNodLength.length=trNodes.length-noTRL
	//noTRL+
	for (z=trNodes.length-1;z<trNodes.length;z++)
	{
		s=trNodes(z).getElementsByTagName("TD")
		for(d=1;d<s.length;d++)
		{		
		 // to check  if the  td nodes  have  any child  nodes
		  if(s(d).hasChildNodes)
		  {
			  if(s(d).childNodes.length>1)
			  {
			   for(g=0;g<s(d).childNodes.length;g++)
			   {
				 //s(d).childNodes(0).nodeValue=node_value[d-1]
				}
			  }
			else
			{
				//nodeStr=node_value[d-1]
				//nodeStr= nodeStr.trim()
			 s(d).childNodes(0).nodeValue=" "+node_value[d-1]
			}
		  } 
		 }
	 }
	for (i=0;i<tab2.all.length;i++)
	{ 
		if (tab2.all(i).tagName=="INPUT" || tab2.all(i).tagName=="SELECT")
		{ 
			temp=tab2.all(i)
			if(temp.tagName=="SELECT")
			{
				temp.options(0).selected=true
			}			
			else
			{temp.value=""
			}
			
		}
	}

		s=nNode.getElementsByTagName("TD")
		for(d=1;d<s.length;d++)
		{
		  // to check  if the  td nodes  have  any child  nodes
		 if(s(d).hasChildNodes)
		 {
			if(s(d).childNodes.length>1)
			{
		 		for(g=0;g<s(d).childNodes.length;g++)
				{
					//alert(s(d).childNodes(g).nodeName)
				}
							   
		    }
			else
			{
			  s(d).childNodes(0).nodeValue=" "//+node_value[d-1]
			}
		}
		
	 }
	 	 
	temp45.appendChild(nNode)
 }
  else	
  {
   alert("duplicate key values are not allowed")
  
  }		
  
}


// fuction replaced  with new  one on 01-09-2003
//



//new  one

//var test=false
 var chkArrLen=1
 var chkTbody= new Array()
 var chkTest= new Array()
//chkTest[0]=false
 var CurRow= new Array()
 var tTrChk=0
 var currentrow

function funDel(this1,this2,tTrNo1,type)
{
		// to check if ,tbody exixits in chkTest Array
		// if it  does not  exists  a new entry is created by its name and  teh test value is  set to "flase"
		var count=0
		tabody=document.getElementById(this1)
		var node_name= new Array()
		var node_value= new Array()
		var j=0
		var editMode=type
		var tTrNo=tTrNo1
		var tTrChk=0
		
		trNodeList=tabody.getElementsByTagName("TR")
		tTrNo=trNodeList.length
		
		for (i=0;i<tabody.all.length;i++)
		{
			if (tabody.all(i).tagName=="INPUT")
			{ 
				temp=tabody.all(i)
						
				if (temp.type=="radio" && temp.checked==true)
				{
					 checkName=temp.name
					 for(pn=temp.parentNode.parentNode;pn!=tabody.firstChild;pn=pn.previousSibling)
					 {
						 tTrChk++
					 }
				     prnode=temp.parentNode.parentNode
				  	 
					 if(editMode=="d")
					 {	
						if (tTrChk+1!=tTrNo)
						{
							tabody.removeChild(prnode)
						}
						else
						{
							s=prnode.getElementsByTagName("TD")
							for(d=1;d<s.length;d++)
							{
								 s(d).childNodes(0).nodeValue=" "//+node_value[d-1]
											
							} ///end  of for
						}//end of if 
				     }
		     	     else
					 {
						if (tTrChk+1!=tTrNo && tTrChk+1!=trNodeList.length)		//alert("edit block")
						{
							var ee
							var tab2=document.getElementById(this2)
							var t1=false	
							if(chkTbody.length==0)
							{				
								chkTbody[0]=this1
								CurRow[0]=""
								chkTest[0]=false
								test=false
								b=0
							}	
							else
							{
								for(b=0;b<chkTbody.length;b++)
								{	
									if(chkTbody[b]==this1)
									{
										test=chkTest[b]
								    	t1=true
										break;
									}
								}
								if(t1==false)
								{
									chkTbody[b+1]=this1
									chkTest[b+1]=false	
									test=chkTest[b+1]
									CurRow[b+1]=""		
									b=b+1
								
								}
						  }//end of if		
							/* for(b=0;b<chkTbody.length;b++)
							{
								alert(chkTbody[b])
								if(chkTbody[b]==this1)
								{
								 	//alert( "tbody present")
									test=chkTest[b]
									//alert(b)
									//alert(test)
									break;
								}
								else
								{	
									 //alert(this1)
									 var tempTbody= new Array(chkTbody.length+1)
									 var tempTest = new Array(chkTbody.length+1)
									 var tempCurRow = new Array(chkTbody.length+1)
									 for(cnt=0;cnt<tempTbody.length-1;cnt++)
									 {
									   tempTbody[cnt]=chkTbody[cnt]
									   tempTest[cnt]=chkTest[cnt]
									   tempCurRow[cnt]=CurRow[cnt]
									  }
								     tempTbody[b+1]=this1  	
								     tempTest[b+1]=false
								     chkTbody.lenght=tempTbody.length
								     chkTest.lenght=tempTest.length
										    
								     for(cnt=0;cnt<chkTbody.length;cnt++)
								     {
										chkTbody[cnt]=tempTbody[cnt]
										chkTest[cnt]=tempTest[cnt]
										CurRow[cnt]=tempCurRow[cnt]
									 }
							     
								     //alert("length"+ chkTest.length-1+"testchk:=" + chkTest[chkTest.length-1])
									 test=chkTest[chkTest.length-1]
									 //alert(test)
								}/// end of if
							}// enf  of  for
							*/	  
					   // alert ("Test:"+test)			
						if(test) //==true)  
						{
						  
							//ee=fnValidateRWGrid(this1,this2,'1,2',2)
							//ee=true
							//if(ee==true)
							//{	
									
								//if(trNodeList.length>(1+tTrNo) && tTrChk+1!=tTrNo)
								//{
							var t=0
							for (i=0;i<tab2.all.length;i++)
							{
								 	if (tab2.all(i).tagName=="INPUT")
									{ 
										t++;
									}
							 }
							 node_name.length=t
							 node_value.length=t 
							 for (i=0;i<tab2.all.length;i++)
							 { 
								 if (tab2.all(i).tagName=="INPUT" || tab2.all(i).tagName=="SELECT")
								 { 
								 	temp=tab2.all(i)
									if(tab2.all(i).tagName=="SELECT")
									{
										node_name[j] =temp.name
										node_value[j]=temp.options[temp.selectedIndex].text
									}
									else
									{
										node_name[j] =temp.name
										node_value[j]=temp.value
									} 					
									j++
								  }
								}
							//changed b here
							currentrow=CurRow[b]
							ptrNode=prnode.parentNode.childNodes(currentrow)
							nNode=prnode.cloneNode(1)
							s=nNode.getElementsByTagName("TD")
							for(d=1;d<s.length;d++)
							{ 
							   // to check  if the  td nodes  have  any child  nodes
							  if(s(d).hasChildNodes)
							  {
									if(s(d).childNodes.length>1)
									{
									   for(g=0;g<s(d).childNodes.length;g++)
									   {
										//alert(s(d).childNodes(g).nodeName)
										}
									}
									else
									{
										s(d).childNodes(0).nodeValue=" "+node_value[d-1]
									 }
							   }  //end   of If
							 } ///end  of for
						
							nNode.bgColor=""						
							tabody.replaceChild(nNode,ptrNode)				
							for (i=0;i<tab2.all.length;i++)
							{ 
							  if (tab2.all(i).tagName=="INPUT" || tab2.all(i).tagName=="SELECT")
							  { 
								  temp=tab2.all(i)
								  if(temp.tagName=="SELECT")
								  {
										temp.options(0).selected=true
								   }			
								  else
								  {
									temp.value=""
								   }
								   //alert(node_name[j]+"=" +node_value[j])
									//j++
							   }
							}// end  of  for		
							test=false
						   chkTest[b]=test
						   break;	
			    		}
						else
						{
						  	j=0
							var tdlist
							var  elArray= new Array();
							tdlist=prnode.getElementsByTagName("TD")
							currentrow=tTrChk
							color1=prnode.bgColor
							prnode.bgColor="red"
							elArray.length=tdlist.length
							var trimStr=new String()
						 
							for(p=1;p<tdlist.length;p++)
							{
								 if(tdlist(p).hasChildNodes && tdlist(p).childNodes.length>1)
								 {
									//alert("has child nodes:=" +tdlist(p).hasChildNodes.length)
								 }
								 else
								 {
									  chn=tdlist(p).childNodes
		     						  trimStr=chn(0).nodeValue
		     						  trimStr=trimStr.trim()
		     						   if(trimStr.charCodeAt(0)=='160')
		     						   {
		     							if(trimStr.length==1)
		     							{
		     								trimStr=""
		     							}
		     							else
		     							{
		     								trimStr=trimStr.slice(1,trimStr.length)
		     							}
		     						  }
		     						 
		     						 elArray[p-1]=trimStr
		     					 }
		     				}// end of  for	 
		     			 
		     				 // FOR SETTING THE TD VALUES TO  EMPTY
		     				/*for(p=1;p<tdlist.length;p++)
							{
							   if(tdlist(p).hasChildNodes && tdlist(p).childNodes.length>1)
							   {
							    	//alert("has child nodes:=" +tdlist(p).hasChildNodes.length)
							   }
							   else
							   {
							 	 chn=tdlist(p).childNodes
		     					 chn(0).nodeValue=" "
		     				   }
		     				}*/// end  of for	 
		     			
		     				for (i=0;i<tab2.all.length;i++)
							{ 
							   if (tab2.all(i).tagName=="INPUT" || tab2.all(i).tagName=="SELECT")
							   { 
								  temp=tab2.all(i)
								  if(temp.tagName=="SELECT")
								  {
									 // alert("hai")
								      var st=new String()
								      st=elArray[j]
									   //temp.value=elArray[j]
								      for(l=0;l<temp.options.length;l++)
									  { 
										st=st.ltrim()
										if(temp.options(l).text==st)
										{
										 	//alert("value:="+temp.options(l).value +" elArrar:="+st.ltrim)
										    temp.options(l).selected=true
										 }
									   }// end of  for
								    }			
									else
									{
									   temp.value=elArray[j]
									}
									j++
								}//end of if
							}//end of  for	
					    }// end  of if
					}//
					j=0
					test=true
					if(t1) // if t1==true and test=false
					{
						chkTest[b]=test
					}
					else
					{	
						chkTest[chkTest.length-1]=test
					}
					CurRow[b]=currentrow	
					break;
				}
			}//end of if  
		  }	//end  of if 	
		}// end   of  for

		 tTrChk=0
	}	
 
 
function fnGetCmbValue(this1,ctrlText)
{
	var strValue=""
	var i=0
	var textStr=new String()
	textStr=ctrlText
	textStr=textStr.trim()
		
	for(i=0;i<this1.options.length;i++)
	{
		if(textStr==this1.options[i].text)
		{ 	    
			strValue=this1.options[i].value
			break;
		}	
		else
		{
			//alert(textStr)
		} 
				
	}
	return strValue
}

function fnGetCmbText(this1,ctrlValue)
{
	var strText=" "
	var i=0
	var textStr=new String()
	textStr=ctrlValue
	textStr=textStr.trim()
		
	for(i=0;i<this1.options.length;i++)
	{
		if(textStr==this1.options[i].value)
		{
			strText=this1.options[i].text
			break;
		}	
	}
return strText
}
 



function fnBuildArray(tbody1,tbodyCtrls1,tTrNo1)
		{
			
			var temp=tbody1
			var tempArr=new Array()
			var tempStr2=""
			var tempStr=""
			tempStr=""
			var tbodyCtrls=document.getElementById(tbodyCtrls1)
			var tbody12=document.getElementById(tbody1)
			var  ctrlArrValues=new Array()
			
			var k=0
			var t=0
			var i=0
			for (i=0;i<tbodyCtrls.all.length;i++)
			{
				if (tbodyCtrls.all(i).tagName=="INPUT" || tbodyCtrls.all(i).tagName=="SELECT")
				{ 
					
					t++;
				}
		    }
		    
		    
		    
		   ctrlArrValues.length=t
		   for (i=0;i<tbodyCtrls.all.length;i++)
		   { 
			 if (tbodyCtrls.all(i).tagName=="INPUT" || tbodyCtrls.all(i).tagName=="SELECT")
			 { 
			 	
				if(tbodyCtrls.all(i).tagName=="SELECT")
				{
					ctrlArrValues[k] =tbodyCtrls.all(i)
				}
				else 
				{
					ctrlArrValues[k]="I"
				}
				 
				k++
		     }
		   }
			
			var j=0
			var count=0
			var noTRL=tTrNo1
			var tempstr3= new String()
			var ctrlText= new String()
			var trNodeList =tbody12.getElementsByTagName("TR")
			
			
			for (count=noTRL ;count<trNodeList.length-1;count++)
			{
				
			  s=trNodeList(count).getElementsByTagName("TD")
			 
				for(d=1;d<s.length;d++)
				{
				   // to check  if the  td nodes  have  any child  nodes
				  if (ctrlArrValues[d-1]=="I")
				  {
					tempstr3=s(d).childNodes(0).nodeValue
				  }
				  else
				  {
					var st		
					ctrlText=s(d).childNodes(0).nodeValue
					ctrlTest=ctrlText.ltrim()
					//alert(ctrlTest)
					st=ctrlText.toString()
					tempstr3=fnGetCmbValue(ctrlArrValues[d-1],st)
					if(typeof(tempstr3)=="undefined")
					tempstr3=""
				 }
				  
				  if(d!=s.length)
				  {
					 tempStr2=tempStr2+ tempstr3.trim()+ "#"
				  }
				  else
				  {
					 tempStr2=tempStr2+ tempstr3.trim()
				  }
				  tempstr3=""
				}//end  of for	 
				
				if(count==trNodeList.length-noTRL)
				{
					tempStr=tempStr+tempStr2
						
				}
				else
				{
					tempStr=tempStr+tempStr2 + "|"
				}
				tempArr.length=0
				tempStr2=""
			}// end   of for

		return tempStr
		}	


function fnBuildArray1(tbody1,tbodyCtrls1,tTrNo1,serv)
		{
			
			var temp=tbody1
			var tempArr=new Array()
			var tempStr2=""
			var tempStr=""
			tempStr=""
			var tbodyCtrls=document.getElementById(tbodyCtrls1)
			var tbody12=document.getElementById(tbody1)
			var  ctrlArrValues=new Array()
			
			var k=0
			var t=0
			var i=0
			for (i=0;i<tbodyCtrls.all.length;i++)
			{
				if (tbodyCtrls.all(i).tagName=="INPUT" || tbodyCtrls.all(i).tagName=="SELECT")
				{ 
					t++;
				}
		    }
		   ctrlArrValues.length=t
		   for (i=0;i<tbodyCtrls.all.length;i++)
		   { 
			 if (tbodyCtrls.all(i).tagName=="INPUT" || tbodyCtrls.all(i).tagName=="SELECT")
			 { 
			 	
				if(tbodyCtrls.all(i).tagName=="SELECT")
				{
					ctrlArrValues[k] =tbodyCtrls.all(i)
				}
				else 
				{
					ctrlArrValues[k]="I"
				}
				 
				k++
		     }
		   }
			
			var j=0
			var count=0
			var noTRL=tTrNo1
			var tempstr3= new String()
			var ctrlText= new String()
			var trNodeList =tbody12.getElementsByTagName("TR")
			
			
			for (count=noTRL ;count<trNodeList.length-1;count++)
			{
				
			  s=trNodeList(count).getElementsByTagName("TD")
				for(d=1;d<s.length-1;d++)
				{
				   // to check  if the  td nodes  have  any child  nodes
				  if (ctrlArrValues[d-1]=="I")
				  {
					
					if (d==1)
					 {			 
						tempstr3=serv+"_"+s(d).childNodes(0).nodeValue  
					 }			 
					 else 	
					 {
						tempstr3=s(d).childNodes(0).nodeValue
					 }
					
				  }
				  else
				  {
					var st		
					ctrlText=s(d).childNodes(0).nodeValue
					ctrlTest=ctrlText.ltrim()
					st=ctrlText.toString()
					tempstr3=fnGetCmbValue(ctrlArrValues[d-1],st)
					tempstr3.trim()
					if (d==1)
					 {			 
						tempstr3=serv+"_"+tempstr3
					 }			
				 }
				  if(d!=s.length-1)
				  {
					 tempStr2=tempStr2+ tempstr3.ltrim()+ "#"
				  }
				  else
				  { 
						tempStr2=tempStr2+ tempstr3.ltrim()
				   }
				  tempstr3=""
				}//end  of for	 
				
				if(count!=trNodeList.length-noTRL)
				{
					tempStr=tempStr+tempStr2 + "|"
				}
				else
				{
					tempStr=tempStr+tempStr2
				}
				tempArr.length=0
				tempStr2=""
			}// end   of for
		return tempStr
		}















/*function fnPost()
{

	var tempStr1=new String()
	
	document.Wireline.hdnContPerDet.value=fnBuildArray("Contact_det","Contact_Ent",2)
	//alert(document.Wireline.hdnContPerDet.value)
	
	document.Wireline.method="post"
	document.Wireline.action="wireline_voice_service_Entry.asp?Chk=chk"
	document.Wireline.submit()

}*/


function fnBuildGrid(tbody1,tbody2,strRecs1)
{
  var tabody=document.getElementById(tbody1)
  var tbodyCtrls=document.getElementById(tbody2)
  var strRecs=new String()
  var resSet=new Array()
  var resSetLen
  var record = new String()
  var recFields
  var Field
  
  var trNodeList
  var trNodeListLen
  var trNode
  var tdNodeList
  var tdNodeListLen
  var tdNode
  var trNewNode
  var i=0
  var j=0

 
 //code for  getting the control array form  tbody2
 
	 var  ctrlArrValues=new Array()
	
	var k=0
	var t=0
	
	for (i=0;i<tbodyCtrls.all.length;i++)
	{
		if (tbodyCtrls.all(i).tagName=="INPUT" || tbodyCtrls.all(i).tagName=="SELECT")
		{ 
			t++;
		}
    }
    
    
    
   ctrlArrValues.length=t
   for (i=0;i<tbodyCtrls.all.length;i++)
   { 
	 if (tbodyCtrls.all(i).tagName=="INPUT" || tbodyCtrls.all(i).tagName=="SELECT")
	 { 
	 	
		if(tbodyCtrls.all(i).tagName=="SELECT")
		{
			ctrlArrValues[k] =tbodyCtrls.all(i)
		}
		else 
		{
			ctrlArrValues[k]="I"
		}
		 
		k++
     }
   }
	  

 strRecs=strRecs1
 resSet=strRecs.split("|")
 resSetLen=resSet.length

 
 trNodeList=tabody.getElementsByTagName("TR")
 trNodelistLen=trNodeList.length
 trNode=trNodeList(trNodelistLen-1)

 for(i=0;i<resSetLen;i++)
 {
	trNewNode=trNode.cloneNode(1)
	tdNodeList=trNewNode.getElementsByTagName("TD")
	tdNodeListLen=tdNodeList.length
	
	record=resSet[i]
	recFields=record.split("#")
	  
	for(j=1;j<tdNodeListLen;j++)
	{
		tdNode=tdNodeList(j)
		if(ctrlArrValues[j-1]=="I")
		{
			tdNode.childNodes(0).nodeValue=" "+recFields[j-1]
		}
		else
		{
			tdNode.childNodes(0).nodeValue=" " + fnGetCmbText(ctrlArrValues[j-1],recFields[j-1])	
		
		}
	}
	
	tabody.appendChild(trNewNode)
 
 }
	tabody.appendChild(trNode)
 
}


/*function init()
{

	//alert("hai")
	//alert(document.Wireline.hdnContPerDet.value)
	if(document.Wireline.hdnContPerDet.value!="")
	{
		fnBuildGrid("Contact_det","Contact_Ent",document.Wireline.hdnContPerDet.value)
	}


}*/


function fnNumValidate(txtCrtl,strMsg)
{	
	if (txtCrtl.value.trim() != "")
	{
		if (isNaN(txtCrtl.value.trim()))
		{
			alert("Only numeric values are allowed for "+strMsg)
			txtCrtl.value=""
			txtCrtl.focus()
			return false;
		}
		else if(Number(txtCrtl.value.trim())< 0)
		{
			alert(" Value should be greater than or eqal to Zero")
			txtCrtl.value=""
			txtCrtl.focus()
			return false;
		}
					
		/*strValue=txtCrtl.value;			
		intLength = strValue.length;			
		for (Count = 0; Count < intLength; Count++) 
		{	 
		  if (strValue.substring(Count, Count + 1) =='.')
		    {
		   		alert("No Decimal values are allowed for "+strMsg)
		   		txtCrtl.value=""
		   		txtCrtl.focus()
		   		return false; 
		    }
		}// end for loop */
		txtCrtl.value=txtCrtl.value.trim()
	 }
	 else
		txtCrtl.value=""
		
	return true	
}
function fnChargeValues(tbodyCtrls1,strExclude,ctrlToAssign)
{
			
			var totalAmount=0
			var strExcCtrls=new String(strExclude)
			
			var strExcArray= new Array()
			var conString=""
			var tbodyCtrls=document.getElementById(tbodyCtrls1)
			var ctrlArrValues=new Array()
			var t=0
			var i=0
			var k=0

			
			if(strExcCtrls.length>0)
			{
				strExcArray=strExcCtrls.split(",")
			
				for(i=0;i<strExcArray.length;i++)
				{
				 
					if(i!=strExcArray.length-1)
					{
						conString=conString+"i=="+strExcArray[i] +" || "
					}
					else
					{
						conString=conString+"i=="+strExcArray[i]
					}
				}
			}
			else
			{
				conString="t==-1"
			}
			
			
			//alert(conString)
			
			for (i=0;i<tbodyCtrls.all.length;i++)
			{
				if (tbodyCtrls.all(i).tagName=="INPUT" || tbodyCtrls.all(i).tagName=="SELECT")
				{ 
					
					t++;
				}
		    }
		     
		    
		   ctrlArrValues.length=t
		   
		   for (i=0;i<tbodyCtrls.all.length;i++)
		   { 
			 if (tbodyCtrls.all(i).tagName=="INPUT" || tbodyCtrls.all(i).tagName=="SELECT")
			 { 
			 	
				if(tbodyCtrls.all(i).tagName=="INPUT" )
				{
					ctrlArrValues[k] =tbodyCtrls.all(i)
				}
				else 
				{
					ctrlArrValues[k]="I"
				}
				 
				k++
		     }
		   }
			
			 var test
			 var strValue= new String()
			for(i=0;i<ctrlArrValues.length;i++)
			{
			
				test=eval(conString)
				if(test==true)
				{
				}
				else
				{
					strValues=ctrlArrValues[i].value
					
					if(typeof(strValues)!="undefined"  && strValues!=null )
					{
					  strValues=strValues.trim()
					  
					  if(strValues.length !=0)
					  {
						//totalAmount=parseFloat(totalAmount)+parseFloat(strValues.toString())
						totalAmount=totalAmount+parseFloat(strValues.toString())
					  	ctrlArrValues[ctrlToAssign].value=totalAmount
					  }
					}
				}
			}
					
		}


function fnConcat(ParentArray1,ChildArraysList1)
{
//-------------- For Spliting Array List----//
var ArrayList=ChildArraysList1
var ArrayListLen=ArrayList.length
var ParentArr=ParentArray1
var tempstrA=""
var strCmp=new String()
var strCmp2=new String()
var test1=false
var TempChild=new Array()
var tempArr=new Array()
var c=0

//---- For Concatinating Child Arrays with the Parent Array
for(GLength=0;GLength<ParentArr.length;GLength++)
{	
 strCmp=ParentArr[GLength][0]
 strCmp=strCmp.trim()
 strCmp=strCmp.trim()
 for(j=0;j<ArrayListLen;j++)
 { 
	ChildArr=ArrayList[j]
	test1=false
	for(i=0;i<ChildArr.length;i++) // For each Child Array
	{	
		if(strCmp==ChildArr[i][0])//|| ChildArr[i][0]=="N" For Each Element of a  Child array
		{
		  TempChild=ChildArr[i]
		  TempChild.shift()
		  ParentArr[GLength]= ParentArr[GLength].concat(TempChild)
		  test1=true
		  break
		}		
	}
	 
	 if(test1==false)
	 {
		var testLen=0
		for(childLen=0;childLen<ChildArr.length;childLen++)
		{
			if(parseInt(ChildArr[childLen].length)>parseInt(testLen,10))
			testLen=parseInt(ChildArr[childLen].length,10)
		}
		for(childLen=0;childLen<ChildArr.length;childLen++)
		{
			if(parseInt(ChildArr[childLen].length,10)==parseInt(testLen,10))
			{TempChild=ChildArr[childLen]
				break
			}
			
		}
		TempChild.shift()
		for(counter=0;counter<TempChild.length;counter++)
		{
			TempChild[counter]=""
		}
		ParentArr[GLength]=ParentArr[GLength].concat(TempChild)
		//break	
	 }
	 
	}	
}

//---------- Converting the Parent Array in to string , Which will be used  for insertions---//
//---------- in th following format  := "Elem#Elem#Elem#Elem#Elem|"  where # is  coloumn delimter---//
///--------- and "|" is Row delimiter --------------\\
var tempstr2= new String()
for(GLength=0;GLength<ParentArr.length;GLength++)
{
	for(j=0;j<ParentArr[GLength].length;j++)
	{
		tempstr2=""
		tempstr2=ParentArr[GLength][j]
		
		if(tempstr2.length>=1)
		tempstr2=tempstr2.trim()
		
		tempstrA=tempstrA+tempstr2		
		if(j!=ParentArr[GLength].length)
		{
			tempstrA=tempstrA+"#"
		}
	}
		
	if(ParentArr.length>1 &&  GLength!=ParentArr.length-1)
	{
		tempstrA=tempstrA+"|"
	}
}
return tempstrA

}



// FUNCTION TO VALIDATE THE GIVEN ARRAY INPUT

function fnValidateArr(ParentArr1,ChildArr1,Cols1)
{
	var ParentArr=ParentArr1
	var ChildArr=ChildArr1
	var chldLen=ChildArr.length
	
	
	if(ChildArr.length<ParentArr.length)
	{	var Rows=ChildArr.length
		var Cols=Cols1
		var Key=new String()	
		var tempKey= new String()
		var tempKey1= new String()
		var Arr=new Array()
		var nodeTest=false
		ChildArr.length=ParentArr.length
		for(i=Rows;i<ChildArr.length;i++)
		{
			ChildArr[i]=new Array()
			for(j=0;j<=Cols;j++)
			{
					
					ChildArr[i][j]=new Array()
					if(j==0)
					{	
						for(plen=0;plen<ParentArr.length;plen++)
						{
							nodeTest=false
							tempKey=ParentArr[plen][j]	
							tempKey=tempKey.trim()
							for(clen=0;clen<chldLen;clen++)
							{
								tempKey1=ChildArr[clen][0]
								tempKey1.trim()
								if(tempKey==tempKey1)
								{
									nodeTest=true
									break
								}
							}
						  if(nodeTest==false)
						 {
							
							 Key=ParentArr[plen][j]
							 break
						 }
						}
						Key=Key.trim()
						ChildArr[i][j]=Key
						chldLen=parseInt(chldLen,10)+parseInt(1,0)
					}
				//alert(j)
			}
		}
	}
	else
	{
		//alert("Child Array Length is Greater than Parrent Array Length")
	}
return ChildArr
}



// function to get Multicolumn values--
// function returns an Array of values.

function fnGetMultiColValues(tbody1,tbodyCtrls1,colNostr,tTrNo1)
{
	
	var temp=tbody1
	var tempArr=new Array()
	var tempStr2=""
	var tempStr=""
	tempStr=""
	
	
	var tbody12=document.getElementById(tbody1)
	var tbodyCtrls=document.getElementById(tbodyCtrls1)
	var  ctrlArrValues=new Array()
	var k=0
	var t=0
	var i=0
	
	for (i=0;i<tbodyCtrls.all.length;i++)
	{
		if (tbodyCtrls.all(i).tagName=="INPUT" || tbodyCtrls.all(i).tagName=="SELECT")
		{ 
			
			
			if(tbodyCtrls.all(i).tagName=="SELECT" )
			{
				ctrlArrValues[t] =tbodyCtrls.all(i)
			}
			else 
			{
				ctrlArrValues[t]="I"
			}
			t++;
		}
    }
   
       
   var colstr=new String(colNostr)	
      
   var colArray= colstr.split(",") 
   var colLength=colArray.length
   
	var j=0
	var count=0
	var noTRL=tTrNo1
	var tempstr3= new String()
	var ctrlText= new String()
	
	var trNodeList =tbody12.getElementsByTagName("TR")
	var j=0
	
	var newOptValues=new Array()
	newOptValues.length=trNodeList.length-noTRL-1
	
	for (count=noTRL ;count<trNodeList.length-1;count++)
	{
		s=trNodeList(parseInt(count)).getElementsByTagName("TD") 
		newOptValues[count-noTRL]=new Array()
		for(x=0;x<colLength;x++)
		  
	  {  
			 
			 var colArrVal=parseInt(colArray[x])
			 temp=s(colArrVal-1)
		     //alert(temp.tagName)
			  if (ctrlArrValues[colArrVal-2]=="I")
			  {
					newOptValues[count-noTRL][x]=temp.childNodes(0).nodeValue
									
			  }
			 else
			 {
			  var st		
			  ctrlText=temp.childNodes(0).nodeValue
			  //alert(ctrlText)
			  ctrlTest=ctrlText.trim()
			  
				//alert(ctrlTest)
				if(ctrlTest.length>0)		
				{
					st=ctrlText.toString()
					newOptValues[count-noTRL][x]=fnGetCmbValue(ctrlArrValues[colArrVal-2],st) 
				}
				else
				{
					newOptValues[count-noTRL][x]=""
				}
				//
			 }
			  
	  }		
	}// end   of for


return newOptValues

}





// for grid validation  based on key values
// function returns true if  there is  an entry with same  values
// else returns false

function fnValidateRWGrid(tbody1,tbody2,strComp1,TRNo,mode)
{
	var strComp= new String(strComp1)
	var strCompArr=strComp.split(",")
	var tbody=document.getElementById(tbody2)
	var ctrlArray=new Array()
	var str=new String()
	var evalStr=""
	var tb=document.getElementById(tbody1)
	
	if(mode=="e")
	{  
		var Counter=0
		var RowNo=0
		/*for(i=0;i<tb.all.length;i++)
		{	
			if(tb.all(i).type=="radio")
			{
				ctrlArray[Counter]=tb.all(i)
				Counter++
				//alert ("Counter:"+Counter)
			}
		}
		for(k=0;k<ctrlArray.length;k++)
		{	
			if(ctrlArray[k].checked==true)
				{RowNo=k
				break;}
 		}*/
	
	}
	
	var tbodyCtrls1=tbody2
	var colNostr=strComp1
	var tTrNo1=TRNo
	//tbody1,tbodyCtrls1,colNostr,tTrNo1
	var arrGridValues=fnGetMultiColValues(tbody1,tbodyCtrls1,colNostr,tTrNo1)		
	var t=0
	for(i=0;i<tbody.all.length;i++)
	{
	 if( tbody.all(i).tagName=="INPUT" || tbody.all(i).tagName=="SELECT")
	 {
		str=tbody.all(i).value
		str=str.trim()
		ctrlArray[t]=str
		t++
	 }
    }
	var str1= new String()
	var str2= new String()
	var test=false
	RowNo=parseInt(GetGridRow(tbody1),10)-parseInt(TRNo,10)
	for(i=0;i<arrGridValues.length;i++)
	{
	  if(mode=="e" && i==RowNo)
	  {
	    //if(i==parseInt(fnGetNoOfRows(tbody1))-parseInt(1))
	     //test=true
	  }
	  else	
	  { 
		for(t=0;t<arrGridValues[i].length;t++)
		{
			str=ctrlArray[parseInt(strCompArr[t])-parseInt(2)]
			str=str.trim()
			str2=str2+str
			
			if(t!=arrGridValues[i].length-1)
			str2=str2 + "+"
			
			str=arrGridValues[i][t]
			str=str.trim()
			str1=str1+str
			
			if(t!=arrGridValues[i].length-1)	
			str1=str1 + "+"	
		}

		
		if(str1==str2)
		{test=true
		}
		
		if(test==true)
		 break
		 str1=""
		 str2=""
	}
 
 } 
return test
}


function fnGetColValues(tbody1,tbodyCtrls1,colNo,tTrNo1)
{
	
	var temp=tbody1
	var tempArr=new Array()
	var tempStr2=""
	var tempStr=""
	
	tempStr=""
	
	var tbody12=document.getElementById(tbody1)
	var tbodyCtrls=document.getElementById(tbodyCtrls1)
	var  ctrlArrValues=new Array()
	var k=0
	var t=0
	var i=0
	for (i=0;i<tbodyCtrls.all.length;i++)
	{
		if (tbodyCtrls.all(i).tagName=="INPUT" || tbodyCtrls.all(i).tagName=="SELECT")
		{ 
			
			t++;
		}
    }
    
    
    
   ctrlArrValues.length=t
   for (i=0;i<tbodyCtrls.all.length;i++)
   { 
	 if (tbodyCtrls.all(i).tagName=="INPUT" || tbodyCtrls.all(i).tagName=="SELECT")
	 { 
	 	
		if(tbodyCtrls.all(i).tagName=="SELECT" )
		{
			ctrlArrValues[k] =tbodyCtrls.all(i)
		}
		else 
		{
			ctrlArrValues[k]="I"
		}
		 
		k++
     }
   }
	
	var j=0
	var count=0
	var noTRL=tTrNo1
	var tempstr3= new String()
	var ctrlText= new String()
	var optValues= new Array()
	
	var trNodeList =tbody12.getElementsByTagName("TR")
	var j=0
	optValues.length=trNodeList.length-noTRL-1
	
	for (count=noTRL ;count<trNodeList.length-1;count++)
	{
		
	  s=trNodeList(count).getElementsByTagName("TD")
	
	  temp=s(colNo-1)
	  if (ctrlArrValues[colNo-1]=="I")
	  {
			optValues[j]=temp.childNodes(0).nodeValue 
	  }
	 else
	 {
	  var st		
	  ctrlText=temp.childNodes(0).nodeValue
	  ctrlTest=ctrlText.trim()
		//alert(ctrlTest)
	  //st=ctrlText.toString()
	  optValues[j]=fnGetCmbValue(ctrlArrValues[colNo-1],ctrlTest) +"#"+st+"|"
	  
	 }
	j++	  
	}// end   of for

return optValues
}


//For  Grid State 
//Pass Grid name  as parameter  like "Charge_DET"
function GetGridState(GridName)
{
	for(i=0;i<chkTbody.length;i++)
	{
	if(chkTbody[i]==GridName)
	{
		
		return chkTest[i];
	}
	else
	{
		//return ;
	}
	}
}

function GetGridRow(GridName)
{
	var testGrid=false	
	for(i=0;i<chkTbody.length;i++)
	{
		if(chkTbody[i]==GridName)
		{
			return CurRow[i];
		}
		else
		{
			 testGrid=true
		}
  }
  if( testGrid=true)
  return '0'
}



// functions for  calculating the coloumn  wise total  for  givengrids
// and   assigning  the  values  to the respective textboxes.

//1. function fnTotalChargeValues(multiColArr,CtrlsTbody,excludeStr,mode)
// mode is "A" for Add
//2.function fnDelAddedVals(Tbody1,Tbody2,excludeStr2,multiColArr,CtrlsTbody,excludeStr,mode)
// mode="e" for edit and "d" for Delete
// this  function should be called  before fundel()
//example:fnDelAddedVals('CHRG_POTS_DET','CHRG_POTS_ENT','4',fnGetMultiColValues('chrg_pots_DET','chrg_pots_ENT','3,4,5,6,8,9',2),'TOTAL_PAB','4','e')
// where :excludeStr2 is the controls to be excluded.. count  starting  from 0, in tbody2
//       :excludeStr   is the controls to be excluded.. in tbody(controls to be assigned)count  starting  from 0
//       : multiColArr is  an array of coloumn values, which can be obtained by fnGetMultiColValues
//       : syntax for fnGetMultiColValues is  fnGetMultiColValues('chrg_pots_DET','chrg_pots_ENT','3,4,5,6,8,9',2)



	function fnTotalChargeValues(multiColArr,CtrlsTbody,excludeStr,mode)
		{
		//alert("hai")
	
		var colArr=multiColArr
		var strExcCtrls=new String(excludeStr)
		strExcCtrls.trim()

		var strExcArray=new Array()
		var conString=""
		var tbodyCtrls=document.getElementById(CtrlsTbody)
		var t=0
		var ctrlArrValues=new Array()
		
		if(strExcCtrls!="")
		{
			if(strExcCtrls.length>1)
			{
				strExcArray=strExcCtrls.split(",")
				
				for(i=0;i<strExcArray.length;i++)
				{
					if(strExcArray.length>1 && i!=strExcArray.length-2)
					{
					  conString=conString+"t=="+strExcArray[i] +" || "
					}
					else
					{
					 conString=conString+"t=="+strExcArray[i-1]
					}
				}
			}
			else
			{
				strExcArray[0]=excludeStr.toString()
				conString="t=="+strExcArray[0]
			}
		  }
		  else
		  {
			conStirng="t==n"
		  }


		//alert(conString)
		var Test
		var j=0

			for (i=0;i<tbodyCtrls.all.length;i++)
			{
				if(tbodyCtrls.all(i).tagName=="INPUT" )
				{	Test=eval(conString)
					if(Test==false)
					{
						ctrlArrValues[j]=tbodyCtrls.all(i)
						//alert(tbodyCtrls.all(i).tagName)
					 j++		
					}
					t++
				 }	
				
		    }
		   
		  // var strValue=new String()
		   var strValues=0
		   var arrCounter
		   var arrCounter2
		   var ctrlVal=new String()
		
			for(i=colArr.length-1;i<colArr.length;i++)
			{
				for(j=0;j<colArr[i].length;j++)
				{
					
					strValues=parseInt(ctrlArrValues[j].value,10)
					ctrlVal=ctrlArrValues[j].value
					ctrlVal.trim()
					
					if(ctrlVal=="")
					{
					  ctrlVal=parseInt(0,10)
					} 
						
						var str2=new String()
						var tempVal=0
						str2=colArr[i][j]
						str2=str2.trim()
						tempVal=str2.toString()
						if(tempVal=="" || isNaN(tempVal))
						tempVal=parseInt(0,10)
								
					  	ctrlArrValues[j].value=parseInt(ctrlVal,10)+ parseInt(tempVal,10)
					  	
					}			  
				}
			
		 
		}

	//Global array for  state maintenance

	var GDelStateArr= new Array() //For State maintenance  for Edit mode

function fnDelAddedVals(Tbody1,Tbody2,excludeStr2,multiColArr,CtrlsTbody,excludeStr,mode)
		{
			var Tbody=document.getElementById(Tbody1)
			var Tbody2=document.getElementById(Tbody2)
			var ctrlArrValues2=new Array()
			var ctrl
			var Counter=0
			var RowNo=0
			var ctrlRArray= new Array()
			var modeTest
			var strExcCtrls2=new String(excludeStr2)
			strExcCtrls2=strExcCtrls2.trim()
			var strExcArray2=new Array()
			var conString=""
			var Test
			var tbodyExists= false
			var j=0
			
			var len
			for(i=0;i<Tbody.all.length;i++)
			{	
				if(Tbody.all(i).type=="radio")
				{
					ctrlRArray[Counter]=Tbody.all(i)
					Counter++
				}
			}
			
			for(i=0;i<ctrlRArray.length;i++)
			{	
					if(ctrlRArray[i].checked==true)
						RowNo=i
		 	}
			
			if(GDelStateArr.length==0)
			{
					
					GDelStateArr[0]=new Array()
					GDelStateArr[0][0]=Tbody1
					GDelStateArr[0][1]=RowNo
					GDelStateArr[0][2]=false
					modeTest=GDelStateArr[0][2]
					
					len=0
			}
			else
			{	
				
				for(i=0;i<GDelStateArr.length;i++)
				{
					if(GDelStateArr[i][0]==Tbody1)
					{
						modeTest=GDelStateArr[i][2]	
						tbodyExists=true
						len=i
						break;			
					}
				 }
				 
				if(tbodyExists==false)	
				{
					GDelStateArr[i]=new Array()
					GDelStateArr[i][0]=Tbody1
					GDelStateArr[i][1]=RowNo
					GDelStateArr[i][2]=false
					modeTest=GDelStateArr[i][2]
					len=i	
					 
				}
					 
				 
			}//end  of else
			
				
			if(mode=="e" && modeTest==true)		
			{	
				
				//  for tbody2 controls
			 if(strExcCtrls2.length>0)
			 {
				if(strExcCtrls2.length>1)
				{
					strExcArray2=strExcCtrls2.split(",")
					for(i=0;i<strExcArray2.length;i++)
					{
						if(strExcArray2.length>1 && i!=strExcArray2.length-1)
						{
							 conString=conString+"t!="+strExcArray2[i] +" && "
						}
						else
						{
							 conString=conString+"t!="+strExcArray2[i]
						}
			       }//end of  for
				}
				else
				{
					strExcArray2[0]=excludeStr2.toString()
					conString="t=="+strExcArray2[0]
				}
			  }
			  else
			  {
				conString="t=='n'"
			  }	
				t=0	
				
				for (i=0;i<Tbody2.all.length;i++)
				{
					if(Tbody2.all(i).tagName=="INPUT" )
					{	
						Test=eval(conString)
						
						
						if(Test==false)
						{
							ctrlArrValues2[j]=Tbody2.all(i)
							j++		
						}
						
						t++
					}	
				 }//end of for
			}//end of  if (mode=="e" && modeTest==true)		
			 j=0
			 t=0
			 conString=""
			 Test=""		
			
					
					var GridVals
					var len1
					 if(typeof(multiColArr[RowNo])!="undefined")
					 {
						GridVals=multiColArr[RowNo]
						len1=GridVals.length
					 }
					 else
					 {
						len1=-1
					 }
					var strExcCtrls=new String(excludeStr)
					strExcCtrls.trim()
					var strExcArray=new Array()
					
					var tbodyCtrls=document.getElementById(CtrlsTbody)
					var t=0
					
					var ctrlArrValues=new Array()
					
					if(strExcCtrls.length>0)
					{
						if(strExcCtrls.length>1)
						{
							strExcArray=strExcCtrls.split(",")
							
							for(i=0;i<strExcArray.length;i++)
							{
								if(strExcArray.length>1 && i!=strExcArray.length-2)
								{
								  conString=conString+"t=="+strExcArray[i] +" || "
								}
								else
								{
								 conString=conString+"t=="+strExcArray[i-1]
								}

							}
						}
						else
						{
							strExcArray[0]=excludeStr.toString()
							conString="t=="+strExcArray[0]
						}
					 }
					 else
					 {															
						conString="t=='n'"
						
					 }			
					
					j=0
					Test=""
					for (i=0;i<tbodyCtrls.all.length;i++)
					{
						if(tbodyCtrls.all(i).tagName=="INPUT" )
						{	
							Test=eval(conString)
							if(Test==false)
							{
								ctrlArrValues[j]=tbodyCtrls.all(i)
								//alert(tbodyCtrls.all(i).tagName)
							 j++		
							}
							t++
						}	
					}
					
					 j=0
					 t=0
					/* for (i=0;i<tbodyCtrls.all.length;i++)
					 {
						if(tbodyCtrls.all(i).tagName=="INPUT" )
						{	Test=eval(conString)
							if(Test==false)
							{
								ctrlArrValues[j]=tbodyCtrls.all(i)
								//alert(tbodyCtrls.all(i).tagName)
							 j++		
							}
							t++
						}	
					  }
					*/				 	
				 // var strValue=new String()
				  var strValues=0
				
				if(modeTest==false && len1!=-1)
				{
					
					for(j=0;j<GridVals.length;j++)
					{
						strValues=parseInt(ctrlArrValues[j].value,10)
						if(ctrlArrValues[j].value=="")
						{
						  ctrlArrValues[j].value=parseInt(0)
						} 
						
						
						var str2=new String()
						str2=GridVals[j]
						str2=str2.trim()
						if(str2.length==0)
						{
							str2=0
						}
						
						ctrlArrValues[j].value=parseInt(ctrlArrValues[j].value,10)- parseInt(str2.toString(),10)
						
					 }	
					 		  //end  of for
					if(mode=="e")
					{
						modeTest=true
					}
					else
					{
						
						modeTest=false
						return true
					}
					GDelStateArr[len][2]=modeTest	
					modeTest=""				
				}	
				else if(modeTest==true && mode=="e")	  
				{
					var tempCtrlValStr1=new String()
					var tempCtrlValStr2=new String()
					var tempCtrlVal1=0
					var tempCtrlVal2=0
								
					for(i=0;i<ctrlArrValues2.length;i++)
					{
						tempCtrlValStr1=ctrlArrValues[i].value
						tempCtrlValStr1=tempCtrlValStr1.trim()
						tempCtrlVal1=tempCtrlValStr1
						tempCtrlVal1=parseInt(tempCtrlVal1)
						if(tempCtrlVal1=="" || isNaN(tempCtrlVal1))
						tempCtrlVal1=parseInt(0)
						
						
						tempCtrlValStr2=ctrlArrValues2[i].value
						tempCtrlValStr2=tempCtrlValStr2.trim()
						tempCtrlVal2=tempCtrlValStr2
						tempCtrlVal2=parseInt(tempCtrlVal2)
						tempCtrlVal2=ctrlArrValues2[i].value
						if(tempCtrlVal2=="" || isNaN(tempCtrlVal2))
						tempCtrlVal2=parseInt(0)
						
						ctrlArrValues[i].value=parseFloat(tempCtrlVal1)+parseFloat(tempCtrlVal2)
					
					}
										
					modeTest=false
					GDelStateArr[len][2]=modeTest
				}
				else if(modeTest==true && mode=="d")
				{
					alert("Record in Edit Mode. Cannot be Deleted.")
					return false
				}
				
		}
/// function fnCharge == refined  function  for  calling  the  above two functions.
/// parameter list
function fnCharge(tbody1,tbody2,Pkeylist,trlno,colStr,CtrlsTbody,excludeStr,mode)
{
	
	if(mode=="a")
	{
		updatemode=""
		updatemode=GetGridState(tbody1)
		
	
		
		if(updatemode==false || typeof(updatemode)=="undefined")
		{
			if (fnValidateRWGrid(tbody1,tbody2,Pkeylist,trlno,mode)==false)
			{	
				
				
				if (fnValidateGridElems(tbody2)) 
				{
					funAdd(tbody1,tbody2,'','');
					
					//fnTotalChargeValues(fnGetMultiColValues(tbody1,tbody2,'3,4,5,6,8,9',2),'TOTAL_PAB','4','A');
					fnTotalChargeValues(fnGetMultiColValues(tbody1,tbody2,colStr,trlno),CtrlsTbody,excludeStr,'A');
				}
				
			}
			else
			{ 
			    alert(" Duplicate Entries not allowed. ")		
			}	
	   }
	   else if(updatemode==true)
	   {
	   
		alert("A row is in Edit Mode.Cannot add a new Row")
	      
	   }				
	}
	if(mode=="e")
	{
	
	  if(fnGetCurrRowNo(tbody1)!=-1 && fnGetCurrRowNo(tbody1)!=parseInt(fnGetNoOfRows(tbody1))-parseInt(1))
	  {
		updatemode=GetGridState(tbody1)
		
      
		 if (updatemode==true)
		 {
		     
		     if(fnValidateRWGrid(tbody1,tbody2,Pkeylist,trlno,mode)==false)
				{	
				  if (fnValidateGridElems(tbody2)) 
					{
						fnDelAddedVals(tbody1,tbody2,excludeStr,fnGetMultiColValues(tbody1,tbody2,colStr,trlno),CtrlsTbody,excludeStr,'e');
						funDel(tbody1,tbody2,trlno,mode)
					}
				}
				else
				{   
					alert ("Duplicate Entries not allowed")		
				}
		}   
		else
		{
		 		fnDelAddedVals(tbody1,tbody2,excludeStr,fnGetMultiColValues(tbody1,tbody2,colStr,trlno),CtrlsTbody,excludeStr,'e');
		 		funDel(tbody1,tbody2,trlno,mode)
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
		if(fnDelAddedVals(tbody1,tbody2,excludeStr,fnGetMultiColValues(tbody1,tbody2,colStr,trlno),CtrlsTbody,excludeStr,'d'))
		{
			 funDel(tbody1,tbody2,trlno,mode)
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
}	


/// function for  filling  combo boxes  with the grid coloumn data  
	
	function fnFillcombo(tbody1,tbody2,colNo,trlNo,formname,combostr)
		{
			var tempStr=new String()
			var tempStr2=new String()
			var len
			var arr1=fnGetColValues(tbody1,tbody2,colNo,trlNo)
			var test=false
			var frmName=formname
			var eval1=eval("document."+frmName)
			var combostr1=new String(combostr)
			var ComboArr=combostr1.split(",")
			for(Counter=0;Counter<ComboArr.length;Counter++)
			{
				eval2=eval("document."+frmName+"."+ComboArr[Counter])
				for(i=0;i<arr1.length;i++)
				{
					test=false
					len=eval2.options.length
					tempStr=arr1[i]
					tempStr=tempStr.trim()
					var tempStr2=new String()
					
					for(j=0;j<len;j++)
					{
						tempStr2=eval2.options[j].value
						tempStr2=tempStr2.trim()
						if(tempStr2==tempStr)
							test=true
				
					}
					if(test==false)
					{
						eval2.options.length=len+parseInt(1)
						eval2.options[len].value=tempStr
						eval2.options[len].text=tempStr
						
					 }
				 
		      	 }
			 }
			
		}



//function to get no of rows  from a  grid
// parameter "Grid_det"

function fnGetNoOfRows(tbody1)
{
	var tb=document.getElementById(tbody1)
	var Counter=0
	for(i=0;i<tb.all.length;i++)
	{	
		if(tb.all(i).type=="radio")
		{
			Counter++
		}
	}
	return Counter
}
	
// function for getting the current row
//

function fnGetCurrRowNo(tbody1)
{
	
	var tb=document.getElementById(tbody1)
	var RowNo=0
	var NoOfRows=fnGetNoOfRows(tbody1)
	var test=false
	for(i=0;i<tb.all.length;i++)
	{	
		if(tb.all(i).type=="radio")
		{
			
			if(tb.all(i).checked==true)
			{
				test=true
				break;	
			}
			
			RowNo++
		}
	}
	 
	if(test==true) 
	{
		return RowNo
	}
	else
	{
		RowNo=-1
		return RowNo
	}
}
	


// to get the key values


function fnGetKeyValue(tbody1,tbody2,colNo,trlNo)
{

 //alert("in key values")
 
 var valueArr=fnGetColValues(tbody1,tbody2,colNo,trlNo)
 //alert(valueArr)
 
 var CurrRow=fnGetCurrRowNo(tbody1)
// alert(	CurrRow)
 var nullStr="null"
 if(CurrRow!=-1)
 {
	return valueArr[parseInt(CurrRow)]		
 }
 else
 {
   return nullStr
 }
}

// to get  only grid values  as array
function fnGetGridValues(tbody,colNostr)
{

 var colstr=new String(colNostr)	
 var colArray= colstr.split(",") 
 var colLength=colArray.length
 var j=0
 var count
 var tbody1=document.getElementById(tbody)
 
 
 var tempstr= new String()
 
			
 var trNodeList=tbody1.getElementsByTagName("TR")
 var noTRL=parseInt(trNodeList.length)-parseInt(fnGetNoOfRows(tbody))
 
 var trNodeLength
 var newOptValues=new Array()
 var tt
	 
 trNodeLength=trNodeList.length
 newOptValues.length=trNodeList.length-noTRL-1			
			
	for (count=noTRL ;count<trNodeLength-1;count++)
	{
		tt=trNodeList(parseInt(count))
		s=tt.getElementsByTagName("TD") 
				
		newOptValues[count-noTRL]=new Array()
		for(x=0;x<colLength;x++)
		{  
			 var colArrVal=parseInt(colArray[x])
		     temp=s(colArrVal-1)
			 tempstr=temp.childNodes(0).nodeValue
			 if(tempstr.length>1)
			 tempstr=tempstr.trim()	
			 
		     newOptValues[count-noTRL][x]=tempstr
		}// end   of for
	}
	return newOptValues
}

// to set a  row

function  fnSetRow(tbody1,rowNo)
{
	
	Tbody=document.getElementById(tbody1)
	
	var Counter=0
	for(i=0;i<Tbody.all.length;i++)
	 {	
			
			if(Tbody.all(i).type=="radio" )
			{
				if(Counter==parseInt(rowNo))
				{
					
					Tbody.all(i).checked=true
					break;
				}
				
				Counter++
			}
	 }
 }

/// function fnGrid

function fnGrid(tbody1,tbody2,Pkeylist,trlno,mode)
{
	
 var test=false
	if(mode=="a")
	{
		updatemode=""
		updatemode=GetGridState(tbody1)
		
		if(updatemode==false || typeof(updatemode)=="undefined")
		{ 
			if(Pkeylist=="")
			{
				test=false
			}
			else if(Pkeylist!="")
			{
				test=fnValidateRWGrid(tbody1,tbody2,Pkeylist,trlno,mode)
			}
		
			if (test==false)
			{	
				if (fnValidateGridElems(tbody2)) 
				{
					funAdd(tbody1,tbody2,'','');
					//return "A"
					
				}
			}
			else
			{ 
			    alert("Duplicate Entries not allowed")		
			}	
	   }
	   else if(updatemode==true)
	   {
	   
		alert("A row is in Edit Mode.Cannot add a new Row")
	      
	   }				
	}
	if(mode=="e")
	{
	 
	  if(fnGetCurrRowNo(tbody1)!=-1 && fnGetCurrRowNo(tbody1)!=parseInt(fnGetNoOfRows(tbody1))-parseInt(1))
	  {
		updatemode=GetGridState(tbody1)
		  
      
		 if(updatemode==true)
		 {
				if(Pkeylist=="")
			{
				test=false
			}
			else if(Pkeylist!="")
			{
				test=fnValidateRWGrid(tbody1,tbody2,Pkeylist,trlno,mode)
			}
			if(test==false)
				{	
				  if(fnValidateGridElems(tbody2)) 
					{
						funDel(tbody1,tbody2,trlno,mode)
					}
				}
				else
				{   
					alert (" Duplicate Entries not allowed ")		
				}
		 }   
		 else
		 {
		  	funDel(tbody1,tbody2,trlno,mode)
		  	updatemode=GetGridState(tbody1)	 
		 }
	 }
	 else
	 {
		if(fnGetCurrRowNo(tbody1)==parseInt(fnGetNoOfRows(tbody1))-parseInt(1))
		{
			alert("Default Row Cannot be Edited")
			return
		}
		alert("Plese select  a row to Edit")
	 }
   }
	
	if(mode=="d")
	{
       	
	 if(fnGetCurrRowNo(tbody1)!=-1 && fnGetCurrRowNo(tbody1)!=parseInt(fnGetNoOfRows(tbody1))-parseInt(1))
	 {	
	 	updatemode=GetGridState(tbody1)
		if(updatemode==false || typeof(updatemode)=="undefined")
		{
			 funDel(tbody1,tbody2,trlno,mode)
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
		alert("Please Select a Row to Delete")
	 }
	}
	
}	

// function fnGrid1
// similler to fnGrid  but returns true
//

function fnGrid1(tbody1,tbody2,Pkeylist,trlno,mode)
{
	
 
	if(mode=="a")
	{
		updatemode=""
		updatemode=GetGridState(tbody1)
		
		if(updatemode==false || typeof(updatemode)=="undefined")
		{
			if(Pkeylist=="")
			{
				test=false
			}
			else if(Pkeylist!="")
			{
				test=fnValidateRWGrid(tbody1,tbody2,Pkeylist,trlno,mode)
			}
			if(test==false)
			{	
				if (fnValidateGridElems(tbody2)) 
				{
					funAdd(tbody1,tbody2,'','');
					return true
					
				}
			}
			else
			{ 
			    alert(" Duplicate Entries not allowed ")		
			}	
	   }
	   else if(updatemode==true)
	   {
	   
		alert("A row is in Edit Mode.Cannot add a new Row")
	      
	   }				
	}
	if(mode=="e")
	{
	 
	  if(fnGetCurrRowNo(tbody1)!=-1 && fnGetCurrRowNo(tbody1)!=parseInt(fnGetNoOfRows(tbody1))-parseInt(1))
	  {
		updatemode=GetGridState(tbody1)
		 // alert(tbody1 + updatemode)
      
		 if(updatemode==true)
		 {
			
			if(Pkeylist=="")
			{
				test=false
			}
			else if(Pkeylist!="")
			{
				test=fnValidateRWGrid(tbody1,tbody2,Pkeylist,trlno,mode)
			}
			if(test==false)
			{	
			  if(fnValidateGridElems(tbody2)) 
				{
					funDel(tbody1,tbody2,trlno,mode)
				}
			}
			else
			{   
				alert (" Duplicate Entries not allowed ")		
			}
		 }   
		 else
		 {
		  		  
      
		  		funDel(tbody1,tbody2,trlno,mode)
		  		updatemode=GetGridState(tbody1)
				 /* alert(tbody1 + updatemode)*/
		 }
	 }
	 else
	 {
		if(fnGetCurrRowNo(tbody1)==parseInt(fnGetNoOfRows(tbody1))-parseInt(1))
		{
			alert("Default Row Cannot be Edited")
			return
		}
		alert("Plese select  a row to Edit")
	 }
   }
	
	if(mode=="d")
	{
       	
	 if(fnGetCurrRowNo(tbody1)!=-1 && fnGetCurrRowNo(tbody1)!=parseInt(fnGetNoOfRows(tbody1))-parseInt(1))
	 {	
	 	updatemode=GetGridState(tbody1)
		if(updatemode==false || typeof(updatemode)=="undefined")
		{
			 funDel(tbody1,tbody2,trlno,mode)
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
		alert("Please Select a Row to Delete")
	 }
	}
	
}	

function fnCheck(compStr1,keyValue1,compCol1)
{
	
	 var compStr=new String()
	 compStr=compStr1
	 var compArr=new Array()
	 compArr=compStr.split("|")
	 var tbodyHnd
	 var multiArr=new Array()
	 var colStr1
	 var tempStr=new String()
	 var tempStr2=new String()
	 var Key=new String()
	 var gridvalStr=new String()
	 var gridvalArr=new Array()
	 var test=true
	 
	 Key=keyValue1
	 Key=Key.trim()
	 for(i=0;i<compArr.length;i++)
	 {	
		
		gridvalStr=compArr[i]
		gridvalArr=gridvalStr.split("-")
		
		colStr1=compCol1+","+gridvalArr[1]
		//alert(gridvalArr[0]+colStr1)
		multiArr=fnGetGridValues(gridvalArr[0],colStr1)
		
		for(j=0;j<multiArr.length;j++)
		{
			tempStr=multiArr[j][0]
			tempStr.trim()
			if(tempStr==Key)
			{
				for(k=1;k<multiArr[j].length;k++)
				{
					tempStr=multiArr[j][k]
					if(tempStr.length>0)
					tempStr=tempStr.trim()
					if(tempStr!="")
					{	
						test=false
						return test
					}
				}	
			}
		}
	 }
	return test
}


function fnDelChargeRows(KeyValue,Tbody1,Tbody2,excludeStr2,multiColArr,CtrlsTbody,excludeStr,mode)
{
  
  var i
 var GridState=GetGridState(Tbody1)
 Tbody=document.getElementById(Tbody1)
 
 var ArrVals=fnGetGridValues(Tbody1,2)
 var key =new String(KeyValue)
  key=key.trim()
 var tempStr=new String()
 i=0
 for(i=0;i<ArrVals.length;i++)
 {
	
  tempStr=ArrVals[i][0]
  tempStr=tempStr.trim()
 // alert(tempStr+"=="+key)
  if(tempStr==key)
  {
	//alert(tempStr+"=="+key)
	//ind=i
	break
  }	
 }
 var Counter=0
 //alert ("i"+i)
 CurrentRow=parseInt(i,10)-1
 if(GridState !=true)
 {
	 /*for(i=0;i<Tbody.all.length;i++)
	 {	
			if(Tbody.all(i).type=="radio" )
			{
				if(Counter==parseInt(CurrentRow))
				{
					Tbody.all(i).checked=true
					break;
				}
				Counter++
			}
	 }*/
	
	fnSetRow(Tbody1,i)
	fnDelAddedVals(Tbody1,Tbody2,excludeStr2,multiColArr,CtrlsTbody,excludeStr,mode)
	funDel(Tbody1,Tbody2,2,'d')
 }
 else
 {
	alert("Record in edit mode.Cannot delete")
 }


}


function fnDelChildRows(tbodyList1,keyValue,coloumn)
{

	var tbodystr=new String(tbodyList1)
	var tbodyList=new Array()
	var editTest=false
	
	var arrETbodyList=new Array()
	var len
	tbodyList=tbodystr.split(",")
	len=tbodyList.length
	//alert("len:="+len)
	for(k=0;k<tbodyList.length;k++)
	{
		if(GetGridState(tbodyList[k])==true)
		{
			arrETbodyList[k]=new Array()
			arrETbodyList[k][0]=GetGridState(tbodyList[k])
			arrETbodyList[k][0]=tbodyList[k]
			editTest==true
		}
	}
	
	
	if(editTest==false) // If  all the childs are not  in edit mode
	{
		
	
		for(z=0;z<len;z++)
		{
			
			var tempstr=new String()
			var test=false
			
			var conDStr=new String(tbodyList[z])
			var conDArr=new Array()
			
			conDArr=conDStr.split("-")
			
			if(conDArr[1]=="e")
			{
				var eraseStr=new String(conDArr[2])
				var eraseArr=eraseStr.split("/")
				var conString=""
				var L=0
				
				for(L=0;L<eraseArr.length;L++)
				{
					if(eraseArr.length>1 && L<=eraseArr.length-2)
					{
					  conString=conString+"t=="+eraseArr[L] +" || "
					}
					else
					{
					 conString=conString+"t=="+eraseArr[L]
					}
				}
				
			}	
								
			
			var arrVals=fnGetGridValues(conDArr[0],coloumn)
			//alert(arrVals.length)
			for(j=0;j<arrVals.length;j++)
			{
				tempstr=keyValue
				tempstr=tempstr.trim()
				for(x=0;x<arrVals[j].length;x++)
				{
					if(arrVals[j][x]==tempstr)
					{
						test=true
						break	
					}
				}
				if(test==true)
				break;
			 
			 }
		 
			 if(test==true)
			 {
				var tbody12=document.getElementById(conDArr[0])
				var trNodeList=tbody12.getElementsByTagName("TR")
				var noTRL=parseInt(trNodeList.length)-parseInt(fnGetNoOfRows(conDArr[0]))	
				var num=parseInt(noTRL)+parseInt(j)//+parseInt(1)
				var curRow=trNodeList(num)
			
				if(conDArr[1]=="r")
				{
					if(j>=0)// remove row
					{
						 tbody12.removeChild(curRow)
					}
					else //erase values
					{
						s=curRow.getElementsByTagName("TD")
						for(d=1;d<s.length;d++)
						{
						   s(d).childNodes(0).nodeValue=" "
						}
					}
			
				}
				if(conDArr[1]=="e")
				{
					var eval1
					s=curRow.getElementsByTagName("TD")
					for(t=1;t<s.length;t++)
					{
					   eval1=eval(conString)	
					   
					   if(eval1==true)
					   s(t).childNodes(0).nodeValue=" "
					}
				}
			}//test ends here	
		 		 	
		}//For ends here
		return true
	}
	else
	{
		alert("One of the Grid is in  edit mode.Please Update it.")
		
			
		return false
	}
}


//function fnpopcombo
function fnPopCombo(tbody1,tbodyCtrls1,coloumnNo,tTrNo1,frmName,CtrlList,mode)
		{	
			var PotsTypeArray= new Array();	
			var strCtrl=new String(CtrlList)
			var tempstr=new String()
			var ctrlArr=new Array()
			var k=0
			var t=0
			var i=0
			var test=false
			var tstr1=new String()
			
			ctrlArr=strCtrl.split(",")
			PotsTypeArray=fnGetColValues(tbody1,tbodyCtrls1,coloumnNo,tTrNo1)
			//alert(PotsTypeArray)
			for(i=0;i<ctrlArr.length;i++)
			{	
				elem=eval("document."+frmName+"."+ctrlArr[i])
				//elem.options.length=PotsTypeArray.length
				if(mode=="A")
				{
						for(j=PotsTypeArray.length-1;j<PotsTypeArray.length;j++)
						{
							tempstr=PotsTypeArray[j]
							tempstr=tempstr.trim()
							
							for(k=0;k<elem.options.length;k++)
							{	
								//alert(elem.options[k].value+"=="+tempstr)
								tstr1=elem.options[k].value
								tstr1=tstr1.trim()
								if(tstr1==tempstr)
								{
									 test=true
									 break
								}	
								else
								{
								   test=false
								}
							}
							if(test==false)
							{
								elem.options.length=elem.options.length+1
								elem.options[elem.options.length-1].value=tempstr
								elem.options[elem.options.length-1].text=tempstr
							}
						}
				}
				else if(mode=="d")
				{
						var k=0
						var j=0
						var OptStr= new String()
						//for(j=0;j<PotsTypeArray.length;j++)
						//{
							//tempstr=PotsTypeArray[j]
							tempstr=fnGetKeyValue(tbody1,tbodyCtrls1,coloumnNo,tTrNo1)
							tempstr=tempstr.trim()
							for(k=0;k<elem.options.length;k++)
							{
								
								OptStr=elem.options[k].value
								OptStr=OptStr.trim()
								
								if(OptStr==tempstr)
								{	
									test=true
									break
								}	
								else
								{
									test=false
								}
							}
							if(test==true)
							{
								 Arr1=new Array()
								 Arr2=new Array()
							
								 for(i=0;i<k;i++)
								 {
								  Arr1[i]=elem.options[i].value
								  Arr2[i]=elem.options[i].text
								 }
								 
								 for(i=parseInt(k,10)+parseInt(1,10);i<elem.options.length;i++)
								 {	
								  Arr1[i-1]=elem.options[i].value
								  Arr2[i-1]=elem.options[i].text
								  
								 }
								elem.options.length=Arr1.length
								for(i=0;i<Arr1.length;i++)
								{	
									elem.options[i].value=Arr1[i]
									elem.options[i].text=Arr2[i]
								}
								break;											
							//}					
						}
				}
			}
		}
		
//fnEditServ('SERV_POTS_DET','SERV_POTS_ENT',
//'SPEC_REQ_DET-u-2/3,PIL_NUM_DET-u-2,VANITY_DET-u-2,DNRANGE_DET-u-2/3,sixteen_det-u-',2,2,'2',document.Wireline.cmbgamServPType,'DNRANGE_DET-3,4',2,2,'DNRange  is Assigned for this Type.Hence Cannot edit the row');
function fnEditServ(tbody1,tbody2,ChildList,trlno,coloumn,Pkeylist,srctxtCtrlObj,compStr,compCol,repCol,msg)
{
 
 if(fnGetCurrRowNo(tbody1)!=-1 && fnGetCurrRowNo(tbody1)!=parseInt(fnGetNoOfRows(tbody1))-parseInt(1))
 {
		var updateMode=GetGridState(tbody1)
		var childListStr=new String()
		var childArrList=new Array()
		childListStr=ChildList
		childArrList=childListStr.split(",")
 
		if(updateMode==false || typeof(updateMode)=="undefined")
		{
			initialStr=fnGetKeyValue(tbody1,tbody2,coloumn,trlno)
			initialStr.trim()
			if(srctxtCtrlObj!="" && compStr!="" && compCol!="")
			{
				if(fnCheck(compStr,initialStr,compCol))
				{	
					fnGrid(tbody1,tbody2,Pkeylist,trlno,'e')
					//return true	
				}
				else
				{
		           //""DNRange  is Assigned for this Type.Hence Cannot edit the row""		
					alert(msg)
					//return false
				}
			}
			else
			{
				fnGrid(tbody1,tbody2,Pkeylist,trlno,'e')
				//return true
			}
		}
		if(updateMode==true)
		{
			 updatedStr=srctxtCtrlObj.value
			 updatedStr=updatedStr.trim()
			 childListStr=""
			 
			 for(i=0;i<childArrList.length;i++)
			 {	
				if(i<childArrList.length-1)
				{
				 childListStr=childListStr+childArrList[i]+"-"+updatedStr+"-"+repCol+","
				}
				else
				{
				 childListStr=childListStr+childArrList[i]+"-"+updatedStr+"-"+repCol
				}
			 }
			 if(fnDelChildRows1(childListStr,initialStr,coloumn))
			 {
				fnGrid(tbody1,tbody2,Pkeylist,trlno,'e')
				return true
			 }
			else
			{
				//return false
			}	
	}//End of updateMode==true
 }
 else
 {
	if(fnGetCurrRowNo(tbody1)==parseInt(fnGetNoOfRows(tbody1))-parseInt(1))
		{
			alert("Default Row Cannot be Edited")
			//return false
		}
		alert("Please Select  row to Edit")
		//return false
 }
	
}

// Specific for fnDelServ//
function fnTestRows(tbodyList1,delimiter)
{
	var GridStr=new String()
		GridStr=tbodyList1
	var	GridList=new Array()
		GridList=GridStr.split(",")
	var tempGname=new String()	
	var tempGArr= new Array()	
	var Gtest=false
		if(GridList.length>parseInt(0,10))
		{
			for(Glen=0;Glen<GridList.length;Glen++)
			{
				tempGname=GridList[Glen]
				tempGArr=tempGname.split(delimiter)
				if(parseInt(fnGetNoOfRows(tempGArr[0]),10)>parseInt(1,10))
				{
					 Gtest=true	
					 break
				}
			}
		}
return Gtest
}



//fnDelServ('SERV_POTS_DET','SERV_POTS_ENT','chrg_pots_det','chrg_pots_ent','2',
//'SPEC_REQ_DET-e-2/3,PIL_NUM_DET-e-2,VANITY_DET-e-2,DNRANGE_DET-e-2/3,sixteen_det-r-',
//fnGetKeyValue('SERV_POTS_DET','SERV_POTS_ENT',2,2),2,'DNRANGE_DET-3/4',2,'DNRange  is Assigned for this Type.You Cannot delete this row')

function fnDelServ(tbody1,tbody2,tbodyChrg1,tbodyChrg2,trlno,tbodyList1,keyValue,coloumn,compStr,compCol,msg,formName,CtrlName)
{
	if(fnGetCurrRowNo(tbody1)!=-1 && fnGetCurrRowNo(tbody1)!=parseInt(fnGetNoOfRows(tbody1))-parseInt(1))
	{	updatemode=GetGridState(tbody1)
		var rowNo=fnGetCurrRowNo(tbody1)
		if(updatemode==false || typeof(updatemode)=="undefined")
		{
			var initialStr=new String()
			initialStr=keyValue
			initialStr=initialStr.trim()
			var test1
			if(compStr=="" && compCol=="" && msg=="")
			{
				 test1=true
			}
			else
			{
				test1=fnCheck(compStr,initialStr,compCol)
			}
			if(test1)
			{
				var testConfirm
				tbodyList1=tbodyList1+","+tbodyChrg1
				 if(fnTestRows(tbodyList1,"-"))
				 {
					testConfirm=confirm("Deleting a row  will delete all corresponding rows form other tables."+"\n\t\t"+"Do you  wish to Proceed.?")
				 }
				 else
				 {
					testConfirm=true
				 }
				 if(testConfirm)
				 {
					if(fnDelChildRows(tbodyList1,keyValue,coloumn))
					 {
						fnDelChargeRows(fnGetKeyValue(tbody1,tbody2,2,2),tbodyChrg1,tbodyChrg2,'4',fnGetMultiColValues(tbodyChrg1,tbodyChrg2,'3,4,5,6,8,9',2),'TOTAL_PAB','4','d');
						fnSetRow(tbody1,rowNo)
						//fnPopCombo('SERV_POTS_DET','SERV_POTS_ENT',2,2,'Wireline','cmbgamChrgPotsType','d');
						fnPopCombo(tbody1,tbody2,2,2,formName,CtrlName,'d');
						funDel(tbody1,tbody2,trlno,'d')
					 }
				 }
			}
			else
			{
				alert(msg)
			}
		}
		else
		{
			alert("A row is  being  edited. Cannot delete a row ")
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



function fnRadArrDisable(radioName,formName)
{
	var elem=eval("document."+formName+"."+radioName)
	for(RadLen=0;RadLen<elem.length;RadLen++)
	{
		if(elem[RadLen].checked==true)
		{
		}
		else
		{
			elem[RadLen].disabled=true
		}
	}
}


function fnDelChildRows1(tbodyList1,keyValue,coloumn)
{

	var tbodystr=new String(tbodyList1)
	var tbodyList=new Array()
	var editTest=false
	var arrETbodyList=new Array()
	var len
	tbodyList=tbodystr.split(",")
	len=tbodyList.length
	for(k=0;k<tbodyList.length;k++)
	{
		if(GetGridState(tbodyList[k])==true)
		{
			arrETbodyList[k]=new Array()
			arrETbodyList[k][0]=GetGridState(tbodyList[k])
			arrETbodyList[k][0]=tbodyList[k]
			editTest==true
		}
	}
	if(editTest==false) // If  all the childs are not  in edit mode
	{
		for(z=0;z<len;z++)
		{
			var tempstr=new String()
			var test=false
			var conDStr=new String(tbodyList[z])
			var conDArr=new Array()
			conDArr=conDStr.split("-")
			if(conDArr[1]=="e" || conDArr[1]=="u")
			{
				var eraseStr=new String(conDArr[2])
				var eraseArr=eraseStr.split("/")
				var conString=""
				var L=0
				for(L=0;L<eraseArr.length;L++)
				{
					if(eraseArr.length>1 && L<=eraseArr.length-2)
					{
					  conString=conString+"t=="+eraseArr[L] +" || "
					}
					else
					{
					 conString=conString+"t=="+eraseArr[L]
					}
				}
			}
			var arrVals=fnGetGridValues(conDArr[0],coloumn)
			for(j=0;j<arrVals.length;j++)
			{
				tempstr=keyValue
				tempstr=tempstr.trim()
				for(x=0;x<arrVals[j].length;x++)
				{
					if(arrVals[j][x]==tempstr)
					{
						test=true
						break	
					}
				}
				if(test==true)
				break;
			 }
			 if(test==true)
			 {
				var tbody12=document.getElementById(conDArr[0])
				var trNodeList=tbody12.getElementsByTagName("TR")
				var noTRL=parseInt(trNodeList.length)-parseInt(fnGetNoOfRows(conDArr[0]))	
				var num=parseInt(noTRL)+parseInt(j)//+parseInt(1)
				var curRow=trNodeList(num)
			
				if(conDArr[1]=="r")
				{
					if(j>=0)// remove row
					{
						 tbody12.removeChild(curRow)
					}
					else //erase values
					{
						s=curRow.getElementsByTagName("TD")
						for(d=1;d<s.length;d++)
						{
						   s(d).childNodes(0).nodeValue=" "
						}
					}
				}
				if(conDArr[1]=="e")
				{
					
					var eval1
					var compStr = new String()
					s=curRow.getElementsByTagName("TD")
					for(t=1;t<s.length;t++)
					{
					   eval1=eval(conString)	
					   if(eval1==true)
					     s(t).childNodes(0).nodeValue=" "
					}
				}
				if(conDArr[1]=="u")
				 {
					
					var eval1
					var compStr = new String()
					s=curRow.getElementsByTagName("TD")
					var tdNo
					/*if(conDArr.length>4)
					{
						
						alert("conDArr.length"+conDArr.length)
						for(len=3;len<conDArr.length-1;len++)
						{	
							tempstr=conDArr[len]
							tempstr=tempstr.trim()
							if(conDArr[conDArr.length-1]=="y")
							{
								compStr=compStr+"-"+tempstr
							}
							else
							{
								compStr=compStr+tempstr
							}
						}
					 }*/
					
					tdNo=parseInt(conDArr[4])-parseInt(1)
					s(tdNo).childNodes(0).nodeValue=conDArr[3]
				}//end of "u"	
			}// end of test=true		
		}//end of  for
	   return true
	}
	else //edittest==false
	{
		alert("One of the Grid is in  edit mode.Please Update it.")
		return false
	}
}





var newWindow
function fnState(ctrlState,ctrlCity,ctrlPin,formName)
{

	var	screenwidth = 500;
	var screenheight = 175;
	
	var strhref="m_stateCityPin.asp?ctrls="+ctrlState+","+ctrlCity+","+ctrlPin+","+formName
	newWindow=window.open(strhref,"Select","toolbar=no, location=no, directories=no, status=no, menubar=no, scrollbars=yes, resizable=no, " +
		"width=" + screenwidth + ",height=" + screenheight + ",top=200, left=100"); 
		
	if(newWindow != 'undefined')
{
	if(newWindow.closed == false){
	newWindow.focus();
 } 
}

}

function fnDelAll(tbody1,trlno)
{
	var tbody1Hndl=document.getElementById(tbody1)
	var trHndl=tbody1Hndl.getElementsByTagName("TR")
	var rowCont=trHndl.length
	if(rowCont>1)
	{
		for(trlen=trlno;trlen<rowCont-1;trlen++)
		{
			tbody1Hndl.removeChild(trHndl[trlno])	
		}
	}
		
}



function fnRound(Value,Percession)
{
	
	Value=Math.round(Value*Math.pow(10,Percession))
	Value=Value/Math.pow(10,Percession)
	return Value
}


function fnRoundAssign(Value,Percession)
{
	var retRndValue=Value
	retRndValue=Math.round(retRndValue*Math.pow(10,Percession))
	retRndValue=retRndValue/Math.pow(10,Percession)
	var tempStrVal=new String(retRndValue)
		
		if(tempStrVal.indexOf(".")==-1)
		{
			tempStrVal=tempStrVal+".00"
			retRndValue=tempStrVal
		}
		else
		{
			var tempDeci=new String()
			var tempHolder1= new String()
			tempDeci=tempStrVal.split(".")
			tempHolder1=tempDeci[1]
			if(tempHolder1.length<2)
			{
				tempStrVal=tempStrVal+"0"
				retRndValue=tempStrVal
			}
		}
	return	retRndValue 
}

function fnRoundCtrl(Ctrl,Percession)
{
 var ctrlValue=Ctrl.value.trim()
// var tempStrVal= new String()
	if(ctrlValue!="")
	{
		ctrlValue=Math.round(ctrlValue*Math.pow(10,Percession))
		ctrlValue=ctrlValue/Math.pow(10,Percession)
		var tempStrVal=new String(ctrlValue)
		
		if(tempStrVal.indexOf(".")==-1)
		{
			tempStrVal=tempStrVal+".00"
			Ctrl.value=tempStrVal
		}
		else
		{
			
			var tempDeci=new String()
			var tempHolder=new String()
			tempDeci=tempStrVal.split(".")
			tempHolder=tempDeci[1]	
			if(tempHolder.length<2)
			{			
				tempStrVal=tempStrVal+"0"
			}
			Ctrl.value=tempStrVal
		}
	}
}

function fnGetCurRowAsStr(tbody_det,colStr)
{

	tbhndl=document.getElementById(tbody_det)
	
	gridValues= new Array()
	gridValues=fnGetGridValues(tbody_det,colStr)
    var RoWNo=0
    
    RoWNo=fnGetCurrRowNo(tbody_det)
    //fnGetCurrRowNo(tbody1)
    // fnGetNoOfRows(tbody1)
    //if(fnGetCurrRowNo(tbody1)!=-1 && fnGetCurrRowNo(tbody1)!=parseInt(fnGetNoOfRows(tbody1))-parseInt(1))
    //alert(RoWNo)
    if(RoWNo!=-1 && fnGetCurrRowNo('search')!=-1 && fnGetCurrRowNo('search')!=parseInt(fnGetNoOfRows('search'))-parseInt(1))
    {
		 document.frmResReqPros.hdnSelRow.value=RoWNo;
		var retStr=new String()
		var tempStr=new String()
		var fieldLen=0
		for(fieldLen=0;fieldLen<gridValues[RoWNo].length;fieldLen++)
		{
			tempStr=gridValues[RoWNo][fieldLen]
			tempStr=tempStr.trim()
			retStr=retStr+tempStr+"#"
		}
		return retStr
	}
	else
	{
		if( fnGetCurrRowNo('search')==parseInt(fnGetNoOfRows('search'))-parseInt(1))
		{
		alert("Last Row can't be Selected.")
		}
		else
		{
		alert("Please Select a Record")
		}
		return
	}
	//alert(retStr)
	return ""
}
