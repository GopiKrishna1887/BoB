<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login_Bob.aspx.cs" Inherits="Leave_Attendance.Login_Bob" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <table>
                <tr>
                    <td>Employee No. :
                    </td>
                    <td>
                        <asp:TextBox runat="server" ID="txtEmployee"></asp:TextBox>

                    </td>
                </tr>

                <tr>
                    <td>Enter Text :
                    </td>
                    <td>
                        <asp:TextBox runat="server" ID="txtCodes"  TextMode="Password"  ></asp:TextBox>

                    </td>
                </tr>


                <tr>
                    <td colspan="2" style="align-items: center">
                        <asp:Button runat="server" ID="btnSubmit" Text="Submit" OnClick="btnSubmit_Click" />

                    </td>

                </tr>

            </table>
        </div>
    </form>
</body>
</html>
