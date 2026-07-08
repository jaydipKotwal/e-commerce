<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/NewMasterPage.master" AutoEventWireup="true" CodeFile="AreaList.aspx.cs" Inherits="Admin_AreaList" %>

<asp:Content ID="Content1" ContentPlaceHolderID="Heder" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" Runat="Server">

     <div class="container-fluid">
      <div class="d-sm-flex align-items-center justify-content-between mb-4">
        <h1 class="h3 mt-4 text-gray-800">Area List</h1>
          <a href="AreaForm.aspx" class="d-none d-sm-inline-block mt-4 btn btn-sm btn-primary shadow-sm">Add</a>
    </div>

         
           

           <div class="card shadow mb-4">
            <div class="card-header">
                <h5>Category list</h5>
            </div>
                <div class="card-body">

                <asp:GridView ID="AreaGridView" CssClass="table" runat="server" AutoGenerateColumns="False" OnRowCommand="AreaGridView_RowCommand" >
                    <Columns>

                        <asp:TemplateField HeaderText="Id">
                            <ItemTemplate>
                                <%#Eval("AreaID") %>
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
                        <asp:TemplateField HeaderText="Area Name">
                            <ItemTemplate>
                                <%#Eval("AreaName") %>
                            </ItemTemplate>
                        </asp:TemplateField>

                           <asp:TemplateField HeaderText="Status">
                            <ItemTemplate>
                                <%#Eval("Status") %>
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="Edit">
                            <ItemTemplate>

                                <%--qurystring pass--%>
                                <a href="AreaForm.aspx?AreaId=<%#Eval("AreaID") %>" class="btn btn-secondary">Edit</a>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Delete">
                            <ItemTemplate>
                                <asp:Button class="btn btn-danger" OnClientClick="return confirm('Are you sure you want to proceed?');" runat="server" Text="Delete" ID="deletbtn" CommandArgument='<%#Eval("AreaID") %>' CommandName="DeleteBtn" />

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

