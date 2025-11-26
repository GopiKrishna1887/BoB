<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Form16_HRA.aspx.cs" Inherits="Leave_Attendance.Form16_HRA" EnableEventValidation="false"%>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
    <meta http-equiv="X-UA-Compatible" content="IE=Edge" />
    <title>:: Welcome to CYIENT :: </title>
    <meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1" />
    <meta http-equiv="X-UA-Compatible" content="IE=IEVersion" />
    <meta http-equiv="X-UA-Compatible" content="IE=Edge" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <link href="images/style.css" rel="stylesheet" type="text/css">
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

    <script src="includes/Validate_support.js"></script>

    <script src="includes/CommonGrid.js"></script>

    <script src="includes/CommonValidations.js"></script>

    <script src="includes/Validate_js.js"></script>

    <script language="JavaScript" type="text/JavaScript">
function fnCancel()
{
 this.close();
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
        .table-bordered th, .table-bordered td
        {
            padding: 5px !important;
            font-size: 10pt !important;
            font-family: "Effra" , "Helvetica Neue" , "Segoe UI" !important;
        }
        .cancelClass
        {
            background-image: url('/images/b_cancel1.gif');
        }
        .cancelClass:hover
        {
            background-image: url('/images/b_cancel_over.gif');
        }
    </style>
</head>
<body leftmargin="0" topmargin="0" rightmargin="0" bottommargin="0" onload="MM_preloadImages('images/b_home_over.gif','images/b_submit_hover.gif','images/b_cancel_hover.gif','images/b_reset_hover.gif','images/new_sal_but2.gif','images/new_annual_but2.gif','images/new_pre_but2.gif','images/new_preeh_but2.gif','images/new_cur_but2.gif','images/new_sec80_but2.gif','images/new_sec88_but2.gif')">
    <form id="LeaveAppFrm" 
    runat="server">
    <!--Start Main Header-->
    <div class="container fixed">
        <div class="row hcolor">
            <div class="col-lg-3 col-md-4 col-sm-5">
                Form-16 Details</div>
            <div class="col-lg-9 col-md-8 col-sm-7 text-right" style="font-size: 11pt; margin-top: 4px">
                <i class="fa fa-user" style="margin-right: 4px"></i>
                <%=Session["UserId"].ToString()%>
                &nbsp;&nbsp;</div>
        </div>
        <div class="row gcolor">
            <div class="col-md-3 col-xs-6">
                <img src="images_new/cyient_logo.png" style="margin-top: 5px"></div>
            <div class="col-md-9 col-xs-6 text-right" style="font-size: 11pt">
                <a href="" style="margin-right: 5px">
                    <img src="images_new/help_icon-min.png"></a><a href="Body.aspx"><img src="images_new/Home_icon.png"
                        style="float: right"></a></div>
        </div>
    </div>
    <!--End Main Header-->
    <!-- / Start container -->
    <div class="container cus marb">
        <!-- Start Header -->
        <div class="panel gcus margin-bottom-10">
            <div class="panel-heading htag">
                <div class="pagetitle">
                    <i class="fa  fa-arrow-circle-right"></i>Computation</div>
            </div>
        </div>
        <!-- End Header -->
        <div class="panel panel-grey margin-bottom-10">
            <div class="panel-body">
                <table width="100%" border="0" cellpadding="2" cellspacing="1" bgcolor="#C1C1C1"
                    class="table-bordered">
                    <tr>
                        <th colspan="3">
                            <strong>HRA </strong>
                        </th>
                    </tr>
                    <tr align="left" bgcolor="#FFFFFF">
                        <td align="left" style="width: 30%">
                            Recieved from the Company
                        </td>
                        <td align="left">
                            <%=Math.Round(Convert.ToDecimal(Request.QueryString["1"].ToString()),0)%>
                        </td>
                    </tr>
                    <tr align="left" bgcolor="#FFFFFF">
                        <td align="left">
                            Actual Rent Paid -10% of basic salary
                        </td>
                        <td align="left">
                            <%=Math.Round(Convert.ToDecimal(Request.QueryString["2"].ToString()),0)%>
                        </td>
                    </tr>
                    <tr align="left" bgcolor="#FFFFFF">
                        <td align="left">
                            40% of basic salary (50% in case of Metro city)
                        </td>
                        <td align="left">
                            <%=Math.Round(Convert.ToDecimal(Request.QueryString["3"].ToString()),0)%>
                        </td>
                    </tr>
                </table>
                <div style="padding: 10px" class="text-center">
                    <asp:Button ID="btnCanel" runat="server" CssClass="cancelClass" Height="21" Width="81"
                         OnClientClick="javascript: window.close(); return false" />
                </div>
    </form>
    </div> </div>
</body>
</html>
