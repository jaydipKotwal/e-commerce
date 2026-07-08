<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/NewMasterPage.master" AutoEventWireup="true" CodeFile="NewWinSpecificationImg.aspx.cs" Inherits="Admin_NewWinSpecificationImg" %>

<asp:Content ID="Content1" ContentPlaceHolderID="Heder" Runat="Server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" Runat="Server">

      <div class="container-fluid mt-4">


        <div class="d-sm-flex align-items-center justify-content-between mb-4">
            <h1 class="h3 mt-4 text-gray-800">Add Specification </h1>
            <a href="CategoryList.aspx" class="d-none d-sm-inline-block mt-4 btn btn-sm btn-primary shadow-sm">Back</a>

        </div>

        <div class="card shadow mb-4">
            <div class="card-header">
                <h5>Add Specification Image </h5>
            </div>

            <div class="card-body">

                <div class="form-group">
                    <b>
                        <label>Image Upload</label>
                    </b>
                    <asp:FileUpload ID="ProductImgUpload" CssClass="form-control"  runat="server"  /><asp:Image ID="ProductImg"  CssClass="border border-primary" Width="200px" Height="200px" runat="server" />
                </div>

                  <div class="form-group">
                    <b>
                        <label>Color</label>
                    </b>
                  
                       <asp:DropDownList class="form-control" ID="ColorDropdown" runat="server">
                        

                    </asp:DropDownList>

                    
                         
                    
                </div>

                <div class="form-group">
                    <b>
                        <label>Status</label>
                    </b>

                    <asp:DropDownList class="form-control" ID="StatusDrop" runat="server">
                        <asp:ListItem Value="">----Select Status----</asp:ListItem>
                        <asp:ListItem Value="Active"> Active</asp:ListItem>
                        <asp:ListItem Value="Deactive">Deactive</asp:ListItem>

                    </asp:DropDownList>
                    

                </div>

            </div>

             <div class="card-footer text-center">
            <asp:Button class="btn btn-outline-success" runat="server" Text="Submit" ID="submitBtn"  OnClick="submitBtn_Click"   />
            <asp:Button class="btn btn-danger"  runat="server" Text="Clear" ID="CleareBtn" />
               
            </div>


        </div>
    </div>

</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="JavaScript" Runat="Server">
</asp:Content>

