Imports System.Data
Imports System.Data.SqlClient
Imports System.Configuration

Public Class Home
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
        ValidationSettings.UnobtrusiveValidationMode = UnobtrusiveValidationMode.None
        If Not IsPostBack Then
            If Session("username") Is Nothing Then
                Response.Redirect("Login.aspx")
            Else
                lblWelcome.Text = "Welcome, " & Session("username").ToString()
                BindEmployees()
            End If
        End If
    End Sub

    Protected Sub btnSave_Click(sender As Object, e As EventArgs) Handles btnSave.Click
        Dim parsedSalary As Integer
        If Not Integer.TryParse(salary.Text, parsedSalary) Then
            lblMsg.Text = "Salary should be a number."
            lblMsg.CssClass = "msg"
            Return
        End If

        Using con As New SqlConnection(ConfigurationManager.ConnectionStrings("Constr").ConnectionString)
            Using cmd As New SqlCommand("spaddemp", con)
                cmd.CommandType = CommandType.StoredProcedure
                cmd.Parameters.AddWithValue("@empname", empname.Text.Trim())
                cmd.Parameters.AddWithValue("@Empsalary", parsedSalary)
                con.Open()
                Dim rows = cmd.ExecuteNonQuery()
                If rows > 0 Then
                    lblMsg.Text = "✅ Employee added successfully!"
                    lblMsg.CssClass = "msg"
                Else
                    lblMsg.Text = "❌ Add failed."
                    lblMsg.CssClass = "msg error"
                End If
            End Using
        End Using

        empname.Text = ""
        salary.Text = ""
        BindEmployees()
        ScriptManager.RegisterStartupScript(Me, Me.GetType(), "afterAdd", "document.getElementById('addForm').style.display='none'; document.getElementById('list').style.display='block'; document.getElementById('btnToggle').textContent='+ Add Employee'; setTimeout(function(){ var el=document.getElementById('" & lblMsg.ClientID & "'); if(el) el.style.opacity='0'; },3000);", True)
    End Sub

    Private Sub BindEmployees()
        Using con As New SqlConnection(ConfigurationManager.ConnectionStrings("Constr").ConnectionString)
            Using cmd As New SqlCommand("spgetemployees", con)
                cmd.CommandType = CommandType.StoredProcedure
                Dim da As New SqlDataAdapter(cmd)
                Dim dt As New DataTable()
                da.Fill(dt)
                GridView1.DataSource = dt
                GridView1.DataBind()
            End Using
        End Using
    End Sub

    Protected Sub btnLogout_Click(sender As Object, e As EventArgs) Handles btnLogout.Click
        Session.Abandon()
        Response.Redirect("Login.aspx")
    End Sub

    Protected Sub GridView1_PageIndexChanging(sender As Object, e As System.Web.UI.WebControls.GridViewPageEventArgs)
        lblMsg.Text = "Navigating to page: " & e.NewPageIndex
        GridView1.PageIndex = e.NewPageIndex
        BindEmployees()
        ScriptManager.RegisterStartupScript(Me, Me.GetType(), "hideMsg", "setTimeout(function(){ var el=document.getElementById('" & lblMsg.ClientID & "'); if(el) el.style.opacity='0'; },1500);", True)
    End Sub

    Protected Sub GridView1_RowEditing(sender As Object, e As GridViewEditEventArgs)
        GridView1.EditIndex = e.NewEditIndex
        BindEmployees()
    End Sub

    Protected Sub GridView1_RowCancelingEdit(sender As Object, e As GridViewCancelEditEventArgs)
        GridView1.EditIndex = -1
        BindEmployees()
    End Sub

    Protected Sub GridView1_RowUpdating(sender As Object, e As GridViewUpdateEventArgs)
        Dim id As Integer = Convert.ToInt32(GridView1.DataKeys(e.RowIndex).Value)
        Dim row As GridViewRow = GridView1.Rows(e.RowIndex)
        Dim txtName As TextBox = CType(row.FindControl("txtEmpName"), TextBox)
        Dim txtSalary As TextBox = CType(row.FindControl("txtEmpSalary"), TextBox)
        Dim sal As Integer
        If Not Integer.TryParse(txtSalary.Text, sal) Then
            lblMsg.Text = "Salary must be a number."
            lblMsg.CssClass = "msg"
            Return
        End If

        Using con As New SqlConnection(ConfigurationManager.ConnectionStrings("Constr").ConnectionString)
            Using cmd As New SqlCommand("spupdatemp", con)
                cmd.CommandType = CommandType.StoredProcedure
                cmd.Parameters.Add("@empid", SqlDbType.Int).Value = id
                cmd.Parameters.Add("@empname", SqlDbType.VarChar, 50).Value = txtName.Text.Trim()
                cmd.Parameters.Add("@Empsalary", SqlDbType.Int).Value = sal
                con.Open()
                Dim rows = cmd.ExecuteNonQuery()
                If rows > 0 Then
                    lblMsg.Text = "✏️ Employee updated successfully!"
                    lblMsg.CssClass = "msg"
                Else
                    lblMsg.Text = "❌ Update failed."
                    lblMsg.CssClass = "msg error"
                End If
            End Using
        End Using

        GridView1.EditIndex = -1
        BindEmployees()
        ScriptManager.RegisterStartupScript(Me, Me.GetType(), "afterUpdate", "setTimeout(function(){ var el=document.getElementById('" & lblMsg.ClientID & "'); if(el) el.style.opacity='0'; },3000);", True)
    End Sub

    Protected Sub GridView1_RowDeleting(sender As Object, e As GridViewDeleteEventArgs)
        Dim id As Integer = Convert.ToInt32(GridView1.DataKeys(e.RowIndex).Value)

        Using con As New SqlConnection(ConfigurationManager.ConnectionStrings("Constr").ConnectionString)
            Using cmd As New SqlCommand("spdeleteemp", con)
                cmd.CommandType = CommandType.StoredProcedure
                cmd.Parameters.Add("@empid", SqlDbType.Int).Value = id
                con.Open()
                Dim rows = cmd.ExecuteNonQuery()
                If rows > 0 Then
                    lblMsg.Text = "🗑️ Employee deleted successfully!"
                    lblMsg.CssClass = "msg"
                Else
                    lblMsg.Text = "❌ Delete failed!"
                    lblMsg.CssClass = "msg error"
                End If
            End Using
        End Using

        GridView1.EditIndex = -1
        BindEmployees()
        ScriptManager.RegisterStartupScript(Me, Me.GetType(), "afterDelete", "setTimeout(function(){ var el=document.getElementById('" & lblMsg.ClientID & "'); if(el) el.style.opacity='0'; },3000);", True)
    End Sub

    Protected Sub btnViewReport_Click(sender As Object, e As EventArgs) Handles btnViewReport.Click
        Response.Redirect("EmployeeReport.aspx")
    End Sub
End Class
