<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Leave_Application_Approval.aspx.cs"
    ValidateRequest="false"  Inherits="Leave_Attendance.Leave_Application_Approval" %>


<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="cc1" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <meta http-equiv="X-UA-Compatible" content="IE=Edge" />
    <title>:: Welcome to CYIENT :: </title>
    <meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1" />
    <meta http-equiv="X-UA-Compatible" content="IE=IEVersion" />
    <meta http-equiv="X-UA-Compatible" content="IE=Edge" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <!-- HTML5 Shim and Respond.js IE8 support of HTML5 elements and media queries -->
    <!-- WARNING: Respond.js doesn't work if you view the page via file:// -->
    <!--[if lt IE 9]>
      <script src="https://oss.maxcdn.com/libs/html5shiv/3.7.0/html5shiv.js"></script>
      <script src="https://oss.maxcdn.com/libs/respond.js/1.4.2/respond.min.js"></script>
    <![endif]-->
    <link href="css_new/bootstrap.css" rel="stylesheet" type="text/css" />
    <link href="css_new/app.css" rel="stylesheet" type="text/css" />
    <link href="css_new/custom.css" rel="stylesheet" type="text/css" />
    <link href="css_new/font-awesome.css" rel="stylesheet" type="text/css" />
    <link rel="shortcut icon" href="images_new/favicon.ico" type="image/x-icon; charset=binary" />
    <link rel="icon" href="images_new/favicon.ico" type="image/x-icon; charset=binary" />



<%--<link href="images/style.css" rel="stylesheet" type="text/css" />
    <link href="includes/style.css" type="text/css" rel="stylesheet" />
    <link href="Includes/HRstyle.css" rel="stylesheet" type="text/css" />
    <link href="Includes/Page_Lockout.css" rel="stylesheet" type="text/css" />--%>



    <script src="js_new/jquery-1.10.2.min.js"></script>

    <script src="js_new/bootstrap.min.js"></script>

    <script type="text/javascript">
    if(navigator.appName == "Microsoft Internet Explorer"){
                if(document.documentMode < 9){
                                $('<link rel="stylesheet" type="text/css" href="css_new/ie.css" />').appendTo('head');
                }
    }
   

function StartProgressBar() 
  {
    var myExtender = $find('ProgressBarModalPopupExtender');
    myExtender.show();
    return true;
  }



    </script>
<script language="JavaScript" type="text/JavaScript"> 
<!--
var IsNumLockOn = false;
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

function CheckOne(obj)
    {
        var grid = obj.parentNode.parentNode.parentNode;
        var inputs = grid.getElementsByTagName("input"); 
        for(var i=0;i<inputs.length;i++)
        {
            if (inputs[i].type =="checkbox")
            {
                if(obj.checked && inputs[i] != obj && inputs[i].checked)
                {
                    inputs[i].checked = false;
                }
            }
        }
    }

 
 
 
 

  function Check()
   {
       if(checkBoxselectedornot())
       {
           if(document.getElementById("ddlForwardTo").value == "")
            {
                alert("Please select forwarding authority");
                document.getElementById("ddlForwardTo").focus();
                return false;
            }
            else
            {
              mesgdiv.innerText=''
              mesgdiv.innerHTML  = '<B>'+'Processing please wait...'+'<B>';
              btnDetails.style.visibility="hidden";
              btnForward.style.visibility="hidden"; 
              btnApprove.style.visibility="hidden";
              btnReject.style.visibility="hidden"; 
            }
       }
       else
       {
            return false;
       }
   }
  
function checkBoxselectedornot()
{

       var frm=document.forms['frmLeaveApproval'];
       var flag=false;
       for(var i=0;i<document.forms[0].length;i++)
       {
           if(document.forms[0].elements[i].id.indexOf('chkSel')!=-1)
           {
                 if(document.forms[0].elements[i].checked)
                 {
                      flag=true
                 }  
           }
       } 
      if (flag==true)
      {
        btnApprove.style.visibility="hidden";
        return true
      }
      else
      {
        alert('Please select at least one record.')
        return false
      }

}




