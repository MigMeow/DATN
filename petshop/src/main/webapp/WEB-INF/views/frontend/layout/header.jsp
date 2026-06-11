<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!-- directive của JSTL -->
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<style>
    /* ==================== ĐỊNH NGHĨA BIẾN THƯƠNG HIỆU PETSHOP ==================== */
    :root {
        --petshop-primary: #f7a000;
        --petshop-primary-hover: #d88b00;
        --petshop-dark: #1e1e1e;
        --petshop-light: #ffffff;
        --petshop-gray: #666666;
        --petshop-border: #f1f1f1;
        --petshop-shadow: 0 4px 20px rgba(0, 0, 0, 0.05);
        --petshop-shadow-hover: 0 8px 30px rgba(247, 160, 0, 0.15);
        --petshop-transition: all 0.25s cubic-bezier(0.25, 0.8, 0.25, 1);
    }

    /* STICKY HEADER & HIGHLIGHT LOGO */
    .site-header {
        position: fixed;
        top: 0;
        left: 0;
        width: 100%;
        background: var(--petshop-light);
        z-index: 1000;
        transition: var(--petshop-transition);
        box-shadow: 0 2px 15px rgba(0, 0, 0, 0.03);
        padding: 15px 0;
    }
    
    /* Trạng thái co nhỏ lại khi cuộn trang */
    .site-header.sticky-active {
        padding: 8px 0;
        background: rgba(255, 255, 255, 0.95);
        backdrop-filter: blur(12px);
        box-shadow: 0 4px 25px rgba(0, 0, 0, 0.08);
        border-bottom: 1px solid rgba(0, 0, 0, 0.03);
    }

    .logo-wrapper {
        display: inline-flex;
        align-items: center;
        text-decoration: none !important;
        transition: var(--petshop-transition);
    }
    .logo-wrapper:hover {
        transform: translateY(-1px);
    }
    .logo-icon-pet {
        font-size: 30px;
        color: var(--petshop-primary);
        margin-right: 8px;
        animation: pawPulse 2s infinite ease-in-out;
    }
    .logo-text-pet {
        font-size: 24px;
        font-weight: 850;
        color: var(--petshop-dark);
        letter-spacing: 0.5px;
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    }
    .logo-highlight-pet {
        color: var(--petshop-primary);
    }

    @keyframes pawPulse {
        0%, 100% { transform: rotate(0deg); }
        50% { transform: rotate(10deg); }
    }

    /* ĐƯỜNG LINK MENU PHONG CÁCH VIÊN THUỐC (PILL CAPSULE) - CHỐNG XUỐNG DÒNG & TRIỆT TIÊU GẠCH CHÂN */
    #navbar {
        display: flex;
        align-items: center;
        margin: 0;
        padding: 0;
        gap: 6px; 
        flex-wrap: nowrap !important; /* Ngăn chặn hoàn toàn các khối menu rớt dòng */
    }
    #navbar li {
        list-style: none;
        position: relative;
        white-space: nowrap !important; /* Đảm bảo li không tự xuống dòng */
    }
    
    /* Cấu hình thẻ a: Bo tròn, đệm lót chữ và khóa hiển thị trên 1 dòng */
    #navbar li > a {
        display: inline-block !important;
        padding: 8px 14px !important; /* Điều chỉnh nhẹ padding để tối ưu không gian hiển thị */
        color: var(--petshop-dark);
        font-weight: 600;
        font-size: 15px;
        text-decoration: none !important;
        border-radius: 20px; 
        transition: var(--petshop-transition);
        white-space: nowrap !important; /* Bắt buộc text chỉ nằm trên 1 dòng duy nhất */
    }
    
    /* Hiệu ứng chuyển màu chữ và nền viên thuốc */
    #navbar li > a:hover,
    #navbar li > a.active {
        color: var(--petshop-primary) !important;
        background-color: #fff5e1 !important; /* Nền cam sữa nhẹ nhàng */
    }

    /* GHI ĐÈ TRONG SUỐT / VÔ HIỆU HÓA TOÀN BỘ ĐƯỜNG GẠCH DƯỚI TỪ FILE CSS NGOÀI */
    #navbar li, 
    #navbar li > a, 
    #navbar li > a.active,
    #navbar li > a:hover {
        border-bottom: none !important;
        border-bottom-width: 0 !important;
        text-decoration: none !important;
    }

    /* Triệt tiêu hoàn toàn các phần tử giả tạo gạch chân từ file CSS gốc của template */
    #navbar li > a::after,
    #navbar li > a::before,
    #navbar li > a.active::after,
    #navbar li > a.active::before,
    #navbar li.active::after,
    #navbar li.active::before {
        display: none !important;
        content: none !important;
        background: none !important;
        height: 0 !important;
        width: 0 !important;
        border: none !important;
    }

    /* MENU ĐA CẤP 3 LỚP ĐƯỢC CHUẨN HÓA */
    #navbar ul.sub_navbar {
        position: absolute;
        background: var(--petshop-light);
        box-shadow: var(--petshop-shadow);
        list-style: none;
        padding: 10px 0;
        margin: 0;
        min-width: 230px;
        border-radius: 8px;
        border: 1px solid var(--petshop-border);
        display: none;
        top: 100%;
        left: 0;
        z-index: 999;
    }
    #navbar li.parent:hover ul.sub_navbar {
        display: block;
        animation: slideUpFade 0.25s ease;
    }
    #navbar ul.sub_navbar li a {
        display: flex;
        justify-content: space-between;
        align-items: center;
        padding: 11px 20px;
        color: var(--petshop-dark);
        font-size: 14px;
        font-weight: 500;
        transition: var(--petshop-transition);
        background-color: transparent !important; /* Hủy bỏ nền viên thuốc ở menu con */
        border-radius: 0;
        white-space: nowrap !important;
    }
    #navbar ul.sub_navbar li a:hover {
        background-color: #fff9e6 !important;
        color: var(--petshop-primary) !important;
        padding-left: 24px;
    }
    #navbar ul.sub_navbar li .child_navbar {
        position: absolute;
        left: 100%;
        top: 0;
        background: var(--petshop-light);
        box-shadow: var(--petshop-shadow);
        list-style: none;
        padding: 10px 0;
        margin: 0;
        min-width: 200px;
        display: none;
        border-radius: 8px;
        border: 1px solid var(--petshop-border);
        z-index: 1000;
    }
    #navbar ul.sub_navbar li:hover > .child_navbar {
        display: block;
        animation: slideUpFade 0.25s ease;
    }
    .menu-arrow {
        font-size: 9px;
        color: var(--petshop-gray);
    }

    /* ==================== CSS KHUNG TÌM KIẾM THẢ XUỐNG ==================== */
    #searchToggle {
        position: relative;
        display: inline-block;
    }

    #searchToggle .search-form-box {
        display: none; /* Mặc định ẩn */
        position: absolute;
        right: -10px;
        top: 35px; /* Đưa sát lên gần icon */
        background: var(--petshop-light);
        border: 1px solid var(--petshop-border);
        padding: 10px;
        border-radius: 12px;
        box-shadow: 0 10px 30px rgba(0, 0, 0, 0.12);
        z-index: 1001;
        width: 320px;
        gap: 8px;
    }

    /* CẦU NỐI TÀNG HÌNH: Giữ vững Hover liên tục không bị mất dấu */
    #searchToggle .search-form-box::before {
        content: '';
        position: absolute;
        top: -20px;
        left: 0;
        width: 100%;
        height: 20px;
        background: transparent;
    }

    /* Thiết kế mũi tên chỉ ngược lên icon kính lúp */
    #searchToggle .search-form-box::after {
        content: '';
        position: absolute;
        top: -8px;
        right: 20px;
        width: 15px;
        height: 15px;
        background: var(--petshop-light);
        transform: rotate(45deg);
        border-left: 1px solid var(--petshop-border);
        border-top: 1px solid var(--petshop-border);
        z-index: -1;
    }

    /* Kích hoạt hiển thị */
    #searchToggle .search-form-box.show {
        display: flex !important;
        animation: slideDownMenu 0.2s ease-out;
    }

    /* Thiết kế ô Input và Button bên trong */
    #searchToggle .search-form-box input {
        flex: 1;
        border-radius: 8px;
        font-size: 14px;
        border: 1px solid #dcdcdc;
        padding: 8px 14px;
        outline: none;
        transition: border-color 0.2s;
        height: 38px;
    }

    #searchToggle .search-form-box input:focus {
        border-color: var(--petshop-primary);
    }

    #searchToggle .search-form-box button {
        background-color: var(--petshop-primary);
        border: none;
        border-radius: 8px;
        padding: 0 15px;
        height: 38px;
        cursor: pointer;
        display: flex;
        align-items: center;
        justify-content: center;
        transition: background-color 0.2s;
    }

    #searchToggle .search-form-box button:hover {
        background-color: var(--petshop-primary-hover);
    }

    /* VÙNG CHỨA KẾT QUẢ GỢI Ý TÌM KIẾM NHANH */
    .search-suggestions {
        position: absolute;
        top: 100%;
        left: 0;
        width: 100%;
        background: var(--petshop-light);
        border-radius: 8px;
        box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
        border: 1px solid var(--petshop-border);
        margin-top: 10px;
        max-height: 330px;
        overflow-y: auto;
        display: none;
        z-index: 2000;
    }
    .suggestion-item {
        display: flex;
        align-items: center;
        padding: 10px 14px;
        border-bottom: 1px solid #f9f9f9;
        text-decoration: none !important;
        color: var(--petshop-dark);
        transition: background-color 0.15s ease;
    }
    .suggestion-item:hover {
        background-color: #fff9e6;
    }
    .suggestion-item:last-child {
        border-bottom: none;
    }
    .suggestion-img {
        width: 48px;
        height: 48px;
        object-fit: cover;
        border-radius: 8px;
        margin-right: 12px;
        border: 1px solid var(--petshop-border);
    }
    .suggestion-info {
        display: flex;
        flex-direction: column;
        flex: 1;
    }
    .suggestion-name {
        font-size: 13.5px;
        font-weight: 600;
        color: var(--petshop-dark);
        margin-bottom: 2px;
        line-height: 1.3;
    }
    .suggestion-price {
        font-size: 12.5px;
    }

    /* BADGE SỐ LƯỢNG CART & WISHLIST */
    .header__bottom-num {
        background-color: var(--petshop-primary);
        color: white;
        border-radius: 50%;
        padding: 2px 6px;
        font-size: 11px;
        font-weight: bold;
        position: absolute;
        top: -8px;
        right: -8px;
    }
    .lg-bag {
        position: relative;
    }

    /* Animations */
    @keyframes slideUpFade {
        from {
            opacity: 0;
            transform: translateY(10px);
        }
        to {
            opacity: 1;
            transform: translateY(0);
        }
    }

    @keyframes slideDownMenu {
        from {
            opacity: 0;
            transform: translateY(-5px);
        }
        to {
            opacity: 1;
            transform: translateY(0);
        }
    }
