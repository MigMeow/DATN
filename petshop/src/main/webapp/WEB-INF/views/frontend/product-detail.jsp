<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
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
    <meta name="_csrf" content="${_csrf.token}"/>
    <meta name="_csrf_header" content="${_csrf.headerName}"/>
    
    <title>${title}</title>
    <link class="icon" type="image/x-icon" href="${classpath}/frontend/img/favicon.webp">
    <jsp:include page="/WEB-INF/views/frontend/layout/css.jsp"></jsp:include>
    
    <style>
        .single-pro-image .slider-for img {
            border: 1px solid #f1f1f1;
            border-radius: 12px;
            object-fit: cover;
            max-height: 450px;
        }
        .single-pro-image .slider-nav img {
            border: 1px solid #e0e0e0;
            border-radius: 8px;
            margin: 5px;
            cursor: pointer;
            height: 80px;
            object-fit: cover;
        }
        .discount-badge {
            background-color: #ff3838;
            color: #fff;
            padding: 2px 8px;
            border-radius: 4px;
            font-size: 14px;
            font-weight: bold;
            margin-left: 10px;
        }
        .product-list .list-item i {
            color: #ff7a00;
        }
        button:disabled, input:disabled {
            cursor: not-allowed !important;
            opacity: 0.6;
        }
        /* Custom nút chọn Size/Trọng lượng hiện đại */
        .size-btn {
            border: 1px solid #dee2e6;
            background-color: #fff;
            color: #495057;
            padding: 8px 16px;
            border-radius: 8px;
            font-weight: 500;
            transition: all 0.2s ease;
        }
        .size-btn.active {
            border-color: #ffc107;
            background-color: #fffdf5;
            color: #ff9800;
            box-shadow: 0 0 0 0.2rem rgba(255, 193, 7, 0.15);
        }
    </style>
</head>

