<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/NewMasterPage.master" AutoEventWireup="true" CodeFile="SubcategoryType.aspx.cs" Inherits="Admin_SubcategoryType" %>

<asp:Content ID="Content1" ContentPlaceHolderID="Heder" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" Runat="Server">

     <div class="container-fluid">

         
          <div class="d-sm-flex align-items-center justify-content-between mb-4">
        <h1 class="h3 mt-4 text-gray-800">Sub-Category Type</h1>
          <a href="Subcategory.aspx" class="d-none d-sm-inline-block mt-4 btn btn-sm btn-primary shadow-sm">Back</a>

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
                      <asp:DropDownList class="form-control" runat="server" ID="subcategoryDroplist">
                      
                         


                     </asp:DropDownList>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ErrorMessage="Please Selecte Category " ControlToValidate="subcategoryDroplist" ForeColor="#FF3300"></asp:RequiredFieldValidator>

                </div>

                    <div class="form-group">
                    <b>
                        <label>Sub-Category</label>
                    </b>
                    <asp:TextBox class="form-control" ID="SubcategoryTxt" runat="server"  ></asp:TextBox>
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ErrorMessage="Please Selecte SubCategory" ControlToValidate="SubcategoryTxt"  ForeColor="#FF3300"></asp:RequiredFieldValidator>
                </div>
                   <div class="form-group">
                    <b>
                        <label>image</label>
                    </b>
                  
                      <asp:FileUpload class="form-control" ID="Subcate_img" runat="server" />
                    <%--<asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ErrorMessage="Please Upload img" ControlToValidate="category_img" ForeColor="#FF3300"></asp:RequiredFieldValidator>--%>

                      <asp:Panel ID="Panel1" runat="server" Visible="false">
                           <asp:Image ID="Image1" runat="server" Height="100px" Width="100px" />
                      </asp:Panel>
                         
                    
                </div>
                 <div class="form-group">
                    <b>
                        <label>Status</label>
                    </b>
                   
                     <asp:DropDownList class="form-control" ID="stasusTxt" runat="server">
                         <asp:ListItem Value="">----Select Status----</asp:ListItem>
                         <asp:ListItem>Active</asp:ListItem>
                         <asp:ListItem>Deactive</asp:ListItem>


                     </asp:DropDownList>
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ErrorMessage="Please Selecte Status" ControlToValidate="stasusTxt" ForeColor="#FF3300"></asp:RequiredFieldValidator>


                </div>

                
            

            </div>

               <div class="card-footer text-center">
            <asp:Button class="btn btn-outline-success" runat="server" Text="Submit" ID="subcatBtn" OnClick="subcatBtn_Click" />
            <asp:Button class="btn btn-danger"  runat="server" Text="Clear" ID="CleareBtn" OnClick="CleareBtn_Click"/>
               
            </div>
        </div>

        </div>

</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="JavaScript" Runat="Server">
</asp:Content>

