<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/NewMasterPage.master" AutoEventWireup="true" CodeFile="CategoryList.aspx.cs" Inherits="Admin_CategoryList" %>

<asp:Content ID="Content1" ContentPlaceHolderID="Heder" runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="Server">

    <div class="container-fluid">
        <div class="d-sm-flex align-items-center justify-content-between mb-4">
            <h1 class="h3 mt-4 text-gray-800">Category List</h1>
            <a href="categoryFrom.aspx" class="d-none d-sm-inline-block mt-4 btn btn-sm btn-primary shadow-sm">Add</a>
        </div>
        <div class="card shadow mb-4">
            <div class="card-header">
                <h5>Category list</h5>
            </div>

            <div class="card-body">

                <asp:GridView ID="GridViewCategory" CssClass="table" runat="server" AutoGenerateColumns="False" OnRowCommand="GridViewCategory_RowCommand">
                    <Columns>

                        <asp:TemplateField HeaderText="Id">
                            <ItemTemplate>
                                <%#Eval("CategoryId") %>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="CategoryName">
                            <ItemTemplate>
                                <%#Eval("CategoryName") %>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Image">
                            <ItemTemplate>
                        <asp:Image ID="Image1" runat="server" CssClass="rounded img-thumbnail"  ImageUrl='<%#Eval("Icon")%>'  Width="100px" Height="60px" />

                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Status">
                            <ItemTemplate>
                                <%#Eval("Status") %>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="EntryDate">
                            <ItemTemplate>
                                <%#Eval("EntryDate") %>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Edit">
                            <ItemTemplate>

                                <%--qurystring pass--%>
                                <a href="categoryFrom.aspx?cid=<%#Eval("CategoryId")%>" class="btn btn-secondary">Edit</a>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Delete">
                            <ItemTemplate>
                                <asp:Button class="btn btn-danger" OnClientClick="return confirm('Are you sure you want to proceed?');" runat="server" Text="Delete" ID="deletbtn" CommandArgument='<%#Eval("CategoryId") %>' CommandName="Del"/>

                            </ItemTemplate>
                        </asp:TemplateField>

                    </Columns>
                </asp:GridView>



            </div>
        </div>
    </div>
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="JavaScript" runat="Server">
</asp:Content>

