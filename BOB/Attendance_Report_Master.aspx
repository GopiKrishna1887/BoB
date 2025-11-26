<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Attendance_Report_Master.aspx.cs" 
    ValidateRequest="false" Inherits="Leave_Attendance.Attendance_Report_Master" %>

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
<script language="javascript" type="text/javascript" src="includes/validate_Support.js"></script>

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
//-->

function StartProgressBar() 
  {
    var myExtender = $find('ProgressBarModalPopupExtender');
    myExtender.show();
    return true;
  }



    </script>
   <style type="text/css">
   .table-bordered > thead > tr > th, .table-bordered > tbody > tr > th, .table-bordered > tfoot > tr > th, .table-bordered > thead > tr > td, .table-bordered > tbody > tr > td, .table-bordered > tfoot > tr > td {
    border: 1px solid #ddd;
    padding: 5px;
}

   </style>

</head>
<body leftmargin="0" topmargin="0" rightmargin="0" bottommargin="0" onload="MM_preloadImages('images/b_home_over.gif','images/b_submit_hover.gif','images/b_cancel_hover.gif','images/b_reset_hover.gif')">
    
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
                        <i class="fa  fa-arrow-circle-right" style="margin-right: 4px"></i>Attendance Report
                        Master
                    </div>
                </div>
            </div>
    
    </div>
    
    
   
    <table cellspacing="0" cellpadding="0" width="100%" border="0">
        <tbody>
            <tr>
                <td width="100%" valign="top">
                    <form id="frmAttnRpt" runat="server">
                        <asp:ScriptManager ID="ScriptManager1" runat="server" AsyncPostBackTimeout="1200"
                            OnAsyncPostBackError="ScriptManager1_AsyncPostBackError">
                        </asp:ScriptManager>
                        <asp:UpdatePanel ID="UpAttnRpt" runat="server">
                            <ContentTemplate>
                                <asp:HiddenField ID="hdnYear" runat="server" />
                                <asp:HiddenField ID="hdnFromDt" runat="server" />
                                <asp:HiddenField ID="hdnToDt" runat="server" />
                                <table cellspacing="0" cellpadding="0" width="100%" border="0">
                                   
                                       
                                        <tr>
                                            <td align="center" valign="top" bgcolor="#ffffff">
                                                <table width="100%" cellpadding="0" cellspacing="0" class="mtt">
                                                    <tbody>
                                                        <center>
                                                           
                                                            <tr align="center">
                                                                <td width="100%" height="1" colspan="2">
                                                                </td>
                                                            </tr>
                                                            <tr align="center" valign="middle" id="trMnthLblShow" runat="server">
                                                                <td height="55" colspan="2" class="newf">
                                                                    <strong>Monthly Attendance Report for the Period:
                                                                        <asp:Label ID="lblFrom" runat="server" />
                                                                        to
                                                                        <asp:Label ID="lblTo" runat="server" />
                                                                        <br>
                                                                        For the purpose of Submitting Attendance regularization slip</strong></td>
                                                            </tr>
                                                            <tr>
                                                                <td>
                                                                    &nbsp;</td>
                                                            </tr>
                                                            <tr align="center" valign="top">
                                                                <td colspan="2" style="padding-left:15px; padding-right:15px">
                                                                    <div class="panel panel-grey margin-bottom-10">
                                                                    <div class="panel-body" style="padding: 5px 15px 5px 15px !important">
                                                                        <div class="form-horizontal" role="form">
                                                                            <div class="form-group">
                                                                                <label class="col-lg-2 col-sm-2 control-label">
                                                                                    Associate ID:</label>
                                                                                <div class="col-lg-3 col-sm-2">
                                                                                    <div class="input-group">
                                                                                        <asp:TextBox ID="txtEmpno" runat="server" CssClass="form-control" MaxLength="7" />
                                                                                        <cc1:FilteredTextBoxExtender ID="FilteredTextBoxExtender1" runat="server" TargetControlID="txtEmpno"
                                                                                            FilterType="Numbers">
                                                                                        </cc1:FilteredTextBoxExtender>
                                                                                        <%--<cc1:MaskedEditExtender ID="MaskedEditExtender1" runat="server" Mask="?{7}" TargetControlID="txtEmpno"
                                                                                            PromptCharacter="" />--%>
                                                                                        <span class="input-group-btn">
                                                                                            <asp:Button ID="btnGo" runat="server" Text="Go" CssClass="btn btn-info" OnClick="btnGo_Click"
                                                                                                OnClientClick="StartProgressBar()" />
                                                                                            <asp:HyperLink runat="server" ID="hyplnkAssoc" CssClass="btn btn-warning" NavigateUrl='Associate_Search.aspx?FROMPAGE=frmAttnRpt'
                                                                                                onclick="window.open (this.href, 'popupwindow', 'width=900,height=400,scrollbars,resizable'); return false;">Select Associate</asp:HyperLink>
                                                                                        </span>
                                                                                    </div>
                                                                                </div>
                                                                                <label class="col-lg-2 col-sm-2 control-label">
                                                                                    Select Month :
                                                                                </label>
                                                                                <div class="col-lg-2 col-sm-2">
                                                                                    <asp:DropDownList ID="ddlMonth" runat="server" CssClass="form-control" OnSelectedIndexChanged="ddlMonth_SelectedIndexChanged"
                                                                                        AutoPostBack="true" onChange="StartProgressBar()" />
                                                                                </div>
                                                                            </div>
                                                                        </div>
                                                                    </div>
                    </div>
                                                                </td>
                                                            </tr>
                                                           
                                                            <tr align="center" valign="top" id="trGenDtls" runat="server">
                                                                <td colspan="2" style="padding-left:15px; padding-right:15px">
                                                                    <table width="100%" border="0" cellpadding="3" cellspacing="0" class="table-bordered">
                                                                        <tr align="center" class="tr1">
                                                                            <td style="background-color:#f1f1f1; padding:5px">
                                                                                <strong>Associate ID </strong>
                                                                            </td>
                                                                            <td style="background-color:#f1f1f1; padding:5px">
                                                                                <strong>Name</strong></td>
                                                                            <td style="background-color:#f1f1f1; padding:5px">
                                                                                <strong>Designation</strong></td>
                                                                            <td style="background-color:#f1f1f1; padding:5px">
                                                                                <strong>Function / Vertical </strong>
                                                                            </td>
                                                                            <td style="background-color:#f1f1f1; padding:5px">
                                                                                <strong>Department</strong></td>
                                                                        </tr>
                                                                        <tr id="Tr1" align="center" bgcolor="#FFFFFF" runat="server">
                                                                            <td>
                                                                                <asp:Label ID="lblEmpNo" runat="server" /></td>
                                                                            <td>
                                                                                <asp:Label ID="lblName" runat="server" /></td>
                                                                            <td>
                                                                                <asp:Label ID="lblDesg" runat="server" /></td>
                                                                            <td>
                                                                                <asp:Label ID="lblVert" runat="server" /></td>
                                                                            <td>
                                                                                <asp:Label ID="lblDept" runat="server" /></td>
                                                                        </tr>
                                                                    </table>
                                                                </td>
                                                            </tr>
                                                            <tr>
                                                                <td>
                                                                    &nbsp;</td>
                                                            </tr>
                                                            <tr>
                                                                <td align="center" colspan="2">
                                                                    <cc1:ModalPopupExtender ID="ProgressBarModalPopupExtender" runat="server" BackgroundCssClass="ModalBackground"
                                                                        BehaviorID="ProgressBarModalPopupExtender" TargetControlID="hiddenField" PopupControlID="Panel1" />
                                                                    <asp:Panel ID="Panel1" runat="server" Style="display: none; background-color: #C0C0C0;">
                                                                        <div style="text-align: center">
                                                                            <div id="progressBackgroundFilter">
                                                                            </div>
                                                                            <div id="processMessage">
                                                                                Loading attendance report, Please wait...<br />
                                                                                <br />
                                                                                <img src="images/loading.gif" alt="" />
                                                                    </asp:Panel>
                                                                    <asp:HiddenField ID="hiddenField" runat="server" />
                                                                </td>
                                                            </tr>
                                                            <tr>
                                                                <td align="center" valign="bottom" colspan="2" style="padding-left:15px; padding-right:15px">
                                                                    <asp:GridView ID="gridAttnRpt" Width="100%" CellPadding="5" CellSpacing="1" BorderWidth="0"
                                                                        runat="server" AutoGenerateColumns="false" CssClass="table-bordered"
                                                                         AllowPaging="false" ShowFooter="false"  OnRowDataBound ="gridAttnRpt_RowDataBound">
                                                                        <Columns>
                                                                            <asp:TemplateField AccessibleHeaderText="Date" HeaderText="Date" HeaderStyle-HorizontalAlign="center">
                                                                                <ItemStyle HorizontalAlign="center" BackColor="#ffffff" Width="2%" />
                                                                                <ItemTemplate>
                                                                                    <asp:Label ID="lblDate" runat="server" Text='<%# Bind("DATE")%>'></asp:Label>
                                                                                </ItemTemplate>
                                                                            </asp:TemplateField>
                                                                            <asp:TemplateField AccessibleHeaderText="Day" HeaderText="Day" HeaderStyle-HorizontalAlign="center">
                                                                                <ItemStyle HorizontalAlign="center" BackColor="#ffffff" Width="2%" />
                                                                                <ItemTemplate>
                                                                                    <asp:Label ID="lblDay" runat="server" Text='<%# Bind("DAY")%>'></asp:Label>
                                                                                </ItemTemplate>
                                                                                <HeaderStyle />
                                                                            </asp:TemplateField>
                                                                            <asp:TemplateField AccessibleHeaderText="In Time" HeaderText="In Time" HeaderStyle-HorizontalAlign="center">
                                                                                <ItemStyle HorizontalAlign="center" BackColor="#ffffff" Width="2%" />
                                                                                <ItemTemplate>
                                                                                    <asp:Label ID="lblInTime" runat="server" Text='<%# Bind("INTIME")%>'></asp:Label>
                                                                                </ItemTemplate>
                                                                                <HeaderStyle />
                                                                            </asp:TemplateField>
                                                                            <asp:TemplateField AccessibleHeaderText="Shift" HeaderText="Shift" HeaderStyle-HorizontalAlign="center">
                                                                                <ItemStyle HorizontalAlign="center" BackColor="#ffffff" Width="2%" />
                                                                                <ItemTemplate>
                                                                                    <asp:Label ID="lblShift" runat="server" Text='<%# Bind("SHIFT")%>'></asp:Label>
                                                                                </ItemTemplate>
                                                                                <HeaderStyle />
                                                                            </asp:TemplateField>
                                                                            <asp:TemplateField AccessibleHeaderText="Required Hours" HeaderText="Required Hours"
                                                                                HeaderStyle-HorizontalAlign="center">
                                                                                <ItemStyle HorizontalAlign="Center" BackColor="#ffffff" Width="2%" />
                                                                                <ItemTemplate>
                                                                                    <asp:Label ID="lblReqHrs" runat="server" Text='<%# Bind("REQHRS")%>'></asp:Label>
                                                                                </ItemTemplate>
                                                                                <HeaderStyle />
                                                                                <ItemStyle />
                                                                            </asp:TemplateField>
                                                                            <asp:TemplateField AccessibleHeaderText="Out Time" HeaderText="Out Time" HeaderStyle-HorizontalAlign="center">
                                                                                <ItemStyle HorizontalAlign="Center" BackColor="#ffffff" Width="2%" />
                                                                                <ItemTemplate>
                                                                                    <asp:Label ID="lblOutTime" runat="server" Text='<%# DataBinder.Eval(Container.DataItem, "OUTTIME")%>' />
                                                                                </ItemTemplate>
                                                                                <HeaderStyle />
                                                                                <ItemStyle />
                                                                            </asp:TemplateField>
                                                                            <asp:TemplateField AccessibleHeaderText="Total Hours" HeaderText="Total Hours" HeaderStyle-HorizontalAlign="center">
                                                                                <ItemStyle HorizontalAlign="Center" BackColor="#ffffff" Width="2%" />
                                                                                <ItemTemplate>
                                                                                    <asp:Label ID="lblTotalHrs" runat="server" Text='<%# DataBinder.Eval(Container.DataItem, "TOTALHRS")%>' />
                                                                                </ItemTemplate>
                                                                                <HeaderStyle />
                                                                                <ItemStyle />
                                                                            </asp:TemplateField>
                                                                            <asp:TemplateField AccessibleHeaderText="Less Hours" HeaderText="Less Hours" HeaderStyle-HorizontalAlign="center">
                                                                                <ItemStyle HorizontalAlign="Center" BackColor="#ffffff" Width="2%" />
                                                                                <ItemTemplate>
                                                                                    <asp:Label ID="lblLessHrs" runat="server" Text='<%# DataBinder.Eval(Container.DataItem, "LESSHRS")%>' />
                                                                                </ItemTemplate>
                                                                                <HeaderStyle />
                                                                                <ItemStyle />
                                                                            </asp:TemplateField>
                                                                            <asp:TemplateField AccessibleHeaderText="Remarks(ADMIN)" HeaderText="Remarks(ADMIN)"
                                                                                HeaderStyle-HorizontalAlign="center">
                                                                                <ItemStyle HorizontalAlign="Center" BackColor="#ffffff" Width="2%" />
                                                                                <ItemTemplate>
                                                                                    <asp:Label ID="lblRemarks" runat="server" Text='<%# DataBinder.Eval(Container.DataItem, "REMARKS")%>' />
                                                                                </ItemTemplate>
                                                                                <HeaderStyle />
                                                                                <ItemStyle />
                                                                            </asp:TemplateField>
                                                                            <asp:TemplateField AccessibleHeaderText="Actual Status" HeaderText="Actual Status"
                                                                                HeaderStyle-HorizontalAlign="center">
                                                                                <ItemStyle HorizontalAlign="Center" BackColor="#ffffff" Width="2%" />
                                                                                <ItemTemplate>
                                                                                    <asp:Label ID="lblAS" runat="server" Text='<%# DataBinder.Eval(Container.DataItem, "AS")%>' />
                                                                                </ItemTemplate>
                                                                                <HeaderStyle />
                                                                                <ItemStyle />
                                                                            </asp:TemplateField>
                                                                            <asp:TemplateField AccessibleHeaderText="Modified Status" HeaderText="Modified Status"
                                                                                HeaderStyle-HorizontalAlign="center">
                                                                                <ItemStyle HorizontalAlign="Center" BackColor="#ffffff" Width="2%" />
                                                                                <ItemTemplate>
                                                                                    <asp:Label ID="lblMS" runat="server" Text='<%# DataBinder.Eval(Container.DataItem, "MS")%>' />
                                                                                </ItemTemplate>
                                                                                <HeaderStyle />
                                                                                <ItemStyle />
                                                                            </asp:TemplateField>
                                                                            <asp:TemplateField AccessibleHeaderText="Remarks" HeaderText="Remarks" HeaderStyle-HorizontalAlign="center">
                                                                                <ItemStyle HorizontalAlign="Center" BackColor="#ffffff" Width="2%" Font-Bold="true" />
                                                                                <ItemTemplate>
                                                                                    <asp:Label ID="lblMS1" runat="server" Text='<%# DisplayColor(DataBinder.Eval(Container.DataItem, "MS"))%>' />
                                                                                </ItemTemplate>
                                                                                <HeaderStyle />
                                                                                <ItemStyle />
                                                                            </asp:TemplateField>
                                                                            <asp:TemplateField AccessibleHeaderText="TS Hours" HeaderText="TimeSheet Hours" HeaderStyle-HorizontalAlign="center">
                                                                                <ItemStyle HorizontalAlign="Center" Width="4%" Font-Bold="true" />
                                                                                <ItemTemplate>
                                                                                    <asp:Label ID="lblTSHours" runat="server" Text='<%#DataBinder.Eval(Container.DataItem,"TSHOURS")%>' />
                                                                                    <asp:Label ID="lblSwipeEligible" runat="server" Visible="false" Text='<%#DataBinder.Eval(Container.DataItem, "SWIPEELIGIBLE")%>' />
                                                                                </ItemTemplate>
                                                                                <HeaderStyle />
                                                                                <ItemStyle />
                                                                            </asp:TemplateField>
                                                                        </Columns>
                                                                    </asp:GridView>
                                                                </td>
                                                            </tr>
                                                            <tr>
                                                                <td align="left" valign="top" class="mtt">
                                                                    &nbsp;</td>
                                                            </tr>
                                                            <tr id="trLvDtls" runat="server">
                                                                <td align="center" valign="top" class="mtt" colspan="2">
                                                                    <table border="0" width="85%" class="newf">
                                                                        <tr>
                                                                            <td height="12" align="right">
                                                                                <b>N:&nbsp;</b></td>
                                                                            <td height="12" align="left">
                                                                                <b>Annual Leave</b></td>
                                                                            <td height="19" align="right">
                                                                                <b>[NX][XN]:&nbsp;</b></td>
                                                                            <td height="19" align="left">
                                                                                <b>Half day Annual Leave, Half day Present</b></td>
                                                                            <td height="12" align="right">
                                                                                <b>OD:&nbsp;</b></td>
                                                                            <td height="12" align="left">
                                                                                <b>On Duty</b></td>
                                                                        </tr>
                                                                        <tr>
                                                                            <td height="19" align="right">
                                                                                <b>G:&nbsp;</b></td>
                                                                            <td height="19" align="left">
                                                                                <b>Miscarriage Leave</b></td>
                                                                            <td height="12" align="right">
                                                                                <b>OS:&nbsp;</b></td>
                                                                            <td height="12" align="left">
                                                                                <b>On Site</b></td>
                                                                            <td height="19" align="right">
                                                                                <b>CO:&nbsp;</b></td>
                                                                            <td height="19" align="left">
                                                                                <b>Compensatory Off&nbsp;</b></td>
                                                                        </tr>
                                                                        <tr>
                                                                            <td height="19" align="right">
                                                                                <b>E:&nbsp;</b></td>
                                                                            <td height="19" align="left">
                                                                                <b>Education Leave</b></td>
                                                                            <td height="12" align="right">
                                                                                <b>I:&nbsp;</b></td>
                                                                            <td height="12" align="left">
                                                                                <b>ESI Leave</b></td>
                                                                            <td height="19" align="right">
                                                                                <b>L:&nbsp;</b></td>
                                                                            <td height="19" align="left">
                                                                                <b>Loss of Pay</b></td>
                                                                        </tr>
                                                                        <tr>
                                                                            <td height="12" align="right">
                                                                                <b>S:&nbsp;</b></td>
                                                                            <td height="12" align="left">
                                                                                <b>Special Leave</b></td>
                                                                            <td height="19" align="right">
                                                                                <b>M:&nbsp;</b></td>
                                                                            <td height="19" align="left">
                                                                                <b>Maternity Leave</b></td>
                                                                            <td height="12" align="right">
                                                                                <b>HH:&nbsp;</b></td>
                                                                            <td height="12" align="left">
                                                                                <b>HOLIDAY</b></td>
                                                                        </tr>
                                                                        <tr>
                                                                            <td height="19" align="right">
                                                                                <b>WO:&nbsp;</b></td>
                                                                            <td height="19" align="left">
                                                                                <b>Weekly Off </b>
                                                                            </td>
                                                                            <td height="12" align="right">
                                                                                <b>XX:&nbsp;</b></td>
                                                                            <td height="12" align="left">
                                                                                <b>Worked for required time</b></td>
                                                                            <td height="19" align="right">
                                                                                <b>[XA][AX]:&nbsp;</b></td>
                                                                            <td height="19" align="left">
                                                                                <b>You need to submit regularization</b></td>
                                                                        </tr>
                                                                        <tr>
                                                                            <td height="12" align="right">
                                                                                <b>AA:&nbsp;</b></td>
                                                                            <td height="12" align="left">
                                                                                <b>Absent</b></td>
                                                                            <td height="19" align="right">
                                                                                <b>[XR][RR]:&nbsp;</b></td>
                                                                            <td height="19" align="left">
                                                                                <b>Regularized&nbsp;</b></td>
                                                                            <td height="12" align="right">
                                                                                <b>H:&nbsp;</b></td>
                                                                            <td height="12" align="left">
                                                                                <b>Compensatory Weekly Off</b></td>
                                                                        </tr>
                                                                        <tr>
                                                                            <td height="12" align="right">
                                                                                <b>[AN][NA]:&nbsp;</b></td>
                                                                            <td height="12" align="left">
                                                                                <b>Half day Leave, Half day Absent</b></td>
                                                                            <td height="19" align="right">
                                                                                <b>[RN][NR]:&nbsp;</b></td>
                                                                            <td height="19" align="left" colspan="3">
                                                                                <b>Half day Leave, Half day Regularized</b></td>
                                                                        </tr>
                                                                    </table>
                                                                </td>
                                                            </tr>
                                                </table>
                                            </td>
                                        </tr>
                                        <tr align="center" valign="middle">
                                            <td height="35" colspan="2">
                                                &nbsp;</td>
                                        </tr>
                                    </center>
                                </table>
                                <tr>
                                    <td valign="top" bgcolor="#ffffff">
                                        &nbsp;</td>
                                </tr>
                               
                            </ContentTemplate>
                        </asp:UpdatePanel>
                    </form>
                </td>
            </tr>
        </tbody>
    </table>
</body>
</html>
