<%@ Page Title="" Language="C#" MasterPageFile="~/ecomclient/ClientMasterPage.master" AutoEventWireup="true" CodeFile="product.aspx.cs" Inherits="ecomclient_product" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">





    <style>
       .img-fluid {
            object-fit: contain !important;
        }
       .product_img a{
           display:block;
       }

        body {
            font-family: Arial, sans-serif;
            padding: 30px;
        }

        .slider-container {
            position: relative;
            width: 200px;
            margin-bottom: 20px;
        }

            .slider-container input {
                border: none !important;
                padding: 0px 0px !important;
            }

        .slider-track {
            position: absolute;
            height: 6px;
            background: #ddd;
            width: 100%;
            top: 50%;
            transform: translateY(-50%);
            border-radius: 5px;
        }

        .slider-range {
            position: absolute;
            height: 6px;
            background: #ffa500b3;
            top: 50%;
            transform: translateY(-50%);
            border-radius: 5px;
        }

        .slider-container input[type=range] {
            position: absolute;
            width: 100%;
            top: 0;
            left: 0;
            background: none;
            pointer-events: none;
            -webkit-appearance: none;
        }

            .slider-container input[type=range]::-webkit-slider-thumb {
                -webkit-appearance: none;
                pointer-events: auto;
                height: 18px;
                width: 18px;
                border-radius: 50%;
                background: #fff;
                border: 2px solid #ffa500b3;
                cursor: pointer;
                box-shadow: 0 2px 6px rgba(0,0,0,0.3);
            }

        .values {
            display: flex;
            justify-content: space-between;
            font-weight: bold;
            margin-top: 40px;
            width: 200px;
        }
    </style>

