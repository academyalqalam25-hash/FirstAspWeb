<%@ Page Language="vb" AutoEventWireup="false" CodeBehind="Home.aspx.vb" Inherits="FirstAspWeb.Home" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Employee Dashboard</title>
    <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.6.0/jquery.min.js"></script>
    <style>
        body{margin:0;padding:0;font-family:'Segoe UI',Tahoma,Verdana,sans-serif;background:#f0f4f8}
        .wrap{max-width:1000px;margin:30px auto;padding:0 16px}
        .topbar{display:flex;justify-content:space-between;align-items:center;margin-bottom:16px}
        .welcome{font-size:20px;font-weight:700;color:#0b7285}
        .logout{border:none;background:#e03131;color:#fff;padding:8px 12px;border-radius:8px;cursor:pointer}
        .card{background:#fff;border-radius:12px;box-shadow:0 6px 16px rgba(0,0,0,.06);padding:20px;transition:all .2s}
        .card:hover{transform:translateY(-2px);box-shadow:0 8px 20px rgba(0,0,0,.08)}
        h2{margin:0 0 15px;color:#0b7285}
        .textbox{width:100%;padding:10px;border:1px solid #dbe4ff;border-radius:8px;margin-bottom:10px}
        .btn{width:100%;padding:11px;border:none;border-radius:10px;background:#0b7285;color:#fff;font-weight:700;cursor:pointer}
        .msg{margin-top:8px;font-weight:700;color:#0b7285;min-height:20px;text-align:center}
        .gridbox{overflow:auto;border:1px solid #eef2f7;border-radius:10px}
        .gridbox table{width:100%;border-collapse:collapse}
        .gridbox th,.gridbox td{padding:10px 12px;border-bottom:1px solid #eef2f7;text-align:left}
        .gridbox th{background:#f8fbff;font-weight:bold}
        .gridbox tr:hover td{background:#f1f9fa}
        .action-btn{background:none;border:none;color:#0b7285;cursor:pointer;font-weight:600}
        .delete-btn{color:#e03131}
/* ==== Top Buttons (View Report + Logout) ==== */
.top-buttons {
    display: flex;
    align-items: center;
}

.top-buttons > * {
    margin-right: 10px; /* gap between buttons */
}

.top-buttons > *:last-child {
    margin-right: 0;
}

/* Shared button style */
.top-buttons .btn,
.top-buttons .logout {
    border: none;
    border-radius: 10px;
    padding: 10px 18px;
    font-size: 15px;
    font-weight: 600;
    cursor: pointer;
    box-shadow: 0 2px 8px rgba(0,0,0,0.08);
    transition: all 0.25s ease;
}

/* View Report button */
.top-buttons .btn {
    background-color: #0b7285;
    color: #fff;
}

.top-buttons .btn:hover {
    background-color: #095d6b;
    transform: translateY(-2px);
    box-shadow: 0 4px 10px rgba(11,114,133,0.25);
}

/* Logout button */
.top-buttons .logout {
    background-color: #e03131;
    color: #fff;
}

.top-buttons .logout:hover {
    background-color: #c02121;
    transform: translateY(-2px);
    box-shadow: 0 4px 10px rgba(224,49,49,0.25);
}

/* ==== Add Employee / Close button ==== */
#btnToggle {
    background-color: #0b7285;
    color: #fff;
    border: none;
    padding: 10px 18px;
    border-radius: 10px;
    font-size: 15px;
    font-weight: 600;
    cursor: pointer;
    box-shadow: 0 2px 8px rgba(0,0,0,0.08);
    transition: all 0.25s ease;
}

#btnToggle:hover {
    background-color: #095d6b;
    transform: translateY(-2px);
    box-shadow: 0 4px 10px rgba(11,114,133,0.25);
}

        /*.gv-pager { padding:12px 0; text-align:right; }
        .gv-pager a, .gv-pager span { display:inline-block; margin-left:6px; padding:6px 10px; border-radius:8px; text-decoration:none; color:#0b7285; border:1px solid transparent; font-weight:600; }
        .gv-pager a:hover { background:#eef9fb; border-color:#d7f0f5; }
        .gv-pager .current { background:#0b7285; color:#fff; border-color:#0b7285; }*/

/* pager container centered */
.gv-pager {
    margin-top: 12px;
    padding: 8px 0;
    text-align: center;
}

/* make the internal pager table shrink-to-fit and center */
.gv-pager table {
    margin: 0 auto !important;
    width: auto !important;
    display: inline-table !important;
}

/* make pager cells not stretch; treat them inline */
.gv-pager td {
    display: inline-block !important;
    width: auto !important;
    padding: 0 !important;
    vertical-align: middle;
}

/* the buttons (links / spans) */
.gv-pager a,
.gv-pager span {
    display: inline-block;
    padding: 6px 10px;
    margin: 0 3px;
    font-weight: 600;
    font-size: 14px;
    border-radius: 22px;
    color: #0b7285;
    background-color: #f6fbfb;
    border: none;
    transition: all 0.18s ease-in-out;
    box-shadow: 0 1px 2px rgba(0,0,0,0.03);
}

/* last-child spacing cleanup (defensive) */
.gv-pager a:last-child,
.gv-pager span:last-child {
    margin-right: 0;
}

/* hover and active styles */
.gv-pager a:hover {
    background-color: #0b7285;
    color: #fff;
    transform: translateY(-2px);
    box-shadow: 0 3px 8px rgba(11,114,133,0.18);
}

.gv-pager .current {
    background-color: #0b7285;
    color: #fff;
    font-weight: 700;
    box-shadow: 0 3px 8px rgba(11,114,133,0.18);
}




    </style>
    <script type="text/javascript">
        function toggleForm() {
            var form = document.getElementById("addForm");
            var list = document.getElementById("list");
            var btn = document.getElementById("btnToggle");
            if (form.style.display === "none" || form.style.display === "") {
                document.getElementById('<%= empname.ClientID %>').value = "";
                document.getElementById('<%= salary.ClientID %>').value = "";
                form.style.display = "block";
                list.style.display = "none";
                btn.textContent = "× Close";
            } else {
                form.style.display = "none";
                list.style.display = "block";
                btn.textContent = "+ Add Employee";
            }
        }
    </script>
</head>
<body>
    <form id="form1" runat="server">
        <div class="wrap">
            <div class="topbar">
                <asp:Label ID="lblWelcome" runat="server" CssClass="welcome" />
                <div class="top-buttons">
                    <asp:Button ID="btnViewReport" runat="server" Text="📊 View Report" CssClass="btn" OnClick="btnViewReport_Click" CausesValidation="false" />
                    <asp:Button ID="btnLogout" runat="server" Text="Logout" CssClass="logout" CausesValidation="false" OnClick="btnLogout_Click" />
                </div>
            </div>
            <div style="margin-bottom:15px;">
                <button type="button" onclick="toggleForm()" id="btnToggle">+ Add Employee</button>
            </div>
            <div class="grid">
                <div id="addForm" style="display:none;">
                    <div class="card">
                        <h2>Add Employee</h2>
                        <label>Employee Name</label>
                        <asp:TextBox ID="empname" runat="server" CssClass="textbox"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvEmpName" runat="server" ControlToValidate="empname" ErrorMessage="* Employee Name is required" ForeColor="Red" Display="Dynamic" ValidationGroup="addForm" EnableClientScript="true" />
                        <label>Salary</label>
                        <asp:TextBox ID="salary" runat="server" CssClass="textbox"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvSalary" runat="server" ControlToValidate="salary" ErrorMessage="* Salary is required" ForeColor="Red" Display="Dynamic" ValidationGroup="addForm" EnableClientScript="true" />
                        <div style="margin-top:12px">
                            <asp:Button ID="btnSave" runat="server" Text="Save" CssClass="btn" ValidationGroup="addForm" />
                        </div>
                    </div>
                </div>
                <div class="card" id="list">
                    <asp:Label ID="lblMsg" runat="server" CssClass="msg"></asp:Label>
                    <h2>Employee List</h2>
                    <div class="gridbox">
                        <asp:GridView ID="GridView1" runat="server" EnableViewState="true"
                            AutoGenerateColumns="False"
                            DataKeyNames="Employeeid"
                            AllowPaging="True"
                            PageSize="5"
                            OnPageIndexChanging="GridView1_PageIndexChanging"
                            OnRowEditing="GridView1_RowEditing"
                            OnRowUpdating="GridView1_RowUpdating"
                            OnRowCancelingEdit="GridView1_RowCancelingEdit"
                            OnRowDeleting="GridView1_RowDeleting"
                            EmptyDataText="No employees found.">
                            <PagerStyle CssClass="gv-pager" />
                            <PagerSettings Mode="NumericFirstLast" PageButtonCount="5" />
                            <Columns>
                                <asp:BoundField DataField="Employeeid" HeaderText="ID" ReadOnly="True" />
                                <asp:TemplateField HeaderText="Employee Name">
                                    <ItemTemplate><%# Eval("EmapName") %></ItemTemplate>
                                    <EditItemTemplate><asp:TextBox ID="txtEmpName" runat="server" Text='<%# Bind("EmapName") %>' CssClass="textbox" /></EditItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Salary">
                                    <ItemTemplate><%# Eval("Empsalary") %></ItemTemplate>
                                    <EditItemTemplate><asp:TextBox ID="txtEmpSalary" runat="server" Text='<%# Bind("Empsalary") %>' CssClass="textbox" /></EditItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField>
                                    <ItemTemplate>
                                        <asp:LinkButton ID="btnEdit" runat="server" CommandName="Edit" Text="✏️ Edit" CssClass="action-btn" CausesValidation="false" />
                                    </ItemTemplate>
                                    <EditItemTemplate>
                                        <asp:LinkButton ID="btnUpdate" runat="server" CommandName="Update" Text="💾 Save" CssClass="action-btn" CausesValidation="false" />
                                        <asp:LinkButton ID="btnCancel" runat="server" CommandName="Cancel" Text="✖ Cancel" CssClass="action-btn" CausesValidation="false" />
                                    </EditItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField>
                                    <ItemTemplate>
                                        <asp:LinkButton ID="btnDelete" runat="server" Text="🗑 Delete" CssClass="delete-btn action-btn" CommandName="Delete" OnClientClick="return confirm('Are you sure you want to delete this employee?');" CausesValidation="false" />
                                    </ItemTemplate>
                                </asp:TemplateField>
                            </Columns>
                        </asp:GridView>
                    </div>
                </div>
            </div>
        </div>
    </form>
</body>
</html>
