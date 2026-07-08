<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/NewMasterPage.master" AutoEventWireup="true" CodeFile="Subcategory.aspx.cs" Inherits="Admin_Subcategory" %>

<asp:Content ID="Content1" ContentPlaceHolderID="Heder" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" Runat="Server">

     <div class="container-fluid">
      <div class="d-sm-flex align-items-center justify-content-between mb-4">
        <h1 class="h3 mt-4 text-gray-800">Sub-Category Type</h1>
          <a href="SubcategoryType.aspx" class="d-none d-sm-inline-block mt-4 btn btn-sm btn-primary shadow-sm">Add</a>
    </div>

         <div class="card shadow mb-4">

               <div class="card-header">
                <h5>Sub-Category list</h5>
            </div>
         <div class="card-body">

             <asp:GridView CssClass="table" ID="GridViewSubCategory" runat="server" AutoGenerateColumns="False" OnRowCommand="GridViewSubCategory_RowCommand"  >
               

                 <Columns>
                     <asp:TemplateField HeaderText="Id">
                         <ItemTemplate>
                             <%#Eval("SubcatId") %>
                         </ItemTemplate>
                     </asp:TemplateField>

                     <asp:TemplateField HeaderText="Category Name">
                         <ItemTemplate>
                             <%#Eval("CategoryName")%>
                         </ItemTemplate>
                     </asp:TemplateField>

                     <asp:TemplateField HeaderText="Sub-Category Name">
                         <ItemTemplate>
                             <%#Eval("SubcatName") %>
                         </ItemTemplate>
                     </asp:TemplateField>

                     <asp:TemplateField HeaderText="Image">
                         <ItemTemplate>
                        <asp:Image ID="Image1" runat="server" CssClass="rounded img-thumbnail"  ImageUrl='<%#Eval("SubImg")%>'  Width="100px" Height="60px" />
                         </ItemTemplate>
                     </asp:TemplateField>

                     <asp:TemplateField HeaderText="Status">
                         <ItemTemplate>
                             <%#Eval("SubStatus") %>
                         </ItemTemplate>
                     </asp:TemplateField>

                     <asp:TemplateField HeaderText="Entry Date">
                         <ItemTemplate>
                             <%#Eval("Entdate") %>
                         </ItemTemplate>
                     </asp:TemplateField>

                       <asp:TemplateField HeaderText="Edit">
                         <ItemTemplate>
                        
                             <a href="SubcategoryType.aspx?sub-catId=<%#Eval("SubcatId") %>" class="btn btn-secondary" id="subcatBtn">Edit</a>
                         </ItemTemplate>
                     </asp:TemplateField>

                     <asp:TemplateField HeaderText="Delete">

                         <ItemTemplate>
                             <asp:Button ID="deleteBtn" runat="server" Text="Delete" OnClientClick="return confirm('Are you sure you want to proceed?');" CssClass="btn btn-danger" CommandArgument='<%#Eval("SubcatId") %>' CommandName="DeleteSub"/>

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

