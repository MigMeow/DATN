<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!-- directive của JSTL -->
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<!DOCTYPE html>
<html lang="vi">

<head>
    <meta charset="UTF-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${title}</title>
    <link class="lazyload" rel="icon" type="image/x-icon" href="${classpath}/frontend/img/favicon.webp">
    <!-- Css -->
    <jsp:include page="/WEB-INF/views/frontend/layout/css.jsp"></jsp:include>
    <style>
        /* CSS tối ưu giao diện giỏ hàng hiện đại hơn */
        .page-header-cart {
            background-color: #f8f9fa;
            padding: 30px 0;
            border-bottom: 1px solid #e9ecef;
        }
        .cart-table {
            background: #fff;
            border-radius: 8px;
            overflow: hidden;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.05);
        }
        .cart-table thead {
            background-color: #f7a000; /* Màu cam ấm áp thân thiện với thú cưng */
            color: #fff;
        }
        .cart-table th {
            font-weight: 600;
            border: none;
            padding: 15px;
        }
        .cart-table td {
            padding: 15px;
            vertical-align: middle !important;
        }
        /* Bộ điều khiển số lượng hiện đại */
        .quantity-control {
            display: inline-flex;
            align-items: center;
            border: 1px solid #ddd;
            border-radius: 20px;
            background-color: #fff;
            overflow: hidden;
            box-shadow: inset 0 1px 3px rgba(0,0,0,0.05);
        }
        .quantity-button {
            border: none;
            background: #f1f1f1;
            width: 30px;
            height: 30px;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
            transition: all 0.2s ease;
            color: #333;
        }
        .quantity-button:hover {
            background-color: #e2e2e2;
        }
        .quantity-input {
            padding: 0 12px;
            font-size: 14px;
            font-weight: 600;
            min-width: 35px;
            text-align: center;
        }
        /* Tổng tiền Card */
        .cart-summary-card {
            background: #fff;
            border-radius: 8px;
            padding: 20px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.05);
            border: 1px solid #eee;
        }
        .btn-action-cart {
            transition: all 0.3s ease;
            border-radius: 20px;
            font-weight: bold;
        }
        .btn-action-cart:hover {
            transform: translateY(-2px);
        }
    </style>
</head>

