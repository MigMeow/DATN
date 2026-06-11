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
    <title><c:out value="${title}" default="Tin tức - Petshop" /></title>
    <link rel="icon" type="image/x-icon" href="${classpath}/frontend/img/favicon.webp">
    <!-- Css -->
    <jsp:include page="/WEB-INF/views/frontend/layout/css.jsp"></jsp:include>

    <!-- CSS Thiết Kế Thẻ Tin Tức Mới -->
    <style>
        .news-grid {
            padding: 50px 0;
        }
        
        /* Cấu trúc thẻ tin tức kiểu Card hiện đại */
        .news-card {
            background: #fff;
            border-radius: 12px;
            overflow: hidden;
            border: 1px solid #eaeaea;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.03);
            margin-bottom: 30px;
            transition: all 0.3s ease;
            height: calc(100% - 30px); /* Đảm bảo các cột cao bằng nhau */
            display: flex;
            flex-direction: column;
        }
        .news-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 8px 24px rgba(0, 0, 0, 0.08);
        }

        /* Khung chứa ảnh - Cố định tỉ lệ 16:10 */
        .news-card-img {
            width: 100%;
            aspect-ratio: 16 / 10;
            overflow: hidden;
            position: relative;
            background: #f5f5f5;
        }
        .news-card-img img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            transition: transform 0.5s ease;
        }
        .news-card:hover .news-card-img img {
            transform: scale(1.05);
        }

        /* Nhãn hiển thị ngày tháng đè lên góc ảnh */
        .news-card-date {
            position: absolute;
            bottom: 12px;
            left: 12px;
            background: rgba(255, 142, 43, 0.95); /* Màu cam Petshop */
            color: #fff;
            padding: 4px 10px;
            font-size: 11px;
            font-weight: 700;
            border-radius: 4px;
            letter-spacing: 0.5px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.15);
        }

        /* Phần thông tin văn bản */
        .news-card-body {
            padding: 20px;
            display: flex;
            flex-direction: column;
            flex-grow: 1; /* Đẩy phần nút bấm xuống sát đáy card */
        }
        .news-card-title {
            font-size: 17px;
            font-weight: 700;
            line-height: 1.4;
            margin-bottom: 10px;
        }
        .news-card-title a {
            color: #222;
            text-decoration: none;
            transition: color 0.2s;
            display: -webkit-box;
            -webkit-line-clamp: 2;
            -webkit-box-orient: vertical;
            overflow: hidden;
        }
        .news-card-title a:hover {
            color: #ff8e2b;
        }

        .news-card-desc {
            font-size: 14px;
            color: #666;
            line-height: 1.6;
            margin-bottom: 20px;
            display: -webkit-box;
            -webkit-line-clamp: 3;
            -webkit-box-orient: vertical;
            overflow: hidden;
            text-align: justify;
        }

        /* Nút xem thêm tinh tế */
        .news-card-link {
            font-size: 14px;
            font-weight: 700;
            color: #ff8e2b;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            gap: 6px;
            margin-top: auto; /* Tự động neo sát đáy thẻ card */
            transition: gap 0.2s;
        }
        .news-card-link:hover {
            color: #e07316;
            gap: 10px;
            text-decoration: none;
        }
    </style>
</head>

