<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@ taglib prefix="sf" uri="http://www.springframework.org/tags/form"%>

<!DOCTYPE html>
<html lang="vi">

<head>
    <meta charset="UTF-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <!-- Meta tags cho CSRF Security hỗ trợ AJAX POST -->
    <meta name="_csrf" content="${_csrf.token}"/>
    <meta name="_csrf_header" content="${_csrf.headerName}"/>

    <title>${title}</title>
    <link rel="icon" type="image/x-icon" href="${classpath}/frontend/img/favicon.webp">
    <!-- Css -->
    <jsp:include page="/WEB-INF/views/frontend/layout/css.jsp"></jsp:include>
    
    <style>
        /* CSS Nâng cấp giao diện sản phẩm yêu thích hiện đại */
        #page-header {
            background-color: #f8f9fa;
            padding: 40px 0;
            border-bottom: 1px solid #e9ecef;
            text-align: center;
        }
        #page-header h2 {
            font-weight: 800;
            color: #333;
        }
        .pro-grid-container {
            padding-top: 30px;
        }
        .pro-card {
            background: #fff;
            border: 1px solid #f1f1f1;
            border-radius: 12px;
            overflow: hidden;
            transition: all 0.3s ease;
            position: relative;
            box-shadow: 0 4px 10px rgba(0,0,0,0.03);
        }
        .pro-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 8px 20px rgba(0,0,0,0.08);
        }
        .pro-banner {
            position: relative;
            overflow: hidden;
            background-color: #fafafa;
        }
        .pro-banner img {
            width: 100%;
            height: 230px;
            object-fit: cover;
            transition: transform 0.3s ease;
        }
        .pro-card:hover .pro-banner img {
            transform: scale(1.05);
        }
        /* Actions button mượt mà */
        .pro-actions {
            position: absolute;
            top: 10px;
            right: 10px;
            display: flex;
            flex-direction: column;
            gap: 8px;
            z-index: 5;
        }
        .action-btn-custom {
            width: 36px;
            height: 36px;
            background: #fff;
            color: #555;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            box-shadow: 0 2px 8px rgba(0,0,0,0.1);
            transition: all 0.2s ease;
            text-decoration: none !important;
            cursor: pointer;
        }
        .action-btn-custom:hover {
            background: #ff4757;
            color: #fff;
        }
        /* Nhãn giảm giá phong cách mới */
        .sale-flash-custom {
            position: absolute;
            top: 10px;
            left: 10px;
            background-color: #ff3838;
            color: white;
            padding: 4px 10px;
            font-weight: bold;
            font-size: 11px;
            border-radius: 4px;
            z-index: 4;
        }
        .des-container {
            padding: 15px;
        }
        .des-container .product-title {
            font-weight: 600;
            font-size: 15px;
            color: #333;
            text-decoration: none !important;
            display: -webkit-box;
            -webkit-line-clamp: 2;
            -webkit-box-orient: vertical;
            overflow: hidden;
            height: 44px;
            margin-bottom: 8px;
        }
        .des-container .product-title:hover {
            color: #f7a000;
        }
        /* Giá sản phẩm */
        .price-section {
            margin-top: 10px;
            display: flex;
            align-items: center;
            gap: 8px;
        }
        .new-price-custom {
            color: #ff4d4f;
            font-weight: bold;
            font-size: 16px;
        }
        .old-price-custom {
            text-decoration: line-through;
            color: #bfbfbf;
            font-size: 13px;
        }
        .default-price-custom {
            color: #2d3436;
            font-weight: bold;
            font-size: 16px;
        }
        /* Thêm giỏ hàng góc thẻ */
        .cart-btn-custom {
            position: absolute;
            bottom: 15px;
            right: 15px;
            background-color: #f7a000;
            color: #fff !important;
            width: 36px;
            height: 36px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            transition: all 0.2s ease;
            box-shadow: 0 2px 6px rgba(247, 160, 0, 0.3);
            cursor: pointer;
        }
        .cart-btn-custom:hover {
            background-color: #e09100;
            transform: scale(1.05);
        }
        .star i {
            font-size: 12px;
        }
        .rating-number {
            font-size: 12px;
            color: #8c8c8c;
            margin-left: 5px;
        }
    </style>
</head>

