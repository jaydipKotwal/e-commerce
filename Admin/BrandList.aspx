<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/NewMasterPage.master" AutoEventWireup="true" CodeFile="BrandList.aspx.cs" Inherits="Admin_BrandList" %>

<asp:Content ID="Content1" ContentPlaceHolderID="Heder" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" Runat="Server">

     <div class="container-fluid">
      <div class="d-sm-flex align-items-center justify-content-between mb-4">
        <h1 class="h3 mt-4 text-gray-800">Brand List</h1>
          <a href="BrandFrom.aspx" class="d-none d-sm-inline-block mt-4 btn btn-sm btn-primary shadow-sm">Add</a>
    </div>

         <div class="card shadow mb-4">

            <div class="card-header">
                  <h5>Brand list</h5>
            </div>

             <div class="card-body">
                 <asp:GridView ID="BrandGridView"  runat="server" CssClass="table" AutoGenerateColumns="False" OnRowCommand="BrandGridView_RowCommand">
                     <Columns>
                         <asp:TemplateField HeaderText="Id">
                             <ItemTemplate>
                                 <%#Eval("BrandId") %>
                             </ItemTemplate>
                         </asp:TemplateField>

                         <asp:TemplateField HeaderText="Brand Name">
                             <ItemTemplate>
                                 <%#Eval("BrandName") %>
                             </ItemTemplate>
                         </asp:TemplateField>

                         <asp:TemplateField HeaderText="Status">
                             <ItemTemplate>
                                 <%#Eval("BrandStatus") %>
                             </ItemTemplate>
                         </asp:TemplateField>

                         <asp:TemplateField HeaderText="Entry Date">
                             <ItemTemplate>
                                 <%#Eval("EntryDateTime") %>
                             </ItemTemplate>
                         </asp:TemplateField>

                         <asp:TemplateField HeaderText="Edit">
                             <ItemTemplate>
                               
                                 <a href="BrandFrom.aspx?BrandId=<%#Eval ("BrandId") %>" class="btn btn-secondary">Edit</a>
                             </ItemTemplate>
                         </asp:TemplateField>

                         <asp:TemplateField HeaderText="Delete">
                             <ItemTemplate>
                               <%--  <asp:Button ID="delteBtn" runat="server" Text="Delete" OnClick="delteBtn_Click" CssClass="btn btn-danger"/>--%>
                                 <asp:Button ID="deleteBtn" runat="server" Text="Delete" OnClientClick="return confirm('Are you sure you want to proceed?');" CssClass="btn btn-danger" CommandArgument='<%#Eval ("BrandId") %>' CommandName="deleteBtn"/>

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

