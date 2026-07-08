<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/NewMasterPage.master" AutoEventWireup="true" CodeFile="SpecificationOptionForm.aspx.cs" Inherits="Admin_SpecificationOptionForm" %>

<asp:Content ID="Content1" ContentPlaceHolderID="Heder" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" Runat="Server">

       <div class="container-fluid">

         
          <div class="d-sm-flex align-items-center justify-content-between mb-4">
        <h1 class="h3 mt-4 text-gray-800">Specification Option From</h1>
          <a href="SpecificationOptionList.aspx" class="d-none d-sm-inline-block mt-4 btn btn-sm btn-primary shadow-sm">Back</a>

    </div>

        <div class="card shadow mb-4">
            <div class="card-header">
                <h5>Specification  Form</h5>
            </div>

            <div class="card-body">

             

                 <div class="form-group">
                    <b>
                        <label>Specification</label>
                    </b>
                   
                     <asp:DropDownList class="form-control" ID="SpecificationOptionDrop" runat="server">
                         <asp:ListItem Value="">----Select Value----</asp:ListItem>
                        

                        
                        

                     </asp:DropDownList>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ErrorMessage="Select Specification Option " ControlToValidate="SpecificationOptionDrop" ForeColor="#FF3300"></asp:RequiredFieldValidator>


                </div>



                   <div class="form-group">
                    <b>
                        <label>Value</label>
                    </b>
                    <asp:TextBox class="form-control" ID="SpaciValueText" runat="server"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ErrorMessage="Enter Value " ControlToValidate="SpaciValueText" ForeColor="#FF3300"></asp:RequiredFieldValidator>

                </div>


                   <div class="form-group">
                    <b>
                        <label>Status</label>
                    </b>
                   
                     <asp:DropDownList class="form-control" runat="server" ID="statusDrop">
                         <asp:ListItem Value="">----Select Status----</asp:ListItem>
                         <asp:ListItem>Active</asp:ListItem>
                         <asp:ListItem>Deactive</asp:ListItem>

                     </asp:DropDownList>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ErrorMessage="Select Status " ControlToValidate="statusDrop" ForeColor="#FF3300"></asp:RequiredFieldValidator>


                </div>

            </div>
               <div class="card-footer text-center">
            <asp:Button class="btn btn-outline-success" runat="server" Text="Submit" ID="submitBtn" OnClick="submitBtn_Click" />
            <asp:Button class="btn btn-danger"  runat="server" Text="Clear" ID="CleareBtn" OnClick="CleareBtn_Click"/>
               
            </div>
        </div>

        </div>

</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="JavaScript" Runat="Server">
</asp:Content>

