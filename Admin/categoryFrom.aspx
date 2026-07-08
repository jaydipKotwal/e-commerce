<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/NewMasterPage.master" AutoEventWireup="true" CodeFile="categoryFrom.aspx.cs" Inherits="Admin_categoryFrom" %>

<asp:Content ID="Content1" ContentPlaceHolderID="Heder" runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="Server">
    <div class="container-fluid">


        <div class="d-sm-flex align-items-center justify-content-between mb-4">
            <h1 class="h3 mt-4 text-gray-800">Category Type</h1>
            <a href="CategoryList.aspx" class="d-none d-sm-inline-block mt-4 btn btn-sm btn-primary shadow-sm">Back</a>

        </div>

        <div class="card shadow mb-4">
            <div class="card-header">
                <h5>Category Type</h5>
            </div>

            <div class="card-body">

                <div class="form-group">
                    <b>
                        <label>Category</label>
                    </b>
                    <asp:TextBox class="form-control" ID="category_Input" runat="server"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ErrorMessage="Please Enter Category" ControlToValidate="category_Input" ForeColor="#FF3300"></asp:RequiredFieldValidator>
                </div>

                  <div class="form-group">
                    <b>
                        <label>image</label>
                    </b>
                  
                      <asp:FileUpload class="form-control" ID="category_img" runat="server" />
                    <%--<asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ErrorMessage="Please Upload img" ControlToValidate="category_img" ForeColor="#FF3300"></asp:RequiredFieldValidator>--%>

                      <asp:Panel ID="Panel1" runat="server" Visible="false">
                           <asp:Image ID="Image1" runat="server" Height="100px" Width="100px" />
                      </asp:Panel>
                         
                    
                </div>

                <div class="form-group">
                    <b>
                        <label>Status</label>
                    </b>

                    <asp:DropDownList class="form-control" ID="category_dropdowwn" runat="server">
                        <asp:ListItem Value="">----Select Status----</asp:ListItem>
                        <asp:ListItem Value="Active"> Active</asp:ListItem>
                        <asp:ListItem Value="Deactive">Deactive</asp:ListItem>

                    </asp:DropDownList>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ErrorMessage="Please Selecte Status" ControlToValidate="category_dropdowwn" ForeColor="#FF3300"></asp:RequiredFieldValidator>
                    

                </div>

            </div>

             <div class="card-footer text-center">
            <asp:Button class="btn btn-outline-success" runat="server" Text="Submit" ID="submitBtn" OnClick="Category_Add" />
            <asp:Button class="btn btn-danger"  runat="server" Text="Clear" ID="CleareBtn" OnClick="CleareBtn_Click"/>
               
            </div>


        </div>
    </div>

</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="JavaScript" runat="Server">
</asp:Content>

