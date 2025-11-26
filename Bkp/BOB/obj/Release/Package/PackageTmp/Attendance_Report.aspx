<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Attendance_Report.aspx.cs"
    Inherits="Leave_Attendance.Attendance_Report" ValidateRequest="false" %>


<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="cc1" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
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
    <link rel="shortcut icon" href="images/favicon.ico" type="image/x-icon; charset=binary" />
    <link rel="icon" href="images/favicon.ico" type="image/x-icon; charset=binary" />

    <script src="js_new/jquery-1.10.2.min.js"></script>

    <script src="js_new/bootstrap.min.js"></script>

    <script type="text/javascript">
        if (navigator.appName == "Microsoft Internet Explorer") {
            if (document.documentMode < 9) {
                $('<link rel="stylesheet" type="text/css" href="css_new/ie.css" />').appendTo('head');
            }
        }

        function StartProgressBar() {
            var myExtender = $find('ProgressBarModalPopupExtender');
            myExtender.show();
            return true;
        }

        function fnViewStatusSwipeReg() {
            var screenwidth = 900;
            var screenheight = 510;
            var strURL = "https://e3.infotech-enterprises.com/e3/"

            var txt = "dummy"

            window.open(strURL, txt,
                  "toolbar=no, location=no, directories=no, status=no, menubar=no, scrollbars=yes, resizable=yes, " +
                  "width=" + screenwidth + ",height=" + screenheight + ",top=20, left=20");
        }

    </script>

