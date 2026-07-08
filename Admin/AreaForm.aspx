<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/NewMasterPage.master" AutoEventWireup="true" CodeFile="AreaForm.aspx.cs" Inherits="Admin_AreaForm" %>

<asp:Content ID="Content1" ContentPlaceHolderID="Heder" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" Runat="Server">
    <asp:ScriptManager ID="ScriptManager1" runat="server"/>
  
             <div class="container-fluid">

         
          <div class="d-sm-flex align-items-center justify-content-between mb-4">
        <h1 class="h3 mt-4 text-gray-800">Area From</h1>
          <a href="AreaList.aspx" class="d-none d-sm-inline-block mt-4 btn btn-sm btn-primary shadow-sm">Back</a>

    </div>

        <div class="card shadow mb-4">
            <div class="card-header">
                <h5>Area Form</h5>
            </div>
              <asp:UpdatePanel ID="UpdatePanel1" runat="server">
        <ContentTemplate>
            <div class="card-body">

                   <div class="form-group">
                    <b>
                        <label>State</label>
                    </b>
                   
                     <asp:DropDownList class="form-control" ID="StateDorpDown" runat="server" AutoPostBack="true" OnSelectedIndexChanged="StateDorpDown_SelectedIndexChanged">

                     </asp:DropDownList>
                         <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ErrorMessage="please select State" ControlToValidate="StateDorpDown" ForeColor="#FF3300" ></asp:RequiredFieldValidator>


                </div>

                <div class="form-group">
                    <b>
                        <label>City</label>
                    </b>
                     <asp:DropDownList class="form-control" ID="CityDropdown" runat="server"></asp:DropDownList>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ErrorMessage="Select City " ControlToValidate="CityDropdown" ForeColor="#FF3300"></asp:RequiredFieldValidator>
                 
                </div>

                  <div class="form-group">
                    <b>
                        <label>Area</label>
                    </b>
                    <asp:TextBox class="form-control" id="AreaTxt" runat="server"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ErrorMessage="Enter Area " ControlToValidate="AreaTxt" ForeColor="#FF3300"></asp:RequiredFieldValidator>

                </div>
              

                   <div class="form-group">
                    <b>
                        <label>Status</label>
                    </b>
                   
                     <asp:DropDownList class="form-control" id="StatusDrop" runat="server">
                         <asp:ListItem Value="">----Select Status----</asp:ListItem>
                         <asp:ListItem>Active</asp:ListItem>
                         <asp:ListItem>Deactive</asp:ListItem>

                     </asp:DropDownList>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ErrorMessage="Select Status " ControlToValidate="StatusDrop" ForeColor="#FF3300"></asp:RequiredFieldValidator>


                </div>

            </div>
               </ContentTemplate>
    </asp:UpdatePanel>
               <div class="card-footer text-center">
            <asp:Button  class="btn btn-outline-success" runat="server" Text="Submit" ID="submitBtn" OnClick="submitBtn_Click"/>
            <asp:Button class="btn btn-danger"  runat="server" Text="Clear" ID="CleareBtn" OnClick="CleareBtn_Click"/>
               
            </div>
        </div>

        </div>
    
     
    
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="JavaScript" Runat="Server">
</asp:Content>

