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
    <title><c:out value="${title}" default="Petshop - Thế Giới Thú Cưng" /></title>
    <link rel="icon" type="image/x-icon" href="${classpath}/frontend/img/favicon.webp">
    <!-- Css -->
    <jsp:include page="/WEB-INF/views/frontend/layout/css.jsp"></jsp:include>

    <!-- CSS Thiết Kế Giao Diện Bộ Lọc Tối Ưu -->
    <style>
        /* Sidebar Styling */
        .sidebar-card {
            background: #fff;
            border: 1px solid #eaeaea;
            border-radius: 12px;
            padding: 20px;
            margin-bottom: 25px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.03);
            transition: all 0.3s ease;
        }
        .sidebar-card:hover {
            box-shadow: 0 6px 18px rgba(0, 0, 0, 0.06);
        }
        .sidebar-card .title {
            font-size: 16px;
            font-weight: 700;
            color: #333;
            border-bottom: 2px solid #ff8e2b; /* Màu cam chủ đạo Petshop */
            padding-bottom: 8px;
            margin-bottom: 15px;
            display: flex;
            align-items: center;
            gap: 8px;
        }
        .sidebar-card .title i {
            color: #ff8e2b;
        }

        /* Danh Mục Menu Dọc Đa Cấp */
        .category-menu {
            list-style: none;
            padding: 0;
            margin: 0;
        }
        .category-group {
            position: relative;
            margin-bottom: 5px;
        }
        .category-item {
            padding: 10px 12px;
            border-radius: 8px;
            cursor: pointer;
            transition: all 0.2s ease;
            display: flex;
            align-items: center;
            justify-content: space-between;
            color: #555;
            font-weight: 500;
        }
        .category-item:hover {
            background-color: #fff3e6;
            color: #ff8e2b;
            padding-left: 16px;
        }
        
        /* Trạng thái khi cha có con đang được kích hoạt */
        .category-item.parent-active {
            background-color: #fff3e6;
            color: #ff8e2b;
        }
        
        /* Trạng thái được chọn trực tiếp - sử dụng !important để đè hoàn toàn các cấu hình nền khác */
        .category-item.active {
            background-color: #ff8e2b !important;
            color: #fff !important;
            font-weight: 600;
        }
        .category-item.active i {
            color: #fff !important;
        }
        .category-item i {
            font-size: 11px;
            opacity: 0.8;
            transition: transform 0.2s ease;
        }

        /* Cấu trúc Danh mục con ẩn/hiện mượt mà */
        .subcategory-menu {
            list-style: none;
            padding: 0;
            margin: 0;
            padding-left: 15px;
            border-left: 1px dashed #ffd1a9;
            margin-left: 10px;
            margin-top: 2px;
            display: none;
        }

        /* Hiện danh mục con khi hover hoặc khi nhóm cha được kích hoạt */
        .category-group:hover .subcategory-menu,
        .category-group.active-parent .subcategory-menu {
            display: block;
            animation: slideDownMenu 0.2s ease-out;
        }

        /* Xoay nhẹ mũi tên khi kích hoạt */
        .category-group:hover .category-item i.arrow-icon,
        .category-group.active-parent .category-item i.arrow-icon {
            transform: rotate(90deg);
        }

        @keyframes slideDownMenu {
            from { opacity: 0; transform: translateY(-3px); }
            to { opacity: 1; transform: translateY(0); }
        }

        /* Tùy Biến Checkbox Lọc */
        .custom-filter-list {
            list-style: none;
            padding: 0;
            margin: 0;
        }
        .custom-filter-item {
            display: flex;
            align-items: center;
            margin-bottom: 10px;
            cursor: pointer;
            user-select: none;
        }
        .custom-filter-item input[type="checkbox"] {
            display: none;
        }
        .custom-filter-item .checkmark {
            width: 18px;
            height: 18px;
            border: 2px solid #ccc;
            border-radius: 4px;
            margin-right: 12px;
            display: inline-block;
            position: relative;
            transition: all 0.2s ease;
        }
        .custom-filter-item input[type="checkbox"]:checked + .checkmark {
            background-color: #ff8e2b;
            border-color: #ff8e2b;
        }
        .custom-filter-item input[type="checkbox"]:checked + .checkmark::after {
            content: "";
            position: absolute;
            left: 5px;
            top: 2px;
            width: 5px;
            height: 9px;
            border: solid white;
            border-width: 0 2px 2px 0;
            transform: rotate(45deg);
        }
        .custom-filter-item label {
            margin: 0;
            cursor: pointer;
            font-size: 14px;
            color: #444;
            transition: color 0.2s;
        }
        .custom-filter-item input[type="checkbox"]:checked ~ label {
            color: #ff8e2b;
            font-weight: 600;
        }

        /* Loading Overlay khi AJAX đang chạy */
        #product-grid-container {
            position: relative;
            transition: opacity 0.2s ease;
        }
        .loading-active {
            opacity: 0.5;
            pointer-events: none;
        }
    </style>
