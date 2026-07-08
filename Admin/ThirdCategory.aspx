<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/NewMasterPage.master" AutoEventWireup="true" CodeFile="ThirdCategory.aspx.cs" Inherits="Admin_ThirdCategory" %>

<asp:Content ID="Content1" ContentPlaceHolderID="Heder" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" Runat="Server">

      <div class="container-fluid">
      <div class="d-sm-flex align-items-center justify-content-between mb-4">
        <h1 class="h3 mt-4 text-gray-800">Third-Category Type</h1>
          <a href="ThirdcategoryType.aspx" class="d-none d-sm-inline-block mt-4 btn btn-sm btn-primary shadow-sm">Add</a>
    </div>

          <div class="card shadow mb-4">

              <div class="card-header">
                  <h5>Third Category list</h5>
              </div>

              <div class="card-body">

                  <asp:GridView ID="ThirdcategoryGridview"  CssClass="table" runat="server" AutoGenerateColumns="False" OnRowCommand="ThirdcategoryGridview_RowCommand">
                      <Columns>
                          <asp:TemplateField HeaderText="Id">
                              <ItemTemplate >
                                  <%#Eval("ThirdcatId") %>
                              </ItemTemplate>
                          </asp:TemplateField>

                          <asp:TemplateField HeaderText="Category ">
                              <ItemTemplate>
                                  <%#Eval("CategoryName") %>
                              </ItemTemplate>
                          </asp:TemplateField>

                          <asp:TemplateField HeaderText="Sub-Category ">
                              <ItemTemplate>
                                <%#Eval("SubcatName") %>
                              </ItemTemplate>
                          </asp:TemplateField>

                          <asp:TemplateField HeaderText="Third-Category">
                              <ItemTemplate>
                                  <%#Eval("ThirdCatName") %>
                              </ItemTemplate>
                          </asp:TemplateField>

                              <asp:TemplateField HeaderText="Image">
                            <ItemTemplate>
                        <asp:Image ID="Image1" runat="server" CssClass="rounded img-thumbnail"  ImageUrl='<%#Eval("ThirdImg")%>'  Width="100px" Height="60px" />

                            </ItemTemplate>
                        </asp:TemplateField>

                           <asp:TemplateField HeaderText="Status">
                              <ItemTemplate>
                                  <%#Eval("Status") %>
                              </ItemTemplate>
                          </asp:TemplateField>

                        <asp:TemplateField HeaderText="Entry Date">
                              <ItemTemplate>
                                  <%#Eval("EntryDate") %>
                              </ItemTemplate>
                          </asp:TemplateField>

                            <asp:TemplateField HeaderText="Edit">
                              <ItemTemplate>
                                <a href="ThirdcategoryType.aspx?Third-catId=<%#Eval("ThirdcatId") %>" class="btn btn-secondary">Edit</a>
                              </ItemTemplate>
                          </asp:TemplateField>

                          <asp:TemplateField HeaderText="Delete">
                              <ItemTemplate>
                                  <asp:Button ID="deletbtn" OnClientClick="return confirm('Are you sure you want to proceed?');" runat="server" CssClass="btn btn-danger" Text="Delete" CommandArgument='<%#Eval("ThirdcatId") %>' CommandName="delBtn" />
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

