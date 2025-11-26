<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Leave_Status.aspx.cs" Inherits="Leave_Attendance.Leave_Status" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server"><meta http-equiv="X-UA-Compatible" content="IE=Edge" /><title>
	:: Welcome to CYIENT ::
</title>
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
   
    <script src="js_new/jquery-1.10.2.min.js"></script>
    <script src="js_new/bootstrap.min.js"></script>
        
    <script type="text/javascript">
    if(navigator.appName == "Microsoft Internet Explorer"){
                if(document.documentMode < 9){
                                $('<link rel="stylesheet" type="text/css" href="css_new/ie.css" />').appendTo('head');
                }
    }
    </script>
    

</head> 
<body>
    <form id="frmLeaveStatus" runat="server">        
        
       <!--Start Main Header-->
    <div class="container fixed">
    <div class="row hcolor">
    <div class="col-lg-3 col-md-4 col-sm-5">LEAVE</div>
    <div class="col-lg-9 col-md-8 col-sm-7 text-right" style="font-size: 11pt; margin-top: 4px">
                        <i class="fa fa-user" style="margin-right: 4px"></i>
                        <%= Session["UserName"] %>
                        &nbsp;&nbsp;</div>
    </div>
    <div class="row gcolor">
    <div class="col-md-3 col-xs-6"><img src="images_new/cyient_logo.png" style="margin-top:5px"></div>
    <div class="col-md-9 col-xs-6" style="font-size:11pt"><a href="https://mysite.cyient.com/default.aspx"> <img src="images_new/Home_icon.png" style="float:right"></a></div>
    </div>
   </div>
<!--End Main Header-->

<!-- / Start container -->
<div class="container cus marb">

<!-- Start Header -->
<div class="panel gcus margin-bottom-10">
<div class="panel-heading htag">
    <div class="pagetitle"><i class="fa  fa-arrow-circle-right"></i> Leave Status</div>
</div>
</div>
<!-- End Header -->
<!-- Horizontal Form -->
                <div class="panel panel-grey margin-bottom-10">
                    <div class="panel-body" style="padding:5px 15px 5px 15px !important">                                                      
                        <div class="form-horizontal" role="form">
                            <div class="form-group">
                                <label for="inputPassword1" class="col-lg-2 col-sm-2 control-label">Year :</label>
                                <div class="col-lg-2 col-sm-2">
                                
                                
                     <asp:DropDownList ID="ddlYear" runat="server" CssClass="form-control" OnSelectedIndexChanged="ddlYear_SelectedIndexChanged" AutoPostBack="True">
                      </asp:DropDownList>
                                
                                    
                                </div>
                                <label for="inputPassword1" class="col-lg-2 col-sm-2 control-label">Month :</label>
                                <div class="col-lg-2 col-sm-2">
                                   <asp:DropDownList ID="ddlMonth" runat="server" CssClass="form-control" OnSelectedIndexChanged="ddlMonth_SelectedIndexChanged" AutoPostBack="True" >
                      <asp:ListItem Value="">Select All</asp:ListItem>
                      <asp:ListItem Value="1">JAN</asp:ListItem>
                      <asp:ListItem Value="2">FEB</asp:ListItem>
                      <asp:ListItem Value="3">MAR</asp:ListItem>
                      <asp:ListItem Value="4">APR</asp:ListItem>
                      <asp:ListItem Value="5">MAY</asp:ListItem>
                      <asp:ListItem Value="6">JUN</asp:ListItem>
                      <asp:ListItem Value="7">JUL</asp:ListItem>
                      <asp:ListItem Value="8">AUG</asp:ListItem>
                      <asp:ListItem Value="9">SEP</asp:ListItem>
                      <asp:ListItem Value="10">OCT</asp:ListItem>
                      <asp:ListItem Value="11">NOV</asp:ListItem>
                      <asp:ListItem Value="12">DEC</asp:ListItem>
                      </asp:DropDownList> 
                                </div>
                                <label for="inputPassword1" class="col-lg-2 col-sm-2 control-label">Type :</label>
                                <div class="col-lg-2 col-sm-2">
                                    <asp:DropDownList ID="ddlLvType" runat="server" CssClass="form-control" OnSelectedIndexChanged="ddlLvType_SelectedIndexChanged" AutoPostBack="True" ></asp:DropDownList>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
