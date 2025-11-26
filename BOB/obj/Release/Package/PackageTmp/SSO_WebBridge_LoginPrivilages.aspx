<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="SSO_WebBridge_LoginPrivilages.aspx.cs" Inherits="Leave_Attendance.SSO_WebBridge_LoginPrivilages" %>
<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="ajaxToolkit" %>
<!DOCTYPE html>

<html>
<head runat="server">
<title>Untitled Document</title>
<meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1">
<style type="text/css">
.tafont
{
font-family: arial;
font-size: 12px;
color: #000000
}
.tabutton
{
background-color: #FAEEB1;
font-family: arial;
font-size: 11px
color: #000000;
border: 1px solid #676E75

}

</style>

<script language="JavaScript" type ="text/javascript" src="Includes/Validate_support.js"></script>
<script language="JavaScript" type="text/JavaScript">
        
function FnDataValidate()
{

        if(hasOnlySpaces(document.getElementById("txtEmpNo").value))
            {
                alert("Please Enter Employee ID")            
                document.getElementById("txtEmpNo").focus();
                return false;
            }
        if(emptyCheck(document.getElementById("txtEmpNo")))
            {
                alert("Please Enter Employee ID");
                document.getElementById("txtEmpNo").focus();
                return false;
            }
}
     </script>
</head>

<body topmargin="0" rightmargin="0" leftmargin="0" bottommargin="0" bgcolor="#EBEFF2">

 <form id="form1" runat="server">
    <ajaxToolkit:ToolkitScriptManager runat="server" ID="ScriptManager1" />
