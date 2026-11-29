<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Staff.aspx.cs" Inherits="StudentAssignmentManagement.Staff" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <h1>Staff Dashboard</h1>

            <p>
                Welcome to the Staff section of the Student Assignment
                & Grade Management System.
            </p>

            <p>
                This page provides access to staff-related assignment
                and student management functionality.
            </p>

            <hr />

            <h2>Staff Features</h2>

            <ul>
                <li>View student assignment information.</li>
                <li>Monitor student academic progress.</li>
                <li>Review grade reports.</li>
                <li>Manage assignment-related information.</li>
            </ul>

            <p>
                Additional staff functionality will be available in Assignment 6.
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
