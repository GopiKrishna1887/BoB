<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="OTPDetails.aspx.cs" Inherits="Leave_Attendance.OTPDetails" %>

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
<body>
    <form id="frmOTPDetails" runat="server">
        <div class="sticfooter">
            <p style="margin-right: 10px">
                &copy; 2016 CYIENT, All rights reserved.
            </p>
        </div>
        <div class="container fixed">
            <div class="row hcolor">
                <div class="col-lg-3 col-md-4 col-sm-5">
                    OTP Details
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
                    <a href="https://mysite.cyient.com/default.aspx">
                        <img src="images_new/Home_icon.png" style="float: right"></a>
                </div>
            </div>
        </div>
        &nbsp;

        <div>
            <table>
                <tr>
                    <td>Employee No.
                    </td>
                    <td>&nbsp;
                    </td>
                    <td>
                        <asp:TextBox runat="server" ID="txtEmployee"></asp:TextBox>
                    </td>
                     <td>
                        <asp:DropDownList runat="server" ID="ddlStatus">
                            <asp:ListItem Selected="True" Text="0" Value="Select"></asp:ListItem>
                            <asp:ListItem Text="Active" Value="1"></asp:ListItem>
                            <asp:ListItem Text="Close" Value="Select"></asp:ListItem>
                        </asp:DropDownList>
                    </td>
                </tr>

            </table>

        </div>

       <%-- <table cellspacing="0" cellpadding="0" width="100%" border="0">
            <tbody>

                <tr>
                    <td width="100%" valign="top">

                        <div>
                            <table>
                                <tr>
                                    <td></td>
                                </tr>

                            </table>





                        </div>
                    </td>
                </tr>
            </tbody>
        </table>--%>
    </form>
</body>
</html>
