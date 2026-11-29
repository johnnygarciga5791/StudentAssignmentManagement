<%@ Control Language="C#" AutoEventWireup="true" CodeBehind="GradeConverter.ascx.cs" Inherits="StudentAssignmentManagement.GradeConverter" %>
<h2>Grade Converter</h2>
<p>Convert a numerical percentage into a letter grade.</p>
<p>Enter your percentage:</p>
<asp:TextBox ID="txtGradePercentage" runat="server"></asp:TextBox>
<br /><br />
<asp:Button ID="btnConvertGrade" runat="server"
    Text="Convert Grade"
    OnClick="btnConvertGrade_Click" />
<br /><br />
<asp:Label ID="lblGradeResult" runat="server"></asp:Label>