<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="TryLocal.aspx.cs" Inherits="StudentAssignmentManagement.TryLocal" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style type="text/css">
        #form1 {
            height: 342px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <asp:Label ID="lblHeadG" runat="server" Text="#1 Global.asax: visitor counter"></asp:Label>
        <br />
        <asp:Label ID="lblVisitors" runat="server"></asp:Label>
        <br />
        <br />
        <asp:Label ID="lblHeadC" runat="server" Text="#2 Cookie: remember last inputs"></asp:Label>
        <br />
        <br />
        <asp:TextBox ID="txtCTotal" runat="server"></asp:TextBox>
        <br />
        <br />
        <asp:TextBox ID="txtCDone" runat="server"></asp:TextBox>
        <br />
        <br />
        <asp:Button ID="BtnSave" runat="server" Text="Save Cookie" OnClick="BtnSave_Click" />
        <br />
        <br />
        <asp:Button ID="BtnRead" runat="server" Text="Read Cookie" OnClick="BtnRead_Click" />
        <br />
        <asp:Label ID="lblCookie" runat="server" Text="[Result will appear here]"></asp:Label>
    </form>
</body>
</html>