</head>

<body>
    <!-- Header -->
    <jsp:include page="/WEB-INF/views/frontend/layout/header.jsp"></jsp:include>

    <!-- TÌM DANH MỤC HIỆN TẠI ĐANG ĐƯỢC CHỌN TRONG DB -->
    <c:set var="currentCategory" value="" />
    <c:forEach items="${categories}" var="category">
        <c:if test="${productSearch.categoryId == category.id}">
            <c:set var="currentCategory" value="${category}" />
        </c:if>
        <c:forEach items="${category.childCategories}" var="sub">
            <c:if test="${productSearch.categoryId == sub.id}">
                <c:set var="currentCategory" value="${sub}" />
            </c:if>
        </c:forEach>
    </c:forEach>

    <!-- Đặt tiêu đề dựa trên danh mục -->
    <c:set var="displayTitle" value="Tất cả sản phẩm" />
    <c:if test="${not empty currentCategory}">
        <c:set var="displayTitle" value="${currentCategory.name}" />
    </c:if>

    <section id="page-header" class="pet-header">
        <div class="container">
            <h2>Thế Giới Thú Cưng</h2>
            <p>Chăm sóc người bạn bốn chân của bạn bằng những sản phẩm tốt nhất!</p>
        </div>
    </section>

    <!-- Khu vực Breadcrumb -->
    <section class="section-m1" id="breadcrumb-container">
        <div class="container">
            <div class="row">
                <nav aria-label="breadcrumb">
                    <ol class="breadcrumb" style="background: none; padding: 0;">
                        <li class="breadcrumb-item"><a href="${classpath}/index">Trang chủ</a></li>
                        <li class="breadcrumb-item"><a href="${classpath}/product">Sản phẩm</a></li>
                        
                        <!-- Hiển thị Breadcrumb Đa Cấp -->
                        <c:if test="${not empty currentCategory}">
                            <c:if test="${not empty currentCategory.parent}">
                                <li class="breadcrumb-item">
                                    <a href="${classpath}/product?categoryId=${currentCategory.parent.id}">
                                        <c:out value="${currentCategory.parent.name}" />
                                    </a>
                                </li>
                            </c:if>
                            <li class="breadcrumb-item active" aria-current="page">
                                <c:out value="${currentCategory.name}" />
                            </li>
                        </c:if>
                    </ol>
                </nav>
            </div>
        </div>
    </section>

    <!-- FORM lọc chính -->
    <form id="productSearchForm" action="${classpath}/product" method="GET">
        <!-- Input ẩn lưu danh mục đang được chọn -->
        <input type="hidden" id="selectedCategoryId" name="categoryId" value="${productSearch.categoryId}" />
        <!-- Input ẩn lưu trang hiện tại -->
        <input type="hidden" id="currentPage" name="currentPage" value="${not empty productSearch.currentPage ? productSearch.currentPage : 1}" />

        <section id="product1" style="text-align: left !important; padding-top: 10px;">
            <div class="container">
                <div class="row">
                    
                    <!-- DANH SÁCH SẢN PHẨM -->
                    <div class="col-lg-9 order-lg-last">
                        <div class="product1-content d-flex align-items-center mb-4">
                            <!-- Tiêu đề danh sách (Cập nhật tự động qua AJAX) -->
                            <div class="product1-title col-md-6 p-0" id="category-title-container">
                                <h2 style="font-size: 24px; font-weight: 700;"><c:out value="${displayTitle}" /></h2>
                            </div>

                            <div class="product1-swap col-md-6 d-flex justify-content-end align-items-center">
                                <span class="mr-2">Sắp xếp:</span>
                                <select class="custom-select" style="width: 200px; border-radius: 8px;" id="sortOption" name="sortOption">
                                    <option value="all" <c:if test="${productSearch.sortOption == 'all'}">selected</c:if>>Mặc định</option>
                                    <option value="nameASC" <c:if test="${productSearch.sortOption == 'nameASC'}">selected</c:if>>Tên (A - Z)</option>
                                    <option value="nameDESC" <c:if test="${productSearch.sortOption == 'nameDESC'}">selected</c:if>>Tên (Z - A)</option>
                                    <option value="priceASC" <c:if test="${productSearch.sortOption == 'priceASC'}">selected</c:if>>Giá (Thấp > Cao)</option>
                                    <option value="priceDESC" <c:if test="${productSearch.sortOption == 'priceDESC'}">selected</c:if>>Giá (Cao > Thấp)</option>
                                </select>
                            </div>
                        </div>

                        <!-- Khối bọc danh sách sản phẩm để cập nhật qua AJAX -->
                        <div id="product-grid-container">
                        
                            <!-- Input ẩn chứa thông tin phân trang động -->
                            <input type="hidden" id="dynamicTotalItems" value="${not empty productSearch.totalItems ? productSearch.totalItems : 0}" />
                            <input type="hidden" id="dynamicSizeOfPage" value="${not empty productSearch.sizeOfPage ? productSearch.sizeOfPage : 9}" />
                            
                            <div class="row">
                                <c:choose>
                                    <c:when test="${empty products}">
                                        <div class="col-12 pt-3">
                                            <div class="alert alert-warning">
                                                Hiện chưa có sản phẩm nào phù hợp với bộ lọc này.
                                            </div>
                                        </div>
                                    </c:when>
                                    <c:otherwise>
                                        <c:forEach items="${products}" var="product" varStatus="loop">
                                            <div class="col-sm-6 col-lg-4">
                                                <div class="pro">
                                                    <div class="pro-banner">
                                                        <a class="pro-img" href="${classpath}/product-detail/${product.id}">
                                                            <img src="${classpath}/FileUploads/${product.avatar}" alt="<c:out value="${product.name}"/>">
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
                                                            <fmt:formatNumber value="${discounts[loop.index] * -1}" type="number" pattern="#,##0'%'"/>
                                                        </div>
                                                    </c:if>
                                                    <div class="des">
                                                        <a href="${classpath}/product-detail/${product.id}"><c:out value="${product.name}" /></a>
                                                        
                                                        <div class="product-rating">
                                                            <div class="star">
                                                                <c:set var="aveRating" value="${not empty averageRating[product.id] ? averageRating[product.id] / 2 : 0}" />
                                                                <c:forEach begin="1" end="5" var="i">
                                                                    <c:choose>
                                                                        <c:when test="${i <= aveRating}">
                                                                            <i class="fas fa-star" style="color: #ffb800;"></i>
                                                                        </c:when>
                                                                        <c:when test="${i - 0.5 <= aveRating}">
                                                                            <i class="fas fa-star-half-alt" style="color: #ffb800;"></i>
                                                                        </c:when>
                                                                        <c:otherwise>
                                                                            <i class="far fa-star" style="color: #ccc;"></i>
                                                                        </c:otherwise>
                                                                    </c:choose>
                                                                </c:forEach>
                                                            </div>
                                                            <div class="rating-number">
                                                                (<c:out value="${not empty totalReviewsMap[product.id] ? totalReviewsMap[product.id] : 0}" /> đánh giá)
                                                            </div>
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

                                                    <c:set var="firstSize" value="" />
                                                    <c:if test="${not empty product.size}">
                                                        <c:set var="firstSize" value="${fn:split(product.size, ',')[0]}" />
                                                    </c:if>
                                                    <a class="cart" onclick="addToCart(${product.id}, 1, '<c:out value="${product.name}"/>', '${firstSize}')">
                                                        <i class="fa-solid fa-cart-shopping"></i>
                                                    </a>
                                                </div>
                                            </div>
                                        </c:forEach>

                                        <!-- Container Phân Trang -->
                                        <div class="col-12 mt-3 mb-3">
                                            <div class="pagination justify-content-center">
                                                <div id="paging"></div>
                                            </div>
                                        </div>
                                    </c:otherwise>
                                </c:choose>
                            </div>
                        </div>
                    </div>

                    <!-- BỘ LỌC SIDEBAR (Hỗ trợ nạp lại AJAX qua container riêng biệt) -->
                    <div class="col-lg-3 search_filter mb-5" id="sidebar-filter-container">
                        
                        <!-- Giao diện Menu Đa Cấp điều hướng mượt mà -->
                        <div class="sidebar-card">
                            <h4 class="title"><i class="fa-solid fa-paw"></i> Danh Mục</h4>
                            <ul class="category-menu">
                                <!-- Mục Tất cả sản phẩm -->
                                <li class="category-item ${empty productSearch.categoryId ? 'active' : ''}" data-id="">
                                    <span>Tất cả sản phẩm</span>
                                    <i class="fa-solid fa-angle-right"></i>
                                </li>
                                
                                <!-- Duyệt danh mục gốc (parent_id IS NULL) -->
                                <c:forEach items="${categories}" var="category">
                                    <c:if test="${empty category.parent && category.status == 'ACTIVE'}">
                                        
                                        <!-- Kiểm tra xem cha hiện tại hoặc bất kỳ con nào của nó có đang active không -->
                                        <c:set var="isParentActive" value="false" />
                                        <c:if test="${productSearch.categoryId == category.id}">
                                            <c:set var="isParentActive" value="true" />
                                        </c:if>
                                        <c:forEach items="${category.childCategories}" var="sub">
                                            <c:if test="${productSearch.categoryId == sub.id}">
                                                <c:set var="isParentActive" value="true" />
                                            </c:if>
                                        </c:forEach>

                                        <!-- KHỐI NHÓM DANH MỤC CHA VÀ CON -->
                                        <div class="category-group ${isParentActive ? 'active-parent' : ''}">
                                            
                                            <!-- Mục Danh mục Cha (Bỏ hoàn toàn inline style background-color) -->
                                            <li class="category-item ${productSearch.categoryId == category.id ? 'active' : ''} ${isParentActive ? 'parent-active' : ''}" 
                                                data-id="${category.id}" 
                                                style="font-weight: bold;">
                                                <span><c:out value="${category.name}" /></span>
                                                <c:if test="${not empty category.childCategories}">
                                                    <i class="fa-solid fa-angle-right arrow-icon" style="color: #ff8e2b;"></i>
                                                </c:if>
                                            </li>
                                            
                                            <!-- Danh mục con -->
                                            <c:if test="${not empty category.childCategories}">
                                                <ul class="subcategory-menu">
                                                    <c:forEach items="${category.childCategories}" var="subCategory">
                                                        <c:if test="${subCategory.status == 'ACTIVE'}">
                                                            <li class="category-item ${productSearch.categoryId == subCategory.id ? 'active' : ''}" 
                                                                data-id="${subCategory.id}" 
                                                                style="font-size: 13.5px; padding: 8px 10px;">
                                                                <span>— <c:out value="${subCategory.name}" /></span>
                                                                <i class="fa-solid fa-angle-right" style="font-size: 10px;"></i>
                                                            </li>
                                                        </c:if>
                                                    </c:forEach>
                                                </ul>
                                            </c:if>
                                            
                                        </div>
                                    </c:if>
                                </c:forEach>
                            </ul>
                        </div>

                        <!-- Các ô chọn khoảng giá (Cải tiến cơ chế chọn) -->
                        <div class="sidebar-card">
                            <h4 class="title"><i class="fa-solid fa-tags"></i> Khoảng giá</h4>
                            <ul class="custom-filter-list">
                                <li class="custom-filter-item">
                                    <input type="checkbox" class="auto-filter price-filter" value="1" name="priceCheck" id="p1" <c:if test="${productSearch.priceCheck == 1}">checked</c:if> />
                                    <span class="checkmark"></span>
                                    <label for="p1">Dưới 100.000₫</label>
                                </li>
                                <li class="custom-filter-item">
                                    <input type="checkbox" class="auto-filter price-filter" value="2" name="priceCheck" id="p2" <c:if test="${productSearch.priceCheck == 2}">checked</c:if> />
                                    <span class="checkmark"></span>
                                    <label for="p2">100.000₫ - 300.000₫</label>
                                </li>
                                <li class="custom-filter-item">
                                    <input type="checkbox" class="auto-filter price-filter" value="3" name="priceCheck" id="p3" <c:if test="${productSearch.priceCheck == 3}">checked</c:if> />
                                    <span class="checkmark"></span>
                                    <label for="p3">300.000₫ - 500.000₫</label>
                                </li>
                                <li class="custom-filter-item">
                                    <input type="checkbox" class="auto-filter price-filter" value="4" name="priceCheck" id="p4" <c:if test="${productSearch.priceCheck == 4}">checked</c:if> />
                                    <span class="checkmark"></span>
                                    <label for="p4">500.000₫ - 1.000.000₫</label>
                                </li>
                                <li class="custom-filter-item">
                                    <input type="checkbox" class="auto-filter price-filter" value="5" name="priceCheck" id="p5" <c:if test="${productSearch.priceCheck == 5}">checked</c:if> />
                                    <span class="checkmark"></span>
                                    <label for="p5">Giá trên 1.000.000₫</label>
                                </li>
                            </ul>
                        </div>

                        <!-- Các ô chọn kích cỡ (Cải tiến cơ chế chọn) -->
                        <div class="sidebar-card">
                            <h4 class="title"><i class="fa-solid fa-weight-scale"></i> Trọng lượng / Size</h4>
                            <ul class="custom-filter-list">
                                <li class="custom-filter-item">
                                    <input type="checkbox" class="auto-filter size-filter" value="S" name="sizeCheck" id="s1" <c:if test="${productSearch.sizeCheck == 'S'}">checked</c:if> />
                                    <span class="checkmark"></span>
                                    <label for="s1">Cỡ nhỏ (S / Dưới 5kg)</label>
                                </li>
                                <li class="custom-filter-item">
                                    <input type="checkbox" class="auto-filter size-filter" value="M" name="sizeCheck" id="s2" <c:if test="${productSearch.sizeCheck == 'M'}">checked</c:if> />
                                    <span class="checkmark"></span>
                                    <label for="s2">Cỡ vừa (M / Từ 5 - 15kg)</label>
                                </li>
                                <li class="custom-filter-item">
                                    <input type="checkbox" class="auto-filter size-filter" value="L" name="sizeCheck" id="s3" <c:if test="${productSearch.sizeCheck == 'L'}">checked</c:if> />
                                    <span class="checkmark"></span>
                                    <label for="s3">Cỡ lớn (L / Trên 15kg)</label>
                                </li>
                            </ul>
                        </div>

                        <a href="${classpath}/product" class="btn btn-outline-secondary btn-block mt-3" style="border-radius: 8px;">Xóa bộ lọc</a>

                        <div class="sidebar-card mt-4">
                            <h4 class="title"><i class="fa-regular fa-clock"></i> Giờ mở cửa</h4>
                            <ul class="worktime p-0" style="list-style: none; margin: 0;">
                                <li class="d-flex justify-content-between mb-2" style="font-size: 14px; color: #555;"><span>Thứ 2 - Thứ 6:</span> <span>8:00 - 20:00</span></li>
                                <li class="d-flex justify-content-between" style="font-size: 14px; color: #555;"><span>Thứ 7 - CN:</span> <span>9:00 - 22:00</span></li>
                            </ul>
                        </div>
                    </div>

                </div>
            </div>
        </section>
    </form>

    <jsp:include page="/WEB-INF/views/frontend/layout/footer.jsp"></jsp:include>
    <jsp:include page="/WEB-INF/views/frontend/layout/toast.jsp"></jsp:include>
    <jsp:include page="/WEB-INF/views/frontend/layout/js.jsp"></jsp:include>

    <!-- JavaScript xử lý AJAX tối ưu -->
    <script type="text/javascript">
        // Thêm vào giỏ hàng
        function addToCart(_productId, _quantity, _productName, _size) {		
            let data = { productId: _productId, quantity: _quantity, productName: _productName, size: _size };
            jQuery.ajax({
                url : "${classpath}/add-to-cart",
                type : "POST",
                contentType: "application/json",
                data : JSON.stringify(data),
                success : function(jsonResult) {
                    if (jsonResult.errorMessage) {
                        $('.toast-body-error').text(jsonResult.errorMessage);
                        $('.toast-error').toast('show');
                    } else {
                        $('.toast-body-success').text(jsonResult.message);
                        $('.toast-success').toast('show');
                        $("#totalCartProductsId").html(jsonResult.totalCartProducts);
                    }
                }
            });
        }

        // Thêm vào yêu thích
        function addToFavorite(_productId) {
            jQuery.ajax({
                url: "${classpath}/add-to-favorite/" + _productId,
                type: "POST",
                success: function(jsonResult) {
                    if (jsonResult.errorMessage) {
                        $('.toast-body-error').text(jsonResult.errorMessage);
                        $('.toast-error').toast('show');
                    } else {
                        $('.toast-body-success').text(jsonResult.message);
                        $('.toast-success').toast('show');
                        $("#totalFavoriteProductsId").html(jsonResult.totalFavoriteProducts);
                    }
                }
            });
        }

        // Hàm gửi bộ lọc qua AJAX và cập nhật vùng HTML tương ứng
        function filterProductsAjax() {
            let form = $('#productSearchForm');
            let url = form.attr('action');
            let data = form.serialize();

            // Hiển thị hiệu ứng mờ tải dữ liệu
            $('#product-grid-container').addClass('loading-active');

            jQuery.ajax({
                url: url,
                type: 'GET',
                data: data,
                success: function(response) {
                    // Cập nhật lưới sản phẩm
                    let newGrid = $(response).find('#product-grid-container').html();
                    $('#product-grid-container').html(newGrid);

                    // Cập nhật tiêu đề danh mục
                    let newTitle = $(response).find('#category-title-container').html();
                    $('#category-title-container').html(newTitle);

                    // Cập nhật Breadcrumb
                    let newBreadcrumb = $(response).find('#breadcrumb-container').html();
                    $('#breadcrumb-container').html(newBreadcrumb);

                    // Cập nhật Sidebar để phản ánh chính xác lớp hoạt động mà không bị mất chữ
                    let newSidebar = $(response).find('#sidebar-filter-container').html();
                    $('#sidebar-filter-container').html(newSidebar);

                    // Tắt hiệu ứng tải
                    $('#product-grid-container').removeClass('loading-active');

                    // Khởi tạo lại các phân trang dựa trên DOM mới nhận về
                    initPagingFromDOM(response);
                },
                error: function() {
                    $('#product-grid-container').removeClass('loading-active');
                    alert("Không thể tải danh sách sản phẩm. Vui lòng kiểm tra kết nối.");
                }
            });
        }

        // Khởi tạo phân trang từ DOM mới
        function initPagingFromDOM(htmlResponse) {
            let currentPage = parseInt($(htmlResponse).find('#currentPage').val()) || 1;
            let totalItems = parseInt($(htmlResponse).find('#dynamicTotalItems').val()) || 0;
            let sizeOfPage = parseInt($(htmlResponse).find('#dynamicSizeOfPage').val()) || 9;
            
            $("#paging").pagination({
                currentPage: currentPage,
                items: totalItems,
                itemsOnPage: sizeOfPage,
                cssStyle: 'light-theme',
                onPageClick: function(pageNumber) {
                    $('#currentPage').val(pageNumber);
                    filterProductsAjax();
                },
            });
        }

        $(document).ready(parentSetup);

        function parentSetup() {
            // Xử lý sự kiện bấm chuyển danh mục bằng Event Delegation
            $(document).off('click', '.category-item').on('click', '.category-item', function(e) {
                e.stopPropagation();
                $('.category-item').removeClass('active');
                $(this).addClass('active');

                let catId = $(this).data('id');
                $('#selectedCategoryId').val(catId); 
                $('#currentPage').val(1);            
                filterProductsAjax();                 
            });

            // Tự động kích hoạt bộ lọc AJAX khi thay đổi kiểu sắp xếp
            $(document).off('change', '#sortOption').on('change', '#sortOption', function() {
                $('#currentPage').val(1);
                filterProductsAjax();
            });

            // Tự động bỏ chọn các khoảng giá khác khi chọn một khoảng mới (Single Choice)
            $(document).off('change', '.price-filter').on('change', '.price-filter', function() {
                if ($(this).is(':checked')) {
                    $('.price-filter').not(this).prop('checked', false);
                }
                $('#currentPage').val(1);
                filterProductsAjax();
            });

            // Tự động bỏ chọn các kích cỡ khác khi chọn kích cỡ mới (Single Choice)
            $(document).off('change', '.size-filter').on('change', '.size-filter', function() {
                if ($(this).is(':checked')) {
                    $('.size-filter').not(this).prop('checked', false);
                }
                $('#currentPage').val(1);
                filterProductsAjax();
            });

            // Khởi tạo phân trang mặc định ban đầu
            let initialTotalItems = parseInt($('#dynamicTotalItems').val()) || 0;
            let initialSizeOfPage = parseInt($('#dynamicSizeOfPage').val()) || 9;
            let initialCurrentPage = parseInt($('#currentPage').val()) || 1;

            $("#paging").pagination({
                currentPage: initialCurrentPage,
                items: initialTotalItems,
                itemsOnPage: initialSizeOfPage,
                cssStyle: 'light-theme',
                onPageClick: function(pageNumber) {
                    $('#currentPage').val(pageNumber);
                    filterProductsAjax();
                },
            });
        }
    </script>
</body>
</html>