<body>
    <jsp:include page="/WEB-INF/views/frontend/layout/header.jsp"></jsp:include>

    <section class="section-m1" style="margin-bottom: 0px; padding-top: 20px;">
        <div class="container">
            <div class="row">
                <nav aria-label="breadcrumb">
                    <ol class="breadcrumb bg-transparent p-0">
                        <li class="breadcrumb-item"><a href="${classpath}/index" class="text-decoration-none text-muted">Trang chủ</a></li>
                        <li class="breadcrumb-item"><a href="${classpath}/product" class="text-decoration-none text-muted">Cửa hàng</a></li>
                        <li class="breadcrumb-item">
                            <a href="${classpath}/product?categoryId=${product.category.id}" class="text-decoration-none text-muted">${product.category.name}</a>
                        </li>
                        <li class="breadcrumb-item active text-dark" aria-current="page">${product.name}</li>
                    </ol>
                </nav>
            </div>
        </div>
    </section>

    <section id="prodetails">
        <div class="container">
            <div class="section_product-detail">
                <div class="row mb-4">
                    <!-- Khu vực hình ảnh sản phẩm -->
                    <div class="col-12 col-lg-5 single-pro-image mb-4 mb-lg-0">
                        <div class="slider slider-for mb-2">
                            <c:forEach items="${productImages}" var="productImage">
                                <div>
                                    <img src="${classpath}/FileUploads/${productImage.path}" width="100%" alt="${product.name}">
                                </div>
                            </c:forEach>
                            <c:if test="${empty productImages}">
                                <div>
                                    <img src="${classpath}/FileUploads/${product.avatar}" width="100%" alt="${product.name}">
                                </div>
                            </c:if>
                        </div>
                        
                        <!-- Chỉ hiển thị slider con nếu có nhiều hơn 1 ảnh -->
                        <c:if test="${fn:length(productImages) > 1}">
                            <div class="slider slider-nav">
                                <c:forEach items="${productImages}" var="productImage">
                                    <div class="px-1">
                                        <img src="${classpath}/FileUploads/${productImage.path}" width="100%" alt="${product.name} thumbnail">
                                    </div>
                                </c:forEach>
                            </div>
                        </c:if>
                    </div>

                    <!-- Khu vực thông tin chi tiết -->
                    <div class="col-12 col-lg-7 single-pro-details">
                        <h3 class="product-title font-weight-bold mb-2">${product.name}</h3>
                        
                        <div class="inventory-quantity d-flex align-items-center mb-2">
                            <p class="detail-category mb-0 mr-4">Danh mục: <strong class="text-primary">${product.category.name}</strong></p>
                            <p class="status-quantity mb-0">
                                Tình trạng:
                                <c:choose>
                                    <c:when test="${inventoryQuantity > 0}">
                                        <span class="badge badge-success">Còn hàng</span>
                                        <!-- Cải tiến logic hiển thị số lượng kho trực quan -->
                                        <c:choose>
                                            <c:when test="${inventoryQuantity <= 5}">
                                                <span class="text-danger font-weight-bold ml-2 small">🔥 Chỉ còn ${inventoryQuantity} sản phẩm cuối!</span>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="text-secondary small ml-2">(Còn lại: ${inventoryQuantity} sản phẩm)</span>
                                            </c:otherwise>
                                        </c:choose>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="badge badge-danger">Tạm hết hàng</span>
                                    </c:otherwise>
                                </c:choose>
                            </p>
                        </div>

                        <!-- Đánh giá sao -->
                        <div class="product-rating d-flex align-items-center mb-3">
                            <div class="star mr-2">
                                <c:set var="fullStars" value="${not empty aveRating ? aveRating / 2 : 0}"></c:set>
                                <c:set var="fullStarsInt" value="${fullStars - fullStars % 1}"></c:set>
                                <c:set var="hasHalfStar" value="${fullStars % 1 != 0}"></c:set>
                                <c:forEach var="i" begin="1" end="5">
                                    <c:choose>
                                        <c:when test="${i <= fullStarsInt}">
                                            <i class="fas fa-star text-warning"></i>
                                        </c:when>
                                        <c:when test="${i == fullStarsInt + 1 && hasHalfStar}">
                                            <i class="fas fa-star-half-alt text-warning"></i>
                                        </c:when>
                                        <c:otherwise>
                                            <i class="far fa-star text-muted"></i>
                                        </c:otherwise>
                                    </c:choose>
                                </c:forEach>
                            </div>
                            <div class="rating-number text-muted">
                                (${not empty totalReviewsMap[product.id] ? totalReviewsMap[product.id] : 0} đánh giá)
                            </div>
                        </div>

                        <!-- Khu vực giá cả -->
                        <div class="detail-price mb-3">
                            <c:choose>
                                <c:when test="${product.salePrice > 0}">
                                    <span class="new-price text-danger font-weight-bold h4 mb-0">
                                        <fmt:formatNumber value="${product.salePrice}" pattern="#,##0" />₫
                                    </span>
                                    <del class="old-price text-muted ml-2">
                                        <fmt:formatNumber value="${product.price}" pattern="#,##0" />₫
                                    </del>
                                    <c:set var="calculatedDiscount" value="${((product.price - product.salePrice) * 100) / product.price}"></c:set>
                                    <span class="discount-badge">
                                        -<fmt:formatNumber value="${calculatedDiscount}" pattern="#,##0" />%
                                    </span>
                                </c:when>
                                <c:otherwise>
                                    <span class="default-price text-dark font-weight-bold h4 mb-0">
                                        <fmt:formatNumber value="${product.price}" pattern="#,##0" />₫
                                    </span>
                                </c:otherwise>
                            </c:choose>
                        </div>

                        <!-- CẢI TIẾN: Chọn Quy cách / Trọng lượng động (Tách chuỗi bằng dấu phẩy) -->
                        <c:if test="${not empty product.size}">
                            <div class="product-sizes mb-3 border-top pt-3">
                                <h6 class="font-weight-bold text-dark mb-2">Chọn quy cách / kích thước:</h6>
                                <div class="d-flex flex-wrap gap-2">
                                    <c:forEach items="${fn:split(product.size, ',')}" var="sz" varStatus="loop">
                                        <button type="button" class="btn btn-sm size-btn mr-2 mb-2 ${loop.first ? 'active' : ''}" 
                                                onclick="selectSize(this, '${fn:trim(sz)}')">
                                            ${fn:trim(sz)}
                                        </button>
                                    </c:forEach>
                                </div>
                                <!-- Input ẩn giữ giá trị size được chọn -->
                                <input type="hidden" id="selectedSize" value="${fn:trim(fn:split(product.size, ',')[0])}">
                            </div>
                        </c:if>

                        <c:if test="${not empty product.shortDescription}">
                            <div class="border-top pt-3">
                                <h5>Mô tả ngắn</h5>
                                <p class="text-muted">${product.shortDescription}</p>
                            </div>
                        </c:if>

                        <!-- Các cam kết dịch vụ dành riêng cho thú cưng -->
                        <ul class="product-list list-unstyled mt-3 border-top pt-3">
                            <li class="list-item d-flex align-items-center mb-2">
                                <i class="fa-solid fa-shield-dog mr-2"></i> Cam kết 100% chính hãng và an toàn cho thú cưng
                            </li>
                            <li class="list-item d-flex align-items-center mb-2">
                                <i class="fa-solid fa-truck-fast mr-2"></i> Giao hàng hỏa tốc nội thành trong 2 giờ
                            </li>
                            <li class="list-item d-flex align-items-center">
                                <i class="fa-solid fa-headset mr-2"></i> Bác sĩ thú y hỗ trợ tư vấn sức khỏe trực tuyến 24/7
                            </li>
                        </ul>

                        <!-- Thao tác mua hàng (Đã sửa lỗi gõ số âm, số lượng tối đa của kho) -->
                        <div class="detail-action d-flex flex-wrap align-items-center mt-4">
                            <!-- Input số lượng đã được gán hàm validate và lọc phím bấm xấu -->
                            <input type="number" name="quantity" id="quantity" value="1" min="1" max="${inventoryQuantity}" 
                                   class="form-control mr-2 mb-2 text-center" style="width: 80px; height: 46px;"
                                   onkeypress="return isNumberKey(event)"
                                   oninput="validateQuantityInput(this, ${inventoryQuantity})"
                                   ${inventoryQuantity <= 0 ? 'disabled' : ''}>
                            
                            <button type="button" class="btn btn-outline-warning font-weight-bold px-4 py-2 mr-2 mb-2" 
                                    onclick="addToCart(${product.id}, '${product.name}')"
                                    ${inventoryQuantity <= 0 ? 'disabled' : ''}>
                                Thêm vào giỏ hàng
                            </button>

                            <button type="button" class="btn btn-warning font-weight-bold text-white px-4 py-2 mr-2 mb-2" 
                                    onclick="buyNow(${product.id}, '${product.name}')"
                                    ${inventoryQuantity <= 0 ? 'disabled' : ''}>
                                ${inventoryQuantity > 0 ? 'Mua ngay' : 'Tạm hết hàng'}
                            </button>

                            <button type="button" onclick="addToFavorite(${product.id})" class="btn btn-outline-danger mb-2">
                                <i class="bi bi-suit-heart-fill"></i>
                            </button>
                        </div>
                    </div>
                </div>

                <!-- Tabs bình luận và chi tiết -->
                <div class="detail-tab mt-5">
                    <nav>
                        <div class="nav nav-tabs" id="nav-tab" role="tablist">
                            <a class="nav-item nav-link active font-weight-bold" id="nav-comment-tab" data-toggle="tab" href="#nav-comment" role="tab">Đánh giá (${totalReviews})</a>
                            <a class="nav-item nav-link font-weight-bold" id="nav-detail-info-tab" data-toggle="tab" href="#nav-detail-des" role="tab">Thông tin chi tiết</a>
                        </div>
                    </nav>
                    <div class="tab-content border-left border-right border-bottom p-4 bg-white" id="nav-tabContent">
                        
                        <!-- Tab Đánh giá -->
                        <div class="tab-pane fade show active" id="nav-comment" role="tabpanel">
                            <div class="reviews-container">
                                <c:choose>
                                    <c:when test="${not empty productComments}">
                                        <c:forEach items="${productComments}" var="pr">
                                            <div class="review-single border-bottom pb-3 mb-3">
                                                <div class="d-flex align-items-center mb-2">
                                                    <c:choose>
                                                        <c:when test="${not empty pr.user.avatar}">
                                                            <img src="${classpath}/FileUploads/${pr.user.avatar}" class="review-img rounded-circle" style="width: 40px; height: 40px; object-fit: cover;">
                                                        </c:when>
                                                        <c:otherwise>
                                                            <i class="fas fa-user-circle fa-2x text-secondary"></i>
                                                        </c:otherwise>
                                                    </c:choose>
                                                    <h6 class="review-title ml-2 mb-0 font-weight-bold">${pr.user.name}</h6>
                                                </div>
                                                <div class="review-data pl-5">
                                                    <div class="review-rating mb-1">
                                                        <c:set var="rateStars" value="${pr.productRating / 2}"></c:set>
                                                        <c:forEach var="i" begin="1" end="5">
                                                            <i class="fas fa-star" style="color: ${i <= rateStars ? '#ffb800' : '#ccc'};"></i>
                                                        </c:forEach>
                                                    </div>
                                                    <p class="review-description text-dark mb-1"><c:out value="${pr.comment}"></c:out></p>
                                                    <small class="review-date text-muted"><fmt:formatDate value="${pr.createDate}" pattern="dd/MM/yyyy" /></small>
                                                </div>
                                            </div>
                                        </c:forEach>
                                        <div class="pagination justify-content-center mt-3">
                                            <div id="paging"></div>
                                        </div>
                                    </c:when>
                                    <c:otherwise>
                                        <div class="alert alert-light border text-center">Chưa có đánh giá nào cho sản phẩm này. Hãy là người đầu tiên!</div>
                                    </c:otherwise>
                                </c:choose>
                            </div>

                            <c:if test="${hasPurchased}">
                                <div class="review-form p-4 border rounded mt-4 bg-light">
                                    <h5 class="font-weight-bold">Viết đánh giá của bạn</h5>
                                    <form action="${classpath}/review-save" method="post">
                                        <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                                        
                                        <div class="rate-product mb-3">
                                            <input type="radio" name="rate" value="10" id="star5"><label for="star5" title="5 sao"></label>
                                            <input type="radio" name="rate" value="8" id="star4"><label for="star4" title="4 sao"></label>
                                            <input type="radio" name="rate" value="6" id="star3"><label for="star3" title="3 sao"></label>
                                            <input type="radio" name="rate" value="4" id="star2"><label for="star2" title="2 sao"></label>
                                            <input type="radio" name="rate" value="2" id="star1"><label for="star1" title="1 sao"></label>
                                        </div>
                                        <input type="hidden" name="productId" value="${product.id}">
                                        <textarea id="comment" name="comment" class="form-control mb-3" rows="3" placeholder="Chia sẻ cảm nhận của bạn về sản phẩm..." required></textarea>
                                        <button type="submit" class="btn btn-primary px-4">Gửi đánh giá</button>
                                    </form>
                                </div>
                            </c:if>
                        </div>
                        
                        <!-- Tab Mô tả -->
                        <div class="tab-pane fade" id="nav-detail-des" role="tabpanel">
                            <div class="product-detail-content text-dark">
                                <c:choose>
                                    <c:when test="${not empty product.detailDescription}">
                                        ${product.detailDescription}
                                    </c:when>
                                    <c:otherwise>
                                        <p class="text-muted">Thông tin chi tiết đang được cập nhật...</p>
                                    </c:otherwise>
                                </c:choose>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Sản phẩm tương tự -->
    <section id="product1" class="section-p1 mt-5">
        <div class="container">
            <h3 class="mb-4 font-weight-bold text-center">Sản phẩm tương tự</h3>
            <div class="row autoplay">
                <c:forEach items="${products}" var="p">
                    <div class="col-12 col-sm-6 col-lg-3 mb-4">
                        <div class="pro shadow-sm p-3 border rounded bg-white h-100 d-flex flex-column justify-content-between">
                            <div class="pro-banner position-relative overflow-hidden text-center">
                                <a href="${classpath}/product-detail/${p.id}">
                                    <img src="${classpath}/FileUploads/${p.avatar}" class="img-fluid rounded" alt="${p.name}" style="height: 200px; object-fit: cover;">
                                </a>
                            </div>
                            <div class="des mt-3">
                                <a href="${classpath}/product-detail/${p.id}" class="text-dark font-weight-bold text-decoration-none d-block text-truncate mb-2">${p.name}</a>
                                <div class="pro-price">
                                    <c:choose>
                                        <c:when test="${p.salePrice > 0}">
                                            <span class="new-price text-danger font-weight-bold"><fmt:formatNumber value="${p.salePrice}" pattern="#,##0" />₫</span>
                                            <del class="old-price text-muted small ml-1"><fmt:formatNumber value="${p.price}" pattern="#,##0" />₫</del>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="default-price text-dark font-weight-bold"><fmt:formatNumber value="${p.price}" pattern="#,##0" />₫</span>
                                        </c:otherwise>
                                    </c:choose>
                                </div>
                            </div>
                            <div class="d-flex justify-content-between align-items-center mt-3 pt-2 border-top">
                                <button class="btn btn-sm btn-outline-warning" onclick="addToCart(${p.id}, '${p.name}')">
                                    <i class="fa-solid fa-cart-shopping"></i> Thêm
                                </button>
                                <button class="btn btn-sm text-danger" onclick="addToFavorite(${p.id})">
                                    <i class="bi bi-suit-heart-fill"></i>
                                </button>
                            </div>
                        </div>
                    </div>
                </c:forEach>
            </div>
        </div>
    </section>

    <jsp:include page="/WEB-INF/views/frontend/layout/footer.jsp"></jsp:include>
    <jsp:include page="/WEB-INF/views/frontend/layout/toast.jsp"></jsp:include>
    <jsp:include page="/WEB-INF/views/frontend/layout/js.jsp"></jsp:include>

    <!-- Scripts -->
    <script type="text/javascript">
        // Chặn nhập các phím ký tự không phải số tự nhiên như d, e, +, -, ...
        function isNumberKey(evt) {
            var charCode = (evt.which) ? evt.which : evt.keyCode;
            if (charCode > 31 && (charCode < 48 || charCode > 57)) {
                return false; // Chặn phím
            }
            return true;
        }

        // Tự động kiểm tra và điều chỉnh giá trị nhập của người dùng
        function validateQuantityInput(input, maxStock) {
            let val = parseInt(input.value);
            if (isNaN(val) || val < 1) {
                input.value = 1;
            } else if (val > maxStock) {
                input.value = maxStock;
            }
        }

        // Hàm lựa chọn quy cách bằng JS
        function selectSize(btn, sizeVal) {
            $('.size-btn').removeClass('active');
            $(btn).addClass('active');
            $('#selectedSize').val(sizeVal);
        }

        $(document).ready(function() {
            let token = $("meta[name='_csrf']").attr("content");
            let header = $("meta[name='_csrf_header']").attr("content");
            if (token && header) {
                $(document).ajaxSend(function(e, xhr, options) {
                    xhr.setRequestHeader(header, token);
                });
            }

            // Chỉ khởi động Slick nếu danh sách ảnh có nhiều hơn 1 phần tử
            if ($('.slider-for').children().length > 1 && $('.slider-nav').length) {
                $('.slider-for').slick({
                    slidesToShow: 1,
                    slidesToScroll: 1,
                    arrows: false,
                    fade: true,
                    asNavFor: '.slider-nav'
                });
                $('.slider-nav').slick({
                    slidesToShow: 3,
                    slidesToScroll: 1,
                    asNavFor: '.slider-for',
                    dots: false,
                    centerMode: true,
                    focusOnSelect: true,
                    arrows: false
                });
            } else {
                // Nếu chỉ có 1 ảnh, tắt cơ chế slick để tránh lỗi giao diện
                $('.slider-for').show();
            }
        });

        function addToCart(_productId, _productName) {
            // Ép kiểu số nguyên để đảm bảo không bị lỗi dữ liệu truyền đi
            let _quantity = parseInt(jQuery("#quantity").val()) || 1;
            let _size = jQuery("#selectedSize").val() || ""; // Lấy size được chọn thực tế
            
            let data = {
                productId: _productId,
                quantity: _quantity,
                productName: _productName,
                size: _size 
            };

            jQuery.ajax({
                url: "/add-to-cart",
                type: "POST",
                contentType: "application/json",
                data: JSON.stringify(data),
                dataType: "json",
                success: function(jsonResult) {
                    if (jsonResult.errorMessage) {
                        $('.toast-body-error').html(jsonResult.errorMessage);
                        $('.toast-error').toast('show');
                    } else {
                        $('.toast-body-success').html(jsonResult.message);
                        $('.toast-success').toast('show');
                        $("#totalCartProductsId").html(jsonResult.totalCartProducts);
                    }
                },
                error: function(jqXhr) {
                    let response = JSON.parse(jqXhr.responseText);
                    $('.toast-body-error').html(response.errorMessage || "Lỗi hệ thống");
                    $('.toast-error').toast('show');
                }
            });
        }

        function buyNow(_productId, _productName) {
            // Ép kiểu số nguyên để đảm bảo không bị lỗi dữ liệu truyền đi
            let _quantity = parseInt(jQuery("#quantity").val()) || 1;
            let _size = jQuery("#selectedSize").val() || ""; // Lấy size được chọn thực tế
            
            let data = {
                productId: _productId,
                quantity: _quantity,
                productName: _productName,
                size: _size 
            };

            jQuery.ajax({
                url: "/add-to-cart",
                type: "POST",
                contentType: "application/json",
                data: JSON.stringify(data),
                dataType: "json",
                success: function(jsonResult) {
                    if (jsonResult.errorMessage) {
                        $('.toast-body-error').html(jsonResult.errorMessage);
                        $('.toast-error').toast('show');
                    } else {
                        window.location.href = "${classpath}/cart-view"; 
                    }
                },
                error: function(jqXhr) {
                    let response = JSON.parse(jqXhr.responseText);
                    $('.toast-body-error').html(response.errorMessage || "Lỗi hệ thống");
                    $('.toast-error').toast('show');
                }
            });
        }

        function addToFavorite(_productId) {
            jQuery.ajax({
                url: "/add-to-favorite/" + _productId,
                type: "POST",
                contentType: "application/json",
                dataType: "json",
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

        $(document).ready(function() {
            // Thêm các kiểm tra an toàn tránh lỗi biên dịch JS khi biến null hoặc rỗng
            var totalItems = ${not empty commentSearch.totalItems ? commentSearch.totalItems : 0};
            if ($("#paging").length && totalItems > 0) {
                $("#paging").pagination({
                    currentPage: ${not empty commentSearch.currentPage ? commentSearch.currentPage : 1},
                    items: totalItems,
                    itemsOnPage: ${not empty commentSearch.sizeOfPage ? commentSearch.sizeOfPage : 5},
                    cssStyle: 'light-theme',
                    onPageClick: function(pageNumber, event) {
                        event.preventDefault();
                        window.location.href = "${paginationUrl}" + pageNumber;
                    }
                });
            }
        });
    </script>
</body>
</html>