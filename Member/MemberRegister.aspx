<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="MemberRegister.aspx.cs" Inherits="StudentAssignmentManagement.MemberRegister" %>
<%@ Register Src="UCImage.ascx" TagPrefix="uc" TagName="UCImage" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <h1>Create an Account</h1>

            <p>
                Register for the Student Assignment & Grade Management System.
            </p>

            <hr />

            <p>Username:</p>
            <asp:TextBox ID="txtUsername" runat="server"></asp:TextBox>

            <br /><br />

            <p>Password:</p>
            <asp:TextBox ID="txtPassword" runat="server"
                TextMode="Password"></asp:TextBox>

            <br /><br />

            <p>Confirm Password:</p>
            <asp:TextBox ID="txtConfirmPassword" runat="server"
                TextMode="Password"></asp:TextBox>

            <br /><br />

            <uc:UCImage ID="ucCaptcha" runat="server" />

            <br /><br />

            <asp:Button ID="btnRegister" runat="server"
                Text="Create Account"
                OnClick="btnRegister_Click" />

            <br /><br />

            <asp:Label ID="lblRegisterMessage" runat="server"></asp:Label>

            <br /><br />

            <asp:HyperLink ID="lnkBackToLogin" runat="server">
                Back to Login
            </asp:HyperLink>
        </div>
    </form>
</body>
</html>
