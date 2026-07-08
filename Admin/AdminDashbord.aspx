<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/NewMasterPage.master" AutoEventWireup="true" CodeFile="AdminDashbord.aspx.cs" Inherits="Admin_NewDefault" %>

<asp:Content ID="Content1" ContentPlaceHolderID="Heder" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" Runat="Server">

     <div class="container-fluid">

        <%--dashboard header--%> 
         <div class="d-sm-flex align-items-center justify-content-between mb-4">
        <h1 class="h3 mt-4 text-gray-800">Dashboard</h1>
    </div>
          <%--dashboard header end--%> 

        <div class="row">
            <div class="col-xl-4 col-md-6 mb-4">
                <div class="card border-left-primary shadow h-100 py-2">
                    <div class="card-body">
                        <div class="row no-gutters align-items-center">
                            <div class="col mr-2">
                                <div class="text-xs font-weight-bold text-primary text-uppercase mb-1">
                                Earnings (Today)
                            </div>
                                <div class="h5 mb-0 font-weight-bold text-gray-800">₹ 

                                    <asp:Label ID="TodyaEarnig" runat="server" Text=""></asp:Label>




                                </div>
                            </div>
                            <div class="col-auto">
                               
                                <i class="fa-solid fa-calendar fa-2x text-gray-300"></i>

                              
                            </div>
                        </div>
                    </div>
                </div>
            </div>

                   <div class="col-xl-4 col-md-6 mb-4">
                <div class="card border-left-primary shadow h-100 py-2">
                    <div class="card-body">
                        <div class="row no-gutters align-items-center">
                            <div class="col mr-2">
                                <div class="text-xs font-weight-bold text-primary text-uppercase mb-1">
                              Today Order
                            </div>
                                <div class="h5 mb-0 font-weight-bold text-gray-800">

                                    <asp:Label ID="todayOrd" runat="server" Text=""></asp:Label>

                                </div>
                            </div>
                         <%--   <div class="col-auto">
                               
                                <i class="fa-solid fa-dollar-sign fa-2x text-gray-300"></i>
                            </div>--%>
                        </div>
                    </div>
                </div>
            </div>

                   <div class="col-xl-4 col-md-6 mb-4">
                <div class="card border-left-primary shadow h-100 py-2">
                    <div class="card-body">
                        <div class="row no-gutters align-items-center">
                            <div class="col mr-2">
                                <div class="text-xs font-weight-bold text-primary text-uppercase mb-1">
                              Today User
                            </div>
                                <div class="h5 mb-0 font-weight-bold text-gray-800">

                                    <asp:Label ID="Newuser" runat="server" Text=""></asp:Label>


                                </div>
                            </div>
                            <div class="col-auto">
                               
                                <i class="fa-solid fa-clipboard fa-2x text-gray-300"></i>
                              
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>

           <div class="row">
            <div class="col-xl-4 col-md-6 mb-4">
                <div class="card border-left-primary shadow h-100 py-2">
                    <div class="card-body">
                        <div class="row no-gutters align-items-center">
                            <div class="col mr-2">
                                <div class="text-xs font-weight-bold text-primary text-uppercase mb-1">
                                Earnings (Month)
                            </div>
                                <div class="h5 mb-0 font-weight-bold text-gray-800">₹
                                    <asp:Label ID="monthViseErnig" runat="server" Text=""></asp:Label>


                                </div>
                            </div>
                            <div class="col-auto">
                               
                               <i class="fa-solid fa-calendar fa-2x text-gray-300"></i>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

                   <div class="col-xl-4 col-md-6 mb-4">
                <div class="card border-left-primary shadow h-100 py-2">
                    <div class="card-body">
                        <div class="row no-gutters align-items-center">
                            <div class="col mr-2">
                                <div class="text-xs font-weight-bold text-primary text-uppercase mb-1">
                               Month Order
                            </div>
                                <div class="h5 mb-0 font-weight-bold text-gray-800">

                                    <asp:Label ID="MonthOrd" runat="server" Text=""></asp:Label>

                                </div>
                            </div>
                            <div class="col-auto">
                               
                                                              <i class="fa-solid fa-dollar-sign fa-2x text-gray-300"></i>

                            </div>
                        </div>
                    </div>
                </div>
            </div>

                   <div class="col-xl-4 col-md-6 mb-4">
                <div class="card border-left-primary shadow h-100 py-2">
                    <div class="card-body">
                        <div class="row no-gutters align-items-center">
                            <div class="col mr-2">
                                <div class="text-xs font-weight-bold text-primary text-uppercase mb-1">
                                Month User
                            </div>
                                <div class="h5 mb-0 font-weight-bold text-gray-800">

                                    <asp:Label ID="MonthUser" runat="server" Text=""></asp:Label>


                                </div>
                            </div>
                            <div class="col-auto">
                               
                                                                <i class="fa-solid fa-clipboard fa-2x text-gray-300"></i>

                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>

           <div class="row">
            <div class="col-xl-4 col-md-6 mb-4">
                <div class="card border-left-primary shadow h-100 py-2">
                    <div class="card-body">
                        <div class="row no-gutters align-items-center">
                            <div class="col mr-2">
                                <div class="text-xs font-weight-bold text-primary text-uppercase mb-1">
                                Earnings (Year)
                            </div>
                                <div class="h5 mb-0 font-weight-bold text-gray-800">₹

                                    <asp:Label ID="YearErnig" runat="server" Text=""></asp:Label>

                                </div>
                            </div>
                            <div class="col-auto">
                               
                                <i class="fa-solid fa-calendar fa-2x text-gray-300"></i>

                            </div>
                        </div>
                    </div>
                </div>
            </div>

                   <div class="col-xl-4 col-md-6 mb-4">
                <div class="card border-left-primary shadow h-100 py-2">
                    <div class="card-body">
                        <div class="row no-gutters align-items-center">
                            <div class="col mr-2">
                                <div class="text-xs font-weight-bold text-primary text-uppercase mb-1">
                                Year Order 
                            </div>
                                <div class="h5 mb-0 font-weight-bold text-gray-800">
                                    <asp:Label ID="YearOrder" runat="server" Text=""></asp:Label>


                                </div>
                            </div>
                            <div class="col-auto">
                               
                                                               <i class="fa-solid fa-dollar-sign fa-2x text-gray-300"></i>

                            </div>
                        </div>
                    </div>
                </div>
            </div>

                   <div class="col-xl-4 col-md-6 mb-4">
                <div class="card border-left-primary shadow h-100 py-2">
                    <div class="card-body">
                        <div class="row no-gutters align-items-center">
                            <div class="col mr-2">
                                <div class="text-xs font-weight-bold text-primary text-uppercase mb-1">
                                Year User
                            </div>
                                <div class="h5 mb-0 font-weight-bold text-gray-800">
                                    <asp:Label ID="yearUser" runat="server" Text=""></asp:Label>

                                    
                                </div>
                            </div>
                            <div class="col-auto">
                               
                             <i class="fa-solid fa-clipboard fa-2x text-gray-300"></i>

                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>

    </div>

</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="JavaScript" Runat="Server">
</asp:Content>