<body>
    <!-- Header -->
    <jsp:include page="/WEB-INF/views/frontend/layout/header.jsp"></jsp:include>

    <div class="page-header-cart mb-4">
        <div class="container">
            <h2 class="font-weight-bold text-dark m-0">#Giỏ hàng của bạn</h2>
        </div>
    </div>

    <section class="mb-3">
        <div class="container">
            <nav aria-label="breadcrumb">
                <ol class="breadcrumb bg-transparent p-0 m-0">
                    <li class="breadcrumb-item"><a href="${classpath}/index" class="text-decoration-none text-muted">Trang chủ</a></li>
                    <li class="breadcrumb-item active text-dark" aria-current="page">Giỏ hàng</li>
                </ol>
            </nav>
        </div>
    </section>

    <section id="cart" class="section-p1 pb-5">
        <div class="container">
            <div class="row">
                <div class="col-12">
                    <c:choose>
                        <c:when test="${totalCartProducts > 0}">
                            <form id="cart-form" method="get">
                                <div class="mb-4 text-left">
                                    <h5 class="text-secondary font-weight-normal">
                                        <i class="fa-solid fa-basket-shopping text-warning mr-2"></i>
                                        <span id="message">Tổng sản phẩm: ${message}</span>
                                    </h5>
                                </div>
                                <div class="table-responsive cart-table">
                                    <table class="table table-hover mb-0">
                                        <thead>
                                            <tr>
                                                <th scope="col" class="text-center" style="width: 80px;">STT</th>
                                                <th scope="col" class="text-center" style="width: 120px;">Ảnh</th>
                                                <th scope="col">Tên sản phẩm</th>
                                                <th scope="col" class="text-center" style="width: 150px;">Số lượng</th>
                                                <th scope="col" class="text-center" style="width: 180px;">Trọng lượng / Kích cỡ</th>
                                                <th scope="col" class="text-right" style="width: 140px;">Đơn giá</th>
                                                <th scope="col" class="text-right" style="width: 150px;">Thành tiền</th>
                                                <th scope="col" class="text-center" style="width: 100px;">Xóa</th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            <c:forEach var="item" items="${cart.productCarts}" varStatus="loop">
                                                <tr>
                                                    <td class="text-center font-weight-bold text-muted">${loop.index + 1}</td>
                                                    <td class="text-center">
                                                        <img src="${classpath}/FileUploads/${item.avatar}" class="rounded border" style="width: 70px; height: 70px; object-fit: cover;">
                                                    </td>
                                                    <td>
                                                        <span class="font-weight-bold text-dark">${item.productName}</span>
                                                    </td>
                                                    <td class="text-center">
                                                        <div class="quantity-control">
                                                            <!-- Thêm tham số 'this' để truyền DOM element hiện tại -->
                                                            <button type="button" class="quantity-button minus"
                                                                onclick="updateProductQuantity(this, ${item.productId}, -1, '${item.size}')">-</button>
                                                            <span class="quantity-input">${item.quantity}</span>
                                                            <button type="button" class="quantity-button plus"
                                                                onclick="updateProductQuantity(this, ${item.productId}, 1, '${item.size}')">+</button>
                                                        </div>
                                                    </td>
                                                    <td class="text-center text-secondary">
                                                        <c:choose>
                                                            <c:when test="${not empty item.size}">
                                                                <span class="badge badge-light px-3 py-2 border">${item.size}</span>
                                                            </c:when>
                                                            <c:otherwise>
                                                                <span class="text-muted small">Mặc định</span>
                                                            </c:otherwise>
                                                        </c:choose>
                                                    </td>
                                                    <td class="text-right font-weight-bold text-dark">
                                                        <fmt:formatNumber value="${item.price}" pattern="#,##0" />₫
                                                    </td>
                                                    <!-- Đặt class đại diện thay vì ID động dễ lỗi -->
                                                    <td class="text-right font-weight-bold text-primary single-product-total-price">
                                                        <fmt:formatNumber value="${item.price * item.quantity}" pattern="#,##0" />₫
                                                    </td>
                                                    <td class="text-center">
                                                        <a href="${classpath}/product-cart-delete/${item.productId}/${not empty item.size ? item.size : 'default'}" 
                                                           class="btn btn-sm btn-outline-danger rounded-circle"> 
                                                            <i class="fa-solid fa-trash-can"></i>
                                                        </a>
                                                    </td>
                                                </tr>
                                            </c:forEach>
                                        </tbody>
                                    </table>
                                </div>
                            </form>
                            
                            <!-- Hóa đơn tóm tắt -->
                            <div class="row mt-4 justify-content-end">
                                <div class="col-md-6 col-lg-4">
                                    <div class="cart-summary-card">
                                        <h5 class="font-weight-bold mb-3 text-dark pb-2 border-bottom">Tóm tắt đơn hàng</h5>
                                        <div class="d-flex justify-content-between align-items-center mb-4">
                                            <span class="text-secondary">Tổng thành tiền:</span>
                                            <span id="totalCartPriceId" class="h4 font-weight-bold text-danger m-0">
                                                <fmt:formatNumber value="${totalCartPrice}" pattern="#,##0" />₫
                                            </span>
                                        </div>
                                        <div class="row no-gutters">
                                            <div class="col-6 pr-1">
                                                <a href="${classpath}/product" class="btn btn-outline-secondary btn-block btn-action-cart py-2 text-uppercase small" style="font-size: 11px;"> 
                                                    <i class="fa-solid fa-arrow-left mr-1"></i>Mua tiếp
                                                </a>
                                            </div>
                                            <div class="col-6 pl-1">
                                                <a href="${classpath}/checkout" class="btn btn-warning btn-block btn-action-cart py-2 text-uppercase text-white small" style="font-size: 11px;">Thanh toán</a>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </c:when>
                        <c:otherwise>
                            <div class="row">
                                <div class="col-12 text-center py-5 bg-white rounded shadow-sm">
                                    <svg xmlns="http://www.w3.org/2000/svg" width="100" height="100" viewBox="0 0 201.387 201.387">
                                        <g><g><path fill="#ff9f43" d="M129.413,24.885C127.389,10.699,115.041,0,100.692,0C91.464,0,82.7,4.453,77.251,11.916    c-1.113,1.522-0.78,3.657,0.742,4.77c1.517,1.109,3.657,0.78,4.768-0.744c4.171-5.707,10.873-9.115,17.93-9.115    c10.974,0,20.415,8.178,21.963,19.021c0.244,1.703,1.705,2.932,3.376,2.932c0.159,0,0.323-0.012,0.486-0.034    C128.382,28.479,129.679,26.75,129.413,24.885z"></path></g></g>
                                        <g><g><path fill="#ff9f43" d="M178.712,63.096l-10.24-17.067c-0.616-1.029-1.727-1.657-2.927-1.657h-9.813c-1.884,0-3.413,1.529-3.413,3.413    s1.529,3.413,3.413,3.413h7.881l6.144,10.24H31.626l6.144-10.24h3.615c1.884,0,3.413-1.529,3.413-3.413s-1.529-3.413-3.413-3.413    h-5.547c-1.2,0-2.311,0.628-2.927,1.657l-10.24,17.067c-0.633,1.056-0.648,2.369-0.043,3.439s1.739,1.732,2.97,1.732h150.187    c1.231,0,2.364-0.662,2.97-1.732S179.345,64.15,178.712,63.096z"></path></g></g>
                                        <g><g><path fill="#ff9f43" d="M161.698,31.623c-0.478-0.771-1.241-1.318-2.123-1.524l-46.531-10.883c-0.881-0.207-1.809-0.053-2.579,0.423    c-0.768,0.478-1.316,1.241-1.522,2.123l-3.509,15c-0.43,1.835,0.71,3.671,2.546,4.099c1.835,0.43,3.673-0.71,4.101-2.546    l2.732-11.675l39.883,9.329l-6.267,26.795c-0.43,1.835,0.71,3.671,2.546,4.099c0.263,0.061,0.524,0.09,0.782,0.09    c1.55,0,2.953-1.062,3.318-2.635l7.045-30.118C162.328,33.319,162.176,32.391,161.698,31.623z"></path></g></g>
                                        <g><g><path fill="#ff9f43" d="M102.497,39.692l-3.11-26.305c-0.106-0.899-0.565-1.72-1.277-2.28c-0.712-0.56-1.611-0.816-2.514-0.71l-57.09,6.748    c-1.871,0.222-3.209,1.918-2.988,3.791l5.185,43.873c0.206,1.737,1.679,3.014,3.386,3.014c0.133,0,0.27-0.009,0.406-0.024    c1.87-0.222,3.208-1.918,2.988-3.791l-4.785-40.486l50.311-5.946l2.708,22.915c0.222,1.872,1.91,3.202,3.791,2.99    C101.379,43.261,102.717,41.564,102.497,39.692z"></path></g></g>
                                        <g><g><path fill="#ff9f43" d="M129.492,63.556l-6.775-28.174c-0.212-0.879-0.765-1.64-1.536-2.113c-0.771-0.469-1.696-0.616-2.581-0.406L63.613,46.087    c-1.833,0.44-2.961,2.284-2.521,4.117l3.386,14.082c0.44,1.835,2.284,2.964,4.116,2.521c1.833-0.44,2.961-2.284,2.521-4.117    l-2.589-10.764l48.35-11.626l5.977,24.854c0.375,1.565,1.775,2.615,3.316,2.615c0.265,0,0.533-0.031,0.802-0.096    C128.804,67.232,129.932,65.389,129.492,63.556z"></path></g></g>
                                        <g><g><path fill="#ff9f43" d="M179.197,64.679c-0.094-1.814-1.592-3.238-3.41-3.238H25.6c-1.818,0-3.316,1.423-3.41,3.238l-6.827,133.12    c-0.048,0.934,0.29,1.848,0.934,2.526c0.645,0.677,1.539,1.062,2.475,1.062h163.84c0.935,0,1.83-0.384,2.478-1.062    c0.643-0.678,0.981-1.591,0.934-2.526L179.197,64.679z M22.364,194.56l6.477-126.293h143.701l6.477,126.293H22.364z"></path></g></g>
                                        <g><g><path fill="#ff9f43" d="M126.292,75.093c-5.647,0-10.24,4.593-10.24,10.24c0,5.647,4.593,10.24,10.24,10.24c5.647,0,10.24-4.593,10.24-10.24    C136.532,79.686,131.939,75.093,126.292,75.093z M126.292,88.747c-1.883,0-3.413-1.531-3.413-3.413s1.531-3.413,3.413-3.413    c1.882,0,3.413,1.531,3.413,3.413S128.174,88.747,126.292,88.747z"></path></g></g>
                                        <g><g><path fill="#ff9f43" d="M75.092,75.093c-5.647,0-10.24,4.593-10.24,10.24c0,5.647,4.593,10.24,10.24,10.24c5.647,0,10.24-4.593,10.24-10.24    C85.332,79.686,80.739,75.093,75.092,75.093z M75.092,88.747c-1.882,0-3.413-1.531-3.413-3.413s1.531-3.413,3.413-3.413    s3.413,1.531,3.413,3.413S76.974,88.747,75.092,88.747z"></path></g></g>
                                        <g><g><path fill="#ff9f43" d="M126.292,85.333h-0.263c-1.884,0-3.413,1.529-3.413,3.413c0,0.466,0.092,0.911,0.263,1.316v17.457    c0,12.233-9.953,22.187-22.187,22.187s-22.187-9.953-22.187-22.187V88.747c0-1.884-1.529-3.413-3.413-3.413    s-3.413,1.529-3.413,3.413v18.773c0,15.998,13.015,29.013,29.013,29.013s29.013-13.015,29.013-29.013V88.747    C129.705,86.863,128.176,85.333,126.292,85.333z"></path></g></g>
                                    </svg>
                                    <h4 class="mt-4 font-weight-bold text-dark">Giỏ hàng của bạn đang trống!</h4>
                                    <p class="text-secondary">Hãy tìm các sản phẩm dinh dưỡng, phụ kiện tốt nhất cho thú cưng của bạn.</p>
                                    <a href="${classpath}/product" class="btn btn-warning text-white btn-action-cart px-4 py-2 mt-2">
                                        <i class="fa-solid fa-basket-shopping mr-2"></i>Tiếp tục mua sắm
                                    </a>
                                    <!-- Nếu có lỗi logic từ server thì hiển thị -->
                                    <c:if test="${not empty errorMessage}">
                                        <div class="alert alert-warning mt-3" role="alert">${errorMessage}</div>
                                    </c:if>
                                </div>
                            </div>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>
        </div>
    </section>

    <!-- Đăng ký nhận tin -->
    <section id="newsletter" class="section-p1 section-m1 bg-light border-top border-bottom py-5">
        <div class="container">
            <div class="row align-items-center">
                <div class="col-md-6 mb-3 mb-md-0">
                    <h4 class="font-weight-bold text-dark">Đăng ký để nhận Bản Tin</h4>
                    <p class="text-muted m-0">Nhận các thông tin ưu đãi mới nhất từ petshop qua Email.</p>
                </div>
                <div class="col-md-6">
                    <div class="input-group">
                        <input type="email" class="form-control py-4" placeholder="Địa chỉ email của bạn" aria-label="Email Address">
                        <div class="input-group-append">
                            <button class="btn btn-warning text-white font-weight-bold px-4" type="button">Đăng ký</button>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>
    
    <!-- Footer -->
    <jsp:include page="/WEB-INF/views/frontend/layout/footer.jsp"></jsp:include>
    <!-- Toast -->
    <jsp:include page="/WEB-INF/views/frontend/layout/toast.jsp"></jsp:include>
    <!-- Js -->
    <jsp:include page="/WEB-INF/views/frontend/layout/js.jsp"></jsp:include>
    
    <!-- Tăng/giảm số lượng sản phẩm trong giỏ hàng -->
    <script type="text/javascript">
    // Hàm nhận trực tiếp phần tử clickedButton để thực hiện duyệt cây DOM tìm thẻ hiển thị số lượng
    function updateProductQuantity(clickedButton, _productId, _quantity, _size) {
        let $row = jQuery(clickedButton).closest('tr'); // Tìm dòng chứa sản phẩm
        let $quantityInput = $row.find('.quantity-input'); // Tìm thẻ số lượng trong dòng
        let $singleTotalText = $row.find('.single-product-total-price'); // Tìm thẻ thành tiền của dòng đó

        let data = {
            productId: _productId,
            quantity: _quantity,
            size: _size 
        };

        jQuery.ajax({
            url: "/update-product-quantity",
            type: "POST",
            contentType: "application/json",
            data: JSON.stringify(data),
            dataType: "json",

            success: function(jsonResult) {     
                // 1. Cập nhật tổng số lượng trên giỏ hàng (Header)
                $("#totalCartProductsId").html(jsonResult.totalCartProducts);
                
                // 2. Cập nhật trực tiếp số lượng hiển thị trên dòng hiện tại bằng DOM traversal
                $quantityInput.html(jsonResult.newQuantity);
              
                // 3. Cập nhật trực tiếp Thành tiền của sản phẩm trên dòng này
                let formattedNewTotalPrice = formatCurrency(jsonResult.newTotalPrice);
                $singleTotalText.html(formattedNewTotalPrice + "₫");

                // 4. Cập nhật Tổng tiền đơn hàng
                let formattedTotalCartPrice = formatCurrency(jsonResult.totalCartPrice);
                $("#totalCartPriceId").html(formattedTotalCartPrice + "₫");
                
                // 5. Cập nhật thông báo tiêu đề giỏ hàng
                let message = "Tổng sản phẩm: Có tổng cộng " + jsonResult.totalCartProducts + " sản phẩm trong giỏ hàng của bạn";
                $("#message").html(message);
            },

            error: function(jqXhr, textStatus, errorMessage) {
                try {
                    let response = JSON.parse(jqXhr.responseText);
                    let errMsg = response.errorMessage || "Không thể cập nhật số lượng.";
                    $('.toast-body-error').html(errMsg);
                    $('.toast-error').toast('show');
                } catch(e) {
                    console.error("Lỗi parse JSON:", e);
                }
            }
        });
    }

    // Hàm định dạng tiền tệ Việt Nam
    function formatCurrency(value) {       
        let number = parseFloat(value);
        return number.toLocaleString('vi-VN', {
            minimumFractionDigits: 0,  
            maximumFractionDigits: 0   
        });
    }
    </script>

    <!-- Chặn submit mặc định riêng cho form giỏ hàng -->
    <script>
    jQuery(document).ready(function($) {
        $('#cart-form').submit(function(event) {  
            event.preventDefault();
        });
    });
    </script>
</body>
</html>