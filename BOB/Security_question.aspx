<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Security_question.aspx.cs" Inherits="MeritApplication.Security_question" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
      <form id="form1" runat="server">
        <div>
            <table>
                <tr>
                    <td>Who is your first manager :
                    </td>
                    <td>
                        <asp:TextBox runat="server" ID="txt_mgr" TextMode="Password"></asp:TextBox>

                    </td>
                </tr>
                <tr>
                    <td colspan="2" style="align-items: center">
                        <asp:Button runat="server" ID="btnSubmit" Text="Submit" OnClick="btnSubmit_Click"  />

                    </td>

                </tr>

            </table>
        </div>
    </form>
</body>
</html>
