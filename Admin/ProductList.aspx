<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/NewMasterPage.master" AutoEventWireup="true" CodeFile="ProductList.aspx.cs" Inherits="Admin_ProductList" %>

<asp:Content ID="Content1" ContentPlaceHolderID="Heder" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" Runat="Server">

      <div class="container-fluid">
      <div class="d-sm-flex align-items-center justify-content-between mb-4">
        <h1 class="h3 mt-4 text-gray-800">Product List</h1>
          <a href="ProductForm.aspx" class="d-none d-sm-inline-block mt-4 btn btn-sm btn-primary shadow-sm">Add</a>
    </div>

           <div class="card shadow mb-4">

              <div class="card-header">
                  <h5>Product list</h5>
              </div>

                <div class="card-body" style="overflow:auto" >

                    <asp:GridView CssClass="table table-bordered table-hover " ID="ProductGridView" AllowPaging="true" PageSize="10" OnPageIndexChanging="ProductGridView_PageIndexChanging"  runat="server" AutoGenerateColumns="false" OnRowCommand="ProductGridView_RowCommand">

                        <Columns>
                            <asp:TemplateField HeaderText="ID">
                                <ItemTemplate>
                                    <%#Eval("ProductId") %>
                                </ItemTemplate>
                            </asp:TemplateField>

                            <asp:TemplateField HeaderText="Category Name">
                                <ItemTemplate>
                                    <%#Eval("CategoryName") %>
                                </ItemTemplate>
                            </asp:TemplateField>

                          <asp:TemplateField HeaderText="Sub-category Name">
                              <ItemTemplate>
                                  <%#Eval("SubcatName") %>
                              </ItemTemplate>
                          </asp:TemplateField>
                            
                          <asp:TemplateField HeaderText="Third-category Name">
                              <ItemTemplate>
                                  <%#Eval("ThirdCatName") %>
                              </ItemTemplate>
                          </asp:TemplateField>
                            
                          <asp:TemplateField HeaderText="Brand Name">
                              <ItemTemplate>
                                  <%#Eval("BrandName") %>
                              </ItemTemplate>
                          </asp:TemplateField>
                            
                          <asp:TemplateField HeaderText="Product Name">
                              <ItemTemplate>
                                  <%#Eval("ProductName") %>
                              </ItemTemplate>
                          </asp:TemplateField>
                              <asp:TemplateField HeaderText="Image">
                            <ItemTemplate>
                        <asp:Image ID="Image1" runat="server" CssClass="rounded img-thumbnail"  ImageUrl='<%#Eval("ProImg")%>'  Width="100px" Height="60px" />

                            </ItemTemplate>
                        </asp:TemplateField>
                            
                          <asp:TemplateField HeaderText="Product Price">
                              <ItemTemplate>
                                  <%#Eval("ProductPrice") %>
                              </ItemTemplate>
                          </asp:TemplateField>
                            
                          <asp:TemplateField HeaderText="Discription">
                              <ItemTemplate>
                                  <%#Eval("Discription") %>
                              </ItemTemplate>
                          </asp:TemplateField>
                            
                          <asp:TemplateField HeaderText="Status">
                              <ItemTemplate>
                                  <%#Eval("Status") %>
                              </ItemTemplate>
                          </asp:TemplateField>
                            
                               <asp:TemplateField HeaderText="Edit">
                              <ItemTemplate>
                                <a href="ProductForm.aspx?ProdId=<%#Eval("ProductId") %>" class="btn btn-secondary" >Edit</a> 
                              </ItemTemplate>
                          </asp:TemplateField>

                             <asp:TemplateField HeaderText="Delete">
                              <ItemTemplate>
                                  <asp:Button ID="DelteBtn" runat="server" Text="Delete" OnClientClick="return confirm('Are you sure you want to proceed?');" CssClass="btn btn-danger" CommandArgument='<%#Eval("ProductId") %>' CommandName="delelBtn" />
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

