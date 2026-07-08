<%@ Page Language="C#" AutoEventWireup="true" CodeFile="reg.aspx.cs" Inherits="ecomclient_reg" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link rel="icon" type="image/png" href="~/images/favicon.png" />

    <style>
body{
    background:#f5f6fa;
}

.card{
    transition:0.4s;
}
.card:hover{
    transform:translateY(-3px);
}
</style>

</head>
<body>
    <div class="container mt-5" style="max-width:650px">
    <div class="card shadow-lg border-0 rounded-4">
        <div class="card-header bg-primary text-white text-center">
            <h3 class="mb-0">Employee Registration</h3>
        </div>

        <div class="card-body p-4">

            <form runat="server">

                <div class="mb-3">
                    <label class="form-label">Full Name</label>
                    <asp:TextBox ID="txtName" runat="server" CssClass="form-control" MaxLength="50"></asp:TextBox>
                </div>

                <div class="mb-3">
                    <label class="form-label">Email Address</label>
                    <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" TextMode="Email"></asp:TextBox>
                </div>

                <div class="mb-3">
                    <label class="form-label">Phone Number</label>
                    <asp:TextBox ID="txtPhone" runat="server" CssClass="form-control" TextMode="Number" MaxLength="10"></asp:TextBox>
                </div>

                <div class="mb-3">
                    <label class="form-label">Designation</label>
                    <asp:DropDownList ID="ddlDesignation" runat="server" CssClass="form-select"></asp:DropDownList>
                </div>

                <div class="mb-3">
                    <label class="form-label">Grade</label>
                    <asp:DropDownList ID="ddlGrade" runat="server" CssClass="form-select"></asp:DropDownList>
                </div>

                <div class="mb-3">
                    <label>Gender:</label> <br/>
                    <asp:RadioButton ID="rbMale" Text="Male" runat="server" GroupName="gender"/> &nbsp;
                    <asp:RadioButton ID="rbFemale" Text="Female" runat="server" GroupName="gender" />
                </div>

                <div class="mb-3">
                    <label class="form-label">Password</label>
                    <asp:TextBox ID="txtPass" runat="server" CssClass="form-control" TextMode="Password"></asp:TextBox>
                </div>

                <div class="d-grid">
                    <asp:Button ID="btnSave" runat="server" Text="Register" CssClass="btn btn-primary btn-lg"/>
                </div>

            </form>
        </div>
    </div>
</div>
</body>
</html>
