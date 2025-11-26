<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Super_Annuation.aspx.cs" Inherits="Leave_Attendance.Super_Annuation" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head>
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
<script language="JavaScript" src="includes/Validate_support.js" type="text/JavaScript"></script>

<title>Untitled Document</title>
<script language="JavaScript" type="text/JavaScript">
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
function OnCheck()
{

 if(numCheck((document.getElementById("txtEmpno")),'Numerics Only'))
                     {
                    
                     }
 /*if (document.getElementById("txtEmpno").value != "")
			      {
			      
					var struid  = document.getElementById("txtEmpno").value ;
				
					document.frmPFDetails.action ="PFDetails.aspx?UsrId="+struid ;
					
					document.frmPFDetails.submit();
					return false
				  }*/

}

function onGo()
{


    if(document.getElementById("txtEmpno").value =='')
    {
    alert("Please Enter the Associate Id");
    document.getElementById("txtEmpno").focus();
    return false;
    }
    
   
    
                     

}


//-->
</script>

</head>

<body leftmargin="0" topmargin="0" rightmargin="0" bottommargin="0" onLoad="MM_preloadImages('images/b_home_over.gif','images/b_submit_hover.gif','images/b_cancel_hover.gif','images/b_reset_hover.gif')">
<form id="frmPFDetails" runat="server">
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
                    <a href="body.aspx">
                        <img src="images_new/Home_icon.png" style="float: right"></a></div>
            </div>
        </div>

<div class="container cus"> 
    <div class="panel gcus margin-bottom-10">
                <div class="panel-heading htag">
                    <div class="pagetitle">
                        <i class="fa  fa-arrow-circle-right" style="margin-right: 4px"></i>Employee Super Annuation

                    </div>
                </div>
            </div>
    
    </div>

