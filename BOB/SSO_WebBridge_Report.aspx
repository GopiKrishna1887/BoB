<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="SSO_WebBridge_Report.aspx.cs" Inherits="Leave_Attendance.SSO_WebBridge_Report" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<title>:: Welcome to Web-Bridge</title>
<meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1" />
<link href="includes/style_webbridge.css" rel="stylesheet" type="text/css"/>
<script language="javascript" type="text/javascript" src="../includes/validate_Support.js"></script>
</head>

<body>
<form id="form1" runat="server"> 
<table width="100%" border="0" cellspacing="0" cellpadding="0" height="100%">
  <tr> 
    <td height="20">&nbsp;</td>
  </tr>
  <tr> 
    <td align="center" valign="top"><table width="98%" border="0" cellspacing="0" cellpadding="0">
        <tr> 
          <td valign="middle" class="header">USER PRIVILEGES</td>
        </tr>
       
        <tr class="tr"> 
          <td align="left" valign="top">
          <table width="100%" border="0" cellspacing="0" cellpadding="0">
              <tr> 
                <td>
                    <asp:GridView ID="gvWebBridegeUP" runat="Server" AutoGenerateColumns="true" 
                                bordercolorlight="#AEAEAE"  bordercolordark="#AEAEAE" BorderColor="#AEAEAE"
                                   BackColor="#ffffff" BorderWidth="1" CellPadding="1" CellSpacing="0" 
                                   CssClass="tb" HeaderStyle-CssClass="tr" 
                                   HeaderStyle-Font-Bold="False" 
                                   Font-Bold="false"
                                   Width="100%">
                                </asp:GridView>
                </td>
              </tr>
            </table></td>
        </tr>
        <tr> 
          <td class="text">
            No. of Active Users : <asp:Label ID="lblUserActive" runat="server"></asp:Label>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
            No. of Expired Users : <asp:Label ID="lblUserInActive" runat="server"></asp:Label>
          </td>
        </tr>
        <tr> 
          <td height="40" align="center">
              <asp:Button ID="btnExporttoExcel" runat="server" CssClass="butt" Text="Export to Excel"  OnClick ="btnExporttoExcel_Click"  />
              <asp:Button ID="btnExit" runat="server" CssClass="butt2" Text="Close" OnClick ="btnExporttoExcel_Click"   />
          </td>
          
            
          
        </tr>
         
        <tr>
          <td>&nbsp;</td>
        </tr>
      </table></td>
  </tr>
  <tr>
    <td height="20">&nbsp;</td>
  </tr>
</table>
</form>
</body>
</html>