</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="content" runat="Server">
    <asp:ScriptManager ID="ScriptManager1" runat="server" />
    <div class="container">
        <div class="row">
        </div>

    </div>

    <section class="shop_page mt_100 mb_100">
        <div class="container">
            <div class="row">
                <div class="col-xxl-2 col-lg-4 col-xl-3">
                    <div id="sticky_sidebar">
                        <div class="shop_filter_btn d-lg-none">Filter </div>
                        <div class="shop_filter_area">
                            <div class="sidebar_range">
                                <h3>Price Range</h3>
                                <%--<div class="range_slider"></div>--%>
                            
                                <%--range slider--%>
                                <div class="slider-container">
                                    <div class="slider-track"></div>
                                    <div class="slider-range" id="sliderRange"></div>
                                    <input type="range" id="minRange" min="0" max="3000" value="500" step="10">
                                    <input type="range" id="maxRange" min="0" max="3000" value="2000" step="10">
                                </div>

                                <div class="values">
                                    <span>Min: <span id="minVal">500</span></span>
                                    <span>Max: <span id="maxVal">2000</span></span>
                                    <input id="minRangeprice" name="minRangeprice"  type="hidden" />
                                    <input id="maxRangeprice" name="maxRangeprice" type="hidden"  />


                                </div>

                                <asp:Button ID="pricefillterBtn" runat="server" CssClass="btn btn-warning mt-4" OnClick="pricefillterBtn_Click" Text="Submit" ForeColor="White" />


                                <div id="result" style="margin-top: 20px; font-size: 16px; font-weight: bold;"></div>



                            </div>
                            <div class="sidebar_status">
                                <h3>Product Status</h3>
                                <div class="form-check">
                                    <input class="form-check-input" type="checkbox" value="" id="flexCheckDefault">
                                    <label class="form-check-label" for="flexCheckDefault">
                                        On sale
                                    </label>
                                </div>
                                <div class="form-check">
                                    <input class="form-check-input" type="checkbox" value="" id="flexCheckChecked">
                                    <label class="form-check-label" for="flexCheckChecked">
                                        In Stock
                                    </label>
                                </div>
                            </div>
                            <div class="sidebar_category">
                                <h3>Sub-Categories</h3>
                                <ul>
                                    <li>
                                        <asp:DataList ID="SubcatList" OnItemCommand="SubcatList_ItemCommand" runat="server">
                                            <ItemTemplate>
                                                <a href='product.aspx?catid=<%#Eval("CategoryId") %>&subid=<%#Eval("SubcatId") %>'><%#Eval("SubcatName") %></a>
                                            </ItemTemplate>
                                        </asp:DataList>
                                    </li>

                                </ul>
                            </div>
                            <%--third category start--%>
                            <div class="sidebar_category">
                                <h3>Third-Categories</h3>
                                <ul>
                                    <li>
                                        <asp:DataList ID="thirdcatList" runat="server">
                                            <ItemTemplate>
                                                <a href='product.aspx?catid=<%#Eval("CategoryId") %>&subid=<%#Eval("SubcategoryId") %>&thircatid=<%#Eval("ThirdcatId") %>'><%#Eval("ThirdCatName") %></a>
                                            </ItemTemplate>
                                        </asp:DataList>
                                    </li>

                                </ul>
                            </div>
                            <%--third category end--%>

                            <div class="sidebar_category">
                                <h3>Brands</h3>
                                <ul>
                                    <li>

                                        <asp:DataList ID="BrandList" runat="server">
                                            <ItemTemplate>

                                                <asp:LinkButton runat="server"><%#Eval("BrandName") %></asp:LinkButton>


                                            </ItemTemplate>

                                        </asp:DataList>

                                    </li>

                                </ul>
                            </div>
                            <div class="sidebar_rating">
                                <h3>Rating</h3>

                                <div class="form-check">
                                    <input class="form-check-input" type="checkbox" value="" id="defaultCheck4">
                                    <label class="form-check-label" for="defaultCheck4">
                                        <i class="fas fa-star" aria-hidden="true"></i>
                                        5 star
                                    </label>
                                </div>
                                <div class="form-check">
                                    <input class="form-check-input" type="checkbox" value="" id="defaultCheck5">
                                    <label class="form-check-label" for="defaultCheck5">
                                        <i class="fas fa-star" aria-hidden="true"></i>
                                        4 star or above
                                    </label>
                                </div>
                                <div class="form-check">
                                    <input class="form-check-input" type="checkbox" value="" id="defaultCheck6">
                                    <label class="form-check-label" for="defaultCheck6">
                                        <i class="fas fa-star" aria-hidden="true"></i>
                                        3 star or above
                                    </label>
                                </div>
                                <div class="form-check">
                                    <input class="form-check-input" type="checkbox" value="" id="defaultCheck7">
                                    <label class="form-check-label" for="defaultCheck7">
                                        <i class="fas fa-star" aria-hidden="true"></i>
                                        2 star or above
                                    </label>
                                </div>
                                <div class="form-check">
                                    <input class="form-check-input" type="checkbox" value="" id="defaultCheck8">
                                    <label class="form-check-label" for="defaultCheck8">
                                        <i class="fas fa-star" aria-hidden="true"></i>
                                        1 star or above
                                    </label>
                                </div>
                            </div>
                            <div class="sidebar_related_product">
                                <h3>Top Rated Products</h3>
                                <ul>
                                    <li>
                                        <a href="shop_details.html" class="img">
                                            <img src="assets/images/product_18.png" alt="Product" class="img-fluid">
                                        </a>
                                        <div class="text">
                                            <p class="rating">
                                                <i class="fas fa-star"></i>
                                                <i class="fas fa-star"></i>
                                                <i class="fas fa-star"></i>
                                                <i class="fas fa-star-half-alt"></i>
                                                <i class="far fa-star"></i>
                                                <span>(29)</span>
                                            </p>
                                            <a class="title" href="shop_details.html">Kid's Western Party Dress</a>
                                            <p class="price">$59.00</p>
                                        </div>
                                    </li>
                                    <li>
                                        <a href="shop_details.html" class="img">
                                            <img src="assets/images/product_23.png" alt="Product" class="img-fluid">
                                        </a>
                                        <div class="text">
                                            <p class="rating">
                                                <i class="fas fa-star"></i>
                                                <i class="fas fa-star"></i>
                                                <i class="fas fa-star"></i>
                                                <i class="fas fa-star-half-alt"></i>
                                                <i class="far fa-star"></i>
                                                <span>(12)</span>
                                            </p>
                                            <a class="title" href="shop_details.html">Kid's dresses for summer</a>
                                            <p class="price">$54.00</p>
                                        </div>
                                    </li>
                                    <li>
                                        <a href="shop_details.html" class="img">
                                            <img src="assets/images/product_13.png" alt="Product" class="img-fluid">
                                        </a>
                                        <div class="text">
                                            <p class="rating">
                                                <i class="fas fa-star"></i>
                                                <i class="fas fa-star"></i>
                                                <i class="fas fa-star"></i>
                                                <i class="fas fa-star-half-alt"></i>
                                                <i class="far fa-star"></i>
                                                <span>(09)</span>
                                            </p>
                                            <a class="title" href="shop_details.html">Sharee Petticoat For Women</a>
                                            <p class="price">$28.00</p>
                                        </div>
                                    </li>
                                    <li>
                                        <a href="shop_details.html" class="img">
                                            <img src="assets/images/product_7.png" alt="Product" class="img-fluid">
                                        </a>
                                        <div class="text">
                                            <p class="rating">
                                                <i class="fas fa-star"></i>
                                                <i class="fas fa-star"></i>
                                                <i class="fas fa-star"></i>
                                                <i class="fas fa-star-half-alt"></i>
                                                <i class="far fa-star"></i>
                                                <span>(35)</span>
                                            </p>
                                            <a class="title" href="shop_details.html">Denim 2 Quarter Pant</a>
                                            <p class="price">$54.00</p>
                                        </div>
                                    </li>
                                </ul>
                            </div>
                        </div>
                    </div>
                </div>



                <div class="col-xxl-10 col-lg-8 col-xl-9">
                    <div class="product_page_top">
                        <div class="row">
                            <div class="col-4 col-xl-6 col-md-6">
                                <div class="product_page_top_button">
                                    <nav>
                                        <div class="nav nav-tabs" id="nav-tab" role="tablist">
                                            <button class="nav-link active" id="nav-home-tab" data-bs-toggle="tab"
                                                data-bs-target="#nav-home" type="button" role="tab"
                                                aria-controls="nav-home" aria-selected="true">
                                                <i class="fas fa-th"></i>
                                            </button>
                                            <button class="nav-link" id="nav-profile-tab" data-bs-toggle="tab"
                                                data-bs-target="#nav-profile" type="button" role="tab"
                                                aria-controls="nav-profile" aria-selected="false">
                                                <i class="fas fa-list-ul"></i>
                                            </button>
                                        </div>
                                    </nav>
                                    <p>Showing 1–14 of 26 results</p>
                                </div>
                            </div>
                            <div class="col-8 col-xl-6 col-md-6">
                                <ul class="product_page_sorting">
                                    <li>

                                        <asp:DropDownList ID="priceFillter" runat="server" AutoPostBack="true" CssClass="select_js">
                                            <asp:ListItem Value="1">Default Sorting</asp:ListItem>
                                            <asp:ListItem Value="2">Low to Hight</asp:ListItem>
                                            <asp:ListItem Value="3">High to Low</asp:ListItem>
                                            <asp:ListItem Value="4">New Added</asp:ListItem>
                                            <asp:ListItem Value="5">On Sale</asp:ListItem>
                                            

                                        </asp:DropDownList>


                                    </li>
                                    <li>
                                        <select class="select_js show">
                                            <option>Show: 12</option>
                                            <option>Show: 16</option>
                                            <option>Show: 20</option>
                                            <option>Show: 24</option>
                                            <option>Show: 26</option>
                                        </select>
                                    </li>
                                </ul>
                            </div>
                        </div>
                    </div>


                    <div class="tab-content" id="nav-tabContent">
                        <div class="tab-pane fade show active" id="nav-home" role="tabpanel"
                            aria-labelledby="nav-home-tab" tabindex="0">
                            <div class="row">
                                <asp:Repeater ID="ProductList" runat="server">
                                    <ItemTemplate>
                                       
                                        <div class="col-xxl-3 col-6 col-md-4 col-lg-6 col-xl-4 wow fadeInUp">

                                            
                                                  <div class="product_item_2 product_item">
                                                <div class="product_img">
                                                    <a href='<%# "singleProduct.aspx?pid=" + Eval("ProductId") %>'>

                                                    <asp:Image ImageUrl='<%#Eval("ProImg") %>' CssClass="img-fluid w-100" ID="Image1" runat="server" />
                                                    <ul class="discount_list">
                                                        <li class="new">new</li>
                                                    </ul>
                                                <%--    <ul class="btn_list">
                                                        <li>
                                                            <a href="#">
                                                                <img src="assets/images/compare_icon_white.svg" alt="Compare"
                                                                    class="img-fluid">
                                                            </a>
                                                            &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</li>
                                                        <li>
                                                            <a href="#">
                                                                <img src="assets/images/love_icon_white.svg" alt="Love"
                                                                    class="img-fluid">
                                                            </a>
                                                            &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</li>
                                                        <li>
                                                            <a href="#">
                                                                <img src="assets/images/cart_icon_white.svg" alt="Love"
                                                                    class="img-fluid">
                                                            </a>
                                                            &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</li>
                                                    </ul>--%>
                                                        </a>
                                                </div>
                                                <div class="product_text">
                                                    <a class="title" href="#"><%#Eval("ProductName") %></a>
                                                    <p class="price">₹<%#Eval("ProductPrice") %>/-</p>
                                                    <p class="rating">
                                                        <i class="fas fa-star"></i>
                                                        <i class="fas fa-star"></i>
                                                        <i class="fas fa-star"></i>
                                                        <i class="fas fa-star"></i>
                                                        <i class="far fa-star"></i>
                                                        <span>(44 reviews)</span>
                                                    </p>     
                                                </div>
                                            </div>
                                      
                                          
                                        </div>
                                                  
                                    </ItemTemplate>
                                </asp:Repeater>
                            </div>

                        </div>

                    </div>



                </div>
            </div>
        </div>
    </section>

</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="Javascript" runat="Server">
    <script>






    const minRange = document.getElementById("minRange");
        const maxRange = document.getElementById("maxRange");
        const minVal = document.getElementById("minVal");
        const maxVal = document.getElementById("maxVal");

        const minHidden = document.getElementById("minRangeprice");
        const maxHidden = document.getElementById("maxRangeprice");

        function updateValues() {
            let min = parseInt(minRange.value);
            let max = parseInt(maxRange.value);

            if (min > max) {
                // swap to avoid overlap
                [min, max] = [max, min];
            }

            // update text labels
            minVal.textContent = min;
            maxVal.textContent = max;

            // hidden inputs for ASP.NET
            minHidden.value = min;
            maxHidden.value = max;

            // save in localStorage (so that after postback slider values restore हो जाएं)
            localStorage.setItem("minPrice", min);
            localStorage.setItem("maxPrice", max);
        }


        // attach events
        minRange.addEventListener("input", updateValues);
        maxRange.addEventListener("input", updateValues);

        // initialize
        updateValues();

      

</script>

 
</asp:Content>

