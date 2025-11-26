<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="SSO_ErrorMessage.aspx.cs" Inherits="Leave_Attendance.SSO_ErrorMessage" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml" >
<head runat="server">
    <title>:: Welcome to Infotech 4all ::</title>
<link href="images/style.css" rel="stylesheet" type="text/css">
</head>
<body>
    <form id="frmErrorMessage" runat="server">
    <table class="table" border="0" cellspacing="0" cellpadding="0">
 
  <tr> 
    <td align="center" valign="middle" class="bodybg"><table width="589px" border="0" cellspacing="0" cellpadding="0">
        <tr> 
          <td align="left" valign="bottom" style="40px" class="logo_text">Infotech<font color="#D2D1D1">4all</font></td>
        </tr>
        <tr> 
          <td align="left" valign="middle" class="login_top"><em><font color="#FFE56D">Error</font> Message</em></td>
        </tr>
        <tr> 
          <td height="220" align="center" valign="middle"><table width="90%" border="0" cellspacing="0" cellpadding="0">
              <tr>
              <td width="200" align="center" valign="top" style="padding-top: 36px">
                <table width="185" border="0" cellspacing="0" cellpadding="0">
                      <tr> 
                        <td><img src="images/quick_top.gif" width="185" height="31"></td>
                      </tr>
                      <tr> 
                          <td style="border-right: 1px solid #9CD3D2; border-left: 1px solid #9CD3D2; border-bottom: 1px solid #9CD3D2; background-color: #E7EEEE; padding: 5px; padding-left: 16px">
                            <img src="images/new_arrow.png">&nbsp;<a href="https://dynamics.infotech-enterprises.com/sites/DynamicsAx" class="link_new" target="_blank">iHR</a>
                          </td>
                      </tr>
                      <tr> 
                        <td style="border-right: 1px solid #9CD3D2; border-left: 1px solid #9CD3D2; border-bottom: 1px solid #9CD3D2; background-color: #E7EEEE; padding: 5px; padding-left: 16px">
                            <img src="images/new_arrow.png">&nbsp;<a href="https://nsd.nimsoftondemand.com/servicedesk/sso/corp.infotech-enterprises.com" class="link_new" target="_blank">Global HelpDesk</a>
                        </td>
                      </tr>
                       <tr> 
                        <td style="border-right: 1px solid #9CD3D2; border-left: 1px solid #9CD3D2; border-bottom: 1px solid #9CD3D2; background-color: #E7EEEE; padding: 5px; padding-left: 16px">
                            <img src="images/new_arrow.png">&nbsp;<a href="http://e3.infotech-enterprises.com/e3" class="link_new" target="_blank">e3</a>
                        </td>
                      </tr>
                      <tr> 
                        <td style="border-right: 1px solid #9CD3D2; border-left: 1px solid #9CD3D2; border-bottom: 1px solid #9CD3D2; background-color: #E7EEEE; padding: 5px; padding-left: 16px">
                            <img src="images/new_arrow.png">&nbsp;<a href="https://epm.infotech-enterprises.com/PWA" class="link_new" target="_blank">EPM</a>
                        </td>
                      </tr>
                       <tr> 
                        <td style="border-right: 1px solid #9CD3D2; border-left: 1px solid #9CD3D2; border-bottom: 1px solid #9CD3D2; background-color: #E7EEEE; padding: 5px; padding-left: 16px">
                            <img src="images/new_arrow.png">&nbsp;<a href="https://mail.infotech-enterprises.com/owa" class="link_new" target="_blank">Outlook Web App</a>
                        </td>
                      </tr>
                    </table>
                </td> 
                <td height="220"><table width="100%"  border="0" cellpadding="3" cellspacing="0" class="text">
                    <tr> 
                      <td align="left"><div align="center"><asp:Label ID="lblErrMsg" runat = "server" Text=""></asp:Label><br />
                        </div></td>
                    </tr>
                    <tr>
<%--                      <td height="25" align="center">Please contact SSO Administrator 
                        if the problem persists.<br />
                          Please <a href="SSO_Index.aspx" class="redlink"><strong>Click here</strong></a> to 
                          login to the system again.</td>--%>
                            <td height="25" align="center">Please contact SSO Administrator 
                        if the problem persists.<br />
                          Please <asp:LinkButton ID="lnkSignIn" runat="server" CssClass="redlink"><strong>Click here</strong></asp:LinkButton> to 
                          login in as a different user.</td>
                    </tr>
                  </table></td>
              </tr>
            </table></td>
        </tr>
        <tr>
          <td align="right" valign="middle" class="login_bottom">&copy; Copyright 
            2009 Infotech Enterprises Ltd.</td>
        </tr>
      </table></td>
  </tr>
 
</table>

    </form>
</body>
</html>

