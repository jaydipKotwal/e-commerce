<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/NewMasterPage.master" AutoEventWireup="true" CodeFile="Order.aspx.cs" Inherits="Admin_Order" %>

<asp:Content ID="Content1" ContentPlaceHolderID="Heder" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" Runat="Server">

       <div class="container-fluid">
      <div class="d-sm-flex align-items-center justify-content-between mb-4">
        <h1 class="h3 mt-4 text-gray-800">Order List</h1>
          <a href="ProductForm.aspx" class="d-none d-sm-inline-block mt-4 btn btn-sm btn-primary shadow-sm">Add</a>
    </div>
        </div>

     <div class="card shadow mb-4">
            <div class="card-header">
                <h5>Category list</h5>
            </div>
                <div class="card-body">

                <asp:GridView ID="AreaGridView" CssClass="table" runat="server" AutoGenerateColumns="False"  >
                    <Columns>

                        <asp:TemplateField HeaderText="Id">
                            <ItemTemplate>
                                <%#Eval("OrderId") %>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Bill No">
                            <ItemTemplate>
                                <%#Eval("BillNo") %>
                            </ItemTemplate>
                        </asp:TemplateField>
                        
                        <asp:TemplateField HeaderText="User Id">
                            <ItemTemplate>
                                <%#Eval("UserId") %>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Total Amount">
                            <ItemTemplate>
                                <%#Eval("TotalAmount") %>
                            </ItemTemplate>
                        </asp:TemplateField>

                           <asp:TemplateField HeaderText="Quantity">
                            <ItemTemplate>
                                <%#Eval("TotalQuantity") %>
                            </ItemTemplate>
                        </asp:TemplateField>

<%--                       <asp:TemplateField HeaderText="Invoice">
                            <ItemTemplate>
                                 <a href="BrandFrom.aspx?BrandId=<%#Eval ("OrderId") %>" class="btn btn-secondary">Invoice</a>
                                
                            </ItemTemplate>
                        </asp:TemplateField>--%>

                    </Columns>
                </asp:GridView>



            </div>
               </div>


</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="JavaScript" Runat="Server">
</asp:Content>

