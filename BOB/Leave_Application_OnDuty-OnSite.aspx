<%@ Page Language="C#" AutoEventWireup="true" ValidateRequest="false" 
    CodeBehind="Leave_Application_OnDuty-OnSite.aspx.cs" 
    Inherits="Leave_Attendance.Leave_Application_OnDuty_OnSite" %>

<%@ Register Assembly="System.Web.Extensions, Version=1.0.61025.0, Culture=neutral, PublicKeyToken=31bf3856ad364e35"
    Namespace="System.Web.UI" TagPrefix="asp" %>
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
    <link href="css_new/Calendar.css" rel="stylesheet" type="text/css" />
    <link href="css_new/font-awesome.css" rel="stylesheet" type="text/css" />
    <link rel="shortcut icon" href="images/favicon.ico" type="image/x-icon; charset=binary" />
    <link rel="icon" href="images/favicon.ico" type="image/x-icon; charset=binary" />

    <script src="js_new/jquery-1.10.2.min.js"></script>

    <script src="js_new/bootstrap.min.js"></script>

    <script type="text/javascript">
    if(navigator.appName == "Microsoft Internet Explorer"){
                if(document.documentMode < 9){
                                $('<link rel="stylesheet" type="text/css" href="css_new/ie.css" />').appendTo('head');
                }
    }
    </script>

    <script language="JavaScript" src="includes/Validate_support.js" type="text/JavaScript"></script>

    <script language="JavaScript" type="text/JavaScript">


function StartProgressBar() 
  {
    var myExtender = $find('ProgressBarModalPopupExtender');
    myExtender.show();
    return true;
  }


    </script>

  
