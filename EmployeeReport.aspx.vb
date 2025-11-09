Imports System.Data.SqlClient
Imports Microsoft.Reporting.WebForms

Public Class EmployeeReport
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
        If Session("username") Is Nothing Then
            Response.Redirect("Login.aspx")
        End If
        If Not IsPostBack Then
            LoadReport_ShowAll()
        End If
    End Sub

    Protected Sub btnExportPdf_Click(sender As Object, e As EventArgs) Handles btnExportPdf.Click
        Try
            ' Ensure data is bound
            If ReportViewer1.LocalReport.DataSources.Count = 0 Then
                LoadReport_ShowAll() ' call your bind method
            End If

            ReportViewer1.LocalReport.Refresh()

            Dim warnings() As Microsoft.Reporting.WebForms.Warning = Nothing
            Dim streamIds() As String = Nothing
            Dim mimeType As String = ""
            Dim encoding As String = ""
            Dim extension As String = ""

            Dim bytes() As Byte = ReportViewer1.LocalReport.Render("PDF", Nothing, mimeType, encoding, extension, streamIds, warnings)

            If bytes IsNot Nothing AndAlso bytes.Length > 0 Then
                Response.Clear()
                Response.Buffer = True
                Response.ContentType = "application/pdf"
                Response.AddHeader("content-disposition", "attachment; filename=EmployeeReport.pdf")
                Response.BinaryWrite(bytes)
                HttpContext.Current.ApplicationInstance.CompleteRequest()
            Else
                lblMsg.Text = "No data to export or report is empty!"
            End If

        Catch ex As Exception
            lblMsg.Text = "Error exporting PDF: " & ex.Message
        End Try
    End Sub


    Protected Sub btnExportExcel_Click(sender As Object, e As EventArgs) Handles btnExportExcel.Click
        Try

            ' Ensure data is bound
            If ReportViewer1.LocalReport.DataSources.Count = 0 Then
                LoadReport_ShowAll() ' call your bind method
            End If

            ReportViewer1.LocalReport.Refresh()

            Dim warnings() As Warning = Nothing
            Dim streamIds() As String = Nothing
            Dim mimeType As String = ""
            Dim encoding As String = ""
            Dim extension As String = ""

            'Dim bytes() As Byte = ReportViewer1.LocalReport.Render("EXCEL", Nothing, mimeType, encoding, extension, streamIds, warnings)

            'Response.Clear()
            'Response.ContentType = "application/vnd.ms-excel"
            'Response.AddHeader("Content-Disposition", "attachment; filename=EmployeeReport.xls")
            'Response.BinaryWrite(bytes)
            'Response.Flush()
            'Response.End()

            Dim bytes() As Byte = ReportViewer1.LocalReport.Render("EXCEL", Nothing, mimeType, encoding, extension, streamIds, warnings)

            If bytes IsNot Nothing AndAlso bytes.Length > 0 Then
                Response.Clear()
                Response.Buffer = True
                Response.ContentType = "application/vnd.ms-excel"
                Response.AddHeader("content-disposition", "attachment; filename=EmployeeReport.xls")
                Response.BinaryWrite(bytes)
                HttpContext.Current.ApplicationInstance.CompleteRequest()
            Else
                lblMsg.Text = "No data to export or report is empty!"
            End If



        Catch ex As Exception
            Dim msg As String = "Error exporting Excel: " & ex.Message
            Throw
        End Try
    End Sub


    Private Sub LoadReport_ShowAll()
        Dim dt As New DataTable()

        Try
            ' Use your connection string name "Constr" from web.config
            Using con As New SqlConnection(ConfigurationManager.ConnectionStrings("Constr").ConnectionString)
                Using cmd As New SqlCommand("spgetemployees", con) ' stored proc that returns all employees
                    cmd.CommandType = CommandType.StoredProcedure
                    Using da As New SqlDataAdapter(cmd)
                        da.Fill(dt)
                    End Using
                End Using
            End Using

            ' Debug info for quick checking on page
            If dt Is Nothing OrElse dt.Rows.Count = 0 Then
                lblMsg.Text = "Rows=0 or dt is empty"
            Else
                Dim cols = String.Join(", ", dt.Columns.Cast(Of DataColumn)().Select(Function(c) c.ColumnName))
                lblMsg.Text = "Rows=" & dt.Rows.Count & " | Columns: " & cols
            End If

            ' Bind the report (no specific employee filter)
            BindReport(dt, Nothing)

        Catch ex As Exception
            ' Show helpful error on page while debugging
            lblMsg.Text = "Error loading report data: " & ex.Message
        End Try
    End Sub

    ' --- Common binder that attaches a DataTable to ReportViewer and optionally sets a parameter ---
    Private Sub BindReport(dt As DataTable, Optional selectedEmpId As Integer? = Nothing)
        ReportViewer1.ProcessingMode = ProcessingMode.Local

        ' Path to RDLC file (place the RDLC in /Reports/EmployeeReport.rdlc)
        ReportViewer1.LocalReport.ReportPath = Server.MapPath("~/Reports/EmployeeReport.rdlc")

        ReportViewer1.LocalReport.DataSources.Clear()
        Dim rds As New ReportDataSource("EmployeeDataSet", dt) ' DataSet name must match RDLC's DataSet
        ReportViewer1.LocalReport.DataSources.Add(rds)

        ' Optional parameter to show in report header ("All" when not filtering)
        If selectedEmpId.HasValue Then
            ReportViewer1.LocalReport.SetParameters(New ReportParameter() {New ReportParameter("SelectedEmployeeID", selectedEmpId.Value.ToString())})
        Else
            ReportViewer1.LocalReport.SetParameters(New ReportParameter() {New ReportParameter("SelectedEmployeeID", "All")})
        End If

        ReportViewer1.LocalReport.Refresh()
    End Sub
End Class