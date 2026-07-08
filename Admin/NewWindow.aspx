<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/NewMasterPage.master" AutoEventWireup="true" CodeFile="NewWindow.aspx.cs" Inherits="Admin_NewWindow" %>

<asp:Content ID="Content1" ContentPlaceHolderID="Heder" runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="Server">
    <asp:ScriptManager ID="ScriptManager1" runat="server" />

    <div class="container-fluid mt-4">


        <div class="d-sm-flex align-items-center justify-content-between mb-4">
            <h1 class="h3 mt-4 text-gray-800">Add Specification </h1>
            <a href="CategoryList.aspx" class="d-none d-sm-inline-block mt-4 btn btn-sm btn-primary shadow-sm">Back</a>

        </div>

        <div class="card shadow mb-4">
            <div class="card-header">
                <h5>Add Specification </h5>
            </div>

            <div class="card-body">
                <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                    <ContentTemplate>
                        <div class="form-group">
                            <b>
                                <label>Specification Type</label>
                            </b>

                            <asp:DropDownList class="form-control" ID="SpecificationTypeDropdown" AutoPostBack="true" OnSelectedIndexChanged="SpecificationTypeDropdown_SelectedIndexChanged" runat="server">
                            </asp:DropDownList>
                        </div>


                        <div class="form-group">
                            <b>
                                <label>Specification Option</label>
                            </b>



                            <asp:Panel ID="PanelDrop" runat="server" Visible="true">
                                <asp:DropDownList class="form-control" ID="SpecificationOptionDrop" runat="server">
                                </asp:DropDownList>
                            </asp:Panel>
                            <asp:Panel ID="PanelText" runat="server" Visible="false">
                                <asp:TextBox ID="Filltext" runat="server" class="form-control"></asp:TextBox>
                            </asp:Panel>

                        </div>
                    </ContentTemplate>
                </asp:UpdatePanel>
                <div class="form-group">
                    <b>
                        <label>Status</label>
                    </b>

                    <asp:DropDownList class="form-control" ID="StatusDrop" runat="server">
                        <asp:ListItem Value="">----Select Status----</asp:ListItem>
                        <asp:ListItem Value="Active"> Active</asp:ListItem>
                        <asp:ListItem Value="Deactive">Deactive</asp:ListItem>

                    </asp:DropDownList>


                </div>

            </div>


            <div class="card-footer text-center">
                <asp:Button class="btn btn-outline-success" runat="server" Text="Submit" ID="submitBtn" OnClick="submitBtn_Click" />
                <asp:Button class="btn btn-danger" runat="server" Text="Clear" ID="CleareBtn" />

            </div>


        </div>
    </div>




</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="JavaScript" runat="Server">
</asp:Content>

