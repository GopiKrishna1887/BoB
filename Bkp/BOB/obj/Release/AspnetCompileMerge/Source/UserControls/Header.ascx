<%@ Control Language="C#" AutoEventWireup="true" CodeFile="Header.ascx.cs" Inherits="UserControls_Header" %>
<TABLE cellSpacing=0 cellPadding=0 width="100%" border=0>          
  <TR>
    <TD width="100%" height=13 align=left bgColor=528CAD><TABLE cellSpacing=0 cellPadding=0 width="100%" border=0>
        <TBODY>
          <TR>
            <TD width="22%" height=40><img src="Images/hr_logo5.gif" width="133" height="23"></TD>
            <TD width="73%" height=30 align="right"></TD>
            <TD vAlign=middle align=center width="5%" height=30><a href="body.asp"><img src="images/b_home.gif" alt="Home" name="Image2" width="22" height="22" border="0"></a></TD>
          </TR>
        </TBODY>
    </TABLE></TD>
  </TR>
  <TR>
    <TD width="100%" align=middle valign="top" bgColor=#ffffff><DIV align=center>
      <table width="1004" border="0" cellpadding="0" cellspacing="0" class="mtt">
        <tr>
          <td width="30" bgcolor="528CAD">&nbsp;</td>
          <td align="right" colspan="6"><span class="hl"><strong><%=System.DateTime.Now.DayOfWeek%>,&nbsp;<%=strMonthName%>&nbsp;<%=System.DateTime.Now.Day%>,&nbsp;<%=System.DateTime.Now.Year%></strong></span>&nbsp;&nbsp;&nbsp;</td>
          <td width="31" height="25" bgcolor="528CAD">&nbsp;</td>
        </tr>
      </table>
    </DIV></TD>
  </TR>  
</TABLE>
