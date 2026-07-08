<%@ Page Title="" Language="C#" MasterPageFile="~/ecomclient/ClientMasterPage.master" AutoEventWireup="true" CodeFile="profile.aspx.cs" Inherits="ecomclient_profile" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="content" Runat="Server">
      <section class="page_banner" style="background: url(assets/images/page_banner_bg.jpg);">
        <div class="page_banner_overlay">
            <div class="container">
                <div class="row">
                    <div class="col-12">
                        <div class="page_banner_text wow fadeInUp">
                            <h1>My Account</h1>
                            <ul>
                                <li><a href="#"><i class="fal fa-home-lg"></i> Home</a></li>
                                <li><a href="#">Profile Information</a></li>
                            </ul>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

       <section class="dashboard mb_100">
        <div class="container">
            <div class="row">

               
                <div class="col-xl-3 wow fadeInUp">
                    <div class="dashboard_sidebar">
                        <div class="dashboard_sidebar_area">
                            <div class="dashboard_sidebar_user">
                                <div class="img">
                                    <img src="assets/images/dashboard_user_img.jpg" alt="dashboard"
                                        class="img-fluid w-100">
                                    <label for="profile_photo"><i class="far fa-camera"></i></label>
                                    <input type="file" id="profile_photo" hidden="">
                                </div>
                                <h3>Mr. ariful islam</h3>
                                <p>arifulislam@gmail.com</p>
                            </div>
                            <div class="dashboard_sidebar_menu">
                                <ul>
                                    <li>
                                        <p>dashboard</p>
                                    </li>
                                    <li>
                                        <a href="dashboard.html">
                                            <span>
                                                <svg xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24"
                                                    stroke-width="1.5" stroke="currentColor" class="size-6">
                                                    <path stroke-linecap="round" stroke-linejoin="round"
                                                        d="M3.75 6.75h16.5M3.75 12h16.5m-16.5 5.25H12" />
                                                </svg>
                                            </span>
                                            overview
                                        </a>
                                    </li>
                                    <li>
                                        <a href="#Order" class="step" bs-data-tab="tab" id="OrderStatus">
                                            <span>
                                                <svg xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24"
                                                    stroke-width="1.5" stroke="currentColor" class="size-6">
                                                    <path stroke-linecap="round" stroke-linejoin="round"
                                                        d="M15.75 10.5V6a3.75 3.75 0 1 0-7.5 0v4.5m11.356-1.993 1.263 12c.07.665-.45 1.243-1.119 1.243H4.25a1.125 1.125 0 0 1-1.12-1.243l1.264-12A1.125 1.125 0 0 1 5.513 7.5h12.974c.576 0 1.059.435 1.119 1.007ZM8.625 10.5a.375.375 0 1 1-.75 0 .375.375 0 0 1 .75 0Zm7.5 0a.375.375 0 1 1-.75 0 .375.375 0 0 1 .75 0Z" />
                                                </svg>
                                            </span>
                                            Order
                                        </a>
                                    </li>
                                    <li>
                                        <a href="dashboard_download.html">
                                            <span>
                                                <svg xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24"
                                                    stroke-width="1.5" stroke="currentColor" class="size-6">
                                                    <path stroke-linecap="round" stroke-linejoin="round"
                                                        d="m9 13.5 3 3m0 0 3-3m-3 3v-6m1.06-4.19-2.12-2.12a1.5 1.5 0 0 0-1.061-.44H4.5A2.25 2.25 0 0 0 2.25 6v12a2.25 2.25 0 0 0 2.25 2.25h15A2.25 2.25 0 0 0 21.75 18V9a2.25 2.25 0 0 0-2.25-2.25h-5.379a1.5 1.5 0 0 1-1.06-.44Z" />
                                                </svg>
                                            </span>
                                            download
                                        </a>
                                    </li>
                                    <li>
                                        <a href="dashboard_return_request.html">
                                            <span>
                                                <svg xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24"
                                                    stroke-width="1.5" stroke="currentColor" class="size-6">
                                                    <path stroke-linecap="round" stroke-linejoin="round"
                                                        d="M8.25 9.75h4.875a2.625 2.625 0 0 1 0 5.25H12M8.25 9.75 10.5 7.5M8.25 9.75 10.5 12m9-7.243V21.75l-3.75-1.5-3.75 1.5-3.75-1.5-3.75 1.5V4.757c0-1.108.806-2.057 1.907-2.185a48.507 48.507 0 0 1 11.186 0c1.1.128 1.907 1.077 1.907 2.185Z" />
                                                </svg>
                                            </span>
                                            return policy
                                        </a>
                                    </li>
                                    <li>
                                        <p>Account settings</p>
                                    </li>
                                    <li>
                                        <a href="#ProfileIn" class="step" bs-data-tab="tab" id="Profile">
                                            <span>
                                                <svg xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24"
                                                    stroke-width="1.5" stroke="currentColor" class="size-6">
                                                    <path stroke-linecap="round" stroke-linejoin="round"
                                                        d="M15.75 6a3.75 3.75 0 1 1-7.5 0 3.75 3.75 0 0 1 7.5 0ZM4.501 20.118a7.5 7.5 0 0 1 14.998 0A17.933 17.933 0 0 1 12 21.75c-2.676 0-5.216-.584-7.499-1.632Z" />
                                                </svg>
                                            </span>
                                            Personal Info
                                        </a>
                                    </li>
                                    <li>
                                        <a href="dashboard_address.html">
                                            <span>
                                                <svg xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24"
                                                    stroke-width="1.5" stroke="currentColor" class="size-6">
                                                    <path stroke-linecap="round" stroke-linejoin="round"
                                                        d="M15 10.5a3 3 0 1 1-6 0 3 3 0 0 1 6 0Z" />
                                                    <path stroke-linecap="round" stroke-linejoin="round"
                                                        d="M19.5 10.5c0 7.142-7.5 11.25-7.5 11.25S4.5 17.642 4.5 10.5a7.5 7.5 0 1 1 15 0Z" />
                                                </svg>
                                            </span>
                                            address
                                        </a>
                                    </li>
                                    <li>
                                        <a href="dashboard_wishlist.html">
                                            <span>
                                                <svg xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24"
                                                    stroke-width="1.5" stroke="currentColor" class="size-6">
                                                    <path stroke-linecap="round" stroke-linejoin="round"
                                                        d="M21 8.25c0-2.485-2.099-4.5-4.688-4.5-1.935 0-3.597 1.126-4.312 2.733-.715-1.607-2.377-2.733-4.313-2.733C5.1 3.75 3 5.765 3 8.25c0 7.22 9 12 9 12s9-4.78 9-12Z" />
                                                </svg>
                                            </span>
                                            Wishlist
                                        </a>
                                    </li>
                                    <li>
                                        <a href="dashboard_reviews.html">
                                            <span>
                                                <svg xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24"
                                                    stroke-width="1.5" stroke="currentColor" class="size-6">
                                                    <path stroke-linecap="round" stroke-linejoin="round"
                                                        d="M11.48 3.499a.562.562 0 0 1 1.04 0l2.125 5.111a.563.563 0 0 0 .475.345l5.518.442c.499.04.701.663.321.988l-4.204 3.602a.563.563 0 0 0-.182.557l1.285 5.385a.562.562 0 0 1-.84.61l-4.725-2.885a.562.562 0 0 0-.586 0L6.982 20.54a.562.562 0 0 1-.84-.61l1.285-5.386a.562.562 0 0 0-.182-.557l-4.204-3.602a.562.562 0 0 1 .321-.988l5.518-.442a.563.563 0 0 0 .475-.345L11.48 3.5Z" />
                                                </svg>
                                            </span>
                                            Reviews
                                        </a>
                                    </li>
                                    <li>
                                        <a href="dashboard_change_password.html">
                                            <span>
                                                <svg xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24"
                                                    stroke-width="1.5" stroke="currentColor" class="size-6">
                                                    <path stroke-linecap="round" stroke-linejoin="round"
                                                        d="M16.5 10.5V6.75a4.5 4.5 0 1 0-9 0v3.75m-.75 11.25h10.5a2.25 2.25 0 0 0 2.25-2.25v-6.75a2.25 2.25 0 0 0-2.25-2.25H6.75a2.25 2.25 0 0 0-2.25 2.25v6.75a2.25 2.25 0 0 0 2.25 2.25Z" />
                                                </svg>
                                            </span>
                                            Change Password
                                        </a>
                                    </li>
                                    <li>
                                        <a href="#">
                                            <span>
                                                <svg xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24"
                                                    stroke-width="1.5" stroke="currentColor" class="size-6">
                                                    <path stroke-linecap="round" stroke-linejoin="round"
                                                        d="M8.25 9V5.25A2.25 2.25 0 0 1 10.5 3h6a2.25 2.25 0 0 1 2.25 2.25v13.5A2.25 2.25 0 0 1 16.5 21h-6a2.25 2.25 0 0 1-2.25-2.25V15m-3 0-3-3m0 0 3-3m-3 3H15" />
                                                </svg>
                                            </span>
                                            Logout
                                        </a>
                                    </li>
                                </ul>
                            </div>
                        </div>
                    </div>
                </div>

                 
                 <%-----------------------------Personal Info------------------------------------%>


               

                <div class="col-xl-9 wow fadeInRight panel" id="ProfileIn">
                    <div class="dashboard_content mt_100">
                        <h3 class="dashboard_title">Profile Information <a class="common_btn"
                                href="dashboard_profile_edit.html">Edit</a></h3>
                        <div class="dashboard_profile_info_list">
                            <ul>
                                <li><span>Name:</span> Jhon Deo </li>
                                <li><span>Email:</span> example@yahoo.com</li>
                                <li><span>Phone:</span> (123) - 222 -1452</li>
                                <li><span>Country:</span> USA</li>
                                <li><span>City:</span> Washington Dc</li>
                                <li><span>Zip:</span> 1234</li>
                                <li><span>Address:</span> 441, 4th street, Washington DC, USA</li>
                            </ul>
                        </div>
                    </div>
                </div>

               
                 <%-----------------------------Order page------------------------------------%>



                 <div class="col-lg-9 wow fadeInRight panel" id="Order">
                    <div class="dashboard_content mt_100">
                        <h3 class="dashboard_title">Order History</h3>
                        <div class="dashboard_order_table">
                            <div class="table-responsive">
                                <table>
                                    <thead>
                                        <tr>
                                            <th>Order ID</th>
                                            <th>Date</th>
                                            <th>Status</th>
                                            <th>Amount</th>
                                            <th>Action</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                            <asp:Repeater ID="OrderFillReperer" runat="server">

                                                <ItemTemplate>
                                        <tr>

                                                             
                                            <td><%#Eval("OrderId") %></td>
                                            <td>July 16, 2023</td>
                                            <td><span class="complete">Completed</span></td>
                                            <td><%#Eval("TotalAmount") %></td>
                                            <td>
                                                <a href="#invoice" class="step" bs-data-tab="tab" id="InvoicePage">
                                                    <svg xmlns="http://www.w3.org/2000/svg" fill="none"
                                                        viewBox="0 0 24 24" stroke-width="1.5" stroke="currentColor"
                                                        class="size-6">
                                                        <path stroke-linecap="round" stroke-linejoin="round"
                                                            d="M2.036 12.322a1.012 1.012 0 0 1 0-.639C3.423 7.51 7.36 4.5 12 4.5c4.638 0 8.573 3.007 9.963 7.178.07.207.07.431 0 .639C20.577 16.49 16.64 19.5 12 19.5c-4.638 0-8.573-3.007-9.963-7.178Z" />
                                                        <path stroke-linecap="round" stroke-linejoin="round"
                                                            d="M15 12a3 3 0 1 1-6 0 3 3 0 0 1 6 0Z" />
                                                    </svg>
                                                    View
                                                </a>
                                                <a class="review_order" href="dashboard_order_review.html">
                                                    <svg xmlns="http://www.w3.org/2000/svg" fill="none"
                                                        viewBox="0 0 24 24" stroke-width="1.5" stroke="currentColor"
                                                        class="size-6">
                                                        <path stroke-linecap="round" stroke-linejoin="round"
                                                            d="M8.625 12a.375.375 0 1 1-.75 0 .375.375 0 0 1 .75 0Zm0 0H8.25m4.125 0a.375.375 0 1 1-.75 0 .375.375 0 0 1 .75 0Zm0 0H12m4.125 0a.375.375 0 1 1-.75 0 .375.375 0 0 1 .75 0Zm0 0h-.375M21 12c0 4.556-4.03 8.25-9 8.25a9.764 9.764 0 0 1-2.555-.337A5.972 5.972 0 0 1 5.41 20.97a5.969 5.969 0 0 1-.474-.065 4.48 4.48 0 0 0 .978-2.025c.09-.457-.133-.901-.467-1.226C3.93 16.178 3 14.189 3 12c0-4.556 4.03-8.25 9-8.25s9 3.694 9 8.25Z" />
                                                    </svg>
                                                    Review
                                                </a>
                                            </td>
                                        </tr>

                                                </ItemTemplate>
                                            </asp:Repeater>
                                   
                                       
                                    </tbody>
                                </table>
                            </div>
                        </div>
                    </div>
                </div>

                  <%-----------------------------Invoice page------------------------------------%>

                  <div class="col-lg-9 wow fadeInRight panel" id="invoice">
                    <div class="dashboard_content mt_100">
                        <h3 class="dashboard_title">Order invoice <a class="back_btn common_btn"
                                href="dashboard_order.html">Go Back</a></h3>
                        <div class="dashboard_order_invoice_area">
                            <div class="dashboard_order_invoice">
                                <div class="dashboard_invoice_logo_area">
                                    <div class="invoice_logo">
                                        <img src="assets/images/logo_2.png" alt="logo" class="img-fluid w-100">
                                    </div>
                                    <div class="text">
                                        <h2>invoice</h2>
                                        <p>invoice no:
                                            <asp:Label ID="bilNo" runat="server" Text=""> #<%#Eval("BillNo") %></asp:Label>
                                            </p>
                                        <p>date: 16-10-2024</p>
                                    </div>
                                </div>
                                <div class="dashboard_invoice_header">
                                    <div class="text">
                                        <h2>Bill To</h2>
                                        <p>7232 Broadway Suite 308, Jackson Heights, 11372, NY, United States</p>
                                        <p>+1347-430-9510</p>
                                        <p>example@gmail.com</p>
                                    </div>
                                    <div class="text">
                                        <h2>Ship To</h2>
                                        <ul>
                                            <li><span>Name:</span><asp:Label ID="Name" runat="server" Text="Label"><%#Eval("Name") %></asp:Label> </li>
                                            <li><span>Pincode:</span> <asp:Label ID="Pincode" runat="server" Text="Label"> <%#Eval("Pincode") %></asp:Label></li>
                                            <li><span>Phone:</span><asp:Label ID="Mobile" runat="server" Text="Label"><%#Eval("AltimateMobile") %></asp:Label>  </li>
                                            <li><span>Address:</span><asp:Label ID="Adress" runat="server" Text="Label"> <%#Eval("Adress") %></asp:Label> </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="invoice_table">
                                    <div class="table-responsive">
                                        <table class="table">
                                            <thead>
                                                <tr>
                                                    <th>Name</th>
                                                    <th>Price</th>
                                                    <th>Quantity</th>
                                                    <th>Total</th>
                                                </tr>
                                            </thead>
                                            <tbody>
                                               
                                                    <asp:Repeater ID="orderItem" runat="server">
                                                        
                                                        <ItemTemplate>
                                                             <tr>
                                                             <td><asp:Label ID="ProductName" runat="server" ><%#Eval("ProductName") %></asp:Label></td>
                                                    <td><asp:Label ID="ProductPrice" runat="server" ><%#Eval("ProductPrice") %></asp:Label></td>
                                                    <td><asp:Label ID="Quantity" runat="server" ><%#Eval("Quantity") %></asp:Label></td>
                                                    <td><asp:Label ID="Total" runat="server"><%#Eval("Total") %></asp:Label></td>
 </tr>
                                                        </ItemTemplate>
                                                            
                                                    </asp:Repeater>


                                                   
                                                
                                              
                                                <tr>
                                                    <td colspan="3"><b>Subtotal</b></td>
                                                    <td>
                                                        <b><asp:Label ID="SubTotal" runat="server" ><%#Eval("Total") %></asp:Label></b></td>
                                                </tr>
                                                <tr>
                                                    <td colspan="3">Delivery Charge</td>
                                                    <td>$0.00</td>
                                                </tr>
                                                <tr>
                                                    <td colspan="3"><b>Total</b></td>
                                                    <td><b><asp:Label ID="PyTotal" runat="server" ><%#Eval("Total") %></asp:Label></b></td>
                                                </tr>
                                            </tbody>
                                        </table>
                                    </div>
                                </div>
                                <div class="dashboard_invoice_footer">
                                    <h4>Notes</h4>
                                    <p>Thanks for your purchase</p>
                                    <a class="common_btn" href="#">Print PDF</a>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

            </div>
        </div>
    </section>


   

       


</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="Javascript" Runat="Server">


        <script>
            $("a[bs-data-tab='tab']").click(function (e) {
                e.preventDefault()
                var id = this.id;
                var targetid = $(this).attr("href");
                $(".step").removeClass("active");
                $("#" + id).addClass("active");

                $(".panel").addClass("d-none");
                $(targetid).removeClass("d-none");


            });

    </script>


</asp:Content>

