<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="StudentAssignmentManagement.Default" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div>

            <asp:Panel ID="pnlUserInfo" runat="server" Visible="false"
                style="text-align: right; margin-bottom: 15px;">

                <asp:Label ID="lblWelcome" runat="server" Font-Bold="true" />
                <br />
                <asp:Label ID="lblRole" runat="server" />

                <br />
                
                <asp:Button ID="btnLogout" runat="server"
                Text="Logout"
                OnClick="btnLogout_Click" />

            </asp:Panel>

            <h1>Welcome to the Student Assignment & Grade Management System</h1>

            <p>
                The Student Assignment & Grade Management System helps students
                manage their assignments, track completion progress, calculate
                grades, and monitor academic performance.
            </p>

            <h2>Access the Application</h2>

            <p>
                Select the appropriate login option to access the application.
            </p>

            <asp:Button ID="btnMemberLogin" runat="server"
                Text="Member Login"
                PostBackUrl="~/Member/MemberLogin.aspx" />        

            <asp:Button ID="btnMemberPage" runat="server"
                    Text="Member Page"
                    OnClick="btnMemberPage_Click" />    

            <asp:Button ID="btnStaffLogin" runat="server"
                Text="Staff Login"
                PostBackUrl="~/Staff/StaffLogin.aspx" />

            <asp:Button ID="btnStaffPage" runat="server"
                    Text="Staff Page"
                    OnClick="btnStaffPage_Click" />

            <asp:Button ID="btnServiceDirectory" runat="server"
                Text="Service Directory"
                PostBackUrl="~/ServiceDirectory.aspx" />
            <hr />

            <h2>TA/Grader Guide</h2>

            <p>
                This guide explains how to navigate the Student Assignment & Grade
                Management System and test its available functionality.
            </p>

            <div class="guide-section">
                <h3>1. Getting Started</h3>

                <p>
                    New users can register for an account, while returning users
                    can log in using their existing credentials. The application
                    provides separate access for Members and Staff.
                </p>

                <ol>
                    <li>Navigate to the Member Login or Staff Login button on the welcome page.</li>
                    <li>Select the registration link if you do not have an account.</li>
                    <li>Enter your username and password to create an account.</li>
                    <li>Return to the appropriate Login page and enter your credentials.</li>
                    <li>After successful authentication, you will be directed to your dashboard.</li>
                </ol>
            </div>

            <hr />

            <div class="guide-section">
                <h3>2. Member and Staff Login</h3>

                <p>
                    Members and Staff have separate login pages and dashboards.
                    Select the appropriate login option from the Default page.
                </p>

                <h4>Member Access</h4>

                <ol>
                    <li>Select Member Login.</li>
                    <li>Enter the Member test account credentials below.</li>
                    <li>Click Login to access the Member Dashboard.</li>
                    <li>Use the available member features to access assignment and grade management functionality.</li>
                    <li>Click Logout to end the session.</li>
                </ol>

                <h4>Staff Access</h4>

                <ol>
                    <li>Select Staff Login.</li>
                    <li>Enter the Staff test account credentials below.</li>
                    <li>Click Login to access the Staff Dashboard.</li>
                    <li>Use the available staff features to access student and assignment management functionality.</li>
                    <li>Click Logout to end the session.</li>
                </ol>
            </div>

            <hr />

            <div class="guide-section">
                <h3>3. Test Account Credentials</h3>

                <p>
                    The following predefined accounts are available for testing
                    the Member and Staff login functionality.
                </p>

                <table border="1" cellpadding="8" cellspacing="0">
                    <tr>
                        <th>Account Type</th>
                        <th>Username</th>
                        <th>Password</th>
                    </tr>
                    <tr>
                        <td>Member</td>
                        <td>MemberASU</td>
                        <td>Test</td>
                    </tr>
                    <tr>
                        <td>Staff</td>
                        <td>StaffASU</td>
                        <td>Test</td>
                    </tr>
                </table>

                <p>
                    <strong>Note:</strong> These accounts are provided for testing
                    purposes. Users can also register for their own accounts.
                </p>
            </div>

            <hr />

            <div class="guide-section">
                <h3>4. Role-Based Access Control</h3>

                <p>
                    The application uses session-based authentication to identify
                    logged-in users and their assigned roles.
                </p>

                <ul>
                    <li>Members can access the Member Dashboard.</li>
                    <li>Staff users can access the Staff Dashboard.</li>
                    <li>Users attempting to access a dashboard without the appropriate
                        role are redirected to the corresponding login page.</li>
                    <li>When users log out, their session information is cleared.</li>
                    <li>Authenticated users attempting to revisit the Login page are
                        redirected to their respective dashboards.</li>
                </ul>
            </div>

            <hr />

            <div class="guide-section">
                <h3>5. Testing the Application</h3>

                <p>
                    The following test cases demonstrate how to verify the
                    authentication system, grade calculation components, and
                    remote service functionality.
                </p>

                <h4>Sample Test Cases</h4>

                <table border="1" cellpadding="8" cellspacing="0">
                    <tr>
                        <th>Component</th>
                        <th>Test Input</th>
                        <th>Expected Output</th>
                    </tr>

                    <tr>
                        <td>Grade Calculator</td>
                        <td>Scores: 90, 85, 92<br />
                            Weights: 20, 30, 50</td>
                        <td>Weighted Average: 89.5</td>
                    </tr>

                    <tr>
                        <td>Grade Converter</td>
                        <td>Percentage: 89.5</td>
                        <td>Letter Grade: A-</td>
                    </tr>

                    <tr>
                        <td>Grade Report Service</td>
                        <td>Scores: 90, 85, 92<br />
                            Weights: 20, 30, 50</td>
                        <td>Average: 89.5<br />
                            Letter Grade: A-</td>
                    </tr>

                    <tr>
                        <td>Grade Calculator – Required Score</td>
                        <td>Current Points: 70<br />
                            Remaining Weight: 30<br />
                            Desired Grade: 85</td>
                        <td>Required Score: 120</td>
                    </tr>

                <tr>
                    <td>Password Hashing</td>
                    <td>Password: Test123</td>
                    <td>Displays the SHA-256 Base64 hash: 2bX1jws4GYKTlxhloUB09Z66PoJZW+y+hq5R8dnx9l4=</td>
                </tr>

                    <tr>
                    <td>Member Login</td>
                    <td>Username: MemberASU<br />Password: Test</td>
                    <td>Redirects to Default.aspx and displays Welcome, MemberASU and Role: Member.</td>
                </tr>

                    <tr>
                        <td>Staff Login</td>
                        <td>Username: StaffASU<br />Password: Test</td>
                        <td>Redirects to Default.aspx and displays Welcome, StaffASU and Role: Staff.</td>
                    </tr>

                    <tr>
                        <td>Invalid Login</td>
                        <td>Username: MemberASU<br />Password: WrongPassword</td>
                        <td>Displays an invalid username, password, or role message.</td>
                    </tr>

                    <tr>
                        <td>Role-Based Access</td>
                        <td>Log in as Member and navigate directly to Staff.aspx.</td>
                        <td>Redirects to Staff Login.</td>
                    </tr>

                    <tr>
                        <td>Logout</td>
                        <td>Log in as MemberASU and click Logout.</td>
                        <td>Clears the session and redirects to Default.aspx.</td>
                    </tr>

                    <tr>
                        <td>Registration</td>
                        <td>
                            Username: NewMember123<br />
                            Password: Test123<br />
                            Confirm Password: Test123<br />
                            CAPTCHA: Correct displayed code
                        </td>
                        <td>Creates the account and redirects to Member Login.</td>
                    </tr>

                    <tr>
                        <td>Dashboard Navigation</td>
                        <td>Log in as Member or Staff and click the corresponding Page button on Default.aspx.</td>
                        <td>Member Page opens Member Dashboard; Staff Page opens Staff Dashboard.</td>
                    </tr>
                </tr>
                    
                    <tr>
                        <td>AssignmentProgressService – RemainingProgress()</td>
                        <td>Total: 10, Completed: 4</td>
                        <td>6 assignments remaining.</td>
                    </tr>

                    <tr>
                        <td>AssignmentProgressService – CompletionPercentage()</td>
                        <td>Total: 10, Completed: 4</td>
                        <td>40.0% completion.</td>
                    </tr>

                    <tr>
                        <td>AssignmentProgressService – NextDueDate()</td>
                        <td>Due dates: 2026-11-10, 2026-11-15, 2026-11-20<br />Current date: 2026-11-12</td>
                        <td>2026-11-15.</td>
                    </tr>

                    
                    <tr>
                        <td>Global.asax Visitor Counter</td>
                        <td>Open TryLocal.aspx in a new browser session, such as an incognito window.</td>
                        <td>Visitor counter increases by 1.</td>
                    </tr>

                    <tr>
                        <td>AssignmentPrefs Cookie</td>
                        <td>Total: 10<br />Completed: 4<br />Click Save, then Read.</td>
                        <td>Displays the saved Total: 10 and Completed: 4 values.</td>
                    </tr>

                </table>
                <hr />
                        <h3>Password Hashing Test</h3>
                        <p>Enter a password below to see how the system converts it into a SHA-256 hash.</p>

                        <p>Password:</p>
                        <asp:TextBox ID="txtSamplePassword" runat="server"
                            TextMode="Password"></asp:TextBox>

                        <br /><br />

                        <asp:Button ID="btnSampleHash" runat="server"
                            Text="Generate Hash"
                            OnClick="btnSampleHash_Click" />

                        <br /><br />

                        <asp:Label ID="lblSampleHashResult" runat="server"></asp:Label>
            </div>


            <hr />

            <h2>Application and Components Summary Table</h2>

        <p>
            <strong>WebStrar Link:</strong>
            <br />
            <a href="http://webstrarportal-env.eba-uzcvm8rb.us-west-2.elasticbeanstalk.com/portal?asurite=JGARCIGA"">WebStrar Dashboard - Johnny's & Kien's</a>
            <br />
            <a href="https://webstrarportal.fulton.asu.edu/sites/website74/Page0/">https://webstrarportal.fulton.asu.edu/sites/website74/Page0/</a>
        </p>

            <p>
                Percentage of overall contribution:
                Johnny Garciga: 50% & Kien Doan 50%
            </p>

            <table border="1" cellpadding="8" cellspacing="0">
                <tr>
                    <th>Provider</th>
                    <th>Page and Component Type</th>
                    <th>Component Description</th>
                    <th>Actual Resources and Methods Used / Where Used</th>
                    <th>TryIt</th>
                </tr>

                <tr>
                    <td>Johnny Garciga</td>
                    <td>Default.aspx — Aspx Page and Server Controls</td>
                    <td>
                        Provides the public welcome page for the Student Assignment & Grade
                        Management System. Introduces the application and provides navigation
                        to the Member Login, Staff Login, and Service Directory pages.
                        Also includes the TA/Grader Guide and application component summary.
                    </td>
                    <td>
                        GUI design and C# code — Uses ASP.NET Button server controls, HTML headings, paragraphs,
                        tables, and hyperlinks. Includes btnMemberLogin, btnStaffLogin,
                        and btnServiceDirectory. Uses PostBackUrl to navigate to the
                        corresponding pages.
                    </td>
                    <td><a href="Default.aspx">TryIt</a></td>
                </tr>

                <tr>
                    <td>Johnny Garciga</td>
                    <td>GradeCalculator.cs — DLL Class Library</td>
                    <td>
                        Calculates weighted assignment averages, converts numerical percentages
                        into letter grades, calculates the score needed to reach a desired grade,
                        and generates SHA-256 password hashes using Base64 encoding.
                    </td>
                    <td>
                        Uses C# List&lt;decimal&gt; and the methods
                        CalculateAverage(), GetLetterGrade(), CalcRequiredScore(),
                        and HashPassword(string password).
                        Used by GradeCalculatorTryIt.aspx, GradeConverter.ascx,
                        GradeReportService.svc, and Register.aspx.
                    </td>
                    <td>
                    <asp:HyperLink ID="lnkGradeCalculatorTryIt" runat="server"
                        NavigateUrl="~/TryIt/GradeCalculatorTryIt.aspx"
                        Text="TryIt" />
                    </td>
                </tr>

                <tr>
                    <td>Johnny Garciga</td>
                    <td>GradeConverter.ascx — ASP.NET User Control</td>
                    <td>
                        Allows users to enter a numerical percentage and displays
                        the corresponding letter grade.
                        Input: decimal percentage.
                        Output: displayed letter grade.
                    </td>
                    <td>
                        Uses ASP.NET TextBox, Button, and Label controls.
                        The btnConvertGrade_Click() event handler calls
                        GradeCalculator.GetLetterGrade().
                        Used by GradeConverterTryIt.aspx.
                    </td>
                    <td>
                    <asp:HyperLink ID="lnkGradeConverterTryIt" runat="server"
                        NavigateUrl="~/TryIt/GradeConverterTryIt.aspx"
                        Text="TryIt" />
                    </td>
                </tr>

                <tr>
                    <td>Johnny Garciga</td>
                    <td>GradeReportService.svc — WCF Web Service</td>
                    <td>
                        Generates a grade report using assignment scores and weights.
                        Inputs: List&lt;decimal&gt; scores and List&lt;decimal&gt; weights.
                        Output: a string containing the weighted average and letter grade.
                    </td>
                    <td>
                        Uses WCF ServiceContract and OperationContract attributes,
                        IGradeReportService, and the GenerateGradeReport() method.
                        Calls the GradeCalculator DLL.
                        Used by GradeReportServiceTryIt.aspx.
                    </td>
                        <td>
                            <asp:HyperLink ID="lnkGradeReportServiceTryIt" runat="server"
                                NavigateUrl="~/TryIt/GradeReportServiceTryIt.aspx"
                                Text="TryIt" />
                        </td>
                    
                            <tr>
                                <td>Johnny Garciga</td>
                                <td>Member.aspx — ASP.NET Web Form</td>
                                <td>
                                    Provides the Member Dashboard, allowing authenticated members
                                    to access assignment progress and grade management functionality.
                                </td>
                                <td>
                                    Uses ASP.NET server controls and the MemberAccessControl.ascx
                                    user control to restrict dashboard access to authenticated Members.
                                    Includes session-based authentication and logout functionality.
                                </td>
                                <td>
                                    <a href="Member/Member.aspx">TryIt</a>
                                </td>
                            </tr>

                            <tr>
                                <td>Johnny Garciga</td>
                                <td>MemberLogin.aspx — ASP.NET Web Form</td>
                                <td>
                                    Allows registered Members to log in using their username and password.
                                </td>
                                <td>
                                    Validates credentials against Member.xml and uses
                                    GradeCalculator.HashPassword() to verify password hashes.
                                    Establishes the Member session after successful authentication.
                                </td>
                                <td>
                                    <a href="Member/MemberLogin.aspx">TryIt</a>
                                </td>
                            </tr>

                            <tr>
                                <td>Johnny Garciga</td>
                                <td>MemberRegister.aspx — ASP.NET Web Form</td>
                                <td>
                                    Allows new Members to create an account through self-registration.
                                </td>
                                <td>
                                    Validates registration fields, password confirmation, CAPTCHA
                                    input, and duplicate usernames. Stores usernames, hashed passwords,
                                    and roles in Member/App_Data/Member.xml.
                                    Uses GradeCalculator.HashPassword().
                                </td>
                                <td>
                                    <a href="Member/MemberRegister.aspx">TryIt</a>
                                </td>
                            </tr>

                            <tr>
                                <td>Johnny Garciga</td>
                                <td>MemberAccessControl.ascx — ASP.NET User Control</td>
                                <td>
                                    Restricts access to Member pages to authenticated users with
                                    the Member role.
                                </td>
                                <td>
                                    Checks Session["Role"] to verify the user's role.
                                    Redirects unauthorized users to MemberLogin.aspx.
                                    Used by Member.aspx.
                                </td>
                                <td>
                                    <a href="Member/Member.aspx">TryIt</a>
                                </td>
                            </tr>

                            <tr>
                                <td>Johnny Garciga</td>
                                <td>UCImage.ascx and CaptchaImage.ashx — CAPTCHA Component</td>
                                <td>
                                    Provides image-based CAPTCHA verification during Member registration.
                                </td>
                                <td>
                                    Uses an ASP.NET User Control and HTTP handler to generate
                                    a six-character CAPTCHA image. Stores the verification code
                                    in Session and validates the user's submitted response.
                                    Used by MemberRegister.aspx.
                                </td>
                                <td>
                                    <a href="Member/MemberRegister.aspx">TryIt</a>
                                </td>
                            </tr>

                </tr>

                <tr>
                    <td>Kien Doan</td>
                    <td>AssignmentProgressService.asmx — ASP.NET Web Service</td>
                    <td>
                        Tracks assignment completion progress and identifies the next upcoming due date.
                    </td>
                    <td>
                        Uses the FindNearestDeadline ProgressTools class.
                        Provides RemainingProgress(), CompletionPercentage(),
                        and NextDueDate() WebMethods.
                    </td>
                    <td>
                        <a href="TryIt/TryIt.aspx">TryIt</a>
                    </td>
                </tr>
                
                    <tr>
                        <td>Kien Doan</td>
                        <td>Global.asax — Application-Level Component</td>
                        <td>
                            Tracks the number of visitors who start a new session
                            since the application started.
                        </td>
                        <td>
                            Uses Application_Start() to initialize VisitorCount
                            and Session_Start() to increment the counter.
                            Uses Application.Lock() and Application.UnLock()
                            to protect shared application state.
                        </td>
                        <td>
                            <a href="TryIt/TryLocal.aspx">TryIt</a>
                        </td>
                    </tr>

                    <tr>
                        <td>Kien Doan</td>
                        <td>AssignmentPrefs — Cookie</td>
                        <td>
                            Saves and retrieves the user's last entered total
                            and completed assignment values. The cookie expires
                            after seven days.
                        </td>
                        <td>
                            Uses HttpCookie, Request.Cookies, Response.Cookies,
                            and the BtnSave_Click() and BtnRead_Click() event handlers.
                            Implemented in TryLocal.aspx.cs.
                        </td>
                        <td>
                            <a href="TryIt/TryLocal.aspx">TryIt</a>
                        </td>
                    </tr>
            </table>
            <hr />

            <h2>How to Use the Application</h2>

            <ul>
                <li>Use GradeCalculator to calculate weighted averages, letter grades, and required scores.</li>
                <li>Use GradeConverter to convert a numerical percentage into a letter grade.</li>
                <li>Use GradeReportService to generate a grade report from assignment scores and weights.</li>
                <li>Use AssignmentProgressService to calculate remaining assignments, completion percentages, and the next upcoming assignment due date.</li>
                <li>Use Global.asax to track the number of visitors who have started a session since the application started.</li>
                <li>Use the AssignmentPrefs cookie to save and retrieve assignment totals and completed assignments for up to seven days.</li>

            </ul>
        </div>
    </form>
</body>
</html>
