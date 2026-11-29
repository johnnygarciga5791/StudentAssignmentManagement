<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="GradeConverterTryIt.aspx.cs" Inherits="StudentAssignmentManagement.GradeConverterTryIt" %>
<%@ Register Src="~/UserControls/GradeConverter.ascx" TagName="GradeConverter" TagPrefix="uc" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <uc:GradeConverter ID="GradeConverter1" runat="server" />
        </div>
    </form>
</body>
</html>
