<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="e-card_2016.aspx.cs"
    Inherits="Leave_Attendance.e_card_2016" %>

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
    <link rel="shortcut icon" href="images/favicon.ico" type="image/x-icon; charset=binary" />
    <link rel="icon" href="images/favicon.ico" type="image/x-icon; charset=binary" />

    <script src="js_new/jquery-1.10.2.min.js"></script>

    <script src="js_new/bootstrap.min.js"></script>

</head>

<body style="margin-left: 0; margin-top: 0; margin-bottom: 0; margin-right: 0;">

    <form id="frmeCard" method="post" runat="server">
        <asp:ScriptManager ID="ScriptManager1" runat="server" AsyncPostBackTimeout="1200">
        </asp:ScriptManager>
        <!--Start Main Header-->
        <div class="container fixed">
            <div class="row hcolor">
                <div class="col-lg-3 col-md-4 col-sm-5">
                    e-Card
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
                        <i class="fa  fa-arrow-circle-right" style="margin-right: 4px"></i>Access for e-Card 
                    </div>
                </div>
            </div>
            <!-- End Header -->
            <div class="row">
                <table width="100%" cellspacing="0" cellpadding="0">

                    <tr>
                        <td style="vertical-align: top; padding-left: 20px" align="left">
                            <table cellspacing="0" cellpadding="0" width="60%" class="mtt">

                                <tr>
                                    <td style="height: 30px; vertical-align: middle;">
                                        <font size="2" color="Black"><b>Mediclaim Insurance  Online e-Card </b></font>
                                    </td>
                                </tr>

                                <tr>
                                    <td style="height: 30px; vertical-align: middle">
                                        <font size="2" color="#008080"><b>Your Password for accessing online e-card &nbsp; is : <font color="#FF0000">
                                            <%=strPWD%>
                                            
                                        </font>
                                        </b></font>
                                    </td>
                                </tr>

                                <tr>
                                    <td style="height: 30px; vertical-align: middle">
                                        <font size="2" color="#008080"><b>Your Corporate ID for accessing online e-card &nbsp; is : <font color="#FF0000">
                                            <%=strCorpId%>
                                            
                                        </font>
                                        </b></font>
                                    </td>
                                </tr>

                                <tr>
                                    <td style="height: 30px; vertical-align: middle" class="mtt">
                                        <font size="2" color="#008080"><b>URL : <a href="http://www.fhpl.net" target="new" class="alink">http://www.fhpl.net</a>
                                        </b></font>
                                    </td>
                                </tr>

                                <tr>
                                    <td style="height: 30px; vertical-align: middle">
                                        <font size="2"><b>Instructions for login :</b></font>
                                    </td>
                                </tr>

                                <tr>
                                    <td style="padding-left: 20px">
                                        <table cellpadding="0" cellspacing="1" class="mtt">
                                            <tr>
                                                <td><font size="2">Step 1 : Logon to: www.fhpl.net</font>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td><font size="2">Step 2 : Click on "Logins" button </font>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td><font size="2">Step 3 : Click on "Employee/Ecard" button</font>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td><font size="2">Step 4 : Type Corporate ID:</font>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td><font size="2">Step 5 : Type UserName:(EMP NO)</font>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td><font size="2">Step 6 : Enter Password</font>
                                                </td>
                                            </tr>
                                        </table>
                                    </td>
                                </tr>

                                <tr>
                                    <td style="height: 20px;">&nbsp;</td>
                                </tr>
                                <tr>
                                    <td style="height: 40px; font-weight: bold" class="mtt">Topup Sum Insured : <%=SumInsured %> </td>
                                </tr>
                                <tr>
                                    <td>
                                        <table width="60%" class="table-bordered">
                                            <tr>
                                                <th style="padding: 5px; font-weight: bold">Corporate ID</th>
                                                <th style="padding: 5px; font-weight: bold">Corporate Name</th>
                                            </tr>
                                            <tr>
                                                <td style="padding: 5px">275</td>
                                                <td style="padding: 5px">Cyient Limited</td>
                                            </tr>
                                            <tr>
                                                <td style="padding: 5px">455</td>
                                                <td style="padding: 5px">Infotech Hall Limited</td>
                                            </tr>
                                        </table>
                                    </td>
                                </tr>

                                <tr>
                                    <td style="height: 40px; vertical-align: middle">
                                        <a href="https://mysite.cyient.com/default.aspx" target="main" class="btn btn-info btn-md">OK</a>
                                    </td>
                                </tr>

                                <tr>
                                    <td style="height: 30px; vertical-align: middle">
                                        <font size="2"><b>&nbsp;Documents related to Mediclaim</b></font>
                                    </td>
                                </tr>

                                <tr>
                                    <td>
                                        <table>
                                            <tr align="left" valign="top">
                                                <td><font size="2">&nbsp;&nbsp;<a href="javascript:void(0)" class="alink" onclick="window.open('documents/Standard Check List for claims Submission.doc','mywindow','');">1)&nbsp;&nbsp;Standard Check List for claims submission</a></font></td>
                                            </tr>
                                            <tr align="left" valign="top">
                                                <td><font size="2">&nbsp;&nbsp;<a href="javascript:void(0)" class="alink" onclick="window.open('MEDICLAIM HELP DESK TIMINGS.doc','mywindow','');">2)&nbsp;&nbsp;Mediclaim Help Desk timings</a></font></td>
                                            </tr>

                                            <tr align="left" valign="top">
                                                <td><font size="2">&nbsp;&nbsp;<a href="javascript:void(0)" class="alink" onclick="window.open('documents/CMIS FAMILY DECLARATION FORM.doc','mywindow','');">3)&nbsp;&nbsp;CMIS family declaration form</a></font></td>
                                            </tr>

                                            <tr align="left" valign="top">
                                                <td><font size="2">&nbsp;&nbsp;<a href="javascript:void(0)" class="alink" onclick="window.open('documents/UNITED INDIA INSURANCE - ClaimForm.pdf','mywindow','');">4)&nbsp;&nbsp;UNITED INDIA INSURANCE CLAIM FORM</a></font></td>
                                            </tr>

                                        </table>
                                    </td>
                                </tr>

                                <tr>
                                    <td style="height: 20px;">&nbsp;</td>
                                </tr>

                            </table>
                        </td>

                        <td style="vertical-align: top;" align="left"></td>
                    </tr>

                </table>
            </div>
        </div>

        <div class="sticfooter">
            <p style="margin-right: 10px">
                &copy; 2016 CYIENT, All rights reserved.
            </p>
        </div>
    </form>
</body>

</html>
