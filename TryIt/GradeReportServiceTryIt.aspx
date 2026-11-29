<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="GradeReportServiceTryIt.aspx.cs" Inherits="StudentAssignmentManagement.GradeReportServiceTryIt" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <h2>Grade Report Service TryIt</h2>

            <p>Enter assignment scores (comma-separated):</p>
            <asp:TextBox ID="txtScores" runat="server"></asp:TextBox>

            <p>Enter assignment weights (comma-separated):</p>
            <asp:TextBox ID="txtWeights" runat="server"></asp:TextBox>

            <br /><br />

            <asp:Button ID="btnGenerateReport" runat="server"
                Text="Generate Grade Report"
                OnClick="btnGenerateReport_Click" />

            <br /><br />

            <asp:Label ID="lblReportResult" runat="server"></asp:Label>
        </div>
    </form>
</body>
</html>
