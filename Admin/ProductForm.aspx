<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/NewMasterPage.master" AutoEventWireup="true" CodeFile="ProductForm.aspx.cs" Inherits="Admin_ProductForm" %>

<asp:Content ID="Content1" ContentPlaceHolderID="Heder" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" Runat="Server">

    <asp:ScriptManager ID="ScriptManager1" runat="server"/>

     

 
             <div class="container-fluid">

         
          <div class="d-sm-flex align-items-center justify-content-between mb-4">
        <h1 class="h3 mt-4 text-gray-800">Product From</h1>
          <a href="ProductList.aspx" class="d-none d-sm-inline-block mt-4 btn btn-sm btn-primary shadow-sm">Back</a>

    </div>

        <div class="card shadow mb-4">
            <div class="card-header">
                <h5>Product List</h5>
            </div>
               <asp:UpdatePanel ID="UpdatePanel1" runat="server">
        <ContentTemplate>
            <div class="card-body">

                <div class="form-group">
                    <b>
                        <label>Category</label>
                    </b>
                      <asp:DropDownList class="form-control" runat="server" ID="categoryDropdown" AutoPostBack="true" OnSelectedIndexChanged="categoryDropdown_SelectedIndexChanged">
                        


                     </asp:DropDownList>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ErrorMessage="Select Category" ControlToValidate="categoryDropdown" ForeColor="#FF3300"></asp:RequiredFieldValidator>
                    
                </div>

                    <div class="form-group">
                    <b>
                        <label>Sub-Category</label>
                    </b>
                   <asp:DropDownList class="form-control" runat="server" ID="subCategoryDropdown" AutoPostBack="true" OnSelectedIndexChanged="subCategoryDropdown_SelectedIndexChanged"> 
                        


                     </asp:DropDownList>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ErrorMessage="Select Sub-Category" ControlToValidate="subCategoryDropdown" ForeColor="#FF3300"></asp:RequiredFieldValidator>

                </div>

                    <div class="form-group">
                    <b>
                        <label>Third-Category</label>
                    </b>
                     <asp:DropDownList class="form-control" runat="server" ID="ThirdCategoryDropdown" AutoPostBack="true" OnSelectedIndexChanged="ThirdCategoryDropdown_SelectedIndexChanged"> 
                        


                     </asp:DropDownList>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ErrorMessage="Select Third-Category" ControlToValidate="ThirdCategoryDropdown" ForeColor="#FF3300"></asp:RequiredFieldValidator>

                </div>


                  <div class="form-group">
                    <b>
                        <label>Brand</label>
                    </b>
                   
                     <asp:DropDownList class="form-control" ID="BrandDropdown" runat="server">
                       
                        

                     </asp:DropDownList>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ErrorMessage="Select Brand" ControlToValidate="BrandDropdown" ForeColor="#FF3300"></asp:RequiredFieldValidator>


                </div>


                    <div class="form-group">
                    <b>
                        <label>Product Name</label>
                    </b>
                    <asp:TextBox class="form-control" ID="ProductName" runat="server"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server" ErrorMessage="enter Product" ControlToValidate="ProductName" ForeColor="#FF3300"></asp:RequiredFieldValidator>

                </div>

                  <div class="form-group">
                    <b>
                        <label>image</label>
                    </b>
                  
                      <asp:FileUpload class="form-control" ID="proImg" runat="server" />
                    <%--<asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ErrorMessage="Please Upload img" ControlToValidate="category_img" ForeColor="#FF3300"></asp:RequiredFieldValidator>--%>

                      <asp:Panel ID="Panel1" runat="server" Visible="false">
                           <asp:Image ID="Image1" runat="server" Height="100px" Width="100px" />
                      </asp:Panel>
                         
                    
                </div>

                    <div class="form-group">
                    <b>
                        <label>Product Price</label>
                    </b>
                    <asp:TextBox class="form-control" ID="ProductPrice" runat="server"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator6" runat="server" ErrorMessage="Enter Price" ControlToValidate="ProductPrice" ForeColor="#FF3300"></asp:RequiredFieldValidator>

                </div>

                

                   <div class="form-group">
                    <b>
                        <label>Discription</label>
                    </b>
                    <asp:TextBox class="form-control" runat="server" ID="discriptionTxt"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator7" runat="server" ErrorMessage="Enter Discription" ControlToValidate="discriptionTxt" ForeColor="#FF3300"></asp:RequiredFieldValidator>

                </div>

                 <div class="form-group">
                    <b>
                        <label>Status</label>
                    </b>
                   
                     <asp:DropDownList class="form-control" ID="DropStatus" runat="server">
                         <asp:ListItem Value="">----Select Status----</asp:ListItem>
                         <asp:ListItem>Active</asp:ListItem>
                         <asp:ListItem>Deactive</asp:ListItem>

                     </asp:DropDownList>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator8" runat="server" ErrorMessage="Select Status" ControlToValidate="DropStatus" ForeColor="#FF3300"></asp:RequiredFieldValidator>

                </div>

                
            

            </div>

                  </ContentTemplate>
    </asp:UpdatePanel>

               <div class="card-footer text-center">
            <asp:Button class="btn btn-outline-success" runat="server" Text="Submit" ID="SubmitBtn" OnClick="SubmitBtn_Click" />
            <asp:Button class="btn btn-danger"  runat="server" Text="Clear" ID="CleareBtn" OnClick="CleareBtn_Click"/>
               

            </div>
        </div>
                  <asp:UpdatePanel ID="UpdatePanel2" runat="server">
                <ContentTemplate>
           
           <div class="d-sm-flex align-items-center justify-content-between mb-4">
        <h1 class="h3 mt-1 text-gray-800">Specification</h1>
          
            <asp:Button class="btn btn-secondary " runat="server" Text="Add Specificatication" ID="AddSpeccificationBtn" OnClientClick="NewWindo()" Visible="False"   />

    </div>
     </ContentTemplate>
            </asp:UpdatePanel>
           <div class="card shadow mb-4">
            <div class="card-header">
                <h5>Product List</h5>
            </div>

                 <div class="card-body">
                     <%----------------------------------------------------------------------%>
                
                     <asp:UpdatePanel ID="UpdatePanel3" runat="server">
                         <ContentTemplate>

                      

                    <asp:GridView CssClass="table" ID="ProductListGridView" runat="server"  AutoGenerateColumns="false" OnRowCommand="ProductListGridView_RowCommand"  >

                        <Columns>
                              <asp:TemplateField HeaderText="Id">
                            <ItemTemplate>
                              <%#Eval("SpecificationProductId") %>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Specification Type">
                            <ItemTemplate>
                              <%#Eval("SpecifiName") %>

                              
                            </ItemTemplate>
                        </asp:TemplateField>
                        
                        <asp:TemplateField HeaderText="Specification Value">
                            <ItemTemplate>
                             <%# string.IsNullOrEmpty(Eval("SpecificationTxt") as string) ? Eval("SpecificationValue") : Eval("SpecificationTxt") %>
    
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Status">
                            <ItemTemplate>
                              <%#Eval("Status") %>
                              
                            </ItemTemplate>
                        </asp:TemplateField>

                           <asp:TemplateField HeaderText="Edit">
                            <ItemTemplate>
                                <asp:Button ID="EditBtn" runat="server" Text="Edit"  OnClientClick=' <%# "EditBtn(" + Eval("SpecificationProductId") + ")" %>'  CssClass="btn btn-danger" />
                               
                               
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="Delete">
                            <ItemTemplate>
                                <asp:Button ID="SpecificationDetele" runat="server" OnClientClick="return confirm('Are you sure you want to proceed?');" Text="Delete" CssClass="btn btn-danger" CommandArgument='<%#Eval("SpecificationProductId") %>' CommandName="DeleteBtn" />

                                <%--qurystring pass--%>
                               
                            </ItemTemplate>
                        </asp:TemplateField>
                     
                        </Columns>

                    </asp:GridView>

               
   </ContentTemplate>
                     </asp:UpdatePanel>
               

            </div>
          
        </div>



          <%--Product Image--%>

                 <asp:UpdatePanel ID="UpdatePanel4" runat="server">
                     <ContentTemplate>
       <div class="d-sm-flex align-items-center justify-content-between mb-4">
        <h1 class="h3 mt-4 text-gray-800">Product Image</h1>

            <asp:Button class="btn btn-secondary " runat="server" Text="Add Image" ID="AdImgBtn" OnClientClick="SpecificationAddimg()" Visible="False" />
          

    </div>
                     </ContentTemplate>
                 </asp:UpdatePanel>
    

           <div class="card shadow mb-4">
            <div class="card-header">
                <h5>Product List</h5>
            </div>

                 <div class="card-body">
                     <asp:UpdatePanel ID="UpdatePanel5" runat="server">
                         <ContentTemplate>

                     
                     <asp:GridView CssClass="table" ID="ProductImgGridView" runat="server" AutoGenerateColumns="false" OnRowCommand="ProductImgGridView_RowCommand" >

                        <Columns>
                              <asp:TemplateField HeaderText="Id">
                            <ItemTemplate>
                              <%#Eval("SpecificationImgId") %>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Product">
                            <ItemTemplate>
                              <%#Eval("ProductId") %>
                              
                            </ItemTemplate>
                        </asp:TemplateField>
                        
                        <asp:TemplateField HeaderText="Product Image">
                            <ItemTemplate>
                             
                                <asp:Image ID="Image1" CssClass="rounded w-25 h-25" runat="server" ImageUrl=' <%#Eval("SpecifiImg") %>' />

                               
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Color">
                            <ItemTemplate>
                              <%#Eval("SpecificationValue") %>
                              
                            </ItemTemplate>
                        </asp:TemplateField>

                              <asp:TemplateField HeaderText="Status">
                            <ItemTemplate>
                              <%#Eval("Status") %>
                              
                            </ItemTemplate>
                        </asp:TemplateField>

                           <asp:TemplateField HeaderText="Edit">
                            <ItemTemplate>
                         <asp:Button ID="EditBtn" runat="server" Text="Edit"  CssClass="btn btn-danger" OnClientClick=' <%# "imgEditbtn(" + Eval("SpecificationImgId") + ")" %>'  />

                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="Delete">
                            <ItemTemplate>
                                <asp:Button ID="ImgDeleteBtn" runat="server" OnClientClick="return confirm('Are you sure you want to proceed?');" Text="Delete" CssClass="btn btn-danger" CommandArgument='<%#Eval("SpecificationImgId") %>' CommandName="del" />
                                <%--qurystring pass--%>
                               
                            </ItemTemplate>
                        </asp:TemplateField>
                     
                        </Columns>

                    </asp:GridView>
                     
    </ContentTemplate>
                     </asp:UpdatePanel>
 

            </div>
          
        </div>

        </div>
  
   
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="JavaScript" Runat="Server">
    <script>
        function NewWindo() {
            var QueryString = new URLSearchParams(window.location.search);
            var pid = QueryString.get("ProdId").toString();
            window.open("NewWindow.aspx?ProdId=" + pid, "", "width='200px'")
        }

        function EditBtn(eId) {
            var QueryString = new URLSearchParams(window.location.search);
            var pid = QueryString.get("ProdId").toString();
            //window.open("NewWindow.aspx?ProdId=" + pid, +"&EditId=" + eId, "", "width='200px'")

            window.open("NewWindow.aspx?Productid=" + pid + "&Edit=" + eId, "", "width='200px'")

        }

        function SpecificationAddimg() {
            var QueryString = new URLSearchParams(window.location.search);
            var pid = QueryString.get("ProdId").toString();
            window.open("NewWinSpecificationImg.aspx?ProdId=" + pid, "", "width='200px'")
        }

        function imgEditbtn(Imgedit) {
            var QueryString = new URLSearchParams(window.location.search);
            var pid = QueryString.get("ProdId").toString();
            window.open("NewWinSpecificationImg.aspx?Productid=" + pid + "&Edit=" + Imgedit, "", "width='200px'")

        }

</script>
</asp:Content>


