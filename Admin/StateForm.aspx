<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/NewMasterPage.master" AutoEventWireup="true" CodeFile="StateForm.aspx.cs" Inherits="Admin_StateForm" %>

<asp:Content ID="Content1" ContentPlaceHolderID="Heder" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" Runat="Server">

      <div class="container-fluid">

         
          <div class="d-sm-flex align-items-center justify-content-between mb-4">
        <h1 class="h3 mt-4 text-gray-800">State From</h1>
          <a href="StateList.aspx" class="d-none d-sm-inline-block mt-4 btn btn-sm btn-primary shadow-sm">Back</a>

    </div>

        <div class="card shadow mb-4">
            <div class="card-header">
                <h5>State Form</h5>
            </div>

            <div class="card-body">

                  <div class="form-group">
                    <b>
                        <label>Coutry</label>
                    </b>
                   
                     <asp:DropDownList class="form-control" ID="CountryDropdownList" runat="server">
                        
                        

                     </asp:DropDownList>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ErrorMessage="Select Country " ControlToValidate="CountryDropdownList" ForeColor="#FF3300"></asp:RequiredFieldValidator>


                </div>

                <div class="form-group">
                    <b>
                        <label>State</label>
                    </b>
                    <asp:TextBox class="form-control" ID="StatTxt" runat="server"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ErrorMessage="Enter State " ControlToValidate="StatTxt" ForeColor="#FF3300"></asp:RequiredFieldValidator>

                </div>

               

                   <div class="form-group">
                    <b>
                        <label>Status</label>
                    </b>
                   
                     <asp:DropDownList class="form-control" runat="server" ID="StatusDrop">
                         <asp:ListItem Value="">----Select Status----</asp:ListItem>
                         <asp:ListItem>Active</asp:ListItem>
                         <asp:ListItem>Deactive</asp:ListItem>

                     </asp:DropDownList>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ErrorMessage="Select Status " ControlToValidate="StatusDrop" ForeColor="#FF3300"></asp:RequiredFieldValidator>


                </div>

            </div>

               <div class="card-footer text-center">
            <asp:Button class="btn btn-outline-success" runat="server" Text="Submit" id="SubmitBtn" OnClick="SubmitBtn_Click" />
            <asp:Button class="btn btn-danger"  runat="server" Text="Clear" ID="CleareBtn" OnClick="CleareBtn_Click"/>
               
            </div>

        </div>

        </div>

</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="JavaScript" Runat="Server">
</asp:Content>