<body>
    <!-- Header -->
    <jsp:include page="/WEB-INF/views/frontend/layout/header.jsp"></jsp:include>

    <section id="page-header">
        <div class="container">
            <h2>#Sản phẩm yêu thích</h2>
            <p class="text-muted m-0">Nơi lưu giữ các món đồ, phụ kiện yêu thích cho thú cưng của bạn!</p>
        </div>
    </section>

    <section class="section-m1" style="margin-bottom: 0px !important; padding-top: 15px;">
        <div class="container">
            <div class="row">
                <nav aria-label="breadcrumb">
                    <ol class="breadcrumb bg-transparent p-0 m-0">
                        <li class="breadcrumb-item"><a href="${classpath}/index" class="text-decoration-none text-muted">Trang chủ</a></li>
                        <li class="breadcrumb-item active text-dark" aria-current="page">Yêu thích</li>
                    </ol>
                </nav>
            </div>
        </div>
    </section>

    <section id="product1" class="section-p1 pb-5">
        <div class="container pro-grid-container">
            <div class="row" id="favorite-list-row">
                <c:choose>
                    <c:when test="${not empty favoriteProducts}">
                        <c:forEach items="${favoriteProducts}" var="f" varStatus="loop">
                            <div id="favoriteProduct_${f.product.id}" class="col-12 col-sm-6 col-lg-4 col-xl-3 mb-4 favorite-item-card">
                                <div class="pro-card h-100 d-flex flex-column justify-content-between">
                                    <div class="pro-banner">
                                        <!-- Ảnh sản phẩm -->
                                        <a href="${classpath}/product-detail/${f.product.id}">
                                            <img src="${classpath}/FileUploads/${f.product.avatar}" alt="${f.product.name}">
                                        </a>
                                        
                                        <!-- Actions (Xem chi tiết & Bỏ thích) -->
                                        <div class="pro-actions">
                                            <a href="${classpath}/product-detail/${f.product.id}" class="action-btn-custom" title="Xem chi tiết">
                                                <i class="bi bi-eye"></i>
                                            </a>
                                            <a onclick="removeFromFavorite(${f.product.id})" class="action-btn-custom" title="Bỏ yêu thích">
                                                <i class="fa-solid fa-heart text-danger"></i>
                                            </a>
                                        </div>
                                        
                                        <!-- Nhãn giảm giá -->
                                        <c:if test="${f.product.salePrice > 0}">
                                            <div class="sale-flash-custom">
                                                -<fmt:formatNumber value="${discounts[loop.index]}" type="number" pattern="#,##0" />%
                                            </div>
                                        </c:if>
                                    </div>
                                    
                                    <div class="des-container position-relative">
                                        <!-- Tên sản phẩm -->
                                        <a href="${classpath}/product-detail/${f.product.id}" class="product-title font-weight-bold d-block">
                                            ${f.product.name}
                                        </a>
                                        
                                        <!-- Đánh giá sao (Khắc phục lỗi tự đóng thẻ JSTL) -->
                                        <div class="product-rating d-flex align-items-center mb-2">
                                            <div class="star">
                                                <c:set var="aveRating" value="${averageRating[f.product.id]}"></c:set>
                                                <c:set var="fullStars" value="${aveRating / 2}"></c:set>
                                                <c:set var="fullStarsInt" value="${fullStars - fullStars % 1}"></c:set>
                                                <c:set var="hasHalfStar" value="${fullStars % 1 != 0}"></c:set>

                                                <c:forEach var="i" begin="1" end="${fullStarsInt}">
                                                    <i class="fas fa-star" style="color: #ffb800;"></i>
                                                </c:forEach>

                                                <c:if test="${hasHalfStar}">
                                                    <i class="fas fa-star-half-alt" style="color: #ffb800;"></i>
                                                </c:if>

                                                <c:forEach var="i" begin="${fullStarsInt + (hasHalfStar ? 1 : 0)}" end="4">
                                                    <i class="fas fa-star" style="color: #ccc;"></i>
                                                </c:forEach>
                                            </div>
                                            <div class="rating-number">(${totalReviewsMap[f.product.id]} đánh giá)</div>
                                        </div>

                                        <!-- Giá tiền -->
                                        <div class="price-section">
                                            <c:choose>
                                                <c:when test="${f.product.salePrice > 0}">
                                                    <span class="new-price-custom">
                                                        <fmt:formatNumber value="${f.product.salePrice}" pattern="#,##0" />₫
                                                    </span>
                                                    <span class="old-price-custom">
                                                        <fmt:formatNumber value="${f.product.price}" pattern="#,##0" />₫
                                                    </span>
                                                </c:when>
                                                <c:otherwise>
                                                    <span class="default-price-custom">
                                                        <fmt:formatNumber value="${f.product.price}" pattern="#,##0" />₫
                                                    </span>
                                                </c:otherwise>
                                            </c:choose>
                                        </div>
                                        
                                        <!-- Thêm vào giỏ hàng nhanh bằng Size đầu tiên -->
                                        <c:set var="firstSize" value="${fn:split(f.product.size, ',')[0]}"></c:set>
                                        <a class="cart-btn-custom" onclick="addToCart(${f.product.id}, 1, '${f.product.name}', '${firstSize}')" title="Thêm nhanh vào giỏ">
                                            <i class="fa-solid fa-cart-shopping"></i>
                                        </a>
                                    </div>
                                </div>
                            </div>
                        </c:forEach>
                    </c:when>
                    <c:otherwise>
                        <div class="col-12 text-center py-5">
                            <div class="alert alert-light border shadow-sm py-5" role="alert">
                                <i class="bi bi-heart-break fa-4x text-muted mb-3 d-block"></i>
                                <h5 class="font-weight-bold text-dark mb-2">Chưa có sản phẩm yêu thích</h5>
                                <p class="text-secondary small mb-4">Danh sách yêu thích của bạn đang trống.</p>
                                <a href="${classpath}/product" class="btn btn-warning text-white px-4 font-weight-bold rounded-pill">Quay lại cửa hàng</a>
                            </div>
                        </div>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
    </section>

    <!-- Đăng ký nhận tin -->
    <section id="newsletter" class="section-p1 section-m1 bg-light border-top border-bottom py-5">
        <div class="container">
            <div class="row align-items-center">
                <div class="col-md-6 mb-3 mb-md-0">
                    <h4 class="font-weight-bold text-dark">Đăng ký để nhận Bản Tin</h4>
                    <p class="text-muted m-0">Nhận thông tin ưu đãi mới nhất từ petshop qua Email.</p>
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

    <!-- JavaScript Xử Lý AJAX & Token CSRF -->
    <script type="text/javascript">
        $(document).ready(function() {
            // Tự động đính kèm mã bảo mật CSRF Token vào Header của mọi request AJAX
            let token = $("meta[name='_csrf']").attr("content");
            let header = $("meta[name='_csrf_header']").attr("content");
            if (token && header) {
                $(document).ajaxSend(function(e, xhr, options) {
                    xhr.setRequestHeader(header, token);
                });
            }
        });

        // Hàm thêm sản phẩm vào giỏ hàng
        function addToCart(_productId, _quantity, _productName, _size) {        
            let data = {
                productId: _productId,
                quantity: _quantity,
                productName: _productName,
                size: _size
            };              
            
            jQuery.ajax({
                url : "/add-to-cart",
                type : "POST",
                contentType: "application/json",
                data : JSON.stringify(data),
                dataType : "json",
                success : function(jsonResult) {
                    if (jsonResult.errorMessage) {
                        $('.toast-body-error').html(jsonResult.errorMessage);
                        $('.toast-error').toast('show');
                    } else {
                        $('.toast-body-success').html(jsonResult.message);
                        $('.toast-success').toast('show');
                        $("#totalCartProductsId").html(jsonResult.totalCartProducts);
                    }
                },
                error : function(jqXhr) {
                    let response = JSON.parse(jqXhr.responseText);
                    $('.toast-body-error').html(response.errorMessage || "Lỗi hệ thống");
                    $('.toast-error').toast('show');
                }
            });
        }

        // Hàm xóa sản phẩm yêu thích (Tích hợp hiệu ứng và tự tải lại khi danh sách trống)
        function removeFromFavorite(_productId) {
            jQuery.ajax({
                url: "/remove-from-favorite/" + _productId,
                type: "POST",
                contentType: "application/json",
                dataType: "json",
                success: function(jsonResult) {
                    // Cập nhật số lượng Badge trên Header
                    let totalFavorites = jsonResult.totalFavoriteProducts;
                    $("#totalFavoriteProductsId").html(totalFavorites);
                    
                    // Hiển thị thông báo thành công
                    $('.toast-body-success').html(jsonResult.message);
                    $('.toast-success').toast('show');

                    // Hiệu ứng mượt mà ẩn và xóa thẻ sản phẩm khỏi màn hình
                    $("#favoriteProduct_" + _productId).fadeOut(400, function() {
                        $(this).remove();
                        // Nếu sau khi xóa mà không còn sản phẩm yêu thích nào, tải lại trang để hiển thị thông báo "Trống"
                        if ($(".favorite-item-card").length === 0) {
                            location.reload();
                        }
                    });
                },
                error: function(jqXhr, textStatus, errorMessage) {
                    $('.toast-body-error').html('Không thể thực hiện yêu cầu xóa: ' + errorMessage);
                    $('.toast-error').toast('show');
                }
            });
        }
    </script>
</body>
</html>