//function chkCount(obj)
//  {
//  //alert(obj.checked)
//    if(obj.checked == true)
//       {
//          if(document.getElementById("hdnChkCount").value>=1)
//                {
//                    alert("You cannot select more than one record at a time.");
//                    obj.checked=false;
//                }
//          else
//                {
//                  document.getElementById("hdnChkCount").value = parseInt(document.getElementById("hdnChkCount").value) + 1;
//                }
//       }
//    else
//       {
//          document.getElementById("hdnChkCount").value = parseInt(document.getElementById("hdnChkCount").value) - 1;
//       }
//  }
  
//  
// var TargetBaseControl = null;
//        
//   window.onload = function()
//   {
//      try
//      {
//         //get target base control.
//         TargetBaseControl = 
//           document.getElementById('<%= this.gridLeaveApproval.ClientID %>');
//     
//      }
//      catch(err)
//      {
//         TargetBaseControl = null;
//      }
//   }
        
//   function TestCheckBox()
//   {   
//    
//          
//      if(TargetBaseControl == null) return false;
//      
//      //get target child control.
//      var TargetChildControl = "chkSel";
//            
//      //get all the control of the type INPUT in the base control.
//      var Inputs = TargetBaseControl.getElementsByTagName("input"); 
//      alert(Inputs.length);  
//      for(var n = 0; n < Inputs.length; ++n)
//         if(Inputs[n].type == 'checkbox' && 
//            Inputs[n].id.indexOf(TargetChildControl,0) >= 0 && 
//            Inputs[n].checked)
//          return true;        
//        
//      alert('Your need to select at least one record before you can approve/reject/forward or you can get details of any leave!');

//      return false;
//      
//     
//   }
   
   function IsNumberKey(e)
   {
    var charCode = e.which || e.keyCode;
    if(e.shiftKey == 1)
     return false;
    if ((charCode == 8) || (charCode == 46) || (charCode >= 48 && charCode <= 57))
     return true;
  
     
   return false;
   }
    
//   function FrwdAuthChk()
//   {
//       if(TestCheckBox())
//       {
//            if(document.getElementById("ddlForwardTo").value == "")
//            {
//                alert("Please select forwarding authority");
//                document.getElementById("ddlForwardTo").focus();
//                return false;
//            }
//       }
//       else
//       {
//        return false;
//       }
//      mesgdiv.innerText=''
//      mesgdiv.innerHTML  = '<B>'+'Processing please wait...'+'<B>';
//      btnDetails.style.visibility="hidden";
//      btnForward.style.visibility="hidden"; 
//      btnApprove.style.visibility="hidden";
//      btnReject.style.visibility="hidden"; 
//   }

//   function Check()
//   {
//       if(TestCheckBox())
//       {
//             mesgdiv.innerText=''
//             mesgdiv.innerHTML  = '<B>'+'Processing please wait...'+'<B>';
//             btnDetails.style.visibility="hidden";
//             btnForward.style.visibility="hidden"; 
//             btnApprove.style.visibility="hidden";
//             btnReject.style.visibility="hidden"; 
//       }
//       else
//       {
//            return false;
//       }
//   }


</script>
  <style type="text/css">
   .table-bordered > thead > tr > th, .table-bordered > tbody > tr > th, .table-bordered > tfoot > tr > th, .table-bordered > thead > tr > td, .table-bordered > tbody > tr > td, .table-bordered > tfoot > tr > td {
    border: 1px solid #ddd;
    padding: 5px;
}

   </style>
 
</head>
 
<body leftmargin="0" topmargin="0" rightmargin="0" bottommargin="0">