<TABLE cellSpacing=0 cellPadding=0 width="100%" border=0>
  <TBODY>
  
  <TR>
    <TD width="100%" valign="top"><FORM name=LeaveAppFrm action=leave_applicationvam.asp?frmName=ADD 
      method=post>
        <TABLE cellSpacing=0 cellPadding=0 width="100%" border=0>
          <TBODY>
        
          
          <TR>
            <TD align=center valign="top" style="padding:0px 13px"><TABLE cellSpacing=0 class="mtt" cellPadding=0 width="100%">
              <TBODY>
              <CENTER>
               
                <TR align="center">
                  <TD width="100%" height="1" colSpan=2></TD>
                </TR>
                
				<TR align="center" valign="top">
                  <TD colSpan=2><table width="100%"  border="0" cellpadding="0" cellspacing="0">
                    <tr>
                    <td>
                    <div class="">
                    <div class="col-md-1 text-right"><asp:Label ID="lblEmpno" runat="server" style="line-height:30px">EMP-NO:</asp:Label></div>
                    <div class="col-md-2"><asp:TextBox ID="txtEmpno" runat="server" Cssclass="form-control"></asp:TextBox></div>
                    <div class="col-md-2"><asp:Button ID="btGo" runat="server" CssClass="btn btn-info btn-md" OnClick="btGo_Click" Text="Go" /></div>
                    </div>
                    </td>
                    </tr>
                    
                   
                    <tr><td align="left" height="30px"><div style="margin-top:10px;margin-bottom:10px;padding:5px 10px; background-color:#f1f1f1; border-left:5px solid #ff6600;"><strong>Employee Details</strong></div></td></tr>
                    <tr>
                      <td align="center" valign="top"><table width="100%"  border="0" cellpadding="0" cellspacing="0"  class="table-bordered">
                    <tr>
                      <th style="padding:5px">Policy. No.</th>
                      <th style="padding:5px">Lic_Id</th>
                      <th style="padding:5px">Emp_No</th>
                      <th style="padding:5px">Emp_Name </th>
                      <th style="padding:5px">Designation </th>
                      <th style="padding:5px">DOB</th>
                      <th style="padding:5px">DOJ</th>
                      <th style="padding:5px">DOE</th>
                    </tr>
                    
                   
                    <tr>
                      <td style="padding:5px"><asp:Label ID="lblPolcyno" runat="server"></asp:Label></td>
                      <td style="padding:5px"><asp:Label ID="lblLicid" runat="server"></asp:Label></td>
                      <td style="padding:5px"><asp:Label ID="lblEmpid" runat="server"></asp:Label></td>
                      <td style="padding:5px"><asp:Label ID="lblEmpName" runat="server"></asp:Label></td>
                      <td style="padding:5px"><asp:Label ID="lblDesg" runat="server"></asp:Label></td>
                      
                       <td style="padding:5px"><asp:Label ID="lblDOB" runat="server"></asp:Label></td>
                      <td style="padding:5px"><asp:Label ID="lblDOJ" runat="server"></asp:Label></td>
                      <td style="padding:5px"><asp:Label ID="lblDOE" runat="server"></asp:Label></td>
                      </tr>
                     
                     
                  </table></td>
                    </tr>
                    <tr>
                      <td align="center" valign="top">&nbsp;</td>
                    </tr>
                    <tr>
                      <td align="left" valign="top"><strong> </strong></td>
                    </tr>
                    <tr>
                      <td align="center" valign="top"><table width="100%"  border="0" cellpadding="2" cellspacing="1" class="table-bordered">
                                       
                    <tr>
                      <th style="padding:5px">Year</th>
                      <th style="padding:5px">Opening Balance</th>
                      <th style="padding:5px">Interest On Opening Balance</th>
                      <th style="padding:5px">Contribution paid during the Year</th>
                      <th style="padding:5px">Interest On Contribution</th>
                      <th style="padding:5px">Closing Balance</th>
                     </tr>
                    
                   
                          
                    
                    <asp:Repeater ID="rptOB" runat="server" >
                          <ItemTemplate>
                          <tr>
                            <td style="padding:5px"> <%# DataBinder.Eval(Container, "DataItem.YEAR_CODE")%></td>
                            <td style="padding:5px"><%# DataBinder.Eval(Container, "DataItem.OP_BAL")%></td>
                            <td style="padding:5px"> <%# DataBinder.Eval(Container, "DataItem.INT_ON_OP_BAL")%></td>
                            <td style="padding:5px"> <%# DataBinder.Eval(Container, "DataItem.TOT_CONTRIBUTION")%></td>
                            <td style="padding:5px"> <%# DataBinder.Eval(Container, "DataItem.INT_ON_TOT_CONTRIBUTION")%></td>
                            <td style="padding:5px"> <%# DataBinder.Eval(Container, "DataItem.CLOSINGBALANCE")%></td>
                           </tr>
                          
                          </ItemTemplate>
                          </asp:Repeater>   
			    </table>
                          <asp:Label ID="lblrptOB" runat="server" Text="Label"></asp:Label></td>
                    </tr>
                    
                    <tr>
                      <td align="left" valign="top"><STRONG>&nbsp;<asp:Label ID="lblHead" Visible="false"  runat="server" Width="325px"></asp:Label></STRONG></td>
                    </tr>
                    <tr>
                      <td id="Td1" align="left" valign="top" runat="server" Visible="false">
                      <table width="70%"  border="0" cellpadding="2" cellspacing="1" bgcolor="#C1C1C1" class="tb"  >
                    <tr align="center" class="tr1">
                      <td  width="70" style="height: 20px">Month</td>
                      <td  width="90" style="height: 20px">BasicPay+Arrears</td>
                      <td bgcolor="#ffffff" style="height: 20px"><strong>Super Annuation Contribution 15%</strong></td>
                      </tr>
                    
                   <asp:Repeater ID="rptPerf" runat="server"  >
                          <ItemTemplate>
                          <tr align="center" bgcolor="#FFFFFF">
                            
                            </tr>
                          </ItemTemplate>
                          </asp:Repeater>
                       
                    <tr align="center" bgcolor="#FFFFFF">
                      <td colspan="2" align="right"><strong>Total:</strong>&nbsp;</td>
                      <td class="td">&nbsp;</td>
                      
                    </tr>
                    
                  </table>
                          <asp:Label ID="lblrptPerf" runat="server" Text="Label"></asp:Label></td>
                    </tr>
                    <tr>
                      <td align="center" valign="top">&nbsp;</td>
                    </tr>
                    <tr>
                      <td align="center" valign="top"><table width="100%"  border="0" cellpadding="2" cellspacing="1" bgcolor="#C1C1C1" class="tb">
                    
                    <tr align="left" bgcolor="#FFFFFF">
                      <td width="19%" align="right" class="tr1"></td>
                      <td width="88%" bgcolor="#FFFFFF">&nbsp;<asp:Label ID="lblTotal" runat="server" Width="54px"></asp:Label></td>
                      </tr>
                      <tr bgcolor="#ffffff"><td colspan="2" align="left" width="98%" style="height: 28px"><font color="#ff6600"><strong>*</strong></font>&nbsp;super annuation age limit is 60 yrs after attaining the age no contributions are accumulated against the associate </td></tr>
                  </table></td>
                    </tr>
                    <tr>
                      <td align="center" valign="top">&nbsp;</td>
                    </tr>
                    <tr>
                      <td align="center" valign="top">
                      <asp:Button ID="btnOk" runat="server" Text="Ok" CssClass="btn btn-info " OnClick="btnOk_Click" />
                      </td>
                    </tr>
                   
                  </table></TD>
                </TR>
				
                <TR align="center" valign="top">
                  <TD colSpan=2 height="5"></TD>
                </TR>
				<TR align="center" valign="top">
                  <TD colSpan=2 style="height: 9px">&nbsp;</TD>
                </TR>
               
              </center>
            </TABLE></TD>
          </TR>
          <TR>
            <TD align=middle valign="top" bgColor=#ffffff>&nbsp;</TD>
          </TR>
          
        </TABLE>
    </FORM></TD>
  </TR>
  </TBODY>
</TABLE>
</form>
</body>
</html>
