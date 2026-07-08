<%@ Page Title="" Language="C#" MasterPageFile="~/ecomclient/ClientMasterPage.master" AutoEventWireup="true" CodeFile="payment.aspx.cs" Inherits="ecomclient_payment" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">

     <style>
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
    </style>

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="content" Runat="Server">


     <div class="container mt-5 mb-5">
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
                        <span>₹5391.0</span>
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
                            <asp:Label ID="Label1" runat="server" Text=""></asp:Label></span>
                    </div>

                    <asp:Button ID="btnPlaceOrder" runat="server" Text="PLACE ORDER" CssClass="btn-order mt-3" />

                    <div class="payment-icons mt-4 text-center">
                       
                      <asp:Image ID="Image1" runat="server" ImageUrl="~/img/safepayment.png" AlternateText="Safe Payment" CssClass="img-fluid" />

                    </div>
                </div>
            </div>
        </div>
    </div>

</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="Javascript" Runat="Server">
</asp:Content>

