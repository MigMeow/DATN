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
    <title><c:out value="${title}" default="${news.title}" /></title>
    <link rel="icon" type="image/x-icon" href="${classpath}/frontend/img/favicon.webp">
    <!-- Css -->
    <jsp:include page="/WEB-INF/views/frontend/layout/css.jsp"></jsp:include>

    <!-- CSS cải tiến giao diện trang Tin tức -->
    <style>
        /* Định dạng nội dung bài viết chính */
        .article-details {
            background: #fff;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.03);
            margin-bottom: 30px;
        }
        .article-title {
            font-size: 30px;
            font-weight: 700;
            color: #222;
            line-height: 1.4;
            margin-bottom: 15px;
        }
        .time-post {
            font-size: 14px;
            color: #888;
            margin-bottom: 25px;
            display: flex;
            align-items: center;
            gap: 6px;
        }
        .time-post i {
            color: #ff8e2b;
        }
        
        /* Nội dung chi tiết của bài viết */
        .article-body {
            font-size: 16px;
            line-height: 1.8;
            color: #444;
        }
        .article-body p {
            margin-bottom: 20px;
        }
        .article-summary {
            font-weight: 600;
            font-size: 17px;
            color: #333;
            border-left: 4px solid #ff8e2b;
            padding-left: 15px;
            margin-bottom: 25px;
        }

        /* Sidebar - Tin tức mới nhất */
        .sidebar-news {
            background: #fff;
            padding: 24px;
            border-radius: 12px;
            border: 1px solid #eaeaea;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.02);
        }
        .sidebar-title {
            font-size: 18px;
            font-weight: 700;
            color: #333;
            border-bottom: 2px solid #ff8e2b;
            padding-bottom: 10px;
            margin-bottom: 20px;
        }
        .news-sidebar-item {
            display: flex;
            gap: 12px;
            padding-bottom: 15px;
            margin-bottom: 15px;
            border-bottom: 1px dashed #eee;
        }
        .news-sidebar-item:last-child {
            border-bottom: none;
            margin-bottom: 0;
            padding-bottom: 0;
        }
        .news-sidebar-thumb {
            width: 80px;
            height: 60px;
            border-radius: 6px;
            overflow: hidden;
            flex-shrink: 0;
        }
        .news-sidebar-thumb img {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }
        .news-sidebar-info h3 {
            font-size: 14px;
            font-weight: 600;
            line-height: 1.4;
            margin: 0;
        }
        .news-sidebar-info h3 a {
            color: #444;
            text-decoration: none;
            transition: color 0.2s;
        }
        .news-sidebar-info h3 a:hover {
            color: #ff8e2b;
        }

        /* Tin liên quan */
        .news-related-box {
            margin-top: 40px;
            padding-top: 25px;
            border-top: 1px solid #eee;
        }
        .related-title {
            font-size: 18px;
            font-weight: 700;
            color: #333;
            margin-bottom: 15px;
        }
        .related-list {
            list-style: none;
            padding: 0;
            margin: 0;
        }
        .related-list li {
            margin-bottom: 10px;
            display: flex;
            align-items: center;
            gap: 8px;
        }
        .related-list li i {
            color: #ff8e2b;
            font-size: 12px;
        }
        .related-list li a {
            font-size: 15px;
            color: #555;
            text-decoration: none;
            font-weight: 500;
            transition: color 0.2s;
        }
        .related-list li a:hover {
            color: #ff8e2b;
            padding-left: 4px;
        }
    </style>
</head>

<body>
    <!-- Header -->
    <jsp:include page="/WEB-INF/views/frontend/layout/header.jsp"></jsp:include>

    <section id="page-header" class="news-header">
        <div class="container">
            <h2>Tin tức</h2>
            <nav aria-label="breadcrumb">
                <ol class="breadcrumb" style="background: none; padding: 0;">
                    <li class="breadcrumb-item"><a href="${classpath}/index">Trang chủ</a></li>
                    <li class="breadcrumb-item active" aria-current="page">Chi tiết tin tức</li>
                </ol>
            </nav>
        </div>
    </section>

    <section class="section-m1">
        <div class="container">
            <div class="row">
                
                <!-- BÊN TRÁI: DANH SÁCH TIN MỚI (SIDEBAR) -->
                <div class="col-lg-4 col-12 order-2 order-lg-1">
                    <div class="sidebar-news">
                        <h2 class="sidebar-title"><i class="fa-solid fa-bolt"></i> Tin tức mới nhất</h2>
                        <div class="news_content">
                            <c:forEach items="${top3News}" var="top3New">
                                <div class="news-sidebar-item">
                                    <div class="news-sidebar-thumb">
                                        <a href="${classpath}/news-detail/${top3New.id}" title="<c:out value="${top3New.title}"/>">
                                            <img src="${classpath}/FileUploads/${top3New.avatar}" alt="<c:out value="${top3New.title}"/>">
                                        </a>
                                    </div>
                                    <div class="news-sidebar-info">
                                        <h3>
                                            <a href="${classpath}/news-detail/${top3New.id}" title="<c:out value="${top3New.title}"/>">
                                                <c:out value="${top3New.title}" />
                                            </a>
                                        </h3>
                                    </div>
                                </div>
                            </c:forEach>				
                        </div>
                    </div>
                </div>
                
                <!-- BÊN PHẢI: NỘI DUNG CHI TIẾT BÀI VIẾT (Đã loại bỏ sf:form không hợp lệ) -->
                <div class="col-lg-8 col-12 order-1 order-lg-2">
                    <article class="article-details">
                        <!-- Tiêu đề bài viết -->
                        <h1 class="article-title"><c:out value="${news.title}" /></h1>
                        
                        <!-- Metadata ngày tháng -->
                        <div class="time-post">
                            <i class="bi bi-calendar3"></i> 
                            <span>Đăng ngày: <fmt:formatDate value="${news.createDate}" pattern="dd/MM/yyyy" /></span>
                        </div>

                        <!-- Phần thân bài viết -->
                        <div class="article-body">
                            <!-- Tóm tắt bài viết -->
                            <c:if test="${not empty news.summary}">
                                <div class="article-summary">
                                    <c:out value="${news.summary}" />
                                </div>
                            </c:if>
                            
                            <!-- Nội dung bài viết chính (Hỗ trợ HTML từ Rich Text Editor) -->
                            <div class="rte">
                                ${news.content}
                            </div>
                        </div>

                        <!-- Tin tức liên quan -->
                        <c:if test="${not empty relatedNews}">
                            <div class="news-related-box"> 
                                <h3 class="related-title"><i class="fa-solid fa-paperclip"></i> Các bài viết liên quan</h3>
                                <div class="list-news related-news">
                                    <ul class="related-list">
                                        <c:forEach items="${relatedNews}" var="relatedNew">
                                            <li>
                                                <i class="fa-solid fa-chevron-right"></i>
                                                <a href="${classpath}/news-detail/${relatedNew.id}" title="<c:out value="${relatedNew.title}"/>">
                                                    <c:out value="${relatedNew.title}" />
                                                </a>
                                            </li>
                                        </c:forEach>		
                                    </ul>
                                </div>
                            </div>
                        </c:if>
                    </article>
                </div>		
            </div>
        </div>
    </section>

    <!-- Đăng ký nhận tin -->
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
</body>
</html>