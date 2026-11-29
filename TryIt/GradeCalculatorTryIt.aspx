<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="GradeCalculatorTryIt.aspx.cs" Inherits="StudentAssignmentManagement.GradeCalculatorTryIt" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Grade Calculator TryIt</title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <h1>Grade Calculator TryIt</h1>
            <p>Test the Grade Calculator DLL operations.</p>
            <hr />
            <h2>1. Calculate Weighted Average</h2>

            <p>Enter scores separated by commas:</p>
            <asp:TextBox ID="txtScores" runat="server"></asp:TextBox>

            <p>Enter weights separated by commas:</p>
            <asp:TextBox ID="txtWeights" runat="server"></asp:TextBox>

            <br /><br />

            <asp:Button ID="btnCalculateAverage" runat="server"
                Text="Calculate Average"
                OnClick="btnCalculateAverage_Click" />

            <br /><br />

            <asp:Label ID="lblAverageResult" runat="server"></asp:Label>

            <h2>2. Get Letter Grade</h2>
            <p>Test the letter grade calculation functionality.</p>

            <p>Enter your percentage:</p>
            <asp:TextBox ID="txtPercentage" runat="server"></asp:TextBox>

            <br /><br />

            <asp:Button ID="btnGetLetterGrade" runat="server"
                Text="Get Letter Grade"
                OnClick="btnGetLetterGrade_Click" />

            <br /><br />

            <asp:Label ID="lblLetterGradeResult" runat="server"></asp:Label>

            <h3>3. Calculate Required Score</h3>
            <p>Calculate the score needed on remaining coursework to reach your desired final grade.</p>

            <p>Enter your current average (%):</p>
            <asp:TextBox ID="txtCurrentPts" runat="server"></asp:TextBox>

            <p>Enter remaining course weight (%):</p>
            <asp:TextBox ID="txtRemainingWeight" runat="server"></asp:TextBox>

            <p>Enter your desired final grade (%):</p>
            <asp:TextBox ID="txtDesiredGrade" runat="server"></asp:TextBox>

            <br /><br />

            <asp:Button ID="btnCalculateRequiredScore" runat="server"
                Text="Calculate Required Score"
                OnClick="btnCalculateRequiredScore_Click" />

            <br /><br />

            <asp:Label ID="lblRequiredScoreResult" runat="server"></asp:Label>

        </div>
    </form>
</body>
</html>
