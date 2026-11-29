<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="TryIt.aspx.cs" Inherits="StudentAssignmentManagement.TryIt" %>
<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style type="text/css">
        #form1 {
            height: 1137px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <asp:Label ID="lblTitle" runat="server" Text="Assignment Tracker TryIt Page"></asp:Label>
        <br />
        <asp:Label ID="lblReAssignment" runat="server" Text="#1 Calculate the remaining assignment"></asp:Label>
        <br />
        <br />
        <asp:Label ID="lblTotal1" runat="server" Text="Total: "></asp:Label>
        <asp:TextBox ID="txtTotal1" runat="server" /><br />
        <br />
        <asp:Label ID="lblCompleted1" runat="server" Text="Completed: "></asp:Label>
        <asp:TextBox ID="txtDone1" runat="server" /><br />
        <br />
        <asp:Button ID="BtnCalc1" runat="server" Text="Calculate" OnClick="BtnCalc1_Click" />
        <br />
        <asp:Label ID="lblRemaining" runat="server" Text="Remaining Assignments: " />
        <br />
        <br />
        <asp:Label ID="lblPercent" runat="server" Text="#2: Calculate the Completion Percentage"></asp:Label>
        <br />
        <br />
        <asp:Label ID="lblTotal2" runat="server" Text="Total: "></asp:Label>
        <asp:TextBox ID="txtTotal2" runat="server" Height="16px"></asp:TextBox>
        <br />
        <br />
        <asp:Label ID="lblCompleted2" runat="server" Text="Completed: "></asp:Label>
        <asp:TextBox ID="txtDone2" runat="server"/><br />
        <asp:Button ID="BtnCalc2" runat="server" Text="Calculate" OnClick="BtnCalc2_Click" />
        <br />
        <asp:Label ID="lblProgression" runat="server" Text="Completion Percentage:" />
        <br />
        <br />
        <asp:Label ID="lblDueDate" runat="server" Text="#3 Find the nearest due date (yyyy-mm-dd): "></asp:Label>
        <br />
        <br />
        <asp:Label ID="lblCurrentDate" runat="server" Text="Current Date: " />
        <asp:TextBox ID="txtCurrentDate" runat="server" Height="16px"></asp:TextBox>
        <br />
        <br />
        <asp:Label ID="lblNextDue" runat="server" Text="Due Date: " />
        <asp:TextBox ID="txtDueDate" runat="server" Height="16px"></asp:TextBox>
        <br />
        <br />
        <asp:Button ID="BtnCalc3" runat="server" Text="Calculate" OnClick="BtnCalc3_Click" />
        <br />
        <asp:Label ID="lblNearestDueDate" runat="server" Text="Nearest Due Date:" />
    </form>
</body>
</html>
