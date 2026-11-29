<%@ Page Title="Home Page" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="StudentGradeWeb._Default" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">

    <main>
        <section class="row" aria-labelledby="aspnetTitle">
            <h1 id="aspnetTitle">Student Assignment &amp; Grade Management System</h1>
            <p class="lead">
                Track student's assignment completion, monitor progress percentage, and convert numbers to letter grades.
                All components can
            </p>
            <p>
                <asp:Button ID="BtnMember" runat="server" Text="Member Page" CssClass="btn btn-primary" OnClick="BtnMember_Click" />
                <asp:Button ID="BtnStaff" runat="server" Text="Staff Page" CssClass="btn btn-default" OnClick="BtnStaff_Click" />
                <asp:Label ID="lblNotice" runat="server" />
            </p>
        </section>

        <section class="row" aria-labelledby="testTitle">
            <h2 id="testTitle">How to Test (TA / Grader)</h2>
            <ul>
                <li><b>Remaining:</b> Total 23, Completed 12 returns 11.</li>
                <li><b>Completion %:</b> Total 23, Completed 20 returns 87.0.</li>
                <li><b>Next due date:</b> Due dates <code>2026-11-15, 2026-12-01</code>, current date <code>2026-11-10 12:00:00</code> returns 2026-11-15.</li>
                <li><b>Global.asax counter:</b> Open TryLocal in a second browser or incognito window; the count goes up by one.</li>
                <li><b>Cookie:</b> Enter numbers, click Save Cookie, then Read Cookie. Close and reopen the browser and click Read Cookie again to confirm it persists.</li>
            </ul>
        </section>

        <section class="row" aria-labelledby="dirTitle">
            <h2 id="dirTitle">Application and Components Summary Table (Service Directory)</h2>
            <p>Deployment URL: <b>TODO (WebStrar URL)</b></p>
            <table class="table table-bordered">
                <tr><th>Provider</th><th>Type</th><th>Operation</th><th>Parameters (type)</th><th>Returns</th><th>Description</th><th>TryIt</th></tr>
                <tr><td>Kien Trung Doan</td><td>ASMX Web Service</td><td>RemainingProgress</td><td>total (int), completed (int)</td><td>string</td><td>Total minus completed, or an error message</td><td><a href="TryIt.aspx">TryIt #1</a></td></tr>
                <tr><td>Kien Trung Doan</td><td>ASMX Web Service</td><td>CompletionPercentage</td><td>total (int), completed (int)</td><td>string</td><td>Completion percentage to one decimal</td><td><a href="TryIt.aspx">TryIt #2</a></td></tr>
                <tr><td>Kien Trung Doan</td><td>ASMX Web Service</td><td>NextDueDate</td><td>dueDates (string), currentTime (string)</td><td>string</td><td>Next upcoming due date, yyyy-MM-dd</td><td><a href="TryIt.aspx">TryIt #3</a></td></tr>
                <tr><td>Kien Trung Doan</td><td>Global.asax</td><td>Application_Start / Session_Start</td><td>none</td><td>int</td><td>Counts new sessions since app start</td><td><a href="TryLocal.aspx">TryLocal #1</a></td></tr>
                <tr><td>Kien Trung Doan</td><td>Cookie</td><td>AssignmentPrefs</td><td>total, completed (string)</td><td>string</td><td>Saves and reads last inputs for 7 days</td><td><a href="TryLocal.aspx">TryLocal #2</a></td></tr>
                <tr><td>TODO teammate</td><td>TODO</td><td>TODO</td><td>TODO</td><td>TODO</td><td>TODO</td><td>TODO</td></tr>
            </table>
            <p>Contribution: Kien TODO%, Teammate TODO%</p>
        </section>
        </div>
    </main>

</asp:Content>
