<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ErrMsg.aspx.cs" Inherits="Leave_Attendance.ErrMsg" %>
<%@ Register Src="~/UserControls/Header.ascx"  TagName="Header" TagPrefix="uc1" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml" >
<head id="Head1" runat="server">
    <title>Error Message</title>
</head>
<body leftmargin="0" topmargin="0">
    <form id="form1" runat="server">
        <TABLE cellSpacing=0 cellPadding=0 width="100%" border=0>        
          <TR>
              <uc1:Header ID="Header2" runat="server" />
          </TR>
          <TR>
            <TD align=center valign="top" bgColor=#ffffff><TABLE align="center" cellSpacing=0 cellPadding=0 width="94%" style="border-left:1px solid #528CAD; border-right:1px solid #528CAD; border-bottom:1px solid #528CAD">
              <TBODY>
              <CENTER>
                <TR>
                  <TD width="100%" height=25 align="left" 
                bgColor=50B2EA><P class="ss" style="MARGIN-LEFT: 24px"><strong>Error Message&nbsp;</strong></P></TD>
                  <TD align=right width="50%" bgColor=50B2EA 
                height=25><P style="MARGIN-RIGHT: 15px">&nbsp;</P></TD>
                </TR>
                <TR align="center">
                  <TD width="100%" height="1" colSpan=2></TD>
                </TR>
                
				<TR align="center" valign="top">
                  <TD colSpan=2><table width="95%"  border="0" cellpadding="0" cellspacing="0" class="mtt">
                    
                    <tr>
                      <td height="20" align="right" valign="middle">&nbsp;</td>
                    </tr>
                    <tr>
                      <td align="center" valign="top">
                          <asp:Label ID="lblMesg" runat="server" Text="Label" Font-Names="Verdana" Font-Size="Small" ForeColor="Red"></asp:Label></td>
                    </tr>
                    <tr>
                      <td align="center" valign="top">&nbsp;<asp:Label ID="lblGenMsg" runat="server" Text="Label" Font-Names="Verdana" Font-Size="Small" ForeColor="Red"> Please contact <strong>System Administrator</strong> if the problem persists.</asp:Label></td>
                    </tr>
                    <tr>
                      <td align="center" valign="top">&nbsp;</td>
                    </tr>
                   
                  </table></TD>
                </TR>
				
               
				<TR align="center" valign="top">
                  <TD colSpan=2>&nbsp;</TD>
                </TR>
                <TR align="center">
                  <TD colSpan=2><a href="body.aspx"><img src="images/b_cancel.gif" width="77" height="18" border=0></a></TD>
                </TR>
                <TR align="center">
                  <TD colSpan=2>&nbsp;</TD>
                </TR>
                <TR align="center">
                  <TD colSpan=2>&nbsp;</TD>
                </TR>
                <TR align="center">
                  <TD colSpan=2>&nbsp;</TD>
                </TR>
              </center>
            </TABLE></TD>
          </TR>
          <TR>
            <TD align=middle valign="top" bgColor=#ffffff>&nbsp;</TD>
          </TR>
          
        </TABLE>

    </form>
</body>
</html>

