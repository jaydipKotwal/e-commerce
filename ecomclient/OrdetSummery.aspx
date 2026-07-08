<%@ Page Title="" Language="C#" MasterPageFile="~/ecomclient/ClientMasterPage.master" AutoEventWireup="true" CodeFile="OrdetSummery.aspx.cs" Inherits="ecomclient_OrdetSummery" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">

    <style>
    body {
      background-color: #f8f9fa;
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
<asp:Content ID="Content2" ContentPlaceHolderID="content" Runat="Server">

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
            <span class="remove-btn"> <asp:Image ID="Image1" runat="server" ImageUrl=<%#Eval("ProImg") %> /></span>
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

        <!-- Product 2 -->
       <%-- <div class="row align-items-center border-bottom py-3">
          <div class="col-1 text-center">
            <span class="remove-btn">&times;</span>
          </div>
          <div class="col-1 text-center">
            <img src="https://m.media-amazon.com/images/I/61zJbPbU7nL._SL1500_.jpg" class="product-img" alt="Product">
          </div>
          <div class="col-4">
            <h6 class="mb-1">SYSKA Triolite 12W 3IN1 LED Slim Downlight</h6>
            <small class="text-muted">Color: Red | Size: Small</small>
          </div>
          <div class="col-2 text-center">3</div>
          <div class="col-2 text-center">₹499</div>
          <div class="col-2 text-end fw-semibold">₹1497</div>
        </div>--%>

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

  

</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="Javascript" Runat="Server">

  
        
   

</asp:Content>

