<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/NewMasterPage.master" AutoEventWireup="true" CodeFile="dropdonwlistcheck.aspx.cs" Inherits="Admin_dropdonwlistcheck" %>

<asp:Content ID="Content1" ContentPlaceHolderID="Heder" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" Runat="Server">
   <div class="container-fluid">

         
          <div class="d-sm-flex align-items-center justify-content-between mb-4">
        <h1 class="h3 mt-4 text-gray-800">Area From</h1>
          <a href="AreaList.aspx" class="d-none d-sm-inline-block mt-4 btn btn-sm btn-primary shadow-sm">Back</a>

    </div>

       <asp:DropDownList ID="DropDownList1" AutoPostBack="true" runat="server">

           <asp:ListItem>demo1</asp:ListItem>
             <asp:ListItem>demo2</asp:ListItem>


                              
       </asp:DropDownList>    

        </div>
    
   
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="JavaScript" Runat="Server">
</asp:Content>

