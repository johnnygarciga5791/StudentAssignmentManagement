
<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ServiceDirectory.aspx.cs" Inherits="StudentAssignmentManagement.ServiceDirectory" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Service Directory</title>
</head>
<body>
    <form id="form1" runat="server">
        <div>

            <h1>Service Directory</h1>

            <p>
                This page provides information about the components and services
                developed for the Student Assignment &amp; Grade Management System.
                Each entry identifies the provider, component type, operations,
                parameters, return types, descriptions, and TryIt access points.
            </p>

            <hr />

            <h2>1. GradeCalculator – DLL Class Library</h2>

            <table border="1" cellpadding="8" cellspacing="0" width="100%">
                <tr>
                    <th>Provider</th>
                    <th>Operation</th>
                    <th>Parameters</th>
                    <th>Return Type</th>
                    <th>Description</th>
                    <th>TryIt</th>
                </tr>
                <tr>
                    <td>Johnny Garciga</td>
                    <td>CalculateAverage()</td>
                    <td>List&lt;decimal&gt; scores, List&lt;decimal&gt; weights</td>
                    <td>decimal</td>
                    <td>Calculates a weighted assignment average using scores and their corresponding weights.</td>
                    <td rowspan="4">
                        <asp:HyperLink ID="lnkGradeCalculatorTryIt" runat="server"
                            NavigateUrl="~/TryIt/GradeCalculatorTryIt.aspx"
                            Text="GradeCalculator TryIt" />
                    </td>
                </tr>
                <tr>
                    <td>Johnny Garciga</td>
                    <td>GetLetterGrade()</td>
                    <td>decimal percentage</td>
                    <td>string</td>
                    <td>Converts a numerical percentage into its corresponding letter grade.</td>
                </tr>
                <tr>
                    <td>Johnny Garciga</td>
                    <td>CalcRequiredScore()</td>
                    <td>decimal currentPts, decimal remainingWeight, decimal desiredGrade</td>
                    <td>decimal</td>
                    <td>Calculates the score needed on remaining assignments to achieve a desired overall grade.</td>
                </tr>
                <tr>
                    <td>Johnny Garciga</td>
                    <td>HashPassword()</td>
                    <td>string password</td>
                    <td>string</td>
                    <td>Hashes a password using SHA-256 and returns the encoded hash for secure credential storage.</td>
                </tr>
            </table>

            <h2>2. GradeConverter – ASP.NET User Control</h2>

            <table border="1" cellpadding="8" cellspacing="0" width="100%">
                <tr>
                    <th>Provider</th>
                    <th>Operation</th>
                    <th>Parameters</th>
                    <th>Return Type</th>
                    <th>Description</th>
                    <th>TryIt</th>
                </tr>
                <tr>
                    <td>Johnny Garciga</td>
                    <td>btnConvertGrade_Click()</td>
                    <td>object sender, EventArgs e; user input: decimal percentage</td>
                    <td>void</td>
                    <td>Handles the Convert Grade button click, validates the entered percentage, calls GradeCalculator.GetLetterGrade(), and displays the resulting letter grade.</td>
                    <td>
                        <asp:HyperLink ID="lnkGradeConverterTryIt" runat="server"
                            NavigateUrl="~/TryIt/GradeConverterTryIt.aspx"
                            Text="GradeConverter TryIt" />
                    </td>
                </tr>
            </table>

            <h2>3. GradeReportService – WCF Web Service</h2>

            <table border="1" cellpadding="8" cellspacing="0" width="100%">
                <tr>
                    <th>Provider</th>
                    <th>Operation</th>
                    <th>Parameters</th>
                    <th>Return Type</th>
                    <th>Description</th>
                    <th>TryIt</th>
                </tr>
                <tr>
                    <td>Johnny Garciga</td>
                    <td>GenerateGradeReport()</td>
                    <td>List&lt;decimal&gt; scores, List&lt;decimal&gt; weights</td>
                    <td>string</td>
                    <td>Generates a report containing the weighted assignment average and corresponding letter grade using the GradeCalculator DLL.</td>
                    <td>
                        <asp:HyperLink ID="lnkGradeReportServiceTryIt" runat="server"
                            NavigateUrl="~/TryIt/GradeReportServiceTryIt.aspx"
                            Text="GradeReportService TryIt" />
                    </td>
                </tr>
            </table>

            <h2>4. Member Access Components – ASP.NET Web Forms</h2>

            <table border="1" cellpadding="8" cellspacing="0" width="100%">
                <tr>
                    <th>Provider</th>
                    <th>Component</th>
                    <th>Parameters</th>
                    <th>Return Type</th>
                    <th>Description</th>
                    <th>TryIt</th>
                </tr>
                <tr>
                    <td>Johnny Garciga</td>
                    <td>MemberLogin.aspx</td>
                    <td>Username, password</td>
                    <td>Member session / login result</td>
                    <td>Authenticates a member by checking the submitted credentials against the stored account information in Member.xml.</td>
                    <td rowspan="5">
                        <asp:HyperLink ID="lnkMemberLoginTryIt" runat="server"
                            NavigateUrl="~/Member/MemberLogin.aspx"
                            Text="MemberLoginTryIt" />
                    </td>
                </tr>
                <tr>
                    <td>Johnny Garciga</td>
                    <td>MemberRegister.aspx</td>
                    <td>Username, password, password confirmation, CAPTCHA</td>
                    <td>Registration result</td>
                    <td>Registers new members, validates CAPTCHA input, prevents duplicate usernames, and stores hashed passwords in Member.xml.</td>
                </tr>
                <tr>
                    <td>Johnny Garciga</td>
                    <td>MemberAccessControl.ascx</td>
                    <td>Session["Role"]</td>
                    <td>Access result / redirect</td>
                    <td>Checks whether the current user has the Member role and redirects unauthorized users to the member login page.</td>
                </tr>
                <tr>
                    <td>Johnny Garciga</td>
                    <td>UCImage.ascx / CaptchaImage.ashx</td>
                    <td>CAPTCHA response</td>
                    <td>CAPTCHA image / validation result</td>
                    <td>Generates and displays a CAPTCHA image and supports validation during member registration.</td>
                </tr>
                <tr>
                    <td>Johnny Garciga</td>
                    <td>Member.aspx</td>
                    <td>Authenticated Member session</td>
                    <td>Member dashboard</td>
                    <td>Provides authenticated members access to the assignment and grade management dashboard.</td>
                </tr>
            </table>

            <h2>5. AssignmentProgressService – ASP.NET ASMX Web Service</h2>

            <table border="1" cellpadding="8" cellspacing="0" width="100%">
                <tr>
                    <th>Provider</th>
                    <th>Operation</th>
                    <th>Parameters</th>
                    <th>Return Type</th>
                    <th>Description</th>
                    <th>TryIt</th>
                </tr>
                <tr>
                    <td>Kien Doan</td>
                    <td>RemainingProgress()</td>
                    <td>int total, int completed</td>
                    <td>string</td>
                    <td>Calculates the number of assignments remaining.</td>
                    <td rowspan="3">
                        <a href="TryIt/TryIt.aspx">AssignmentProgressServiceTryIt</a>
                    </td>
                </tr>
                <tr>
                    <td>Kien Doan</td>
                    <td>CompletionPercentage()</td>
                    <td>int total, int completed</td>
                    <td>string</td>
                    <td>Calculates the percentage of assignments completed.</td>
                </tr>
                <tr>
                    <td>Kien Doan</td>
                    <td>NextDueDate()</td>
                    <td>string dueDates, string currentTime</td>
                    <td>string</td>
                    <td>Finds the next upcoming assignment due date.</td>
                </tr>
            </table>

            <h2>6. Global.asax – Application-Level Component</h2>

            <table border="1" cellpadding="8" cellspacing="0" width="100%">
                <tr>
                    <th>Provider</th>
                    <th>Operation</th>
                    <th>Parameters</th>
                    <th>Return Type</th>
                    <th>Description</th>
                    <th>TryIt</th>
                </tr>
                <tr>
                    <td>Kien Doan</td>
                    <td>Application_Start()</td>
                    <td>object sender, EventArgs e</td>
                    <td>void</td>
                    <td>Initializes the application-wide visitor counter when the application starts.</td>
                    <td rowspan="2">
                        <a href="TryIt/TryLocal.aspx">GlobalTryIt</a>
                    </td>
                </tr>
                <tr>
                    <td>Kien Doan</td>
                    <td>Session_Start()</td>
                    <td>object sender, EventArgs e</td>
                    <td>void</td>
                    <td>Records a new session and increments the visitor counter using application-level locking.</td>
                </tr>
            </table>

            <h2>7. AssignmentPrefs – Cookie</h2>

            <table border="1" cellpadding="8" cellspacing="0" width="100%">
                <tr>
                    <th>Provider</th>
                    <th>Operation</th>
                    <th>Parameters</th>
                    <th>Return Type</th>
                    <th>Description</th>
                    <th>TryIt</th>
                </tr>
                <tr>
                    <td>Kien Doan</td>
                    <td>BtnSave_Click()</td>
                    <td>object sender, EventArgs e; total and completed assignment inputs</td>
                    <td>void</td>
                    <td>Saves the total and completed assignment values in an AssignmentPrefs cookie that expires after seven days.</td>
                    <td rowspan="2">
                        <a href="TryIt/TryLocal.aspx">AssignmentPrefsTryIt</a>
                    </td>
                </tr>
                <tr>
                    <td>Kien Doan</td>
                    <td>BtnRead_Click()</td>
                    <td>object sender, EventArgs e</td>
                    <td>void</td>
                    <td>Reads the AssignmentPrefs cookie and displays the saved assignment totals.</td>
                </tr>
            </table>

            <hr />

            <p>
                <a href="Default.aspx">Return to Home Page</a>
            </p>

        </div>
    </form>
</body>
</html>