<body>
    <!-- Header -->
    <jsp:include page="/WEB-INF/views/frontend/layout/header.jsp"></jsp:include>

    <section id="page-header" class="news-header">
        <div class="container">
            <h2>Tin tức</h2>
        </div>
    </section>

    <section class="section-m1" style="margin-bottom: 0px !important; padding: 20px 0 0 0;">
        <div class="container">
            <div class="row">
                <nav aria-label="breadcrumb">
                    <ol class="breadcrumb" style="background: none; padding: 0;">
                        <li class="breadcrumb-item"><a href="${classpath}/index">Trang chủ</a></li>
                        <li class="breadcrumb-item active" aria-current="page">Tin tức</li>
                    </ol>
                </nav>
            </div>
        </div>
    </section>

    <!-- KHU VỰC DANH SÁCH BÀI VIẾT -->
    <section class="news-grid">
        <form id="news" action="${classpath}/news" method="get">
            <!-- Lưu vết trang hiện tại để phân trang -->
            <input type="hidden" id="currentPage" name="currentPage" value="${not empty newsSearch.currentPage ? newsSearch.currentPage : 1}">
            
            <div class="container">
                <div class="row">
                    <c:choose>
                        <c:when test="${empty news}">
                            <div class="col-12">
                                <div class="alert alert-warning text-center">
                                    Hiện chưa có bài viết tin tức nào được đăng tải.
                                </div>
                            </div>
                        </c:when>
                        <c:otherwise>
                            <c:forEach items="${news}" var="item" varStatus="loop">
                                <div class="col-12 col-md-6 col-lg-4 d-flex align-items-stretch">
                                    <div class="news-card">
                                        <!-- Khung ảnh cố định tỷ lệ -->
                                        <div class="news-card-img">
                                            <a href="${classpath}/news-detail/${item.id}" title="<c:out value="${item.title}"/>">
                                                <img src="${classpath}/FileUploads/${item.avatar}" alt="<c:out value="${item.title}"/>">
                                            </a>
                                            <!-- Ngày đăng đè trên ảnh -->
                                            <div class="news-card-date">
                                                <i class="fa-regular fa-calendar-days"></i>
                                                <fmt:formatDate value="${item.createDate}" pattern="dd/MM/yyyy" />
                                            </div>
                                        </div>

                                        <!-- Phần nội dung thẻ -->
                                        <div class="news-card-body">
                                            <h3 class="news-card-title">
                                                <a href="${classpath}/news-detail/${item.id}" title="<c:out value="${item.title}"/>">
                                                    <c:out value="${item.title}" />
                                                </a>
                                            </h3>
                                            <p class="news-card-desc">
                                                <c:out value="${item.summary}" />
                                            </p>
                                            <a class="news-card-link" href="${classpath}/news-detail/${item.id}" title="Xem thêm">
                                                Xem thêm <i class="bi bi-arrow-right"></i>
                                            </a>
                                        </div>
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
        </form>
    </section>

    <!-- Newsletter -->
    <section id="newsletter" class="section-p1 section-m1">
        <div class="container">
            <div class="row align-items-center">
                <div class="col-md-6">
                    <div class="newstext">
                        <h4>Đăng ký để nhận Bản Tin</h4>
                        <p style="margin: 0;">
                            Nhận thông tin cập nhật qua Email về cửa hàng mới nhất của chúng tôi và <span>ưu đãi đặc biệt.</span>
                        </p>
                    </div>
                </div>
                <div class="col-md-6">
                    <div class="form d-flex">
                        <input type="email" class="form-control" placeholder="Địa chỉ email của bạn" style="border-radius: 8px 0 0 8px; border: none; height: 45px;">
                        <button class="btn btn-dark" style="border-radius: 0 8px 8px 0; height: 45px; background-color: #ff8e2b; border: none;">Đăng ký</button>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Footer -->
    <jsp:include page="/WEB-INF/views/frontend/layout/footer.jsp"></jsp:include>
    <!-- Js -->
    <jsp:include page="/WEB-INF/views/frontend/layout/js.jsp"></jsp:include>
    
    <!-- Cấu hình phân trang an toàn -->
    <script type="text/javascript">
        $(document).ready(function() {
            // Đọc các giá trị phân trang an toàn, chống crash trang khi thiếu dữ liệu
            let currentPageValue = parseInt('${not empty newsSearch.currentPage ? newsSearch.currentPage : 1}');
            let totalItemsValue = parseInt('${not empty newsSearch.totalItems ? newsSearch.totalItems : 0}');
            let sizeOfPageValue = parseInt('${not empty newsSearch.sizeOfPage ? newsSearch.sizeOfPage : 6}');

            if (totalItemsValue > sizeOfPageValue) {
                $("#paging").pagination({
                    currentPage: currentPageValue,
                    items: totalItemsValue,
                    itemsOnPage: sizeOfPageValue,
                    cssStyle: 'light-theme',
                    onPageClick: function(pageNumber, event) {
                        event.preventDefault();
                        $('#currentPage').val(pageNumber);
                        $('#news').submit();
                    },
                });
            }
        });
    </script>
</body>
</html>