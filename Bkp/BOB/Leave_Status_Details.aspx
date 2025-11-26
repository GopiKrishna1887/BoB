<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Leave_Status_Details.aspx.cs" Inherits="Leave_Attendance.Leave_Status_Details" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml" >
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


<script language="JavaScript" type="text/JavaScript">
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
//validations 

</script>
</head>
<body>
    <form id="form1" runat="server">
    <div class="sticfooter">
            <p style="margin-right: 10px">
                &copy; 2016 CYIENT, All rights reserved.</p>
        </div>
    <!--Start Main Header-->
        <div class="container fixed">
            <div class="row hcolor">
                <div class="col-lg-3 col-md-4 col-sm-5">
                    Attendance</div>
                <div class="col-lg-9 col-md-8 col-sm-7 text-right" style="font-size: 11pt; margin-top: 4px">
                    <i class="fa fa-user" style="margin-right:4px"></i>  <%= Session["UserName"] %>&nbsp;&nbsp;</div>
            </div>
            <div class="row gcolor">
                <div class="col-md-3 col-xs-6">
                    <img src="images_new/cyient_logo.png" style="margin-top: 5px"></div>
                <div class="col-md-9 col-xs-6" style="font-size: 11pt">
                    <a href="https://mysite.cyient.com/default.aspx">
                        <img src="images_new/Home_icon.png" style="float: right"></a></div>
            </div>
        </div>
        <!--End Main Header-->
         <br /><br /><br /><br /><br />
   
    
    
   
    
    <div>
<TABLE cellSpacing=0 cellPadding=0 width="100%" border=0>
  <TBODY>  
 
  <TR>
    <TD width="100%" valign="top" align="center">
      
        <TABLE cellSpacing=0 cellPadding=0 width="98%" border=0>
          <TBODY>
         
           <tr>
  <td> <!-- Start Header -->
            <div class="panel gcus margin-bottom-10">
                <div class="panel-heading htag">
                    <div class="pagetitle">
                        <i class="fa  fa-arrow-circle-right" style="margin-right:4px"></i>LEAVE /ONDUTY STATUS DETAILS
                    </div>
                </div>
            </div>
            <!-- End Header -->
    </td>
  </tr>
          <TR>
            <TD align="center" > 
            <TABLE width="100%" cellspacing="0" cellpadding="0" class="mtt">
            <TBODY>
              <CENTER>
              
               
                
                 <TR align="center">
                  <TD ID="tdEmpDtls" runat="server" colSpan=2><table width="100%"  border="0" cellpadding="2" cellspacing="1" class="table-bordered">
                    <tr>
                      <th style="padding:5px"><strong>Associate Id </strong></th>
                      <th style="padding:5px"><strong>Designation</strong></th>
                      <th style="padding:5px"><strong>Function / Vertical </strong></th>
                      <th style="padding:5px"><strong>Department</strong></th>
                    </tr>
                    <tr>
                      <td style="padding:5px"><asp:Label ID="lblAssocId" runat="server"></asp:Label></td>
                      <td style="padding:5px"><asp:Label ID="lblDesig" runat="server"></asp:Label></td>
                      <td style="padding:5px"><asp:Label ID="lblFunc" runat="server"></asp:Label></td>
                      <td style="padding:5px"><asp:Label ID="lblDept" runat="server"></asp:Label> </td>
                    </tr>
                  </table></TD>
                </TR>
               
               
                  <tr><td>&nbsp;&nbsp;</td></tr>
                  <TR align="center" valign="middle">
                  <td  style="height: 21px" colspan="2" align="center">
                 <table width="100%"  border="0" cellpadding="2" cellspacing="1" class="table-bordered">
								<tr>
									
                                      <th width="15%" align="left" style="padding:5px;height: 16px"><strong>Type:</strong></th>
                                      <td width="15%" bgcolor="#ffffff" align="left" style="padding:5px;height: 16px"><asp:Label ID="lblLvtype" runat="server"></asp:Label> </td>
                                      <th width="15%" align="left" valign="top" style="padding:5px;height: 16px"><strong>Applied Date:</strong></th>
                                      <td width="18%" bgcolor="#ffffff" align="left" valign="top" style="padding:5px;height: 16px"><asp:Label ID="lblLvapldate" runat="server" ></asp:Label></td>
                                      
                                </tr>
                                    
                                    <tr>
                                      <th width="15%" align="left" valign="top" style="padding:5px;height: 16px"><strong>App./Rej Date:</strong></th>
                                      <td width="15%" bgcolor="#ffffff" align="left" valign="top" style="padding:5px;height: 16px"><asp:Label ID="lblAprejdate" runat="server" ></asp:Label></td>
                                      <th width="15%"  align="left" valign="top" style="padding:5px;height: 16px"><strong>Comments/Remarks:</strong></th>
                                      <td width="18%" bgcolor="#ffffff" align="left" valign="top" style="padding:5px;height: 16px"><asp:Label ID="lblComremrks" runat="server" ></asp:Label></td>
                                    </tr>
                                    </table> 
                                    </td> 
                                  
                </TR>
               
                <tr><td>&nbsp;</td> </tr>
                <TR align="center" valign="top">
                  <TD colSpan=2><table width="100%" border="0" cellpadding="2" cellspacing="1" class="table-bordered" >
                    <tr>
                      <th style="padding:5px;height: 20px"><strong>Sl No</strong></th>
                      <th style="padding:5px;height: 20px"><strong>Leave/On Duty Date</strong></th>
                      <th style="padding:5px;height: 20px"><strong>Status</strong></th>
                      </tr>
                       <asp:Repeater ID="rptLvstsdtl" runat="server" >    
                        <ItemTemplate>
                           <tr>                                                                                       
                                                <td align="center" style="padding:5px;height: 20px"><%#  Container.ItemIndex + 1%></td>
                                                
                                                <td style="padding:5px;height: 20px"><%# DataBinder.Eval(Container.DataItem, "Leave_Date")%></td>
                                                
                                                <td style="padding:5px;height: 20px"><%# DataBinder.Eval(Container.DataItem, "Status")%></td>                                                
                                               
                                                </tr>
                                                </ItemTemplate>
                                                </asp:Repeater>
                                                </table>
                                                
                                                </TD>
                </TR>
                
                <tr> <td align="center" class="newf" height="30px"><strong><font color="green"><asp:Label ID="Label1" Visible="false" runat="server"> </asp:Label></font></strong></td></tr>
                             			 
				 <TR align="center">
                  <TD colSpan=2 height="35px"><asp:Button ID="btnClose" runat="server" CssClass="btn btn-info btn-md" Text="Ok" OnClick="btnClose_Click"/></TD>
                </TR>				 
              </center>
            </TABLE></TD>
        
          <TR>
            <TD valign="top" bgColor=#ffffff>&nbsp;</TD>
          </TR>         
        
    </TD></TR></TBODY></TABLE>    
       
        
    </form>
</body>
</html>

