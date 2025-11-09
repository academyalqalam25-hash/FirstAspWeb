<%@ Page Language="vb" AutoEventWireup="false" CodeBehind="EmployeeReport.aspx.vb" Inherits="FirstAspWeb.EmployeeReport" %>
<%@ Register Assembly="Microsoft.ReportViewer.WebForms, Version=15.0.0.0, Culture=neutral, PublicKeyToken=89845dcd8080cc91" Namespace="Microsoft.Reporting.WebForms" TagPrefix="rsweb" %>


<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Employee Report</title>
</head>
<body>
    <form id="form1" runat="server">
          <asp:ScriptManager ID="ScriptManager1" runat="server" />
    <div>
            <asp:Button ID="btnExportPdf" runat="server" Text="Export to PDF" OnClick="btnExportPdf_Click" />
        <asp:Button ID="btnExportExcel" runat="server" Text="Export to Excel" OnClick="btnExportExcel_Click" />
        <rsweb:ReportViewer ID="ReportViewer1" runat="server" Width="100%" Height="600px" />
        <asp:Label ID="lblMsg" runat="server" ForeColor="Red" />
    </div>
    </form>
</body>
</html>
