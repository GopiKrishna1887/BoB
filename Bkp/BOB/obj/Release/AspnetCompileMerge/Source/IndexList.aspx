<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="IndexList.aspx.cs" Inherits="Leave_Attendance.IndexList" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="X-UA-Compatible" content="IE=Edge" />
    <title>:: Welcome to CYIENT :: </title>
    <meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1" />
    <meta http-equiv="X-UA-Compatible" content="IE=IEVersion" />
    <meta http-equiv="X-UA-Compatible" content="IE=Edge" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />

    <link href="css_new/bootstrap.css" rel="stylesheet" type="text/css" />
    <link href="css_new/app.css" rel="stylesheet" type="text/css" />
    <link href="css_new/custom.css" rel="stylesheet" type="text/css" />
    <link href="css_new/font-awesome.css" rel="stylesheet" type="text/css" />
    <link rel="shortcut icon" href="images_new/favicon.ico" type="image/x-icon; charset=binary" />
    <link rel="icon" href="images_new/favicon.ico" type="image/x-icon; charset=binary" />


    <script src="js_new/jquery-1.10.2.min.js"></script>

    <script src="js_new/bootstrap.min.js"></script>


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
                &copy; 2016 CYIENT, All rights reserved.
            </p>
        </div>
        <div class="container fixed">
            <div class="row hcolor">
                <div class="col-lg-3 col-md-4 col-sm-5">
                    Leave
                </div>
                <div class="col-lg-9 col-md-8 col-sm-7 text-right" style="font-size: 11pt; margin-top: 4px">
                    <i class="fa fa-user" style="margin-right: 4px"></i>
                    <%= Session["UserName"].ToString() %>
                    &nbsp;&nbsp;
                </div>
            </div>
            <div class="row gcolor">
                <div class="col-md-3 col-xs-6">
                    <img src="images_new/cyient_logo.png" style="margin-top: 5px">
                </div>
                <div class="col-md-9 col-xs-6" style="font-size: 11pt">
                    <a href="IndexList.aspx">
                        <img src="images_new/Home_icon.png" style="float: right"></a>
                </div>
            </div>
        </div>
        <div class="container cus">
            <div class="panel gcus margin-bottom-10">
                <div class="panel-heading htag">
                    <div class="pagetitle">
                        <i class="fa  fa-arrow-circle-right" style="margin-right: 4px"></i>LEAVE / ATTENDANCE
                    </div>
                </div>
            </div>

        </div>



        <table cellspacing="0" cellpadding="0" width="100%" border="0">
            <tbody>

                <tr>
                    <td width="100%" valign="top">
                        <form id="frmIndex" runat="server">

                            <div>
                                <table>
                                    <tr>
                                        <td>
                                            <ul>
                                                <li>
                                                    <asp:HyperLink runat="server" Target="_blank" Font-Underline="false" ID="hlAppOndutyOnsite" NavigateUrl="~/Leave_Application_OnDuty-OnSite.aspx">Apply On duty/Onsite</asp:HyperLink>
                                                </li>
                                            </ul>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td>
                                            <ul>
                                                <li>
                                                    <asp:HyperLink runat="server" Target="_blank" Font-Underline="false" ID="hlStatusOndutyOnSite" NavigateUrl="~/Leave_Status.aspx">Status &#8211; On Duty/On Site</asp:HyperLink>
                                                </li>
                                            </ul>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td>
                                            <ul>
                                                <li>
                                                    <asp:HyperLink runat="server" Target="_blank" Font-Underline="false" ID="hlMySwipeDet" NavigateUrl="~/Attendance_Report.aspx">My Swipe Details</asp:HyperLink>
                                                </li>
                                            </ul>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td>
                                            <ul>
                                                <li>
                                                    <asp:HyperLink runat="server" Target="_blank" Font-Underline="false" ID="hlViewAttDets" NavigateUrl="~/Attendance_Report_Master.aspx">View Attendance Details</asp:HyperLink>
                                                </li>
                                            </ul>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td>
                                            <ul>
                                                <li>
                                                    <asp:HyperLink runat="server" Target="_blank" Font-Underline="false" ID="hlViewOnDutyOnSiteDet" NavigateUrl="~/Leave_Onduty_Dtls.aspx">View &#8211; On Duty / On Site Details</asp:HyperLink>
                                                </li>
                                            </ul>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td>
                                            <ul>
                                                <li>
                                                    <asp:HyperLink runat="server" Target="_blank" Font-Underline="false" ID="hlOnDutyOnSiteApp" NavigateUrl="~/Leave_Application_Approval.aspx">On Duty/On Site Approvals</asp:HyperLink>
                                                </li>
                                            </ul>
                                        </td>
                                    </tr>
                                </table>
                                <div class="container cus">
                                    <div class="panel gcus margin-bottom-10">
                                        <div class="panel-heading htag">
                                            <div class="pagetitle">
                                                <i class="fa  fa-arrow-circle-right" style="margin-right: 4px"></i>Self-Services
                                            </div>
                                        </div>
                                    </div>

                                </div>


                                <table>
                                    <tr>
                                        <td></td>

                                    </tr>
                                    <tr>
                                        <td>
                                            <ul>
                                                <li>
                                                    <asp:HyperLink runat="server" Target="_blank" Font-Underline="false" ID="hlMedInsurECard" NavigateUrl="~/e-card_2016.aspx">Medical Insurance e-Card</asp:HyperLink>
                                                </li>
                                            </ul>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td>
                                            <ul>
                                                <li>
                                                    <asp:HyperLink runat="server" Target="_blank" Font-Underline="false" ID="hlBouquetofbenefits" NavigateUrl="~/mBA.aspx">Bouquet of benefits</asp:HyperLink>
                                                </li>
                                            </ul>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td>
                                            <asp:Label runat="server" Text="" ID="lbl_error" Font-Names="Arial" Font-Size="20Px"></asp:Label>
                                        </td>
                                    </tr>
                                </table>


                                <div class="container cus" id="divForm16" visible="false" runat="server">
                                    <div class="panel gcus margin-bottom-10">
                                        <div class="panel-heading htag">
                                            <div class="pagetitle">
                                                <i class="fa  fa-arrow-circle-right" style="margin-right: 4px"></i>Form-16
                                            </div>
                                        </div>
                                    </div>

                                </div>


                                <table id="tblForm16" runat="server" visible="false">
                                    <tr>
                                        <td></td>

                                    </tr>
                                    <tr>
                                        <td>
                                            <ul>
                                                <li>
                                                    <asp:HyperLink runat="server" Target="_blank" Font-Underline="false" ID="hpForm16AnnEarnings">Form16_AnnualEarnings</asp:HyperLink>
                                                </li>
                                            </ul>
                                        </td>
                                    </tr>
                                </table>
                            </div>
                    </td>
                </tr>
            </tbody>
        </table>
    </form>
</body>
</html>