</head>
<body>
    <form id="frmAttnRpt" runat="server">
        <!--Start Main Header-->
        <div class="container fixed">
            <div class="row hcolor">
                <div class="col-lg-3 col-md-4 col-sm-5">
                    Attendance
                </div>
                <div class="col-lg-9 col-md-8 col-sm-7 text-right" style="font-size: 11pt; margin-top: 4px">
                    <i class="fa fa-user" style="margin-right: 4px"></i><%= Session["UserName"] %>&nbsp;&nbsp;
                </div>
            </div>
            <div class="row gcolor">
                <div class="col-md-3 col-xs-6">
                    <img src="images_new/cyient_logo.png" style="margin-top: 5px">
                </div>
                <div class="col-md-9 col-xs-6" style="font-size: 11pt">
                    <a href="https://mysite.cyient.com/default.aspx">
                        <img src="images_new/Home_icon.png" style="float: right"></a>
                </div>
            </div>
        </div>
        <!--End Main Header-->
        <!-- / Start container -->
        <div class="container cus">
            <!-- Start Header -->
            <div class="panel gcus margin-bottom-10">
                <div class="panel-heading htag">
                    <div class="pagetitle">
                        <i class="fa  fa-arrow-circle-right" style="margin-right: 4px"></i>Attendance Report
                    </div>
                </div>
            </div>
            <!-- End Header -->
            <!--Start Alert-->
            <asp:ScriptManager ID="ScriptManager1" runat="server" AsyncPostBackTimeout="1200"
                OnAsyncPostBackError="ScriptManager1_AsyncPostBackError">
            </asp:ScriptManager>
            <asp:UpdatePanel ID="UpAttnRpt" runat="server">
                <ContentTemplate>
                    <div class="alert alert-warning fade in text-left">
                        <p>
                            <strong>Monthly Attendance Report for the Period : </strong><font color="#ff6600"><strong>
                                <asp:Label ID="lblFrom" runat="server" />
                                to
                        <asp:Label ID="lblTo" runat="server" /></strong></font>
                            <%--- for the purpose of Submitted Attendance regularization slip--%>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
                 <span style="color: rgb(255, 102, 0);">Please refer <strong>Work Status</strong> of My Attendance Report(E3) for <font color="Green"><strong>Holiday </strong></font>status</font>
                 </span>
                        </p>
                    </div>
                    <!--End Alert-->

                    <asp:HiddenField ID="hdnYear" runat="server" />
                    <asp:HiddenField ID="hdnFromDt" runat="server" />
                    <asp:HiddenField ID="hdnToDt" runat="server" />
                    <div class="panel panel-grey margin-bottom-10">
                        <div class="panel-body" style="padding: 5px 15px 5px 15px !important">
                            <div class="form-horizontal" role="form">
                                <div class="form-group">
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

                    <div class="row2 text-right margin-bottom-10">
                        <div class="col-lg-6 col-md-6 col-sm-6 text-left">
                            <font color="#ff0000"><strong>Note:</strong></font> This attendance report is best
                                        viewed in Internet Explorer 7 and above.
                        </div>
                        <div class="col-lg-6 col-md-6 col-sm-6" style="visibility: hidden">
                            <a href='javascript:fnViewStatusSwipeReg()' class="btn-u btn-u-sm btn-u-dark-orange ft"><strong>e3</strong></a>
                            &nbsp;&nbsp;
                        <a href="Swipe_Regularization_Application_New.aspx" class="btn-u btn-u-sm btn-u-dark-orange ft"><strong>Swipe Regularization</strong></a>
                        </div>
                    </div>

                    <tr align="center" valign="top">
                        <td colspan="2">
                            <table width="98%" border="0" cellspacing="0" cellpadding="0">
                                <tr>
                                    <td align="left" class="newf"></td>
                                    <td height="30" align="right" valign="middle" class="mtt"></td>
                                </tr>
                                <div>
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
                                </div>
                                <div class="table-responsive">

                                    <asp:GridView ID="gridAttnRpt"
                                        runat="server" AutoGenerateColumns="false" CssClass="table table-bordered"
                                        AllowPaging="false" ShowFooter="false" OnRowDataBound="gridAttnRpt_RowDataBound">
                                        <Columns>
                                            <asp:TemplateField AccessibleHeaderText="Date" HeaderText="Date" HeaderStyle-HorizontalAlign="center">
                                                <ItemStyle HorizontalAlign="center" />
                                                <ItemTemplate>
                                                    <asp:Label ID="lblDate" runat="server" Text='<%# Bind("DATE")%>'></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField AccessibleHeaderText="Day" HeaderText="Day" HeaderStyle-HorizontalAlign="center">
                                                <ItemStyle HorizontalAlign="center" />
                                                <ItemTemplate>
                                                    <asp:Label ID="lblDay" runat="server" Text='<%# Bind("DAY")%>'></asp:Label>
                                                </ItemTemplate>
                                                <HeaderStyle />
                                            </asp:TemplateField>
                                            <asp:TemplateField AccessibleHeaderText="In Time" HeaderText="In Time" HeaderStyle-HorizontalAlign="center">
                                                <ItemStyle HorizontalAlign="center" />
                                                <ItemTemplate>
                                                    <asp:Label ID="lblInTime" runat="server" Text='<%# Bind("INTIME")%>'></asp:Label>
                                                </ItemTemplate>
                                                <HeaderStyle />
                                            </asp:TemplateField>
                                            <asp:TemplateField AccessibleHeaderText="Shift" HeaderText="Shift" HeaderStyle-HorizontalAlign="center">
                                                <ItemStyle HorizontalAlign="center" />
                                                <ItemTemplate>
                                                    <asp:Label ID="lblShift" runat="server" Text='<%# Bind("SHIFT")%>'></asp:Label>
                                                </ItemTemplate>
                                                <HeaderStyle />
                                            </asp:TemplateField>
                                            <asp:TemplateField AccessibleHeaderText="Required Hours" HeaderText="Required Hours"
                                                HeaderStyle-HorizontalAlign="center">
                                                <ItemStyle HorizontalAlign="Center" />
                                                <ItemTemplate>
                                                    <asp:Label ID="lblReqHrs" runat="server" Text='<%# Bind("REQHRS")%>'></asp:Label>
                                                </ItemTemplate>
                                                <HeaderStyle />
                                                <ItemStyle />
                                            </asp:TemplateField>
                                            <asp:TemplateField AccessibleHeaderText="Out Time" HeaderText="Out Time" HeaderStyle-HorizontalAlign="center">
                                                <ItemStyle HorizontalAlign="Center" />
                                                <ItemTemplate>
                                                    <asp:Label ID="lblOutTime" runat="server" Text='<%# DataBinder.Eval(Container.DataItem, "OUTTIME")%>' />
                                                </ItemTemplate>
                                                <HeaderStyle />
                                                <ItemStyle />
                                            </asp:TemplateField>
                                            <asp:TemplateField AccessibleHeaderText="Total Hours" HeaderText="Total Hours" HeaderStyle-HorizontalAlign="center">
                                                <ItemStyle HorizontalAlign="Center" />
                                                <ItemTemplate>
                                                    <asp:Label ID="lblTotalHrs" runat="server" Text='<%# DataBinder.Eval(Container.DataItem, "TOTALHRS")%>' />
                                                </ItemTemplate>
                                                <HeaderStyle />
                                                <ItemStyle />
                                            </asp:TemplateField>
                                            <asp:TemplateField AccessibleHeaderText="Less Hours" HeaderText="Less Hours" HeaderStyle-HorizontalAlign="center">
                                                <ItemStyle HorizontalAlign="Center" />
                                                <ItemTemplate>
                                                    <asp:Label ID="lblLessHrs" runat="server" Text='<%# DataBinder.Eval(Container.DataItem, "LESSHRS")%>' />
                                                </ItemTemplate>
                                                <HeaderStyle />
                                                <ItemStyle />
                                            </asp:TemplateField>
                                            <asp:TemplateField AccessibleHeaderText="Remarks(ADMIN)" HeaderText="Remarks(ADMIN)"
                                                HeaderStyle-HorizontalAlign="center">
                                                <ItemStyle HorizontalAlign="Center" />
                                                <ItemTemplate>
                                                    <asp:Label ID="lblRemarks" runat="server" Text='<%# DataBinder.Eval(Container.DataItem, "REMARKS")%>' />
                                                </ItemTemplate>
                                                <HeaderStyle />
                                                <ItemStyle />
                                            </asp:TemplateField>
                                            <asp:TemplateField AccessibleHeaderText="Actual Status" HeaderText="Actual Status"
                                                HeaderStyle-HorizontalAlign="center">
                                                <ItemStyle HorizontalAlign="Center" />
                                                <ItemTemplate>
                                                    <asp:Label ID="lblAS" runat="server" Text='<%# DataBinder.Eval(Container.DataItem, "AS")%>' />
                                                </ItemTemplate>
                                                <HeaderStyle />
                                                <ItemStyle />
                                            </asp:TemplateField>
                                            <asp:TemplateField AccessibleHeaderText="Modified Status" HeaderText="Modified Status"
                                                HeaderStyle-HorizontalAlign="center">
                                                <ItemStyle HorizontalAlign="Center" />
                                                <ItemTemplate>
                                                    <asp:Label ID="lblMS" runat="server" Text='<%# DataBinder.Eval(Container.DataItem, "MS")%>' />
                                                </ItemTemplate>
                                                <HeaderStyle />
                                                <ItemStyle />
                                            </asp:TemplateField>
                                            <asp:TemplateField AccessibleHeaderText="Remarks" HeaderText="Remarks" HeaderStyle-HorizontalAlign="center">
                                                <ItemStyle HorizontalAlign="Center" Font-Bold="true" />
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





                                </div>
                </ContentTemplate>
            </asp:UpdatePanel>
        </div>
        <div style="margin-bottom: 70px">
            <table border="0" width="100%" class="newf">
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

        </div>
    </form>

</body>
</html>
