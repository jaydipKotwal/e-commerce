<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/NewMasterPage.master" AutoEventWireup="true" CodeFile="StateList.aspx.cs" Inherits="Admin_StateList" %>

<asp:Content ID="Content1" ContentPlaceHolderID="Heder" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" Runat="Server">

    <div class="container-fluid">
      <div class="d-sm-flex align-items-center justify-content-between mb-4">
        <h1 class="h3 mt-4 text-gray-800">State List</h1>
          <a href="StateForm.aspx" class="d-none d-sm-inline-block mt-4 btn btn-sm btn-primary shadow-sm">Add</a>
    </div>

           <div class="card shadow mb-4">
            <div class="card-header">
                <h5>Category list</h5>
            </div>
                  <div class="card-body">

                      <asp:GridView ID="StatGridView" CssClass="table" runat="server" AutoGenerateColumns="false" OnRowCommand="StatGridView_RowCommand" >

                          <Columns>

                              <asp:TemplateField HeaderText="Id">
                                  <ItemTemplate>
                                      <%#Eval("StateId") %>
                                  </ItemTemplate>
                              </asp:TemplateField>

                                <asp:TemplateField HeaderText="State">
                                  <ItemTemplate>
                                      <%#Eval("StateName") %>
                                  </ItemTemplate>
                              </asp:TemplateField>

                                <asp:TemplateField HeaderText="Country">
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
                                    <a href="StateForm.aspx?StateId=<%#Eval("StateId") %>" class="btn btn-secondary">Edit</a> 
                                  </ItemTemplate>
                              </asp:TemplateField>

                               <asp:TemplateField HeaderText="Delete">
                                  <ItemTemplate>
                                      <asp:Button ID="DelteBtn" runat="server" OnClientClick="return confirm('Are you sure you want to proceed?');" CssClass="btn btn-danger" Text="Delete" CommandArgument='<%#Eval("StateId") %>' CommandName="DelteBtn" />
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