<div class="sticfooter">
            <p style="margin-right: 10px">
                &copy; 2016 CYIENT, All rights reserved.</p>
        </div>
        <div class="container fixed">
            <div class="row hcolor">
                <div class="col-lg-3 col-md-4 col-sm-5">
                    Leave</div>
                <div class="col-lg-9 col-md-8 col-sm-7 text-right" style="font-size: 11pt; margin-top: 4px">
                    <i class="fa fa-user" style="margin-right: 4px"></i>
                    <%= Session["UserName"] %>
                    &nbsp;&nbsp;</div>
            </div>
            <div class="row gcolor">
                <div class="col-md-3 col-xs-6">
                    <img src="images_new/cyient_logo.png" style="margin-top: 5px"></div>
                <div class="col-md-9 col-xs-6" style="font-size: 11pt">
                    <a href="https://mysite.cyient.com/default.aspx">
                        <img src="images_new/Home_icon.png" style="float: right"></a></div>
            </div>
        </div>  
        <div class="container cus"> 
    <div class="panel gcus margin-bottom-10">
                <div class="panel-heading htag">
                    <div class="pagetitle">
                        <i class="fa  fa-arrow-circle-right" style="margin-right: 4px"></i>Leave Approval
                    </div>
                </div>
            </div>
    
    </div>