</style>

<header id="header" class="site-header">
    <div class="container">
        <div class="row align-items-center">
            
            <!-- LOGO THƯƠNG HIỆU -->
            <div class="col-3 col-lg-3">
                <a href="${classpath}/index" class="logo-wrapper">
                    <i class="fa-solid fa-paw logo-icon-pet"></i>
                    <span class="logo-text-pet">Pet<span class="logo-highlight-pet">Shop</span></span>
                </a>
            </div>
            
            <!-- THANH ĐIỀU HƯỚNG CHÍNH -->
            <div class="col-6 col-lg-6">
                <nav>
                    <ul id="navbar">
                        <li><a href="${classpath}/index">Trang chủ</a></li>
                        
                        <!-- MENU SẢN PHẨM 3 LỚP CAO CẤP -->
                        <li class="parent toggle">
                            <a href="${classpath}/product" id="products-link">Sản phẩm</a>
                            <ul class="sub_navbar" id="products-menu">
                                <c:forEach items="${categories}" var="category">
                                    <c:if test="${empty category.parent && category.status == 'ACTIVE'}">
                                        <li>
                                            <a href="${classpath}/product?categoryId=${category.id}">
                                                <c:out value="${category.name}" />
                                                <c:if test="${not empty category.childCategories}">
                                                    <i class="fa-solid fa-chevron-right menu-arrow"></i>
                                                </c:if>
                                            </a>
                                            
                                            <!-- Danh mục con (Lớp 3) -->
                                            <c:if test="${not empty category.childCategories}">
                                                <ul class="child_navbar">
                                                    <c:forEach items="${category.childCategories}" var="subCategory">
                                                        <c:if test="${subCategory.status == 'ACTIVE'}">
                                                            <li>
                                                                <a href="${classpath}/product?categoryId=${subCategory.id}">
                                                                    <c:out value="${subCategory.name}" />
                                                                </a>
                                                            </li>
                                                        </c:if>
                                                    </c:forEach>
                                                </ul>
                                            </c:if>
                                        </li>
                                    </c:if>
                                </c:forEach>
                            </ul>
                        </li>
                        
                        <li><a href="${classpath}/news">Tin tức</a></li>
                        <li><a href="${classpath}/about">Về chúng tôi</a></li>
                        <li><a href="${classpath}/contact">Liên hệ</a></li>    
                        <a href="#" id="close" style="cursor: pointer !important;">
                            <i class="fa-solid fa-xmark"></i>
                        </a>    
                    </ul>
                </nav>
            </div>
            
            <!-- ĐĂNG NHẬP, GIỎ HÀNG, YÊU THÍCH, TÌM KIẾM -->
            <div class="col-3 col-lg-3 d-flex flex-row-reverse">
                <div id="mobile">
                    
                    <!-- BỘ TÌM KIẾM THÔNG MINH (CHẠY HOÀN TOÀN BẰNG JAVASCRIPT THUẦN) -->
                    <div class="lg-bag" id="searchToggle">
                        <a href="#" id="searchIconTrigger"> 
                            <i class="fa-solid fa-magnifying-glass"></i>
                        </a>
                        <form action="${classpath}/product" method="GET" class="position-absolute search-form-box">
                            <input type="text" class="form-control" id="keyword" name="keyword" 
                                   value="${not empty param.keyword ? param.keyword : (not empty productSearch.keyword ? productSearch.keyword : '')}" 
                                   placeholder="Tìm kiếm sản phẩm, thức ăn..." autocomplete="off" required />
                            <button type="submit" id="btnSearch">
                                <i class="fa-solid fa-magnifying-glass" style="color: #ffffff; font-size: 15px;"></i>
                            </button>
                            
                            <!-- Hộp gợi ý kết quả thời gian thực -->
                            <div id="search-suggestions" class="search-suggestions"></div>
                        </form>
                    </div>
                    
                    <!-- ĐĂNG NHẬP / THÀNH VIÊN -->
                    <div class="dropdown show">
                        <a href="#" role="button" id="dropdownMenuLink" data-toggle="dropdown" aria-haspopup="true" aria-expanded="false">
                            <i class="fa-regular fa-user"></i>
                        </a>
                        <c:choose>
                            <c:when test="${isLogined}">
                                <div class="dropdown-menu dropdown-menu-right" aria-labelledby="dropdownMenuLink" style="border-radius: 8px;">
                                    <span class="dropdown-item font-weight-bold text-dark">Xin chào, ${loginedUser.name}</span>
                                    <div class="dropdown-divider"></div>
                                    <a class="dropdown-item" href="${classpath}/profile">
                                        <i class="bi bi-person-circle mr-1"></i> Cá nhân
                                    </a>
                                    <a class="dropdown-item" href="${classpath}/changepassword">
                                        <i class="fas fa-key mr-1"></i> Đổi mật khẩu    
                                    </a>
                                    <a class="dropdown-item" href="${classpath}/manageorders">
                                        <i class="bi bi-bag-fill mr-1"></i> Đơn hàng    
                                    </a>
                                    <div class="dropdown-divider"></div>
                                    <a class="dropdown-item text-danger" href="${classpath}/logout">
                                        <i class="fa-solid fa-arrow-right-from-bracket mr-1"></i> Đăng xuất    
                                    </a>
                                </div>
                            </c:when>
                            <c:otherwise>
                                <div class="dropdown-menu dropdown-menu-right" aria-labelledby="dropdownMenuLink" style="border-radius: 8px;">
                                    <a class="dropdown-item" href="${classpath}/login"> 
                                        <i class="bi bi-person-circle mr-1"></i> Đăng nhập
                                    </a>
                                    <div class="dropdown-divider"></div>
                                    <a class="dropdown-item" href="${classpath}/signup"> 
                                        <i class="bi bi-box-arrow-in-right mr-1"></i> Đăng ký
                                    </a>
                                </div>
                            </c:otherwise>
                        </c:choose>
                    </div>
                    
                    <!-- DANH SÁCH YÊU THÍCH -->
                    <div class="lg-bag">
                        <a href="${classpath}/favorite"> <i class="fa-regular fa-heart"></i> 
                            <span class="header__bottom-num" id="totalFavoriteProductsId">${totalFavoriteProducts}</span>
                        </a>
                    </div>
                    
                    <!-- GIỎ HÀNG -->
                    <div class="lg-bag">
                        <a href="${classpath}/cart-view"> <i class="bi bi-bag-check"></i>
                            <span class="header__bottom-num" id="totalCartProductsId">${totalCartProducts}</span>
                        </a>                    
                    </div>
                    
                    <div class="menubar" style="cursor: pointer;">
                        <i id="bar" class="fas fa-outdent"></i>
                    </div>
                </div>
            </div>
        </div>
    </div>