<table width="100%" border="0" cellspacing="0" cellpadding="0">
  <tr>
    <td style="padding: 10px"><table width="100%" border="0" cellspacing="1" cellpadding="0" class="tafont">
        <tr> 
          <td colspan="4" style="background-color: #B6CFE6; padding: 5px">Login 
            Privileges</td>
        </tr>
        <tr> 
          <td>Employee No: 
                <asp:TextBox ID="txtEmpNo" style="WIDTH: 80px; HEIGHT: 21px" size="5" Width="200px" MaxLength="8" runat="server"></asp:TextBox>
                <ajaxToolkit:FilteredTextBoxExtender ID="ftxte" runat="server"  ValidChars="1234567890" TargetControlID="txtEmpNo"></ajaxToolkit:FilteredTextBoxExtender>                      
                <asp:Button ID="btnSubmit" runat="server" CssClass="tabutton" Text="Submit" OnClick="btnSubmit_Click" />
          </td>
          <td>Employee Name:
          <asp:TextBox ID="txtName" runat="server" ReadOnly="true" Height="21px" Width="299px"></asp:TextBox>
          </td>
          <td align="right">
          <asp:Button ID="btnModify" runat="server" CssClass="tabutton" Text="Modify" OnClick="btnModify_Click" />
          </td>
        </tr>
        <tr> 
          <td height="30" colspan="4" align="center">
          <asp:Button ID="btnSub" runat="server" CssClass="tabutton" Text="Submit" OnClick ="btnSubmit_Click" />
          <asp:Button ID="btnCan" runat="server" CssClass="tabutton" Text="Cancel" OnClick="btnCancel_Click" />
          <asp:Button ID="btnReset" runat="server" CssClass="tabutton" Text="Reset" OnClick="btnReset_Click" />
           
          </td>
        </tr>
       <%-- <tr> 
          <td colspan="4" style="background-color: #B6CFE6; padding: 5px">
          <table width="100%" border="0" cellspacing="1" cellpadding="3" class="tafont" style="border: 1px solid #B3B3B3">
              <tr style="background-color: #B3B3B3"> 
                <td width="25%">Section/ Application</td>
                <td width="25%" align="center">Active</td>
                <td width="25%" align="center">InActive</td>
                <td>User Group</td>
              </tr>
              <tr> 
                <td>Customer</td>
                <td align="center">&nbsp;</td>
                <td align="center">&nbsp;</td>
                <td>&nbsp;</td>
              </tr>
              <tr style="background-color: #FFC54E"> 
                <td>Bombardier</td>
                <td align="center"> <input type="radio" name="radiobutton" value="radiobutton"> 
                </td>
                <td align="center"><input type="radio" name="radiobutton" value="radiobutton"></td>
                <td> <select name="select" class="tafont">
                    <option>User Group</option>
                  </select> </td>
              </tr>
            </table></td>
        </tr>--%>
        <tr> 
   <td colspan="4" style="background-color: #B6CFE6; padding: 5px">
   <table width="100%" border="0" cellspacing="1" cellpadding="3" class="tafont" style="border: 1px solid #B3B3B3">
    <tr style="background-color: #B3B3B3"> 
    <td width="25%">WebBridge Transactions</td>
    <td width="25%" align="center">Active<%--(
    <asp:Label ID="lblAct" runat="server"></asp:Label>)--%>
    </td>
    <td width="25%" align="center">InActive
    <%--(<asp:Label ID="lblInact" runat="server"></asp:Label>)--%>
    </td>
    <td>User Group</td>
    </tr>
 <%--   <tr> 
                <td>Customer</td>
                <td align="center">&nbsp;</td>
                <td align="center">&nbsp;</td>
                <td>&nbsp;</td>
        </tr>--%>
      
        
	</table>
	<table width="100%" border="0" cellspacing="1" cellpadding="3" class="tafont" style="border: 1px solid #B3B3B3">
     <tr style="background-color: #F9DA9A"> 
                <td>
				<asp:GridView ID="gvSubCategory" runat="Server"  
				bordercolorlight="#AEAEAE"  bordercolordark="#AEAEAE" BorderColor="#AEAEAE"
                BackColor="#ffffff" BorderWidth="1" CellPadding="1" CellSpacing="0" 
                AutoGenerateColumns="false" ShowHeader="false" OnRowCreated="gvCategoryRowCrtd"
                CssClass="tafont" HeaderStyle-CssClass="tr" HeaderStyle-Font-Bold="False" 
                Font-Bold="false"  Width="100%">
                                   
                <Columns >
                <asp:TemplateField ItemStyle-Width="25%">
                <ItemTemplate>   
                <asp:Label ID="lblSubCat" runat="server" Visible="false" Text='<%# Eval("Name") %>' ></asp:Label>     
                <asp:Label ID="lblSSOName" runat="server" Text='<%# Eval("SName") %>' ></asp:Label>                            
                </ItemTemplate>
                </asp:TemplateField> 
                                   
                <asp:TemplateField ItemStyle-Width="25%"  ItemStyle-HorizontalAlign="Center">
                <ItemTemplate>
                <asp:RadioButton ID="rbtnActive" GroupName="IA" runat="server" style="background-color:#ffffff" />
                </ItemTemplate>                                   
                </asp:TemplateField>
                                   
                <asp:TemplateField ItemStyle-Width="25%" ItemStyle-HorizontalAlign="Center">
                <ItemTemplate>
                <asp:RadioButton ID="rbtnInActive" GroupName="IA" runat="server"  style="background-color:#ffffff"/>
                </ItemTemplate>                                   
                </asp:TemplateField >
                                   
                <asp:TemplateField ItemStyle-HorizontalAlign="LEFT">
                <ItemTemplate>
                
				<asp:DropDownList ID="ddlUserGroup" runat="server">
                <asp:ListItem>UserGroup</asp:ListItem>
                </asp:DropDownList>
                </ItemTemplate>                                   
                </asp:TemplateField>
                                   
                </Columns>
                </asp:GridView>
				</td>
        </tr>  
    
    </table>
	
	
     </td>
</tr>
        <tr> 
          <td colspan="4">&nbsp;</td>
          
        </tr>
        <tr> 
          <td colspan="4">&nbsp;</td>
        </tr>
        <tr> 
          <td height="30" colspan="4" align="center">
          <asp:Button ID="btnSub2" runat="server" CssClass="tabutton" Text="Submit" OnClick="btnSubmit_Click" />
          <asp:Button ID="btnCancel" runat="server" CssClass="tabutton" Text="Cancel" OnClick="btnCancel_Click" />
          <asp:Button ID="btnReset2" runat="server" CssClass="tabutton" Text="Reset" OnClick="btnReset_Click" />
          </td>
        </tr>
        <tr> 
          <td colspan="4">&nbsp;</td>
        </tr>
        <tr> 
          <td colspan="4">&nbsp;</td>
        </tr>
      </table></td>
  </tr>
</table>
</form>
</body>
</html>

