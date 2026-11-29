<%@ Control Language="C#" AutoEventWireup="true" CodeBehind="UCImage.ascx.cs" Inherits="StudentAssignmentManagement.Componets.UCImage" %>

<div>
    <asp:Image ID="imgCaptcha" runat="server"
        ImageUrl="~/Member/CaptchaImage.ashx"
        AlternateText="CAPTCHA verification image" />
</div>

<br />

<asp:TextBox ID="txtCaptcha" runat="server"
    placeholder="Enter the verification code">
</asp:TextBox>