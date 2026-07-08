<%@ Page Title="" Language="C#" MasterPageFile="~/ecomclient/ClientMasterPage.master" AutoEventWireup="true" CodeFile="ragistration.aspx.cs" Inherits="ecomclient_ragistration" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">

    <style>
        .radio input {
            width: 4% !important;
        }

        .form-check {
            display: inline !important;
        }

        .ragistBtn input {
            width: 30% !important;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="content" runat="Server">
    <asp:ScriptManager ID="ScriptManager1" runat="server" />
    <section class="dashboard mb_100">
        <div class="container">
            <div class="row">

                <div class="col-lg-12 wow fadeInRight">
                    <div class="dashboard_content mt_100">
                        <h3 class="dashboard_title">Edit Information <a class="common_btn cancel_edit"
                            href="dashboard_profile.html">cancel</a></h3>
                        <div class="dashboard_profile_info_edit">


                            <div class="info_edit_form">



                                <div class="row">
                                    <div class="col-md-6">
                                        <div class="single_input">
                                            <label>Name</label>

                                            <asp:TextBox ID="UserName" runat="server"></asp:TextBox>
                                        </div>
                                        <asp:RequiredFieldValidator ID="RequiredFieldValidator1" ValidationGroup="RegisterGroup" runat="server" ErrorMessage="Required *" ControlToValidate="UserName" ForeColor="#FF3300"></asp:RequiredFieldValidator>

                                    </div>
                                    <div class="col-md-6">
                                        <div class="single_input">
                                            <label>email</label>
                                            <asp:TextBox ID="Email" runat="server"></asp:TextBox>

                                        </div>
                                        <asp:RequiredFieldValidator ID="RequiredFieldValidator2" ValidationGroup="RegisterGroup" runat="server" ErrorMessage="Required *" ControlToValidate="Email" ForeColor="#FF3300"></asp:RequiredFieldValidator>
                                    </div>
                                    <div class="col-md-6">
                                        <div class="single_input">
                                            <label>Password</label>
                                            <asp:TextBox ID="Password" runat="server"></asp:TextBox>

                                        </div>
                                        <asp:RequiredFieldValidator ID="RequiredFieldValidator3" ValidationGroup="RegisterGroup" runat="server" ErrorMessage="Required *" ControlToValidate="Password" ForeColor="#FF3300"></asp:RequiredFieldValidator>

                                    </div>
                                    <div class="col-md-6">
                                        <div class="single_input">
                                            <label>Phone</label>
                                            <asp:TextBox ID="PhoneNumber" runat="server"></asp:TextBox>

                                        </div>
                                        <asp:RequiredFieldValidator ID="RequiredFieldValidator4" ValidationGroup="RegisterGroup" runat="server" ErrorMessage="Required *" ControlToValidate="PhoneNumber" ForeColor="#FF3300"></asp:RequiredFieldValidator>

                                    </div>

                                    <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                                        <ContentTemplate>

                                            <div class="col-md-6">
                                                <div class="single_input">
                                                    <label>Country</label>
                                                    <asp:DropDownList ID="country" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="country_SelectedIndexChanged" runat="server"></asp:DropDownList>
                                                </div>
                                                <asp:RequiredFieldValidator ID="RequiredFieldValidator5" ValidationGroup="RegisterGroup" runat="server" ErrorMessage="Required *" ControlToValidate="country" ForeColor="#FF3300"></asp:RequiredFieldValidator>

                                            </div>
                                            <div class="col-md-6">
                                                <div class="single_input">
                                                    <label>City</label>
                                                    <asp:DropDownList ID="City" runat="server" CssClass="form-control"></asp:DropDownList>

                                                </div>
                                                <asp:RequiredFieldValidator ID="RequiredFieldValidator6" ValidationGroup="RegisterGroup" runat="server" ErrorMessage="Required *" ControlToValidate="City" ForeColor="#FF3300"></asp:RequiredFieldValidator>

                                            </div>
                                            <div class="col-md-6">
                                                <div class="single_input">
                                                    <label>state</label>
                                                    <asp:DropDownList ID="state" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="state_SelectedIndexChanged" runat="server"></asp:DropDownList>

                                                </div>
                                                <asp:RequiredFieldValidator ID="RequiredFieldValidator7" ValidationGroup="RegisterGroup" runat="server" ErrorMessage="Required *" ControlToValidate="state" ForeColor="#FF3300"></asp:RequiredFieldValidator>

                                            </div>

                                        </ContentTemplate>
                                    </asp:UpdatePanel>


                                    <div class="col-md-6">
                                        <div class="single_in0put">
                                            <div class="mb-3">
                                                <label class="form-label ">Gender : </label>

                                                <div class="form-check radio ">
                                                    <asp:RadioButton ID="rbMale" runat="server" GroupName="Gender" />
                                                    <label class="form-check-label" for="rbMale">Male</label>
                                                </div>

                                                <div class="form-check radio">
                                                    <asp:RadioButton ID="rbFemale" runat="server" GroupName="Gender" />
                                                    <label class="form-check-label" for="rbFemale">Female</label>
                                                </div>

                                                <div class="form-check radio ">
                                                    <asp:RadioButton ID="rbOthers" runat="server" GroupName="Gender" />
                                                    <label class="form-check-label" for="rbOthers">Others</label>
                                                </div>
                                            </div>

                                        </div>
                                    </div>
                                    <div class="col-md-6">
                                        <div class="single_input">
                                            <label for="txtAddress">Address</label>
                                            <asp:TextBox ID="txtAddress" runat="server" TextMode="MultiLine" Rows="6" CssClass="form-control" placeholder="441, 4th street, Washington DC, USA">
                                            </asp:TextBox>
                                        </div>
                                    </div>

                                    <div class="col-md-12 ragistBtn">
                                        <asp:Button ID="Registration" CssClass="common_btn" ValidationGroup="RegisterGroup" runat="server" Text="registration" OnClick="Registration_Click" />
                                    </div>
                                </div>




                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>


</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="Javascript" runat="Server">
</asp:Content>

