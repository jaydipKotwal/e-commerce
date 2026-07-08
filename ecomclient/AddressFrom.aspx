<%@ Page Title="" Language="C#" MasterPageFile="~/ecomclient/ClientMasterPage.master" AutoEventWireup="true" CodeFile="AddressFrom.aspx.cs" Inherits="ecomclient_AddressFrom" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="content" Runat="Server">

    
        <div class="container">
            <h2>New Address</h2>
            <%--<asp:TextBox ID="demotxt" runat="server"></asp:TextBox>--%>
         <div class="row">
    <div class="col">
        <label>First Name *</label>
        <asp:TextBox ID="txtFirstName" runat="server" ValidationGroup="AddressGroup" />
        <asp:RequiredFieldValidator ControlToValidate="txtFirstName" ErrorMessage="First Name is required" CssClass="error" runat="server" ValidationGroup="AddressGroup" />
    </div>
    <div class="col">
        <label>Last Name *</label>
        <asp:TextBox ID="txtLastName" runat="server" ValidationGroup="AddressGroup" />
        <asp:RequiredFieldValidator ControlToValidate="txtLastName" ErrorMessage="Last Name is required" CssClass="error" runat="server" ValidationGroup="AddressGroup" />
    </div>
</div>

<div class="row">
    <div class="col">
        <label>Email *</label>
        <asp:TextBox ID="txtEmail" runat="server" ValidationGroup="AddressGroup" />
        <asp:RequiredFieldValidator ControlToValidate="txtEmail" ErrorMessage="Email is required" CssClass="error" runat="server" ValidationGroup="AddressGroup" />
        <asp:RegularExpressionValidator ControlToValidate="txtEmail"
            ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*"
            ErrorMessage="Invalid Email format" CssClass="error" runat="server" ValidationGroup="AddressGroup" />
    </div>
    <div class="col">
        <label>Phone *</label>
        <asp:TextBox ID="txtPhone" runat="server" ValidationGroup="AddressGroup" />
        <asp:RequiredFieldValidator ControlToValidate="txtPhone" ErrorMessage="Phone is required" CssClass="error" runat="server" ValidationGroup="AddressGroup" />
        <asp:RegularExpressionValidator ControlToValidate="txtPhone"
            ValidationExpression="^[6-9]\d{9}$"
            ErrorMessage="Invalid Phone number" CssClass="error" runat="server" ValidationGroup="AddressGroup" />
    </div>
</div>

<div class="row">
    <div class="col">
        <label>Alternate Mobile</label>
        <asp:TextBox ID="txtAltMobile" runat="server" ValidationGroup="AddressGroup" />
    </div>
    <div class="col">
        <label>Address *</label>
        <asp:TextBox ID="txtAddress" runat="server" ValidationGroup="AddressGroup" />
        <asp:RequiredFieldValidator ControlToValidate="txtAddress" ErrorMessage="Address is required" CssClass="error" runat="server" ValidationGroup="AddressGroup" />
    </div>
</div>

<div class="row">
    <div class="col">
        <label>Landmark *</label>
        <asp:TextBox ID="txtLandmark" runat="server" ValidationGroup="AddressGroup" />
        <asp:RequiredFieldValidator ControlToValidate="txtLandmark" ErrorMessage="Landmark is required" CssClass="error" runat="server" ValidationGroup="AddressGroup" />
    </div>
    <div class="col">
        <label>Postcode / ZIP *</label>
        <asp:TextBox ID="txtZip" runat="server" ValidationGroup="AddressGroup" />
        <asp:RequiredFieldValidator ControlToValidate="txtZip" ErrorMessage="ZIP Code is required" CssClass="error" runat="server" ValidationGroup="AddressGroup" />
        <asp:RegularExpressionValidator ControlToValidate="txtZip"
            ValidationExpression="^\d{6}$"
            ErrorMessage="Invalid ZIP code" CssClass="error" runat="server" ValidationGroup="AddressGroup" />
    </div>
</div>

<div class="row">
    <div class="col">
        <label>Country *</label>
        <asp:DropDownList ID="ddlCountry" runat="server" CssClass="form-control" ValidationGroup="AddressGroup">
            <asp:ListItem Value="">--Select Value--</asp:ListItem>
        </asp:DropDownList>
        <asp:RequiredFieldValidator ControlToValidate="ddlCountry" InitialValue="" ErrorMessage="Select Country" CssClass="error" runat="server" ValidationGroup="AddressGroup" />
    </div>
    <div class="col">
        <label>State *</label>
        <asp:DropDownList ID="ddlState" runat="server" CssClass="form-control" ValidationGroup="AddressGroup">
            <asp:ListItem Value="">--Select State--</asp:ListItem>
        </asp:DropDownList>
        <asp:RequiredFieldValidator ControlToValidate="ddlState" InitialValue="" ErrorMessage="Select State" CssClass="error" runat="server" ValidationGroup="AddressGroup" />
    </div>
</div>

<div class="row">
    <div class="col">
        <label>City *</label>
        <asp:DropDownList ID="ddlCity" runat="server" CssClass="form-control" ValidationGroup="AddressGroup">
            <asp:ListItem Value="">--Select City--</asp:ListItem>
        </asp:DropDownList>
        <asp:RequiredFieldValidator ControlToValidate="ddlCity" InitialValue="" ErrorMessage="Select City" CssClass="error" runat="server" ValidationGroup="AddressGroup" />
    </div>
    <div class="col">
        <label>Locality *</label>
        <asp:TextBox ID="txtLocality" runat="server" ValidationGroup="AddressGroup" />
        <asp:RequiredFieldValidator ControlToValidate="txtLocality" ErrorMessage="Locality is required" CssClass="error" runat="server" ValidationGroup="AddressGroup" />
    </div>
</div>

<div class="row">
    <div class="col">
        <label>Address Type *</label>
        <asp:RadioButtonList ID="rblType" runat="server" RepeatDirection="Horizontal" ValidationGroup="AddressGroup">
            <asp:ListItem Value="Home">Home</asp:ListItem>
            <asp:ListItem Value="Office">Office</asp:ListItem>
        </asp:RadioButtonList>
        <asp:RequiredFieldValidator ControlToValidate="rblType" ErrorMessage="Select Address Type" CssClass="error" runat="server" ValidationGroup="AddressGroup" />
    </div>
</div>

<div class="col-1" style="text-align:center;">
    <asp:Button ID="btnSave" runat="server" Text="SAVE" CssClass="btn btn-dark mb-5" OnClick="btnSave_Click" ValidationGroup="AddressGroup" />
</div>


        </div>
   

</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="Javascript" Runat="Server">
</asp:Content>