<table cellspacing="0" cellpadding="0" width="100%" border="0">
  <tbody>
  
  <tr>
    <td width="100%" valign="top">
    <form id = "frmLeaveApproval" runat="server">
     <asp:ScriptManager ID="ScriptManager1" runat="server" AsyncPostBackTimeout="1200">
                      </asp:ScriptManager>
                      <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                      <ContentTemplate>
    <asp:HiddenField ID="hdnChkCount" runat="server" Value="0" />
    <asp:HiddenField ID="hdnAppliedDate" runat="server" />
    <asp:HiddenField ID = "hdnAttnDept" runat="server" />
    <asp:HiddenField ID = "hdnLoginType" runat="server" />
    <asp:HiddenField ID = "hdnHCateg" runat="server" />
  
        <table cellspacing="0" cellpadding="0" width="100%" border="0">
          <tbody>
         
          
          <tr>
            <td align="center" valign="top" bgcolor="#ffffff"><table width="100%" cellpadding="0" cellspacing="0" class="mtt">
              <tbody>
              <center>
                
               
				        
				
				<tr align="center" valign="top">
                  <td style="padding-bottom:5px"><table width="98%"  border="0" cellspacing="0" cellpadding="0">
                    <tr>
                      <td height="30" align="right">
                      <asp:Button ID = "btnDetails" runat="server" CssClass = "btn btn-info btn-sm" Text = "Details" OnClick="btnDetails_Click" />
                      <asp:Button ID = "btnForward" runat="server" CssClass = "btn btn-info btn-sm" Text = "Forward" OnClick="btnForward_Click" />
                      <asp:Button ID = "btnApprove" runat="server" CssClass = "btn btn-info btn-sm" Text = "Approve" OnClick="btnApprove_Click" />
                      <asp:Button ID = "btnReject" runat="server" CssClass = "btn btn-info btn-sm" Text = "Reject" OnClick="btnReject_Click" />
                   
                      </td>
                    </tr>
                  </table></td>
                </tr>
				
                <tr align="center" valign="top">
                  <td><table width="98%" border="0" cellpadding="2" cellspacing="1" class="table-bordered" >
                    <tr align="left">
                      <th width="15%"><strong>Forward to: </strong></th>
                      <td bgcolor="#FFFFFF"><asp:DropDownList ID = "ddlForwardTo" runat="server" CssClass = "form-control" />
                               </td>
                       <th align="left"><strong>Associate ID:</strong></th>
                       <td align="left" bgcolor="#FFFFFF">
                       <asp:TextBox id ="txtEmpno" runat="server" CssClass="form-control" MaxLength="6"></asp:TextBox>
                         <cc1:FilteredTextBoxExtender ID="FilteredTextBoxExtender2" runat="server" TargetControlID="txtEmpno" FilterType="Numbers">
                         </cc1:FilteredTextBoxExtender>
                       
                       </td> 
                       <th align="left"><strong>Leave Type:</strong></th>
                       <td align="left" bgcolor="#FFFFFF">
                       <asp:DropDownList ID="ddlLeaveType" runat="server" AutoPostBack="true" CssClass = "form-control">
                       <asp:ListItem  Text="Select" Value=""></asp:ListItem>
                       </asp:DropDownList>
                       </td> 
                       <td align="center" bgcolor="#FFFFFF" width="5%"><asp:Button ID="btnGo" runat="Server" Text="Go" CssClass = "btn btn-info btn-sm"  /></td>       
                                         
                    </tr>
                  </table></td>
                </tr>
				
                <tr><td align="center"><font color="red"><div name="mesgdiv" id="mesgdiv"></div></font></td></tr>
                
                <tr align="center" valign="top">
                  <td>&nbsp;</td>
                </tr>
				<tr align="center" valign="top">
                  <td id="tdHide" runat="server"><table width="98%" border="0" cellpadding="2" cellspacing="1" class="table-bordered" >
                    <tr>
                      <th><strong>Select</strong></th>
                      <th><strong>Associate Id</strong></th>
                      <th><strong>Name</strong></th>
                      <th><strong>Type</strong></th>
                      <th><strong>Applied Date</strong></th>
                      <th><strong>Starting Date</strong></th>
                      <th><strong>Ending Date</strong></th>
                      <th><strong>Duration</strong></th>
                      <th><strong>Purpose</strong></th>
                      <th><strong>Deviation</strong></th>
                      <th><strong>Remarks</strong></th>
                      
                    </tr>
                    <tr align="center">
                  <td align="center" colspan="11" bgcolor="#ffffff">
                  <font color ="red" size = "2"><asp:Label ID="lblMesg" runat ="server"> </asp:Label>
                  </font> 
                  </td>
                  </tr>
                </table></td>
                </tr>				        
             <tr align="center">
                  <td>&nbsp;</td>
                </tr>
              
                <tr align="center" valign="top">
                <td>
                <asp:GridView ID="gridLeaveApproval" BorderWidth="0" Width="98%" CellPadding="2" CellSpacing="1"
                   runat="server" AutoGenerateColumns="False"
                   CssClass="table-bordered" OnRowDataBound="gridLeaveApproval_DataBound"
                   AllowPaging = "false" 
                   RowStyle-HorizontalAlign ="left" >
                   <Columns>
                   <asp:TemplateField AccessibleHeaderText="Select" HeaderText="Select" HeaderStyle-HorizontalAlign="center">
                            <ItemStyle  HorizontalAlign="center" BackColor="#ffffff" />
                            <ItemTemplate > 
                                <asp:CheckBox ID = "chkSel" runat="server" onclick ="CheckOne(this)"/>
                            </ItemTemplate>
                           
                       </asp:TemplateField>
                       
                       <asp:TemplateField AccessibleHeaderText="Associate Id" HeaderText="Associate Id" HeaderStyle-HorizontalAlign="center">
                    <ItemStyle  HorizontalAlign="center" BackColor="#ffffff" />
                    <ItemTemplate > 
                   <%-- <asp:HyperLink ID="HypEmpno" runat="server" NavigateUrl='<%# "~/Leave_Onduty_Dtls.aspx" + DataBinder.Eval(Container.DataItem, "Empno")%>' Text='<%# DataBinder.Eval(Container.DataItem, "Empno") %>' ></asp:HyperLink>--%>
                    
                    <asp:HyperLink NavigateUrl='<%# "Leave_Onduty_Dtls.aspx?Empno=" + DataBinder.Eval(Container.DataItem,"Empno") + "&FROMPAGE=CANCEL" %>'
                    Text='<%#DataBinder.Eval(Container.DataItem, "Empno")%>' runat="server" ID="HypEmpno"/>
                    
                    
                    <asp:HiddenField ID = "hdnEmpno" runat="server" Value = '<%# DataBinder.Eval(Container.DataItem, "EMPNO")%>' />
                    <%--<asp:Label ID = "lblEmpno" runat="server" Text='<%# DataBinder.Eval(Container.DataItem, "EMPNO")%>' />--%>
                    </ItemTemplate>
                   </asp:TemplateField>
                   
                    <asp:TemplateField AccessibleHeaderText="Name" HeaderText="Name" HeaderStyle-HorizontalAlign="center">
                    <ItemStyle  HorizontalAlign="left" BackColor="#ffffff" />
                    <ItemTemplate > 
                    <asp:Label ID = "lblName" runat="server" Text='<%# DataBinder.Eval(Container.DataItem, "NAME")%>' />
                    </ItemTemplate>
                   </asp:TemplateField>
                     
                     
                     
                    <asp:TemplateField AccessibleHeaderText="LeaveYear" HeaderText="LeaveYear" HeaderStyle-HorizontalAlign="center" Visible = "false" >
                    <ItemStyle  HorizontalAlign="center" BackColor="#ffffff" />
                    <ItemTemplate > 
                    <asp:Label ID = "lblLeaveYear" runat="server" Text='<%# DataBinder.Eval(Container.DataItem, "LEAVEYEAR")%>' />
                    </ItemTemplate>
                   </asp:TemplateField>
                       
                    <asp:TemplateField AccessibleHeaderText="Refno" HeaderText="Refno" HeaderStyle-HorizontalAlign="center" Visible = "false" >
                    <ItemStyle  HorizontalAlign="center" BackColor="#ffffff" />
                    <ItemTemplate > 
                    <asp:Label ID = "lblRefno" runat="server" Text='<%# DataBinder.Eval(Container.DataItem, "REFNO")%>' />
                    </ItemTemplate>
                   </asp:TemplateField>
                   
                   
                  <asp:TemplateField AccessibleHeaderText="Type" HeaderText="Type" HeaderStyle-HorizontalAlign="center" >
                    <ItemStyle  HorizontalAlign="center" BackColor="#ffffff" />
                    <ItemTemplate > 
                    <asp:Label ID = "lblType" runat="server" Text='<%# DataBinder.Eval(Container.DataItem, "LEAVETYPE")%>' />
                    </ItemTemplate>
                   </asp:TemplateField>
                   
               <asp:TemplateField AccessibleHeaderText="Applied Date" HeaderText="Applied Date" HeaderStyle-HorizontalAlign="center">
                    <ItemStyle  HorizontalAlign="Center" BackColor="#ffffff" />
                    <ItemTemplate > 
                     <asp:Label ID = "lblAppliedDt" runat = "server" Text = '<%# DataBinder.Eval(Container.DataItem, "APPLIEDDATE")%>' />
                    </ItemTemplate>
                   </asp:TemplateField>
                       
               <asp:TemplateField AccessibleHeaderText="Starting Date" HeaderText="Starting Date" HeaderStyle-HorizontalAlign="center">
                    <ItemStyle  HorizontalAlign="Center" BackColor="#ffffff" />
                    <ItemTemplate > 
                     <asp:Label ID = "lblStrtDt" runat = "server" Text = '<%# DataBinder.Eval(Container.DataItem, "STARTINGDATE")%>' />
                     <asp:HiddenField ID = "hdnEligiblity" runat = "server" Value = '<%# DataBinder.Eval(Container.DataItem, "STARTINGDATE")%>' />
                    </ItemTemplate>
                  </asp:TemplateField>
                  
                  <asp:TemplateField AccessibleHeaderText="Ending Date" HeaderText="Ending Date" HeaderStyle-HorizontalAlign="center">
                    <ItemStyle  HorizontalAlign="Center" BackColor="#ffffff" />
                    <ItemTemplate > 
                      <asp:Label ID = "lblEndDt" runat = "server" Text ='<%# DataBinder.Eval(Container.DataItem, "ENDINGDATE")%>' />
                    </ItemTemplate>
                  </asp:TemplateField>
                  
                   <asp:TemplateField AccessibleHeaderText="Duration" HeaderText="Duration" HeaderStyle-HorizontalAlign="center" >
                    <ItemStyle  HorizontalAlign="Center" BackColor="#ffffff" />
                    <ItemTemplate > 
                     <asp:Label ID = "lblDuration" runat = "server" Text = '<%# DataBinder.Eval(Container.DataItem, "DURATION")%>' />
                    </ItemTemplate>
                  </asp:TemplateField>
                  
                   <asp:TemplateField AccessibleHeaderText="Purpose" HeaderText="Purpose" HeaderStyle-HorizontalAlign="center" >
                    <ItemStyle  HorizontalAlign="Left" BackColor="#ffffff" />
                    <ItemTemplate > 
                        <%# DataBinder.Eval(Container.DataItem, "PURPOSE")%>
                    </ItemTemplate>
                  </asp:TemplateField>
                 
                    <asp:TemplateField AccessibleHeaderText="Deviation" HeaderText="Deviation" HeaderStyle-HorizontalAlign="center">
                    <ItemStyle  HorizontalAlign="Left" BackColor="#ffffff" />
                    <ItemTemplate > 
                        <%# DataBinder.Eval(Container.DataItem, "DEVIATION")%>
                    </ItemTemplate>
                  </asp:TemplateField>
                  
                  <asp:TemplateField AccessibleHeaderText="Remarks" HeaderText="Remarks" ItemStyle-Width="8%" HeaderStyle-HorizontalAlign="center" >
                    <ItemStyle  HorizontalAlign="Left" BackColor="#ffffff" />
                    <ItemTemplate > 
                        <asp:TextBox ID = "txtRemarks" runat="server" CssClass="form-control" MaxLength="500" TextMode="MultiLine" Width="292" Height="35" />
                        <cc1:FilteredTextBoxExtender ID="FilteredTextBoxExtender1" runat="server"  FilterMode="InvalidChars" InvalidChars="<>`~!@#$%^&*-_=+|{}[]" TargetControlID="txtRemarks">
                        </cc1:FilteredTextBoxExtender>
                       <%-- <cc1:MaskedEditExtender ID="MaskedEditExtender1" runat="server" Mask="?{500}" TargetControlID="txtRemarks" PromptCharacter="" />--%>
                    </ItemTemplate>
                  </asp:TemplateField>
                  
                
                         
                    </Columns>
                   </asp:GridView>
                   </td>
                   </tr>
				<tr align="center">
                  <td id="tdDtls" runat="server"><table width="95%" border="0" cellspacing="1" class="newf">
                                      <tr>
                                        <td width="100%" colspan="4">&nbsp;</td>
                                      </tr>
                                      
                                      <tr align="left">
                                        <td width="100%" colspan="4"></td>
                                          <caption>
                                              <font color="##FF00FF"><b>[P]</b>-Pending</font> &nbsp;&nbsp; <span style="color: #ff0000">[C]-Cancelled</span></caption>
                                      </tr>
                                      
                                      <tr align="left">
										<td width="20%"><b>N</b>-Annual Leave</td>
                                        <td width="20%"><b>P</b>-Privilege Leave</td>
                                        <td width="20%"><b>C</b>-Casual Leave</td>
                                        <td width="40%"><b>E</b>-Education Leave</td>                                        
                                      </tr>
                                      <tr align="left">
										<td width="20%"><b>F</b>-Compensatory Leave</td>
                                        <td width="20%"><b>S</b>-Special Sick Leave</td>
                                        <td width="20%"><b>M</b>-Maternity Leave</td>
                                        <td width="40%"><b>I</b>-ESI</td>                                        
                                      </tr>
                                      <tr align="left">
										<td width="20%"><b>O</b>-Loss of Pay</td>
                                        <td width="20%"><b>D</b>-On Duty</td>
                                        <td width="20%"><b>T</b>-On Site</td>                                        
                                        <td width="40%"><b>H</b>-Compensatory Weekly Off</td> 
                                      </tr>
                                      <tr align="left">
										<td width="20%"><b>G</b>-Miscarriage Leave</td>
                                        <td width="20%"></td>
                                        <td width="20%"></td>                                        
                                        <td width="40%"></td> 
                                      </tr>
                                      
                                      <tr>
                                        <td width="100%" colspan="4">&nbsp;</td>
                                      </tr>
                        </table></td>
                </tr>
               
            </table></td>
          </tr>
          <tr>
            <td valign="top" bgcolor="#ffffff">&nbsp;</td>
          </tr>
          
        </table>
        </ContentTemplate>
        </asp:UpdatePanel>
    </form></td>
  </tr>
  </tbody>
</table>
</body>
</html>
