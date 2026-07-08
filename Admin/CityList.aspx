<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/NewMasterPage.master" AutoEventWireup="true" CodeFile="CityList.aspx.cs" Inherits="Admin_CityList" %>

<asp:Content ID="Content1" ContentPlaceHolderID="Heder" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" Runat="Server">

     <div class="container-fluid">
      <div class="d-sm-flex align-items-center justify-content-between mb-4">
        <h1 class="h3 mt-4 text-gray-800">City List</h1>
          <a href="CityForm.aspx" class="d-none d-sm-inline-block mt-4 btn btn-sm btn-primary shadow-sm">Add</a>
    </div>

          <div class="card shadow mb-4">

            <div class="card-header">
                  <h5>City list</h5>
            </div>

             <div class="card-body">
                 <asp:GridView ID="CityGridView"  runat="server" CssClass="table" AutoGenerateColumns="False" OnRowCommand="CityGridView_RowCommand">
                     <Columns>
                         <asp:TemplateField HeaderText="Id">
                             <ItemTemplate>
                                 <%#Eval("CityId") %>
                             </ItemTemplate>
                         </asp:TemplateField>

                         <asp:TemplateField HeaderText="Country">
                             <ItemTemplate>
                                 <%#Eval("CountryName") %>
                             </ItemTemplate>
                         </asp:TemplateField>

                         <asp:TemplateField HeaderText="State">
                             <ItemTemplate>
                                 <%#Eval("StateName") %>
                             </ItemTemplate>
                         </asp:TemplateField>

                         <asp:TemplateField HeaderText="City">
                             <ItemTemplate>
                                 <%#Eval("CityName") %>
                             </ItemTemplate>
                         </asp:TemplateField>

                         <asp:TemplateField HeaderText="Edit">
                             <ItemTemplate>
                               
                                 <a href="CityForm.aspx?CityId=<%#Eval("CityId") %>" class="btn btn-danger">Edit</a>
                             </ItemTemplate>
                         </asp:TemplateField>

                         <asp:TemplateField HeaderText="Delete">
                             <ItemTemplate>
                                 <asp:Button ID="deleteBtn" runat="server" Text="Delete" CssClass="btn btn-secondary" OnClientClick="return confirm('Are you sure you want to proceed?');" CommandArgument=' <%#Eval("CityId") %>'  CommandName="DeleteBtn"/>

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

