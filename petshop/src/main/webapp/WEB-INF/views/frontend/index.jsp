<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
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
    <link rel="icon" type="image/x-icon" href="${classpath}/frontend/img/favicon.webp">
    
    <!-- Css hệ thống -->
    <jsp:include page="/WEB-INF/views/frontend/layout/css.jsp"></jsp:include>
    
    <style>
        /* CSS CAO CẤP TỐI ƯU TRANG CHỦ PETSHOP */
        :root {
            --primary-color: #f7a000;
            --primary-hover: #e09100;
            --dark-color: #2d3748;
            --light-bg: #fdfbf7; /* Màu kem ấm áp */
        }

        body {
            background-color: #fff;
            color: var(--dark-color);
        }

        /* 1. Phần Hero Banner chính - Chỉ hiển thị ảnh gốc dạng Clickable */
        #hero {
            height: 60vh; /* Chiều cao tối ưu để hiển thị trọn vẹn tỉ lệ ảnh */
            width: 100%;
            background: url("${classpath}/frontend/img/hero1111.jpg") no-repeat center center;
            background-size: cover;
            cursor: pointer;
            transition: transform 0.4s ease, opacity 0.3s ease;
        }
        #hero:hover {
            opacity: 0.95; /* Giảm nhẹ độ sáng khi hover để người dùng biết có thể click */
        }

        /* Hỗ trợ hiển thị mượt mà trên thiết bị di động */
        @media (max-width: 991px) {
            #hero {
                height: 40vh;
            }
        }
        @media (max-width: 576px) {
            #hero {
                height: 25vh;
            }
        }

        /* 2. Thiết kế lại phần Feature (Cam kết dịch vụ) */
        .feature-container {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(180px, 1fr));
            gap: 20px;
            margin-top: 40px;
        }
        .feature-box-new {
            background-color: #fff;
            border: 1px solid #f1f3f5;
            border-radius: 12px;
            padding: 24px 15px;
            text-align: center;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.03);
            transition: all 0.3s ease;
        }
        .feature-box-new:hover {
            transform: translateY(-5px);
            box-shadow: 0 8px 24px rgba(247, 160, 0, 0.12);
            border-color: rgba(247, 160, 0, 0.3);
        }
        .feature-box-new i {
            font-size: 32px;
            color: var(--primary-color);
            margin-bottom: 15px;
            display: inline-block;
        }
        .feature-box-new h6 {
            font-size: 14px;
            font-weight: 700;
            color: var(--dark-color);
            margin-bottom: 8px;
        }
        .feature-box-new p {
            font-size: 12px;
            color: #718096;
            margin: 0;
            line-height: 1.4;
        }

        /* 3. Section mới: Shop by Pet (Danh mục theo thú cưng) */
        .pet-category-card {
            background: #fff;
            border-radius: 15px;
            padding: 20px;
            text-align: center;
            border: 1px solid #f1f5f9;
            box-shadow: 0 4px 10px rgba(0,0,0,0.02);
            transition: all 0.3s ease;
            text-decoration: none !important;
            display: block;
        }
        .pet-category-card:hover {
            transform: translateY(-3px);
            box-shadow: 0 8px 20px rgba(0,0,0,0.06);
            border-color: var(--primary-color);
        }
        .pet-avatar-wrapper {
            width: 90px;
            height: 90px;
            border-radius: 50%;
            background-color: #fef7ec;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 15px;
            transition: background 0.3s ease;
        }
        .pet-category-card:hover .pet-avatar-wrapper {
            background-color: var(--primary-color);
        }
        .pet-avatar-wrapper i {
            font-size: 38px;
            color: var(--primary-color);
            transition: color 0.3s ease;
        }
        .pet-category-card:hover .pet-avatar-wrapper i {
            color: #fff;
        }
        .pet-category-card span {
            font-size: 15px;
            font-weight: 700;
            color: var(--dark-color);
        }

        /* 4. NÂNG CẤP HIỆU ỨNG HOVER SẢN PHẨM HIỆN ĐẠI */
        .pro {
            position: relative;
            background-color: #fff;
            border: 1px solid #eef2f6;
            border-radius: 16px;
            padding: 15px;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.02);
            transition: all 0.35s cubic-bezier(0.25, 0.8, 0.25, 1);
            overflow: hidden;
            margin-bottom: 25px;
        }
        .pro:hover {
            transform: translateY(-8px);
            box-shadow: 0 12px 30px rgba(247, 160, 0, 0.12); 
            border-color: rgba(247, 160, 0, 0.25);
        }

        /* Khung chứa ảnh sản phẩm */
        .pro-banner {
            position: relative;
            border-radius: 12px;
            overflow: hidden; 
            background-color: #fafbfc;
            display: flex;
            justify-content: center;
            align-items: center;
        }
        .pro-img img {
            width: 100%;
            height: 220px;
            object-fit: contain;
            transition: transform 0.45s ease;
        }
        .pro:hover .pro-img img {
            transform: scale(1.06); 
        }

        /* Nhãn HOT mượt mà */
        .hot-badge {
            position: absolute;
            top: 12px;
            left: 12px;
            background-color: #e53e3e;
            color: white;
            padding: 3px 12px;
            font-weight: 800;
            border-radius: 30px;
            font-size: 11px;
            z-index: 10;
            box-shadow: 0 2px 4px rgba(0,0,0,0.15);
            border: 1px solid #fff;
        }

        /* Mô tả sản phẩm */
        .pro .des {
            padding-top: 15px;
            text-align: left;
        }
        .pro .des a {
            font-size: 14.5px;
            font-weight: 700;
            color: #2d3748;
            text-decoration: none !important;
            line-height: 1.4;
            height: 40px;
            display: -webkit-box;
            -webkit-line-clamp: 2; 
            -webkit-box-orient: vertical;
            overflow: hidden;
            transition: color 0.2s ease;
        }
        .pro:hover .des a {
            color: var(--primary-color); 
        }

        /* 5. Khung nút hành động */
        .pro-actions {
            position: absolute;
            bottom: -50px; 
            left: 50%;
            transform: translateX(-50%);
            display: flex;
            gap: 10px;
            transition: all 0.3s cubic-bezier(0.25, 0.8, 0.25, 1);
            z-index: 11;
            opacity: 0;
        }
        .pro:hover .pro-actions {
            bottom: 15px; 
            opacity: 1;
        }
        .action-btn {
            width: 36px;
            height: 36px;
            background-color: #fff;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
            color: #495057 !important;
            transition: all 0.2s ease;
            text-decoration: none !important;
            cursor: pointer;
        }
        .action-btn:hover {
            background-color: var(--primary-color);
            color: #fff !important;
            transform: scale(1.1);
        }

        /* Nút giỏ hàng */
        .pro .cart {
            position: absolute;
            bottom: 15px;
            right: 15px;
            width: 40px;
            height: 40px;
            border-radius: 50%;
            background-color: #fef7ec;
            color: var(--primary-color) !important;
            display: flex;
            align-items: center;
            justify-content: center;
            transition: all 0.3s ease;
            cursor: pointer;
            border: none;
            z-index: 10;
        }
        .pro:hover .cart {
            background-color: var(--primary-color);
            color: #fff !important;
        }

        .col-product-item {
            padding: 12px;
        }

        /* 6. Banner lớn dịch vụ */
        #banner {
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            text-align: center;
            background: linear-gradient(rgba(0,0,0,0.45), rgba(0,0,0,0.45)), url("${classpath}/frontend/img/banner/b22.jpg");
            width: 100%;
            height: 35vh;
            background-size: cover;
            background-position: center;
            border-radius: 16px;
            margin: 40px 0;
        }
        #banner h4 { color: #fff; font-size: 18px; font-weight: 700; margin-bottom: 10px; }
        #banner h2 { color: #fff; font-size: 32px; font-weight: 800; }
        #banner h2 span { color: #ffdd00; }
        #banner button {
            background-color: var(--primary-color);
            color: white;
            border: none;
            padding: 12px 35px;
            border-radius: 30px;
            font-weight: 700;
            margin-top: 15px;
            cursor: pointer;
            transition: all 0.2s ease;
        }
        #banner button:hover {
            background-color: var(--primary-hover);
            transform: scale(1.03);
        }

        /* 7. Banners đôi phía dưới */
        .banner-box-pet {
            background: linear-gradient(rgba(0, 0, 0, 0.4), rgba(0, 0, 0, 0.4)), url("${classpath}/frontend/img/banner/b17.jpg") no-repeat center center/cover;
            height: 250px;
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: flex-start;
            padding: 30px;
            border-radius: 12px;
            margin-bottom: 20px;
        }
        .banner-box-pet2 {
            background: linear-gradient(rgba(0, 0, 0, 0.4), rgba(0, 0, 0, 0.4)), url("${classpath}/frontend/img/banner/b10.jpg") no-repeat center center/cover;
        }
        .banner-box-pet h4 { color: #fff; font-size: 16px; font-weight: 600; }
        .banner-box-pet h2 { color: #ffdd00; font-size: 26px; font-weight: 800; margin: 5px 0; }
        .banner-box-pet span { color: #fff; font-size: 13.5px; margin-bottom: 15px; }
        .banner-box-pet button {
            background: transparent;
            color: #fff;
            border: 1px solid #fff;
            padding: 8px 20px;
            border-radius: 20px;
            font-weight: 600;
            font-size: 13px;
            cursor: pointer;
            transition: all 0.2s ease;
        }
        .banner-box-pet button:hover {
            background: var(--primary-color);
            border-color: var(--primary-color);
        }
    </style>
</head>

<body>
    <!-- Header -->
    <jsp:include page="/WEB-INF/views/frontend/layout/header.jsp"></jsp:include>

    <!-- 1. HERO SECTION (BANNER ONLY & CLICKABLE) -->
    <a href="${classpath}/product" title="Khám phá cửa hàng PetShop">
        <section id="hero">
            <!-- Đã loại bỏ chữ HTML đè lên để khoe trọn vẹn hình ảnh thiết kế gốc -->
        </section>
    </a>

    <!-- 2. SECTION: SHOP BY PET (DANH MỤC THÚ CƯNG) -->
    <section class="section-p1 bg-light py-5">
        <div class="container">
            <h2 class="text-center font-weight-bold mb-4" style="font-size: 26px; color: var(--dark-color);">
                🐾 Mua sắm theo Boss của bạn
            </h2>
            <div class="row justify-content-center">
                <!-- Danh mục Chó cưng -->
                <div class="col-6 col-md-3 mb-3">
                    <a href="${classpath}/product?categoryId=1" class="pet-category-card">
                        <div class="pet-avatar-wrapper">
                            <i class="fa-solid fa-dog"></i>
                        </div>
                        <span>Dành cho Chó cưng</span>
                    </a>
                </div>
                <!-- Danh mục Mèo cưng -->
                <div class="col-6 col-md-3 mb-3">
                    <a href="${classpath}/product?categoryId=2" class="pet-category-card">
                        <div class="pet-avatar-wrapper">
                            <i class="fa-solid fa-cat"></i>
                        </div>
                        <span>Dành cho Mèo cưng</span>
                    </a>
                </div>
                <!-- Thức ăn Thú cưng -->
                <div class="col-6 col-md-3 mb-3">
                    <a href="${classpath}/product" class="pet-category-card">
                        <div class="pet-avatar-wrapper">
                            <i class="fa-solid fa-bone"></i>
                        </div>
                        <span>Thức ăn dinh dưỡng</span>
                    </a>
                </div>
                <!-- Đồ chơi, phụ kiện -->
                <div class="col-6 col-md-3 mb-3">
                    <a href="${classpath}/product" class="pet-category-card">
                        <div class="pet-avatar-wrapper">
                            <i class="fa-solid fa-shield-cat"></i>
                        </div>
                        <span>Đồ chơi & Phụ kiện</span>
                    </a>
                </div>
            </div>
        </div>
    </section>

    <!-- 3. SECTION FEATURE -->
    <section class="section-p1 py-5">
        <div class="container">
            <h2 class="text-center font-weight-bold mb-2" style="font-size: 26px;">
                ⭐ Trải nghiệm dịch vụ khác biệt tại PetShop
            </h2>
            <p class="text-center text-muted mb-4" style="font-size: 15px;">Chúng tôi cam kết đem lại những gì tốt nhất cho thú cưng của bạn</p>
            
            <div class="feature-container">
                <div class="feature-box-new">
                    <i class="fa-solid fa-truck-fast"></i>
                    <h6>Giao Hỏa Tốc 2h</h6>
                    <p>Ship nhanh nội thành, Boss không lo hết hạt cát.</p>
                </div>
                <div class="feature-box-new">
                    <i class="fa-solid fa-user-doctor"></i>
                    <h6>Bác Sĩ Hỗ Trợ 24/7</h6>
                    <p>Tư vấn chế độ dinh dưỡng miễn phí trọn đời.</p>
                </div>
                <div class="feature-box-new">
                    <i class="fa-solid fa-shield-dog"></i>
                    <h6>100% Chính Hãng</h6>
                    <p>Cam kết thức ăn an toàn tuyệt đối cho hệ tiêu hóa.</p>
                </div>
                <div class="feature-box-new">
                    <i class="fa-solid fa-scissors"></i>
                    <h6>Dịch Vụ Spa Lông</h6>
                    <p>Đặt lịch cắt tỉa, làm sạch móng chuyên nghiệp.</p>
                </div>
                <div class="feature-box-new">
                    <i class="fa-solid fa-gift"></i>
                    <h6>Tích Điểm Đổi Quà</h6>
                    <p>Thành viên mua sắm nhận thêm voucher giảm giá.</p>
                </div>
                <div class="feature-box-new">
                    <i class="fa-solid fa-rotate-left"></i>
                    <h6>Đổi Trả 7 Ngày</h6>
                    <p>Hoàn tiền nếu Boss không hợp khẩu vị hoặc bị dị ứng.</p>
                </div>
            </div>
        </div>
    </section>

    <!-- 4. SẢN PHẨM NỔI BẬT -->
    <c:if test="${not empty isHotProducts}">
        <section id="product1" class="section-p1 py-5" style="background-color: var(--light-bg); border-radius: 20px; margin: 40px 0;">
            <div class="container">
                <h2 class="text-center font-weight-bold mb-4" style="font-size: 26px;">🔥 Sản phẩm nổi bật bán chạy</h2>
                <div class="row autoplay">
                    <c:forEach items="${isHotProducts}" var="product" varStatus="loop">
                        <div class="col-product-item">
                            <div class="pro">
                                <div class="pro-banner">
                                    <div class="hot-badge">HOT</div>
                                    <a class="pro-img" href="${classpath}/product-detail/${product.id}">
                                        <img src="${classpath}/FileUploads/${product.avatar}" alt="${product.name}">
                                    </a>
                                    <div class="pro-actions">
                                        <a href="${classpath}/product-detail/${product.id}" class="action-btn" title="Xem chi tiết">
                                            <i class="bi bi-eye"></i>
                                        </a> 
                                        <a onclick="addToFavorite(${product.id})" class="action-btn" title="Yêu thích">
                                            <i class="bi bi-suit-heart"></i>
                                        </a>
                                    </div>
                                </div>
                                
                                <c:if test="${product.salePrice > 0}">
                                    <div class="sale-flash">
                                        <c:choose>
                                            <c:when test="${not empty discountsForHotProducts[loop.index]}">
                                                <fmt:formatNumber value="${discountsForHotProducts[loop.index] * -1}" type="number" pattern="#,##0'%'"/>
                                            </c:when>
                                            <c:otherwise>SALE</c:otherwise>
                                        </c:choose>
                                    </div>
                                </c:if>

                                <div class="des">
                                    <a href="${classpath}/product-detail/${product.id}">${product.name}</a>
                                    <div class="product-rating">
                                        <div class="star">
                                            <c:set var="starVal" value="${(not empty averageRating[product.id]) ? (averageRating[product.id] / 2) : 0}" />
                                            <c:forEach begin="1" end="5" var="i">
                                                <i class="fas fa-star" style="color: ${i <= starVal ? '#ffb800' : '#ccc'};"></i>
                                            </c:forEach>
                                        </div>
                                        <div class="rating-number">(${totalReviewsMap[product.id]} đánh giá)</div>
                                    </div>
                                    <div class="pro-price">
                                        <c:choose>
                                            <c:when test="${product.salePrice > 0}">
                                                <span class="new-price"><fmt:formatNumber value="${product.salePrice}" pattern="#,##0₫" /></span>
                                                <span class="old-price"><fmt:formatNumber value="${product.price}" pattern="#,##0₫" /></span>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="default-price"><fmt:formatNumber value="${product.price}" pattern="#,##0₫" /></span>
                                            </c:otherwise>
                                        </c:choose>
                                    </div>
                                </div>
                                <c:set var="fSize" value="${fn:split(product.size, ',')[0]}" />
                                <a class="cart" onclick="addToCart(${product.id}, 1, '${product.name}', '${fSize}')" title="Thêm vào giỏ">
                                    <i class="fa-solid fa-cart-shopping"></i>
                                </a>
                            </div>
                        </div>
                    </c:forEach>
                </div>
            </div>
        </section>
    </c:if>

    <!-- 5. BANNER DỊCH VỤ SPA/CẮT TỈA -->
    <section class="container mb-5">
        <div id="banner">
            <h4>HỆ THỐNG SPA PETSHOP CHUYÊN NGHIỆP</h4>
            <h2>Giảm ngay <span>30%</span> khi đặt lịch tắm sấy & cắt tỉa tuần này</h2>
            <button onclick="window.location.href='${classpath}/contact'">Đặt lịch ngay</button>
        </div>
    </section>

    <!-- 6. SẢN PHẨM MỚI NHẤT -->
    <section id="product1" class="section-p1 py-4">
        <div class="container">
            <h2 class="text-center font-weight-bold mb-4" style="font-size: 26px;">✨ Sản phẩm mới lên kệ</h2>
            <div class="row">
                <c:forEach items="${products}" var="product" varStatus="loop">
                    <div class="col-12 col-sm-6 col-lg-3">
                        <div class="pro">
                            <div class="pro-banner">
                                <a class="pro-img" href="${classpath}/product-detail/${product.id}">
                                    <img src="${classpath}/FileUploads/${product.avatar}" alt="${product.name}">
                                </a>
                                <div class="pro-actions">
                                    <a href="${classpath}/product-detail/${product.id}" class="action-btn" title="Xem chi tiết">
                                        <i class="bi bi-eye"></i>
                                    </a>
                                    <a onclick="addToFavorite(${product.id})" class="action-btn" title="Yêu thích">
                                        <i class="bi bi-suit-heart"></i>
                                    </a>
                                </div>
                            </div>
                            <c:if test="${product.salePrice > 0}">
                                <div class="sale-flash">
                                    <fmt:formatNumber value="${discountsForAllProducts[loop.index] * -1}" type="number" pattern="#,##0'%'"/>
                                </div>
                            </c:if>
                            <div class="des">
                                <a href="${classpath}/product-detail/${product.id}">${product.name}</a>
                                <div class="product-rating">
                                    <div class="star">
                                        <c:set var="starValNew" value="${averageRating[product.id] / 2}" />
                                        <c:forEach begin="1" end="5" var="i">
                                            <i class="fas fa-star" style="color: ${i <= starValNew ? '#ffb800' : '#ccc'};"></i>
                                        </c:forEach>
                                    </div>
                                    <div class="rating-number">(${totalReviewsMap[product.id]} đánh giá)</div>
                                </div>
                                <div class="pro-price">
                                    <c:choose>
                                        <c:when test="${product.salePrice > 0}">
                                            <span class="new-price"><fmt:formatNumber value="${product.salePrice}" pattern="#,##0₫" /></span>
                                            <span class="old-price"><fmt:formatNumber value="${product.price}" pattern="#,##0₫" /></span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="default-price"><fmt:formatNumber value="${product.price}" pattern="#,##0₫" /></span>
                                        </c:otherwise>
                                    </c:choose>
                                </div>
                            </div>
                            <c:set var="fSize" value="${fn:split(product.size, ',')[0]}" />
                            <a class="cart" onclick="addToCart(${product.id}, 1, '${product.name}', '${fSize}')" title="Thêm vào giỏ">
                                <i class="fa-solid fa-cart-shopping"></i>
                            </a>
                        </div>
                    </div>
                </c:forEach>
            </div>
        </div>
    </section>

    <!-- 7. BANNERS ĐÔI PHỤ -->
    <section id="sm-banner" class="section-p1 py-4">
        <div class="container">
            <div class="row">
                <div class="col-md-6">
                    <div class="banner-box-pet">
                        <h4>ƯU ĐÃI THÀNH VIÊN</h4>
                        <h2>Mua hạt tặng pate</h2>
                        <span>Áp dụng khi mua combo dinh dưỡng tuần này</span>
                        <button onclick="window.location.href='${classpath}/product'">Xem ngay</button>
                    </div>
                </div>
                <div class="col-md-6">
                    <div class="banner-box-pet banner-box-pet2">
                        <h4>PHỤ KIỆN HOT</h4>
                        <h2>Thế giới đồ chơi Boss</h2>
                        <span>Đầy đủ khay vệ sinh, cần câu, xương gặm chất lượng cao</span>
                        <button onclick="window.location.href='${classpath}/product'">Khám phá ngay</button>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Layouts mặc định -->
    <jsp:include page="/WEB-INF/views/frontend/layout/footer.jsp"></jsp:include>
    <jsp:include page="/WEB-INF/views/frontend/layout/toast.jsp"></jsp:include>
    <jsp:include page="/WEB-INF/views/frontend/layout/js.jsp"></jsp:include>

    <!-- Script AJAX hoạt động (Giữ nguyên) -->
    <script type="text/javascript">
        function addToCart(_productId, _quantity, _productName, _size) {		
            let data = { productId: _productId, quantity: _quantity, productName: _productName, size: _size };
            jQuery.ajax({
                url : "${classpath}/add-to-cart",
                type : "POST",
                contentType: "application/json",
                data : JSON.stringify(data),
                success : function(jsonResult) {
                    if (jsonResult.errorMessage) {
                        $('.toast-body-error').html(jsonResult.errorMessage);
                        $('.toast-error').toast('show');
                    } else {
                        $('.toast-body-success').html(jsonResult.message);
                        $('.toast-success').toast('show');
                        $("#totalCartProductsId").html(jsonResult.totalCartProducts);
                    }
                }
            });
        }

        function addToFavorite(_productId) {
            jQuery.ajax({
                url: "${classpath}/add-to-favorite/" + _productId,
                type: "POST",
                success: function(jsonResult) {
                    if (jsonResult.errorMessage) {
                        $('.toast-body-error').html(jsonResult.errorMessage);
                        $('.toast-error').toast('show');
                    } else {
                        $('.toast-body-success').html(jsonResult.message);
                        $('.toast-success').toast('show');
                        $("#totalFavoriteProductsId").html(jsonResult.totalFavoriteProducts);
                    }
                }
            });
        }
    </script>
</body>
</html>