<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="UserLogin.aspx.cs" Inherits="YourProject.UserLogin" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>User Login</title>
    <style>
        body {
            font-family: Arial;
        }
        .login-box {
            width: 350px;
            border: 1px solid #ccc;
            padding: 20px;
            margin: 50px auto;
        }
        h2 {
            margin-top: 0;
        }
        table {
            width: 100%;
        }
        td {
            padding: 5px;
        }
        .msg {
            color: red;
        }
    </style>
</head>

<body>
    <form id="form1" runat="server">
        <div class="login-box">
            <h2>User Login</h2>

            <table>
                <tr>
                    <td>Email:</td>
                    <td>
                        <asp:TextBox ID="txtEmail" runat="server"></asp:TextBox>
                    </td>
                </tr>

                <tr>
                    <td>Password:</td>
                    <td>
                        <asp:TextBox ID="txtPassword" runat="server" TextMode="Password"></asp:TextBox>
                    </td>
                </tr>

                <tr>
                    <td></td>
                    <td>
                        <asp:Button ID="btnLogin" runat="server" Text="Sign In" OnClick="btnLogin_Click"/>
                    </td>
                </tr>

                <tr>
                    <td></td>
                    <td>
                        <asp:Label ID="lblMsg" runat="server" CssClass="msg"></asp:Label>
                    </td>
                </tr>
            </table>
        </div>
    </form>
</body>
</html>
