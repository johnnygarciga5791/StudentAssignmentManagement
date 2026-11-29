<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="StaffLogin.aspx.cs" Inherits="StudentAssignmentManagement.StaffLogin" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <h1>Student Assignment & Grade Management System</h1>
            <h2>
                <asp:Label ID="lblLoginTitle" runat="server"></asp:Label>
            </h2>

            <p>
                <asp:Label ID="lblRoleDescription" runat="server"></asp:Label>
            </p>

            <h3>Login</h3>

            <p>Username:</p>
            <asp:TextBox ID="txtUsername" runat="server"></asp:TextBox>

            <br /><br />

            <p>Password:</p>
            <asp:TextBox ID="txtPassword" runat="server"
                TextMode="Password"></asp:TextBox>

            <br /><br />

            <asp:Button ID="btnLogin" runat="server"
                Text="Login"
                OnClick="btnLogin_Click" />

            <asp:Button ID="btnBack" runat="server"
                Text="Back"
                PostBackUrl="~/Default.aspx"
                CausesValidation="false" />

            <br /><br />

                <br />
                <br />
                <div style="text-align: left; font-size: 18px;">
                    <strong>No account?</strong>
                    <br />
                    Try the test account:
                    <br />
                    <div style="margin-top: 12px;">
                        Username: <strong>StaffASU</strong>
                        <br />
                        Password: <strong>Test</strong>
                    </div>
                </div>

            <asp:Label ID="lblLoginMessage" runat="server"></asp:Label>

            <hr />
            <asp:Panel ID="pnlRegister" runat="server">
                <h3>New User?</h3>
                <p>Don't have an account yet?</p>
                <asp:HyperLink ID="lnkRegister" runat="server" Text="Register here" />
            </asp:Panel>
        </div>
    </form>
</body>
</html>
