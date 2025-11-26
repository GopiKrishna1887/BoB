<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Associate_Search.aspx.cs" Inherits="Leave_Attendance.Associate_Search" %>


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

    <script src="Includes/Validate_support.js" type="text/javascript"></script>


    <%--<link href="images/style.css" rel="stylesheet" type="text/css" />
    <link href="includes/style.css" type="text/css" rel="stylesheet" />
    <link href="Includes/HRstyle.css" rel="stylesheet" type="text/css" />
    <link href="Includes/Page_Lockout.css" rel="stylesheet" type="text/css" />--%>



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



    </script>
    <script language="javascript" type="text/javascript">



        function fnGo() {
            if (emptyCheck(document.getElementById("txtAssoc")) == false) {
                if (alphaNumCheck1(document.getElementById("txtAssoc").value) == false) {
                    alert("Please enter Alphanumerics only for AssociateNo:/Name");
                    document.getElementById("txtAssoc").focus();
                    return false;
                }

            }
            if (emptyCheck(document.getElementById("txtAssoc")) == true) {
                if (document.frmAssocSearch.ddlLoc.value == "") {
                    alert("Please select location")
                    document.frmAssocSearch.ddlLoc.focus();
                    return false;
                }

                if (document.frmAssocSearch.ddlVert.value == "") {
                    alert("Please select vertical")
                    document.frmAssocSearch.ddlVert.focus();
                    return false;
                }

                if (document.frmAssocSearch.ddlDept.value == "") {
                    alert("Please select department")
                    document.frmAssocSearch.ddlDept.focus();
                    return false;
                }
            }

            //document.frmActionTracker.btnSubmit.style.visibility="hidden";   
            //document.frmAssocSearch.btnGo.style.visibility = "hidden";

            document.getElementById("btnGo").style.visibility = "hidden";
            mesgdiv.innerText = ''
            mesgdiv.innerHTML = '<B>' + 'Searching selected associates please wait...' + '<B>';
            return true;
        }


        function fnSubmit() {

            var count = 0;
            var cntlChk
            var strEmpNo
            var strAllEmpNo
            var blnFlag
            var j
            strEmpNo = ""
            strAllEmpNo = ""
            //alert(typeof(document.all.rpcktd))
            if (typeof (document.all.rpcktd) == 'undefined') {
                alert("No Rows selected")
                return false;
            }
            else {//rpcktd
                //rptAssList_ctl31_chkSel
                if (typeof (document.all.rpcktd.length) != 'undefined') {
                    for (var i = 0; i <= document.all.rpcktd.length; i++) {
                        if (i < 10) {
                            cntlChk = eval("document.getElementById('rptAssList_rbtnSel_" + i + "')")
                            strEmpNo = eval("document.getElementById('rptAssList_txtEmpNo_" + i + "')")
                        }
                        else {
                            //  cntlChk = eval("document.getElementById('rptAssList_ctl" + i + "_rbtnSel')")//rptAssList_rbtnSel_1
                            // strEmpNo = eval("document.getElementById('rptAssList_ctl" + i + "_txtEmpNo')")//rptAssList_txtEmpNo_1

                            cntlChk = eval("document.getElementById('rptAssList_rbtnSel_" + i + "')")//rptAssList_rbtnSel_1
                            strEmpNo = eval("document.getElementById('rptAssList_txtEmpNo_" + i + "')")//rptAssList_txtEmpNo_1
                        }

                        if (cntlChk != null) {
                            //if(cntlChk.checked == true)
                            if (cntlChk.checked == true) {
                                strAllEmpNo = strEmpNo.value
                                count = count + 1
                            }
                        }

                    }// end of for loop	   

                }
                else {
                    strEmpNo = eval("document.getElementById('rptAssList_txtEmpNo_" + i + "')")
                    cntlChk = eval("document.getElementById('rptAssList_rbtnSel_" + i + "')")

                    if (cntlChk.checked == true) {
                        strAllEmpNo = strEmpNo.value
                        count = count + 1
                        //alert("single")
                    }
                }// end of if
            } // end of main if   

            if (count == 0) {
                alert("No row(s) selected")
                return false
            }

            if (window.opener != null && !window.opener.closed) {
                var txtName = window.opener.document.getElementById("txtEmpno");
                txtName.value = strAllEmpNo;//document.getElementById("ddlNames").value;
            }
            window.close();



            //var strCntrl;
            //strCntrl = "opener." + document.frmAssocSearch.hdnQueryStrng.value + ".txtEmpno"
            //strCntrl = eval(strCntrl)
            //strCntrl.value = strAllEmpNo
            //window.close();
            return true
        }

        function SetUniqueRadioButton(nameregex, current) {
            re = new RegExp(nameregex);
            for (i = 0; i < document.forms[0].elements.length; i++) {
                elm = document.forms[0].elements[i];
                if (elm.type == 'radio') {
                    if (re.test(elm.name)) {
                        elm.checked = false;
                    }
                }
            }
            current.checked = true;
        }

        function alphaNumCheck1(str) {
            //alert("PIncode");
            string1 = "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ ";


            string2 = str.toUpperCase();
            for (i = 0; i < string2.length; i++) {
                if (string1.indexOf(string2.charAt(i)) < 0)
                    return false
            }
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

<body leftmargin="0" topmargin="0" rightmargin="0" bottommargin="0">

    <div class="container fixed">
        <div class="row hcolor">
            <div class="col-lg-3 col-md-4 col-sm-5">
                Select Associate
            </div>

        </div>

    </div>

    <br />
    <br />






    <table cellspacing="0" cellpadding="0" width="100%" border="0">
        <tbody>

            <tr>
                <td width="100%" valign="top">
                    <form id="frmAssocSearch" runat="server">
                        <asp:ScriptManager ID="ScrAbsc" runat="server" />
                        <asp:UpdatePanel ID="Updt" runat="server">
                            <ContentTemplate>
                                <table cellspacing="0" cellpadding="0" width="100%" border="0">
                                    <tbody>


                                        <tr align="center">
                                            <td valign="top">
                                                <table width="98%" border="0" cellspacing="0" cellpadding="0" class="newf">
                                                    <tr>
                                                        <td>&nbsp;</td>
                                                    </tr>
                                                    <tr>
                                                        <td valign="top">
                                                            <table width="100%" border="0" cellspacing="1" cellpadding="2" class="table-bordered">


                                                                <tr>
                                                                    <th><strong><font color="#ff0000">*</font>
                                                                        Location:</strong></th>
                                                                    <td width="30%" class="td">
                                                                        <asp:DropDownList ID="ddlLoc" runat="server" CssClass="form-control"></asp:DropDownList>
                                                                    </td>
                                                                    <th><strong><font color="#ff0000">*</font>
                                                                        Vertical:</strong></th>
                                                                    <td class="td">
                                                                        <asp:DropDownList ID="ddlVert" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlVert_SelectedIndexChanged">
                                                                        </asp:DropDownList>
                                                                    </td>
                                                                </tr>
                                                                <tr align="left" class="tr1">
                                                                    <th><strong><font color="#ff0000">*</font>
                                                                        Department:</strong></th>
                                                                    <td class="td">
                                                                        <asp:DropDownList ID="ddlDept" runat="server" CssClass="form-control">
                                                                        </asp:DropDownList>
                                                                    </td>
                                                                    <th><strong><font color="#ff0000">*</font>
                                                                        Associate ID/Name:</strong></th>
                                                                    <td class="td">
                                                                        <asp:TextBox ID="txtAssoc" runat="server" MaxLength="10" CssClass="form-control"></asp:TextBox>
                                                                    </td>
                                                                </tr>
                                                            </table>
                                                        </td>
                                                    </tr>
                                                    <tr>
                                                        <td height="35" align="center" valign="middle">
                                                            <asp:Button ID="btnGo" runat="server" CssClass="btn btn-info btn-sm" Text="Go" OnClick="btnGo_Click" />
                                                            <asp:Button ID="btnSelTop" runat="server" CssClass="btn btn-info btn-sm" Text="Select" />
                                                        </td>
                                                    </tr>
                                                    <tr>
                                                        <td align="center" valign="middle" style="height: 25px">
                                                            <font face="Verdana" size="2" color="red">
                                                                <div name="mesgdiv" id="mesgdiv">
                                                                    <b></b>
                                                                </div>
                                                            </font>
                                                        </td>
                                                    </tr>
                                                    <tr>
                                                        <td align="center" valign="top" style="height: 38px">

                                                            <table border="0" width="100%" cellspacing="1" cellpadding="2" class="table-bordered">
                                                                <tr>
                                                                    <th><strong>Sel</strong></th>
                                                                    <th><strong>Associate ID</strong></th>
                                                                    <th><strong>Associate Name</strong></th>
                                                                    <th><strong>Designation</strong></th>
                                                                </tr>
                                                                <asp:Repeater ID="rptAssList" runat="server">
                                                                    <ItemTemplate>
                                                                        <tr align="center" bgcolor="#ffffff" class="mtt2">
                                                                            <!--<td>   Container.ItemIndex + 1</td>-->
                                                                            <td bgcolor="#FFFFFF" id="rpcktd" height="20" class="mtt2">
                                                                                <asp:RadioButton ID="rbtnSel" runat="server" GroupName="Select" onclick="SetUniqueRadioButton('rptAssList.*Select',this)" />
                                                                            </td>
                                                                            <td align="center">
                                                                                <asp:TextBox ID="txtEmpNo" CssClass="textfield" runat="server" ReadOnly="true" BackColor="white" BorderStyle="none" Width="40px" Text='<%# DataBinder.Eval(Container, "DataItem.EMPNO") %>'>
                                                                                </asp:TextBox>
                                                                            </td>
                                                                            <td align="left">
                                                                                <%#DataBinder.Eval(Container.DataItem, "NAME")%>
                                                                            </td>
                                                                            <td>
                                                                                <%#DataBinder.Eval(Container.DataItem, "DESGGRADE")%>
                                                                            </td>
                                                                        </tr>
                                                                    </ItemTemplate>
                                                                </asp:Repeater>
                                                                <tr bgcolor="#ffffff" id="trRow" runat="server" visible="false">
                                                                    <td colspan="4" align="center" class="hl">
                                                                        <asp:Label ID="lblMsg" runat="server" Visible="false"></asp:Label>
                                                                    </td>
                                                                </tr>
                                                            </table>
                                                        </td>
                                                    </tr>
                                                </table>
                                            </td>
                                        </tr>
                                        <tr align="center">
                                            <td height="33">
                                                <asp:Button ID="btnSelect" runat="server" Text="Select" CssClass="btn btn-info btn-sm" />
                                                <asp:Button ID="btnClose" runat="server" Text="Close" CssClass="btn btn-info btn-sm" />
                                                <asp:HiddenField ID="hdnChkCount" runat="server" Value="0" />
                                            </td>
                                        </tr>
                                    </center>
                                </table>
                                </TD>
              </TR>
              <tr>
                  <td valign="top" bgcolor="#ffffff">
                      <asp:HiddenField ID="hdnQueryStrng" runat="server" />
                  </td>

              </tr>
                                </TABLE>
                            </ContentTemplate>
                        </asp:UpdatePanel>
                    </form>
                </td>
            </tr>
        </tbody>
    </table>
</body>
</html>
