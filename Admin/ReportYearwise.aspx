<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/NewMasterPage.master" AutoEventWireup="true" CodeFile="ReportYearwise.aspx.cs" Inherits="Admin_ReportYearwise" %>

<asp:Content ID="Content1" ContentPlaceHolderID="Heder" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" Runat="Server">\

        <div class="container-fluid">
      <div class="d-sm-flex align-items-center justify-content-between mb-4">
        <h1 class="h3 mt-4 text-gray-800">Year Wise List</h1>

          </div>
          </div>


   <div class="container">
       <asp:DropDownList ID="DropDownYear" runat="server">
           <asp:ListItem>Select year</asp:ListItem>
       </asp:DropDownList>
       
    <asp:Button ID="Button1" OnClick="Button1_Click" runat="server"  Text="Submit" CssClass="btn btn-dark" />
   </div>




     <div class="card-body">
                <asp:GridView ID="Yearwisedata" CssClass="table" runat="server" AutoGenerateColumns="False"  >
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


</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="JavaScript" Runat="Server">
</asp:Content>

