<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/NewMasterPage.master" AutoEventWireup="true" CodeFile="SpecificationOptionList.aspx.cs" Inherits="Admin_SpecificationOptionList" %>

<asp:Content ID="Content1" ContentPlaceHolderID="Heder" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" Runat="Server">

     <div class="container-fluid">
      <div class="d-sm-flex align-items-center justify-content-between mb-4">
        <h1 class="h3 mt-4 text-gray-800">Specification Option List</h1>
          <a href="SpecificationOptionForm.aspx" class="d-none d-sm-inline-block mt-4 btn btn-sm btn-primary shadow-sm">Add</a>
    </div>

         
           <div class="card shadow mb-4">
            <div class="card-header">
                <h5>Category list</h5>
            </div>
                <div class="card-body">

                <asp:GridView ID="SpecificationOptionGridView" CssClass="table" runat="server" AutoGenerateColumns="False" OnRowCommand="SpecificationOptionGridView_RowCommand"  >
                    <Columns>

                        <asp:TemplateField HeaderText="Id">
                            <ItemTemplate>
                                <%#Eval("SpeficationOpId") %>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Specification">
                            <ItemTemplate>
                                <%#Eval("SpecifiName") %>
                            </ItemTemplate>
                        </asp:TemplateField>
                        
                        <asp:TemplateField HeaderText="Value">
                            <ItemTemplate>
                                <%#Eval("SpecificationValue") %>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Status">
                            <ItemTemplate>
                                <%#Eval("SpacificationStatus") %>
                            </ItemTemplate>
                        </asp:TemplateField>


                        <asp:TemplateField HeaderText="Edit">
                            <ItemTemplate>

                                <%--qurystring pass--%>
                                <a href="SpecificationOptionForm.aspx?SpacificationOptionId=<%#Eval("SpeficationOpId") %>" class="btn btn-secondary">Edit</a>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Delete">
                            <ItemTemplate>
                                <asp:Button class="btn btn-danger" OnClientClick="return confirm('Are you sure you want to proceed?');" runat="server" Text="Delete" ID="deletbtn" CommandArgument='<%#Eval("SpeficationOpId") %>'  CommandName="DeleteBtn"/>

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