<!-- End Horizontal Form -->        
                  
                 <!-- Horizontal Form -->
                <div class="panel panel-grey margin-bottom-10">
                    <div class="panel-body" style="padding:5px 15px 5px 15px !important">                                                      
                        <div class="form-horizontal" role="form">
                            <div class="form-group">
                                <label for="inputEmail1" class="col-lg-2 col-sm-2 control-label">Associate ID :</label>
                                <div class="col-lg-2 col-sm-2 line">
                                    <strong><%= Session["UserID"] %></strong>
                                </div>
                                <label for="inputPassword1" class="col-lg-2 col-sm-2 control-label">Designation :</label>
                                <div class="col-lg-6 col-sm-6 col-sm-6 line">
                                    <strong><%= Session["DesgDesc"]%></strong>
                                </div>
                            </div>
                            <div class="form-group">
                                <label for="inputPassword1" class="col-lg-2 col-sm-2 control-label">Function/Vertical :</label>
                                <div class="col-lg-2 col-sm-2 line">
                                    <strong><%= Session["FuncDesc"]%></strong>
                                </div>
                                <label for="inputPassword1" class="col-lg-2 col-sm-2 control-label">Department :</label>
                                <div class="col-lg-2 col-sm-2 line">
                                    <strong><%= Session["DeptDesc"]%></strong>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
<!-- End Horizontal Form -->   


<div class="table-responsive">
                <table class="table table-bordered">
                      <tr>
                        <th class="text-center">Type</th>
                        <th class="text-center">Applied Date</th>
                        <th class="text-center">Starting Date</th>
                        <th class="text-center">Ending Date</th>
                        <th class="text-center">Duration</th>
                        <th class="text-center">Pending with</th>
                        <th class="text-center">Appr./Rej. Date</th>
                        <th class="text-center">Appr./Rej. by Remarks</th>
                        <th class="text-center">Status</th>
                    </tr>  
                      
               
                   
                                    
                                                                                            
                                             
                                              <asp:Repeater ID="rptLeavests" runat="server" >    
                                               <ItemTemplate>
                                               <tr bgcolor="#FFFFFF">
                                               
                                               <td><asp:HyperLink NavigateUrl='<%# "Leave_Status_Details.aspx?refNo=" + DataBinder.Eval(Container.DataItem,"leave_refno")%>'
                                                Text='<%#DataBinder.Eval(Container.DataItem, "leave_code")%>' runat="server" ID="hlnkLeavetype"/> </td>
                                              
                                               
                                               <td><%# DataBinder.Eval(Container.DataItem, "Created_date")%></td>
                                               
                                               <td><%# DataBinder.Eval(Container.DataItem, "from_date")%></td>
                                               
                                               <td><%# DataBinder.Eval(Container.DataItem, "to_date")%></td>
                                                
                                                <td><%# DataBinder.Eval(Container.DataItem, "duration")%></td>
                                                
                                                <td><%# DataBinder.Eval(Container.DataItem, "report_to")%></td>
                                                
                                                <td><%# DataBinder.Eval(Container.DataItem, "sanctioned_date")%></td>                                                
                                               
                                               <td align="left"><%# DataBinder.Eval(Container.DataItem, "Remarkspm")%></td>
                                               
                                               <td><%# DataBinder.Eval(Container.DataItem, "Status")%></td>
                                               
                                                </tr>
                                                </ItemTemplate>
                                                </asp:Repeater>
                                                                                          
                                             <font color="green"><asp:Label ID="lblMsg" Visible="false" runat="server"> </asp:Label></font>
                                              </table>
                  </div>
                            
				          <TR align="center">
                            <TD colSpan=2><table width="98%" border="0" cellpadding="2" cellspacing="1" class="newf" >
                             <tr>
                      <td align="left"><strong><font color="#007500">[A]-Approved</font></strong>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<strong><font color="#FF6FB7">[C]-Cancelled</font></strong></td>
                      <td align="left"><strong><font color="#FF00FF">[P]-Pending</font></strong></td>
                      <td align="left"><strong><font color="#FF0000">[R]-Rejected</font></strong></td>
                      <td align="right"><font color="green">Total Approved Day[s]:</font><asp:Label ID="lblLeavesAppr" runat="server" ForeColor ="green"></asp:Label></td>
                    </tr>
                    <tr align="left">
                      <td><font color="#336699">N - Annual Leave<br>
 M - Maternity Leave<br>
D - On Duty</font></td>
                      <td><font color="#336699">
O - Loss of Pay<br>
T - On Site</font></td>
                      <td><font color="#336699">F - Compensatory Leave<br>
S - Special leave<br>
 H - Compensatory Weekly Off</font></td>
                      <td><font color="#336699"> E - Education leave<br>
 I - ESI<br>
G - Miscarriage Leave</font></td>
                    </tr>
                  </table></TD>
                </TR>
				
				 
           
          
      </div>
<!-- /container -->

<div class="sticfooter"><p style="margin-right:10px">&copy; 2016 CYIENT, All rights reserved.</p></div>
    
    </form>
</body>
</html>

