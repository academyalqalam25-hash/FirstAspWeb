<%@ Page Language="vb" AutoEventWireup="false" CodeBehind="Login.aspx.vb" Inherits="FirstAspWeb.Login" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Login</title>
    <style>
       body {
    margin:0;
    padding:0;
    height:100vh;
    display:flex;
    justify-content:flex-start;
    align-items:center;
    background:url('images/gettyimages-1369199360-2048x2048.jpg') no-repeat center center fixed;
    background-size:cover;
    font-family:'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
}

body::before {
    content:'';
    position:fixed;
    top:0; left:0; width:100%; height:100%;
    background:rgba(0,0,0,0.35); /* dark overlay 35% */
    /*backdrop-filter:blur(1px);*/   /* little blur = premium */
    z-index:-1;
}

    .card {
    width:350px;
    background:rgba(255,255,255,0.15);
    padding:30px;
    border-radius:16px;
    box-shadow:0 10px 30px rgba(0,0,0,0.2);
    text-align:center;
    margin-left:80px;  /* LEFT GAP */

}

        .card h2 {
            color:white;
            margin-bottom:25px;
            font-weight:700;
        }
        label {
            color:white;
            float:left;
            margin-bottom:6px;
            font-weight:600;
        }
        .inputbox {
            width:100%;
            padding:12px;
            border-radius:8px;
            border:none;
            outline:none;
            margin-bottom:18px;
            background:rgba(255,255,255,0.9);
            font-size:14px;
        }
        .btn-login {
            width:100%;
            padding:12px;
            background:#003049;
            color:white;
            font-weight:700;
            border:none;
            border-radius:10px;
            cursor:pointer;
            transition:0.3s;
        }
        .btn-login:hover {
            background:#002233;
        }
    </style>
</head>

<body>
<form id="form1" runat="server">
    <div class="card">
        <h2>Login</h2>

        <label>Username</label>
        <asp:TextBox ID="username" runat="server" CssClass="inputbox"></asp:TextBox>

        <label>Password</label>
        <asp:TextBox ID="password" runat="server" CssClass="inputbox" TextMode="Password"></asp:TextBox>

        <asp:Button ID="btnlogin" runat="server" Text="Login" CssClass="btn-login" OnClick="btnlogin_Click" />
    </div>
</form>
</body>
</html>
