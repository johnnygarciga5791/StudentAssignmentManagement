<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Member.aspx.cs" Inherits="StudentAssignmentManagement.Member" %>
<%@ Register Src="MemberAccessControl.ascx" TagPrefix="uc" TagName="MemberAccessControl" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <uc:MemberAccessControl ID="MemberAccessControl1" runat="server" />
            <h1>Member Dashboard</h1>

            <p>
                Welcome to the Student Assignment & Grade Management System.
            </p>

            <p>
                This page provides access to student assignment tracking
                and grade management features.
            </p>

            <hr />

            <h2>Member Features</h2>

            <ul>
                <li>View assignment progress.</li>
                <li>Calculate weighted assignment averages.</li>
                <li>Convert numerical percentages into letter grades.</li>
                <li>Generate grade reports.</li>
            </ul>

            <p>
                Additional member fu
                nctionality will be available in Assignment 6.
            </p>
            <asp:Button ID="btnBack" runat="server"
                Text="Back"
                PostBackUrl="~/Default.aspx"
                CausesValidation="false" />

            <asp:Button ID="btnLogout" runat="server"
                Text="Logout"
                OnClick="btnLogout_Click" />
        </div>
    </form>
</body>
</html>