</header>

<!-- SỬ DỤNG JAVASCRIPT THUẦN (VANILLA JS) ĐỂ ĐẢM BẢO HOẠT ĐỘNG HOÀN TOÀN ĐỘC LẬP -->
<script type="text/javascript">
    document.addEventListener("DOMContentLoaded", function() {
        
        // Đường dẫn dùng trong script
        var contextPath = "${classpath}";
        
        // Bộ nhớ đệm phía client để tránh gọi API trùng lặp
        var searchCache = {};

        // Hàm helper mã hóa HTML để phòng chống tấn công XSS
        function escapeHTML(str) {
            if (!str) return '';
            return str.replace(/[&<>'"]/g, function(tag) {
                var chars = { '&': '&amp;', '<': '&lt;', '>': '&gt;', "'": '&#39;', '"': '&quot;' };
                return chars[tag] || tag;
            });
        }

        // 1. STICKY HEADER
        window.addEventListener('scroll', function() {
            var header = document.getElementById('header');
            if (header) {
                if (window.scrollY > 40) {
                    header.classList.add('sticky-active');
                } else {
                    header.classList.remove('sticky-active');
                }
            }
        });

        // 2. TOGGLE SEARCH BOX (Xử lý Đóng/Mở ô nhập liệu bằng Vanilla JS)
        var searchIconTrigger = document.getElementById('searchIconTrigger');
        var searchFormBox = document.querySelector('#searchToggle .search-form-box');
        var keywordInput = document.getElementById('keyword');
        var suggestionsContainer = document.getElementById('search-suggestions');

        if (searchIconTrigger && searchFormBox) {
            searchIconTrigger.addEventListener('click', function(e) {
                e.preventDefault();
                e.stopPropagation();
                searchFormBox.classList.toggle('show');
                if (searchFormBox.classList.contains('show') && keywordInput) {
                    keywordInput.focus();
                }
            });
        }

        // Tự động đóng khung tìm kiếm và danh sách gợi ý khi click ra ngoài
        document.addEventListener('click', function(e) {
            if (searchFormBox && !e.target.closest('#searchToggle')) {
                searchFormBox.classList.remove('show');
                if (suggestionsContainer) {
                    suggestionsContainer.style.display = 'none';
                }
            }
        });

        // Đóng nhanh khi nhấn nút ESC
        document.addEventListener('keydown', function(e) {
            if (e.key === 'Escape') {
                if (suggestionsContainer) {
                    suggestionsContainer.style.display = 'none';
                }
                if (searchFormBox) {
                    searchFormBox.classList.remove('show');
                }
            }
        });

        // Ngăn sự kiện đóng khi thao tác bên trong khung tìm kiếm
        if (searchFormBox) {
            searchFormBox.addEventListener('click', function(e) {
                e.stopPropagation();
            });
        }

        // 3. ĐỒNG BỘ ĐƯỜNG DẪN ACTIVE MENU CHÍNH CHUẨN XÁC - KHÔNG BỊ TRÙNG LẶP ACTIVE
        var currentURL = window.location.pathname;
        
        // Chuẩn hóa đường dẫn (bỏ ký tự "/" ở cuối nếu có)
        if (currentURL.endsWith('/') && currentURL.length > 1) {
            currentURL = currentURL.slice(0, -1);
        }

        // Chỉ nhắm vào các thẻ <a> trực tiếp thuộc menu chính, loại bỏ các nút phụ khác
        var menuItems = document.querySelectorAll("#navbar > li > a");
        menuItems.forEach(function(item) {
            item.classList.remove("active"); // Xóa bỏ class active mặc định trước
            
            try {
                var itemPath = new URL(item.href).pathname;
                if (itemPath.endsWith('/') && itemPath.length > 1) {
                    itemPath = itemPath.slice(0, -1);
                }
                
                // So khớp đường dẫn tuyệt đối
                if (currentURL === itemPath) {
                    item.classList.add("active");
                } 
                // Xử lý fallback cho Trang chủ khi URL là "/" hoặc "/index"
                else if ((currentURL === "" || currentURL === "/" || currentURL === "/index") && (itemPath === "/" || itemPath === "/index")) {
                    item.classList.add("active");
                }
            } catch (e) {
                // Bỏ qua nếu URL không hợp lệ
            }
        });

        // Định dạng tiền VND
        function formatVND(value) {
            return new Intl.NumberFormat('vi-VN', { style: 'currency', currency: 'VND' }).format(value);
        }

        // Hàm vẽ giao diện kết quả gợi ý tìm kiếm
        function renderSuggestions(products) {
            if (!suggestionsContainer) return;
            
            suggestionsContainer.innerHTML = '';
            if (products && products.length > 0) {
                products.forEach(function(product) {
                    var priceHtml = '';
                    if (product.salePrice > 0) {
                        priceHtml = '<span class="text-danger font-weight-bold" style="font-size:12.5px;">' + formatVND(product.salePrice) + '</span>' +
                                    '<del class="text-muted" style="font-size: 11px; margin-left: 5px;">' + formatVND(product.price) + '</del>';
                    } else {
                        priceHtml = '<span class="text-dark font-weight-bold" style="font-size:12.5px;">' + formatVND(product.price) + '</span>';
                    }

                    // Sử dụng escapeHTML để lọc dữ liệu hiển thị, bảo mật tuyệt đối cho đồ án
                    var safeName = escapeHTML(product.name);

                    var itemHtml = 
                        '<a href="' + contextPath + '/product-detail/' + product.id + '" class="suggestion-item">' +
                            '<img src="' + contextPath + '/FileUploads/' + product.avatar + '" class="suggestion-img" alt="' + safeName + '" />' +
                            '<div class="suggestion-info">' +
                                '<span class="suggestion-name">' + safeName + '</span>' +
                                '<div class="suggestion-price">' + priceHtml + '</div>' +
                            '</div>' +
                        '</a>';
                        
                    suggestionsContainer.insertAdjacentHTML('beforeend', itemHtml);
                });
                suggestionsContainer.style.display = 'block';
            } else {
                suggestionsContainer.innerHTML = '<div class="p-3 text-muted text-center" style="font-size:13px;">Không tìm thấy sản phẩm</div>';
                suggestionsContainer.style.display = 'block';
            }
        }

        // 4. AJAX AUTOCOMPLETE SEARCH SUGGESTIONS (Sử dụng API fetch gốc kết hợp Cache)
        var searchTimeout = null;

        if (keywordInput && suggestionsContainer) {
            keywordInput.addEventListener('input', function() {
                clearTimeout(searchTimeout);
                var keyword = this.value.trim().toLowerCase();

                if (keyword.length < 2) {
                    suggestionsContainer.style.display = 'none';
                    suggestionsContainer.innerHTML = '';
                    return;
                }

                // Kiểm tra nếu đã có kết quả trong cache thì dùng luôn, không gọi API nữa
                if (searchCache[keyword]) {
                    renderSuggestions(searchCache[keyword]);
                    return;
                }

                // Trì hoãn 300ms (Debounce) tối ưu hiệu năng
                searchTimeout = setTimeout(function() {
                    var apiUrl = contextPath + '/api/products/search-suggestions?keyword=' + encodeURIComponent(keyword);
                    
                    fetch(apiUrl)
                        .then(function(response) {
                            if (!response.ok) {
                                throw new Error("Network response was not ok");
                            }
                            return response.json();
                        })
                        .then(function(products) {
                            // Lưu kết quả vào Cache
                            searchCache[keyword] = products;
                            renderSuggestions(products);
                        })
                        .catch(function() {
                            suggestionsContainer.style.display = 'none';
                        });
                }, 300);
            });
        }
    });
</script>