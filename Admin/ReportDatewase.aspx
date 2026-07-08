<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/NewMasterPage.master" AutoEventWireup="true" CodeFile="ReportDatewase.aspx.cs" Inherits="Admin_ReportDatewase" %>

<asp:Content ID="Content1" ContentPlaceHolderID="Heder" Runat="Server">

    <style>
        input{
            margin-left:100px;
           
        }
       
    </style>

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" Runat="Server">


      <div class="container-fluid">
      <div class="d-sm-flex align-items-center justify-content-between mb-4">
        <h1 class="h3 mt-4 text-gray-800">Date Wise List</h1>

          </div>
          </div>


   <div class="container">
    <input id="DateCal" type="date" value="button"  runat="server"   />
       
    <asp:Button ID="Button1" runat="server" OnClick="Button1_Click" Text="Submit" CssClass="btn btn-dark" />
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



   


</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="JavaScript" Runat="Server">
</asp:Content>

