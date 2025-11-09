Imports System.Data
Imports System.Data.SqlClient
Imports System.Configuration

Public Class Login
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
        If Not IsPostBack Then
            If Session("username") IsNot Nothing Then
                ' Already logged-in user → redirect to Home
                Response.Redirect("Home.aspx")
            End If
        End If
    End Sub

    Protected Sub btnlogin_Click(sender As Object, e As EventArgs) Handles btnlogin.Click

        Dim con As New SqlConnection(ConfigurationManager.ConnectionStrings("Constr").ConnectionString)
        Dim cmd As New SqlCommand("logins", con)
        cmd.CommandType = CommandType.StoredProcedure

        cmd.Parameters.AddWithValue("@username", username.Text)
        cmd.Parameters.AddWithValue("@password", password.Text)

        con.Open()
        Dim dr As SqlDataReader = cmd.ExecuteReader()

        If dr.HasRows Then
            ' ✅ success → go to Home.aspx
            Session("username") = username.Text
            Response.Redirect("Home.aspx")
        Else
            ' ❌ fail → show alert
            ClientScript.RegisterStartupScript(Me.GetType(), "alert", "alert('Invalid username or password!');", True)
        End If

        con.Close()



    End Sub
End Class