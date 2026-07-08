<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/NewMasterPage.master" AutoEventWireup="true" CodeFile="CountryListaspx.aspx.cs" Inherits="Admin_CountryListaspx" %>

<asp:Content ID="Content1" ContentPlaceHolderID="Heder" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" Runat="Server">

       <div class="container-fluid">
      <div class="d-sm-flex align-items-center justify-content-between mb-4">
        <h1 class="h3 mt-4 text-gray-800">Country List</h1>
          <a href="CountryFrom.aspx" class="d-none d-sm-inline-block mt-4 btn btn-sm btn-primary shadow-sm">Add</a>
    </div>

             <div class="card shadow mb-4">
            <div class="card-header">
                <h5>Category list</h5>
            </div>

                   <div class="card-body">

                <asp:GridView ID="GridviewCountry" CssClass="table" runat="server" AutoGenerateColumns="False" OnRowCommand="GridviewCountry_RowCommand">

                   <Columns>

                         <asp:TemplateField HeaderText="Id">
                            <ItemTemplate>
                                <%#Eval("CountryId") %>
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="Country Name">
                            <ItemTemplate>
                                <%#Eval("CountryName") %>
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="Status">
                            <ItemTemplate>
                                <%#Eval("Status") %>
                            </ItemTemplate>
                        </asp:TemplateField>

                         <asp:TemplateField HeaderText="Edit">
                            <ItemTemplate>
                              <a href="CountryFrom.aspx?CountryId=<%#Eval("CountryId") %>" class="btn btn-secondary">Edit</a> 
                            </ItemTemplate>
                        </asp:TemplateField>

                           <asp:TemplateField HeaderText="Delete">
                            <ItemTemplate>
                                <asp:Button ID="DelteBtn" runat="server" Text="Delete" OnClientClick="return confirm('Are you sure you want to proceed?');" CssClass="btn btn-danger" CommandArgument='<%#Eval("CountryId") %>' CommandName="DeltBtn" />
                            </ItemTemplate>
                        </asp:TemplateField>



                   </Columns>

                </asp:GridView>

                       </div>
                 </div>

        </div>

</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="JavaScript" Runat="Server">
</asp:Content>

