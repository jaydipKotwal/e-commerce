<%@ Page Title="" Language="C#" MasterPageFile="~/ecomclient/ClientMasterPage.master" AutoEventWireup="true" CodeFile="CheckOut.aspx.cs" Inherits="ecomclient_CheckOut" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">

    <style>
        body {
            background-color: #fff;
        }

        .payment-box {
            border: 1px solid #ddd;
            border-radius: 6px;
            padding: 25px;
            background: #fff;
        }

        .summary-box {
            border: 1px solid #ddd;
            border-radius: 6px;
            padding: 25px;
            background: #fff;
        }

        .summary-line {
            display: flex;
            justify-content: space-between;
            margin-bottom: 8px;
            font-size: 15px;
        }

        .total-line {
            font-weight: bold;
            font-size: 18px;
            border-top: 1px solid #ddd;
            padding-top: 10px;
            margin-top: 10px;
        }

        .btn-order {
            width: 100%;
            background-color: #2f3b52;
            color: white;
            padding: 12px;
            border-radius: 5px;
            font-weight: 600;
            border: none;
        }

        .payment-icons img {
            width: 45px;
            margin-right: 8px;
        }

        .img-fluid {
            max-width: 55% !important;
            height: auto;
        }

        .step-container {
            display: flex;
            justify-content: center;
            align-items: center;
            margin-bottom: 40px;
        }

            .step-container input {
                width: 16%;
            }

        .step {
            padding: 10px 30px;
            border-radius: 20px;
            margin: 0 8px;
            font-weight: 600;
            background: #0000000f;
    color: #f3ac3b;
        }

            .step.active {
                background-color: #ffa800;
                color: white;
            }

            .step.inactive {
                background-color: #e9ecef;
                color: #6c757d;
            }

        .address-card {
            border: 1px solid #dee2e6;
            border-radius: 8px;
            padding: 20px;
            background: #fff;
        }

        .address-type {
            float: right;
            background-color: #00bcd4;
            color: white;
            font-size: 11px;
            font-weight: 600;
            padding: 3px 8px;
            border-radius: 3px;
        }

        .add-address-btn {
            background-color: #ffa800;
            color: white;
            font-weight: bold;
            border: none;
            padding: 10px 20px;
            width: 18%;
        }

        .next-btn {
            background-color: #ffa800;
            color: white;
            font-weight: bold;
            border: none;
            padding: 12px 25px;
            width: 20%;
        }

        .section-title {
            font-weight: bold;
            font-size: 18px;
        }

        .radio-label {
            font-weight: 600;
        }

        .address-card input {
            width: 15px !important;
            float: right;
        }

        .order-summary, .promo-section {
            background: #fff;
            border-radius: 10px;
            padding: 20px;
            box-shadow: 0 2px 6px rgba(0,0,0,0.1);
        }

        .product-img {
            width: 70px;
            height: 70px;
            object-fit: contain;
        }

        .remove-btn {
            color: red;
            font-size: 1.2rem;
            cursor: pointer;
        }

        .summary-totals {
            background: #fff;
            border-radius: 10px;
            padding: 20px;
            box-shadow: 0 2px 6px rgba(0,0,0,0.1);
        }

        .table-header {
            font-weight: 600;
            color: #555;
            border-bottom: 2px solid #dee2e6;
            padding-bottom: 8px;
            margin-bottom: 15px;
        }
    </style>