</head>
<body>
    <form id="frmApp" runat="server">
        <div>
            <asp:ScriptManager ID="ScriptManager1" runat="server" AsyncPostBackTimeout="1200"
                OnAsyncPostBackError="ScriptManager1_AsyncPostBackError">
            </asp:ScriptManager>
            <asp:UpdatePanel ID="UpLvAppOnDutyOnSite" runat="server">
                <ContentTemplate>
                    <asp:HiddenField ID="hdnLeaveDatesXML" runat="server" />
                    <asp:HiddenField ID="hdnReportTo" runat="server" />
                    <asp:HiddenField ID="hdnLastWorkingDt" runat="server" />
                    <div class="container fixed">
                        <div class="row hcolor">
                            <div class="col-lg-3 col-md-4 col-sm-5">
                                LEAVE</div>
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
                    <!--End Main Header-->
                    <!-- / Start container -->
                    <div class="container cus marb">
                        <!-- Start Header -->
                        <div class="panel gcus margin-bottom-10">
                            <div class="panel-heading htag">
                                <div class="pagetitle">
                                    <i class="fa  fa-arrow-circle-right"  style="margin-right:4px"></i>Leave Application(Onduty/Onsite)</div>
                            </div>
                        </div>
                        <!-- End Header -->
                        <!-- Horizontal Form -->
                        <div class="panel panel-grey margin-bottom-10">
                            <div class="panel-body" style="padding: 5px 15px 5px 15px !important">
                                <div class="form-horizontal" role="form">
                                    <div class="form-group">
                                        <label for="inputEmail1" class="col-lg-2 col-sm-2 control-label">
                                            Associate ID :</label>
                                        <div class="col-lg-2 col-sm-2 line">
                                            <strong>
                                                <asp:Label ID="lblEmpno" runat="server" /></strong>
                                        </div>
                                        <label for="inputPassword1" class="col-lg-2 col-sm-2 control-label">
                                            Designation :</label>
                                        <div class="col-lg-6 col-sm-6 col-sm-6 line">
                                            <strong>
                                                <asp:Label ID="lblDesg" runat="server" /></strong>
                                        </div>
                                    </div>
                                    <%--<div class="form-group">
                                        <label for="inputPassword1" class="col-lg-2 col-sm-2 control-label">
                                            Function/Vertical :</label>
                                        <div class="col-lg-2 col-sm-2 line">
                                            <strong>
                                                <asp:Label ID="lblVert" runat="server" /></strong>
                                        </div>
                                        <label for="inputPassword1" class="col-lg-2 col-sm-2 control-label">
                                            Department :</label>
                                        <div class="col-lg-2 col-sm-2 line">
                                            <strong>
                                                <asp:Label ID="lblDept" runat="server" /></strong>
                                        </div>
                                    </div>--%>
                                </div>
                            </div>
                        </div>
                        <!-- End Horizontal Form -->
                        <div class="row2 text-right margin-bottom-10">
                            <a href="Attendance_Report.aspx" class="btn-u btn-u-sm btn-u-dark-blue"><strong>View
                                Attendance Report</strong></a>
                        </div>
                        <!-- Horizontal Form -->
                        <div class="panel panel-grey margin-bottom-10">
                            <div class="panel-body">
                                <div class="form-horizontal" role="form">
                                    <div class="form-group">
                                        <label for="inputPassword1" class="col-lg-2 col-md-2 control-label">
                                            <span class="star">*</span> Type :</label>
                                        <div class="col-lg-4 col-md-4">
                                            <asp:DropDownList ID="ddlLeaveType" runat="server" CssClass="form-control" ToolTip="Please select 'Leave Type'" />
                                        </div>
                                    </div>
                                    <div class="form-group">
                                        <label for="inputEmail1" class="col-lg-2 col-md-2 control-label">
                                            <span class="star">*</span> From Date :</label>
                                        <div class="col-lg-4 col-md-4">
                                            <asp:TextBox ID="txtFromDate" runat="server" MaxLength="10" CssClass="form-control"
                                                 OnTextChanged="txtFromDate_TextChanged" AutoPostBack="true" ToolTip="Please enter 'From Date'" />
                                            <cc1:CalendarExtender ID="ceFromDate" runat="server" TargetControlID="txtFromDate" CssClass="cal_Theme1"
                                                Format="dd/MM/yyyy">
                                            </cc1:CalendarExtender>
                                            <cc1:FilteredTextBoxExtender ID="FilteredTextBoxExtender1" runat="server" FilterType="Custom, Numbers"
                                                ValidChars="/" TargetControlID="txtFromDate">
                                            </cc1:FilteredTextBoxExtender>
                                            <cc1:TextBoxWatermarkExtender ID="TextBoxWatermarkExtender1" runat="server" TargetControlID="txtFromDate"
                                                WatermarkText="Enter date in DD/MM/YYYY format">
                                            </cc1:TextBoxWatermarkExtender>
                                        </div>
                                        <label for="inputPassword1" class="col-lg-2 col-md-2 control-label">
                                            <span class="star">*</span> To Date :</label>
                                        <div class="col-lg-4 col-md-4">
                                            <asp:TextBox ID="txtToDate" runat="server" MaxLength="10" CssClass="form-control"
                                                 OnTextChanged="txtToDate_TextChanged" AutoPostBack="true" ToolTip="Please enter 'To Date'" />
                                            <cc1:CalendarExtender ID="ceToDate" runat="server" TargetControlID="txtToDate" CssClass="cal_Theme1" Format="dd/MM/yyyy">
                                            </cc1:CalendarExtender>
                                            <cc1:FilteredTextBoxExtender ID="FilteredTextBoxExtender2" runat="server" FilterType="Custom, Numbers"
                                                ValidChars="/" TargetControlID="txtToDate">
                                            </cc1:FilteredTextBoxExtender>
                                            <cc1:TextBoxWatermarkExtender ID="TextBoxWatermarkExtender2" runat="server" TargetControlID="txtToDate"
                                                WatermarkText="Enter date in DD/MM/YYYY format" >
                                            </cc1:TextBoxWatermarkExtender>
                                        </div>
                                    </div>
                                    <div class="form-group">
                                        <label for="inputEmail1" class="col-lg-2 col-md-2 control-label">
                                            <span class="star">*</span> Days :</label>
                                        <div class="col-lg-4 col-md-4">
                                            <asp:TextBox ID="txtLeaveDays" runat="server" CssClass="form-control" ReadOnly="true"
                                                ToolTip="'Leave Days' gets calculated automatically when valid 'From Date' and 'To Date' is entered" />
                                            <cc1:FilteredTextBoxExtender ID="FilteredTextBoxExtender4" runat="server" TargetControlID="txtLeaveDays"
                                                FilterType="Custom,Numbers" ValidChars=".">
                                            </cc1:FilteredTextBoxExtender>
                                        </div>
                                        <label for="inputPassword1" class="col-lg-2 col-md-2 control-label">
                                            <span class="star">*</span> Purpose :</label>
                                        <div class="col-lg-4 col-md-4">
                                            <asp:TextBox ID="txtPurpose" runat="server" MaxLength="100" TextMode="MultiLine"
                                                CssClass="form-control" ToolTip="Please enter 'Purpose'" />
                                            <cc1:TextBoxWatermarkExtender ID="TextBoxWatermarkExtender3" runat="server" TargetControlID="txtPurpose"
                                                WatermarkText="Maximum of 100 characters allowed" >
                                            </cc1:TextBoxWatermarkExtender>
                                            <cc1:FilteredTextBoxExtender ID="FilteredTextBoxExtender3" runat="server" FilterMode="InvalidChars"
                                                InvalidChars="<>`~!@#$%^*=+|{}[]" TargetControlID="txtPurpose">
                                            </cc1:FilteredTextBoxExtender>
                                           <%-- <cc1:MaskedEditExtender ID="MaskedEditExtender1" runat="server" Mask="?{100}" TargetControlID="txtPurpose"
                                                PromptCharacter="" />--%>
                                        </div>
                                    </div>
                                    <div class="form-group">
                                        <label for="inputPassword1" class="col-lg-2 col-md-2 control-label">
                                            <span class="star">*</span> Reporting to:</label>
                                        <div class="col-lg-4 col-md-4">
                                            <asp:DropDownList ID="ddlReportTo" runat="server" CssClass="form-control" ToolTip="Please select your 'Leave approving authority'" />
                                        </div>
                                        <label for="inputPassword1" class="col-lg-2 col-md-2 control-label">
                                            <span class="star">*</span> Address for Communication :</label>
                                        <div class="col-lg-4 col-md-4">
                                            <asp:TextBox ID="txtAddress" runat="server" MaxLength="100" TextMode="MultiLine"
                                                CssClass="form-control" 
                                                ToolTip="Please enter 'address for communication'" />
                                            <cc1:FilteredTextBoxExtender ID="FilteredTextBoxExtender5" runat="server" FilterMode="InvalidChars"
                                                InvalidChars="<>`~!@#$%^*=+|{}[]" TargetControlID="txtAddress">
                                            </cc1:FilteredTextBoxExtender>
                                            <cc1:TextBoxWatermarkExtender ID="TextBoxWatermarkExtender5" runat="server" TargetControlID="txtAddress"
                                                WatermarkText="Maximum of 100 characters allowed" >
                                            </cc1:TextBoxWatermarkExtender>
                                           <%-- <cc1:MaskedEditExtender ID="MaskedEditExtender2" runat="server" Mask="?{100}" TargetControlID="txtAddress"
                                                PromptCharacter="" />--%>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <!-- End Horizontal Form -->
                        <!--Start Buttons-->
                        <p class="text-center">
                            <asp:Button ID="btnSubmit" runat="server" CssClass="btn btn-info" Text="Submit" OnClick="btnSubmit_Click"
                                OnClientClick="StartProgressBar()" />
                           
                            <asp:Button ID="btnCancel" runat="server" CssClass="btn btn-info" Text="Cancel" OnClick="btnCancel_Click"
                                Visible="false" />
                            <asp:Button ID="btnReset" runat="server" CssClass="btn btn-info" Text="Reset" OnClick="btnReset_Click" />
                             <cc1:ModalPopupExtender ID="ProgressBarModalPopupExtender" runat="server" BackgroundCssClass="ModalBackground"
                                BehaviorID="ProgressBarModalPopupExtender" TargetControlID="hiddenField" PopupControlID="Panel1" />
                            <asp:Panel ID="Panel1" runat="server" Style="display: none; background-color: #C0C0C0;">
                                <img src="images/loader.gif" alt="" />
                            </asp:Panel>
                            <asp:HiddenField ID="hiddenField" runat="server" />
                            <p>
                            </p>
                            <!--End Buttons-->
                            <p>
                            </p>
                            <p>
                            </p>
                            <p>
                            </p>
                            <p>
                            </p>
                        </p>
                        </ContentTemplate>
                <Triggers>
                    <asp:AsyncPostBackTrigger ControlID="btnSubmit" EventName="Click" />
                </Triggers>
            </asp:UpdatePanel>
        </div>
        <!-- /container -->
        <div class="sticfooter">
            <p style="margin-right: 10px">
                &copy; 2016 CYIENT, All rights reserved.</p>
        </div>
    </form>
</body>
</html>

