<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Leave_Onduty_Dtls.aspx.cs" Inherits="Leave_Attendance.Leave_Onduty_Dtls" %>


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
<script language="javascript" type="text/javascript" src="includes/validate_Support.js"></script>
<script language="JavaScript" type="text/JavaScript">

function fnGo()
{
   if(document.getElementById("txtEmpno").value=="")
   {
         alert("Please enter Assoc Id:");
          document.getElementById("txtEmpno").focus();
          return false;  
   
   }
  
   if(emptyCheck(document.getElementById("txtEmpno"))==true)
    {
          alert("Please enter Assoc Id:");
          document.getElementById("txtEmpno").focus();
          return false;
    } 
  if(document.getElementById("txtEmpno").value!="")
  {  
    if(numCheck(document.getElementById("txtEmpno"),"Assoc Id: \nPlease enter numerics only")==false)
      {
         return false;
      }
  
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
   .table-bordered > thead > tr > th, .table-bordered > tbody > tr > th, .table-bordered > tfoot > tr > th, .table-bordered > thead > tr > td, .table-bordered > tbody > tr > td, .table-bordered > tfoot > tr > td {
    border: 1px solid #ddd;
    padding: 5px;
}

   </style>

</head>

<body leftmargin="0" topmargin="0" rightmargin="0" bottommargin="0" onLoad="MM_preloadImages('images/b_home_over.gif','images/b_submit_hover.gif','images/b_cancel_hover.gif','images/b_reset_hover.gif')">

<div class="sticfooter">
            <p style="margin-right: 10px">
                &copy; 2016 CYIENT, All rights reserved.</p>
        </div>
        <div class="container fixed">
            <div class="row hcolor">
                <div class="col-lg-3 col-md-4 col-sm-5">
                    Attendance</div>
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
                        <i class="fa  fa-arrow-circle-right" style="margin-right: 4px"></i>Status Balance Details
                    </div>
                </div>
            </div>
    
    </div>












<TABLE cellSpacing=0 cellPadding=0 width="100%" border=0>
  <TBODY>
  
  <TR>
    <TD width="100%" valign="top">
    <FORM  id="LvstsbalFrm" runat="server">    
     <asp:ScriptManager ID="HrScrip" runat="server"/> 
     <asp:UpdatePanel ID="Updt" runat="server">
     <ContentTemplate >
     <asp:HiddenField ID="hdnRedirect" runat="server" />
        <TABLE cellSpacing=0 cellPadding=0 width="100%" border=0>
          <TBODY>
         
          
          <TR>
            <TD align=center valign="top" bgColor=#ffffff><TABLE width="100%" cellPadding=0 cellSpacing=0 class="mtt" >
              <TBODY>
              <CENTER>
                
               
				        
				
                <TR align="center" valign="top">
                  <TD style="padding-left:15px; padding-right:15px"><table width="100%" border="0" cellpadding="2" cellspacing="1" class="table-bordered" >
                    <tr align="left" >
                      <td><strong>Associate Id:</strong></td>
                      <td bgcolor="#FFFFFF">
                      <div class="input-group">
                                                                                        <asp:TextBox ID="txtEmpno" runat="server" MaxLength="5"  CssClass="form-control"/>
                                                                                     
                                                                                        <span class="input-group-btn">
                                                                                            <asp:Button ID="btnGo" runat="server" Text="Go" CssClass="btn btn-info" OnClick="btnGo_Click"
                                                                                                OnClientClick="StartProgressBar()" />
                                                                                              <asp:LinkButton runat="server" ID="lnkAssList" CssClass="btn btn-warning" OnClick="lnkAssList_Click" >select Associate</asp:LinkButton>
                                                                                        </span>
                                                                                    </div>            
                      
                        
                      </td>
                      <td><strong>Year:</strong></td>
                      <td bgcolor="#FFFFFF"><asp:DropDownList ID="ddlYear" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlYear_SelectedIndexChanged"/>
                        
                      </td>
                      <td><strong>Type:</strong></td>
                      <td bgcolor="#FFFFFF"><asp:DropDownList ID="ddlLvtype" runat="server" CssClass="form-control" AutoPostBack="true"  OnSelectedIndexChanged="ddlLvtype_SelectedIndexChanged"/>
                      </td>
                    </tr>
                  </table></TD>
                </TR>
				           
                
                <TR align="center">
                  <TD>&nbsp;</TD>
                </TR>
				 <TR align="center">
                  <TD ID="tdEmpDtls" runat="server"><table width="98%"  border="0" cellpadding="2" cellspacing="1" class="table-bordered">
                    <tr>
                      <th><strong>Associate Name </strong></th>
                      <th style="text-align:center !important"><strong>Designation</strong></th>
                      <th style="text-align:center !important"><strong>Function / Vertical </strong></th>
                      <th style="text-align:center !important"><strong>Department</strong></th>
                    </tr>
                    <tr align="center" bgcolor="#FFFFFF">
                      <td style="text-align:left !important"><asp:Label ID="lblAssName" runat="server"></asp:Label></td>
                      <td><asp:Label ID="lblDesig" runat="server"></asp:Label></td>
                      <td><asp:Label ID="lblFunc" runat="server"></asp:Label></td>
                      <td><asp:Label ID="lblDept" runat="server"></asp:Label> </td>
                    </tr>
                  </table></TD>
                </TR>
				 <TR align="center">
                  <TD>&nbsp;</TD>
                </TR>
				 <TR align="center">
                  <TD>
                  <table width="98%" border="0" cellpadding="0" cellspacing="0" bgcolor="#ffffff" class="mtt" >
                   <TR >
                  <TD ID="tdLvbal" runat="server" align="center" valign="top" style="height: 38px" >
                                 
                                    
                                              <table border="0" width="100%" cellspacing="1" cellpadding="2" class="table-bordered" >
                                                <tr>
                                                 <th><strong>Type</strong></th>
                                                 <th><strong>Opening Balance</strong></th>
                                                 <th><strong>Eligible</strong></th>
                                                 <th><strong>Availed</strong></th>
                                                 <th><strong>Encashed</strong></th>
                                                 <th><strong>Balance</strong></th>
                                                </tr>                                              
                                             
                                              <asp:Repeater ID="rptLvbal" runat="server" >    
                                               <ItemTemplate>
                                               <tr bgcolor="#FFFFFF">
                                               
                                                                                     
                                               <td align="left"><%# DataBinder.Eval(Container.DataItem, "leave_desc")%></td>
                                               
                                               <td><%# DataBinder.Eval(Container.DataItem, "Open_bal")%></td>
                                               
                                               <td><%# DataBinder.Eval(Container.DataItem, "Eligible")%></td>
                                                
                                                <td><%# DataBinder.Eval(Container.DataItem, "Utilised")%></td>
                                                
                                                <td><%# DataBinder.Eval(Container.DataItem, "Encashed")%></td>
                                                
                                                <td><%# DataBinder.Eval(Container.DataItem, "Leave_bal")%></td>
                                               
                                                </tr>
                                                </ItemTemplate>
                                                </asp:Repeater>
                                                </table>                                                
                                                  </TD>
                                            </TR>
                                            
                                            <tr><td align="center" class="newf" height="30px"><strong><font color="green"><asp:Label ID="lblMsglvbal" Visible="false" runat="server"> </asp:Label></font></strong></td></tr>
                                            
                                            
                                            
                                         </table></TD>
                                         <TR align="center" valign="top">
                  <TD style="height: 16px">&nbsp;</TD>
                </TR>                        
                      </TR>	
                      			
				      <TR >
                  <TD id="tdLvdtl" runat="server" align="center" valign="top" style="height: 38px">                                 
                                    
                                              <table  border="0" width="98%" cellspacing="1" cellpadding="2"  class="table-bordered"  >
                                                <tr >
                                                 <th><strong>Type</strong></th>
                                                 <th><strong>Applied Date</strong></th>
                                                 <th><strong>Starting Date</strong></th>
                                                 <th><strong>Ending Date</strong></th>
                                                 <th><strong>Duration</strong></th>
                                                 <th><strong>Purpose</strong></th>
                                                  <th><strong>Pending with</strong></th>
                                                  <th><strong>App./Rej.Date</strong></th>
                                                  <th><strong>Appr/Rej by & Remarks</strong></th>
                                                  <th><strong>Status</strong></th>
                                                  </tr>                                                                                         
                                             
                                              <asp:Repeater ID="rptLvdtls" runat="server" >    
                                               <ItemTemplate>
                                               <tr bgcolor="#FFFFFF">
                                               
                                               <%-- <td><asp:HyperLink NavigateUrl='<%# "Leave_Status_Details.aspx?refNo=" + DataBinder.Eval(Container.DataItem,"leave_refno")%>'
                                                Text='<%#DataBinder.Eval(Container.DataItem, "leave_code")%>' runat="server" ID="hlnkLeavetype"/> </td> --%>
                                              
                                              <td><%# DataBinder.Eval(Container.DataItem, "leave_code")%></td>
                                               
                                               <td><%# DataBinder.Eval(Container.DataItem, "Created_date")%></td>
                                               
                                               <td><%# DataBinder.Eval(Container.DataItem, "from_date")%></td>
                                               
                                               <td><%# DataBinder.Eval(Container.DataItem, "to_date")%></td>
                                                
                                                <td><%# DataBinder.Eval(Container.DataItem, "duration")%></td>
                                                
                                                <td align="left"><%# DataBinder.Eval(Container.DataItem, "purpose")%></td>
                                                
                                                <td><%# DataBinder.Eval(Container.DataItem, "report_to")%></td>
                                                
                                                <td><%# DataBinder.Eval(Container.DataItem, "sanctioned_date")%></td>                                                
                                               
                                               <td align="left"><%# DataBinder.Eval(Container.DataItem, "Remarkspm")%></td>
                                               
                                               <td><%# DataBinder.Eval(Container.DataItem, "Status")%></td>
                                               
                                                </tr>
                                                </ItemTemplate>
                                                </asp:Repeater>
                                                </table>
                                                <font color="green" size="3"><asp:Label ID="lblMsglvdtl" runat="server"> </asp:Label></font>
                                                  </TD>
                                            </TR>
                                            <TR align="center" valign="top">
                  <TD style="height: 16px">&nbsp;</TD>
                </TR>
                <TR align="center" valign="top">
                  <TD><asp:Button ID="btnOk" runat="server" CssClass="btn btn-info btn-md" Text="Ok" OnClick="btnOk_Click"/></TD>
                </TR>
                <TR align="center" valign="top">
                  <TD style="height: 40px">&nbsp;</TD>
                </TR>   
                 </ContentTemplate>
                 </asp:UpdatePanel> 
		   </FORM></TD> </TR>
  </TBODY>
</TABLE>
</body>
</html>