</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="content" runat="Server">
    <asp:ScriptManager ID="ScriptManager1" runat="server" />
    <div class="container mt-5 mb-5">



        <h3 class="fw-bold text-uppercase mb-4">Checkout</h3>

        <div class="step-container">
            <ul class="step-container list-unstyled d-flex justify-content-center">
                <li>
                    <a href="#Add" class="step active" bs-data-tab="tab" id="addressStep">ADDRESS</a>
                </li>
                <li>
                    <a href="#Ordersummery" class="step " bs-data-tab="tab" id="orderSummaryStep">ORDER SUMMARY</a>
                </li>
                <li>
                    <a href="#Patment" class="step" bs-data-tab="tab" id="paymentStep">PAYMENT</a>
                </li>
            </ul>
        </div>

        <%-----------------update panel 1-------------------%>
        <div class="panel" id="Add">

            <div class="mb-3 d-flex justify-content-between align-items-center">
                <span class="section-title">SHIPPING ADDRESS</span>
                <asp:Button ID="btnAddNew" runat="server" Text="+ ADD NEW ADDRESS" CssClass="add-address-btn" OnClick="btnAddNew_Click" />
            </div>



            <div class="row">
                <asp:Repeater ID="AdressFillRep" runat="server">
                    <ItemTemplate>
                        <div class="col-md-6 mb-4">
                            <div class="address-card">
                                <input id="Radio1" type="radio" name="AddressSelect" value="<%#Eval("ShippingId") %>" />

                                <label for='<%# "rbAddress" + Container.ItemIndex %>' class="radio-label ms-2">
                                    <%# Eval("Name") %>
                                </label>
                                <span class="address-type"><%# Eval("AdressType") %></span>

                                <p class="mt-2 mb-1">
                                    <%# Eval("Adress") %>
                                </p>

                                <p>Mobile: <%# Eval("Mobile") %></p>
                                <p>Alternate: <%# Eval("AltimateMobile") %></p>


                            </div>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>

            </div>


            <div class="text-end mt-4">
                <asp:Button ID="btnNextSummary" runat="server" Text="NEXT ORDER SUMMARY >" CssClass="next-btn" />
            </div>

        </div>



        <%--Order summery updatepanel 2 ------------------%>

        <div class="d-none panel" id="Ordersummery">



            <div class="container my-5">
                <div class="row">
                    <!-- LEFT: ORDER SUMMARY -->
                    <div class="col-lg-8 mb-4">
                        <div class="order-summary">
                            <h5 class="mb-4 fw-bold">ORDER SUMMARY</h5>

                            <!-- Header Row -->
                            <div class="row table-header">
                                <div class="col-1 text-center">Image</div>
                                <div class="col-5">Product</div>
                                <div class="col-2 text-center">Qty</div>
                                <div class="col-2 text-center">Price</div>
                                <div class="col-2 text-end">Subtotal</div>
                            </div>

                            <!-- Product 1 -->
                            <div class="row align-items-center border-bottom py-3">

                                <asp:Repeater ID="orderSummery" runat="server">

                                    <ItemTemplate>

                                        <div class="col-1 text-center">
                                            <span class="remove-btn">
                                                <asp:Image ID="Image1" runat="server" ImageUrl='<%#Eval("ProImg") %>' /></span>
                                        </div>
                                        <div class="col-1 text-center">
                                        </div>
                                        <div class="col-4">
                                            <h6 class="mb-1"><%#Eval("ProductName") %></h6>
                                            <small class="text-muted">Color: Red | Size: Small</small>
                                        </div>
                                        <div class="col-2 text-center"><%#Eval("TotalQty") %></div>
                                        <div class="col-2 text-center"><%#Eval("ProductPrice") %></div>
                                        <div class="col-2 text-end fw-semibold"><%#Eval("TotalAmount") %></div>

                                    </ItemTemplate>

                                </asp:Repeater>


                            </div>

                          

                            <button class="btn btn-danger mt-3">BACK TO ADDRESS</button>
                        </div>
                    </div>

                    <!-- RIGHT: PROMOCODE + TOTAL -->
                    <div class="col-lg-4">
                        <div class="promo-section mb-4">
                            <h6 class="fw-bold mb-3">APPLY PROMOCODE</h6>
                            <p class="small text-muted">
                                Got a promo code? Then you’re a few randomly combined numbers & letters away from fab savings!
                            </p>
                            <div class="input-group">
                                <input type="text" class="form-control" placeholder="Promotion/Discount Code">
                                <button class="btn btn-dark">APPLY</button>
                            </div>
                        </div>

                        <div class="summary-totals">
                            <div class="d-flex justify-content-between mb-2">
                                <span>SUBTOTAL</span>
                                <span>
                                    <asp:Label ID="Label1" runat="server" Text=""></asp:Label></span>
                            </div>
                            <div class="d-flex justify-content-between mb-2">
                                <span>COUPON DISCOUNT</span>
                                <span>₹0</span>
                            </div>
                            <div class="d-flex justify-content-between mb-2">
                                <span>TAX</span>
                                <span>₹0</span>
                            </div>
                            <div class="d-flex justify-content-between mb-2">
                                <span>SHIPPING</span>
                                <span>₹50</span>
                            </div>
                            <hr>
                            <div class="d-flex justify-content-between fw-bold fs-5">
                                <span>TOTAL</span>
                                <span>
                                    <asp:Label ID="grandTotal" runat="server" Text=""></asp:Label></span>
                            </div>
                            <button class="btn btn-primary w-100 mt-3">NEXT PROCEED TO PAYMENT</button>
                        </div>
                    </div>
                </div>
            </div>


        </div>
        <%--payment updatepanel 3----------------------------%>

        <div class="d-none panel" id="Patment">

            <div class="row g-4">
                <!-- Payment Methods -->
                <div class="col-md-7">
                    <div class="payment-box">
                        <h5 class="fw-bold mb-4">PAYMENT METHODS</h5>
                        <div class="form-check mb-3">
                            <asp:RadioButton ID="rbRazorpay" runat="server" GroupName="PaymentMethod" CssClass="form-check-input" />
                            <label class="form-check-label" for="rbRazorpay">Pay with Razorpay</label>
                        </div>
                        <div class="form-check mb-3">
                            <asp:RadioButton ID="rbCOD" runat="server" GroupName="PaymentMethod" CssClass="form-check-input" />
                            <label class="form-check-label" for="rbCOD">COD</label>
                        </div>
                    </div>
                </div>

                <!-- Order Summary -->
                <div class="col-md-5">
                    <div class="summary-box">
                        <div class="summary-line">
                            <span>SUBTOTAL</span>
                            <span>
                                <asp:Label ID="subTotal" runat="server" Text=""></asp:Label>

                            </span>
                        </div>
                        <div class="summary-line">
                            <span>COUPON DISCOUNT</span>
                            <span>0</span>
                        </div>
                        <div class="summary-line">
                            <span>TAX</span>
                            <span>0</span>
                        </div>
                        <div class="summary-line">
                            <span>SHIPPING</span>
                            <span>50</span>
                        </div>
                        <div class="summary-line total-line">
                            <span>TOTAL</span>
                            <span>
                                <asp:Label ID="totalPaymenst" runat="server" Text=""></asp:Label></span>
                        </div>

                        <asp:Button ID="btnPlaceOrder" runat="server" Text="PLACE ORDER" CssClass="btn-order mt-3" OnClick="btnPlaceOrder_Click" />

                        <div class="payment-icons mt-4 text-center">

                            <asp:Image ID="Image1" runat="server" ImageUrl="~/img/safepayment.png" AlternateText="Safe Payment" CssClass="img-fluid" />

                        </div>
                    </div>
                </div>
            </div>
        </div>



    </div>  

</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="Javascript" runat="Server">
    <script>
$("a[bs-data-tab='tab']").click(function (e) { 
    e.preventDefault()
    var id=this.id;
    var targetid=$(this).attr("href");
$(".step").removeClass("active");
$("#"+id).addClass("active");

    $(".panel").addClass("d-none");
    $(targetid).removeClass("d-none");
    
    
});

    </script>
</asp:Content>
