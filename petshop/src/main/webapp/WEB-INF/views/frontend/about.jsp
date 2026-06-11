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
    <title><c:out value="${title}" default="Giới thiệu - Petshop" /></title>
    <link rel="icon" type="image/x-icon" href="${classpath}/frontend/img/favicon.webp">
    <!-- Css -->
    <jsp:include page="/WEB-INF/views/frontend/layout/css.jsp"></jsp:include>

    <!-- CSS cải thiện giao diện và khắc phục lỗi tràn chữ -->
    <style>
        /* Sửa lỗi hiển thị chữ và ảnh */
        .about-section {
            padding: 60px 0;
        }
        .about-img-wrapper {
            width: 100%;
            overflow: hidden;
            border-radius: 16px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.08);
            margin-bottom: 25px;
        }
        .about-img {
            width: 100%;
            height: auto;
            display: block;
            object-fit: cover;
            transition: transform 0.5s ease;
        }
        .about-img-wrapper:hover .about-img {
            transform: scale(1.03);
        }

        /* Định dạng typography chuyên nghiệp */
        .content-sub-title {
            color: #ff8e2b;
            font-weight: 700;
            font-size: 14px;
            letter-spacing: 2px;
            text-transform: uppercase;
            margin-bottom: 10px;
            display: block;
        }
        .content-main-title {
            font-size: 28px;
            font-weight: 700;
            color: #333;
            line-height: 1.4;
            margin-bottom: 20px;
        }
        .content-desc {
            font-size: 15px;
            color: #666;
            line-height: 1.8;
            margin-bottom: 15px;
            display: block;
        }

        /* Phần chỉ số thành tựu nổi bật */
        .milestone-section {
            background-color: #fdf8f4;
            padding: 50px 0;
            margin: 30px 0;
        }
        .milestone-box {
            text-align: center;
            padding: 15px;
        }
        .milestone-number {
            font-size: 40px;
            font-weight: 800;
            color: #ff8e2b;
            margin-bottom: 5px;
            display: block;
        }
        .milestone-text {
            font-size: 14px;
            color: #555;
            font-weight: 600;
        }

        /* CSS MỚI: Phần Dịch vụ & Bảng giá */
        .services-section {
            padding: 60px 0;
            background-color: #fafafa;
        }
        .service-card {
            background: #fff;
            border: 1px solid #f0f0f0;
            border-radius: 12px;
            padding: 35px 25px;
            text-align: center;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.02);
            transition: all 0.3s ease;
            margin-bottom: 30px;
            height: 100%;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
        }
        .service-card:hover {
            transform: translateY(-8px);
            box-shadow: 0 12px 25px rgba(255, 142, 43, 0.15);
            border-color: #ff8e2b;
        }
        .service-icon {
            font-size: 45px;
            margin-bottom: 20px;
            display: block;
        }
        .service-title {
            font-size: 20px;
            font-weight: 700;
            color: #333;
            margin-bottom: 10px;
        }
        .service-price {
            font-size: 24px;
            font-weight: 800;
            color: #ff8e2b;
            margin: 15px 0;
        }
        .service-features {
            list-style: none;
            padding: 0;
            margin: 0 0 25px 0;
            text-align: left;
        }
        .service-features li {
            font-size: 14px;
            color: #666;
            margin-bottom: 10px;
            position: relative;
            padding-left: 20px;
        }
        .service-features li::before {
            content: "✓";
            color: #ff8e2b;
            font-weight: bold;
            position: absolute;
            left: 0;
        }

        /* Chỉnh sửa phần đối tác / tính năng */
        .fe-box {
            background: #fff;
            border: 1px solid #eaeaea;
            border-radius: 8px;
            padding: 25px 15px;
            text-align: center;
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.02);
            transition: all 0.3s ease;
            margin-bottom: 20px;
        }
        .fe-box:hover {
            box-shadow: 0 8px 20px rgba(0, 0, 0, 0.08);
            transform: translateY(-5px);
        }
        .fe-box img {
            width: 80px;
            height: auto;
            margin-bottom: 15px;
        }
        .fe-box h6 {
            font-size: 15px;
            font-weight: 700;
            color: #333;
            margin: 0;
        }
    </style>
</head>

<body>
    <!-- Header -->
    <jsp:include page="/WEB-INF/views/frontend/layout/header.jsp"></jsp:include>

    <section id="page-header" class="about-header">
        <div class="container">
            <h2>Giới thiệu</h2>
        </div>
    </section>

    <section class="section-m1" style="margin-bottom: 0px !important; padding: 20px 0 0 0;">
        <div class="container">
            <div class="row">
                <nav aria-label="breadcrumb">
                    <ol class="breadcrumb" style="background: none; padding: 0;">
                        <li class="breadcrumb-item"><a href="${classpath}/index">Trang chủ</a></li>
                        <li class="breadcrumb-item active" aria-current="page">Giới thiệu</li>
                    </ol>
                </nav>
            </div>
        </div>
    </section>

    <!-- SECTION 1: Về tầm nhìn dự án -->
    <section class="about-section">
        <div class="container">
            <div class="row align-items-center">
                <div class="col-lg-6">
                    <div class="about-img-wrapper">
                        <img class="about-img"
                            src="${classpath}/frontend/img/about/section_about_image1.webp"
                            alt="PetShop cung cấp các sản phẩm chất lượng cao cho thú cưng">
                    </div>
                </div>
                <div class="col-lg-6">
                    <div class="content pl-lg-4">
                        <span class="content-sub-title">Chúng tôi là ai?</span>
                        <h2 class="content-main-title">Trải nghiệm mua sắm phụ kiện thú cưng trực tuyến hàng đầu</h2>
                        <p class="content-desc">
                            PetShop đang xây dựng một nền tảng mua sắm đồ dùng thú cưng trực tuyến hoàn toàn trong nước, 
                            cung cấp đa dạng sản phẩm chất lượng cao hoàn toàn có thể đáp ứng mọi nhu cầu chăm sóc thú cưng, 
                            sánh ngang với các thương hiệu pet shop lớn trên thị trường.
                        </p>
                        <p class="content-desc">
                            PetShop thuyết phục khách hàng bằng từng sản phẩm được tuyển chọn kỹ lưỡng, sự tận tâm trong 
                            từng dịch vụ chăm sóc thú cưng, sử dụng các sản phẩm chất lượng cao từ những thương hiệu uy tín 
                            và luôn cập nhật những xu hướng nuôi thú cưng mới nhất.
                        </p>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- SECTION THÊM MỚI: Chỉ số nổi bật (Milestones) nâng cao sự uy tín -->
    <section class="milestone-section">
        <div class="container">
            <div class="row">
                <div class="col-md-3 col-6">
                    <div class="milestone-box">
                        <span class="milestone-number">5.000+</span>
                        <span class="milestone-text">Khách hàng tin cậy</span>
                    </div>
                </div>
                <div class="col-md-3 col-6">
                    <div class="milestone-box">
                        <span class="milestone-number">1.200+</span>
                        <span class="milestone-text">Sản phẩm chính hãng</span>
                    </div>
                </div>
                <div class="col-md-3 col-6">
                    <div class="milestone-box">
                        <span class="milestone-number">100%</span>
                        <span class="milestone-text">Yêu thương & Tận tâm</span>
                    </div>
                </div>
                <div class="col-md-3 col-6">
                    <div class="milestone-box">
                        <span class="milestone-number">24/7</span>
                        <span class="milestone-text">Tư vấn hỗ trợ</span>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- SECTION 2: Lịch sử thành lập -->
    <section class="about-section">
        <div class="container">
            <div class="row align-items-center">
                <div class="col-lg-6 order-lg-last">
                    <div class="about-img-wrapper">
                        <img class="about-img"
                            src="${classpath}/frontend/img/about/section_about_image2.jpg"
                            alt="Hệ thống phân phối sản phẩm thú cưng chính hãng PetShop">
                    </div>
                </div>
                <div class="col-lg-6 pr-lg-4">
                    <div class="content">
                        <span class="content-sub-title">Hành trình phát triển</span>
                        <h2 class="content-main-title">Khởi nguồn từ tình yêu thương động vật sâu sắc</h2>
                        <p class="content-desc">
                            Được thành lập vào năm 2023, từ một cửa hàng nhỏ chuyên cung cấp thức ăn và phụ kiện cơ bản cho chó mèo.
                            Với tình yêu thương vô điều kiện dành cho thú cưng, PetShop luôn nỗ lực mang đến những sản phẩm tốt nhất 
                            từ thức ăn dinh dưỡng, đồ chơi, phụ kiện cho đến các sản phẩm chăm sóc sức khỏe.
                        </p>
                        <p class="content-desc">
                            Chúng tôi cam kết mọi sản phẩm đều được kiểm duyệt kỹ càng về nguồn gốc và chất lượng trước khi trao đến 
                            tay khách hàng, nhằm mang lại sự an tâm tuyệt đối cho các bạn và sự phát triển khỏe mạnh cho các bé cưng.
                        </p>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- SECTION 3 (MỚI THÊM): DỊCH VỤ & BẢNG GIÁ CHI TIẾT -->
    <section class="services-section">
        <div class="container">
            <div class="row justify-content-center text-center mb-5">
                <div class="col-lg-8">
                    <span class="content-sub-title">Dịch vụ chu đáo</span>
                    <h2 class="content-main-title">Bảng Giá Dịch Vụ Chăm Sóc Thú Cưng</h2>
                    <p class="content-desc" style="max-width: 600px; margin: 0 auto;">
                        Chúng tôi cung cấp các gói dịch vụ chăm sóc toàn diện, giúp thú cưng của bạn luôn sạch sẽ, khỏe mạnh và tràn đầy năng lượng.
                    </p>
                </div>
            </div>
            <div class="row">
                <!-- Gói dịch vụ 1 -->
                <div class="col-lg-4 col-md-6 mb-4">
                    <div class="service-card">
                        <div>
                            <span class="service-icon">🛁</span>
                            <h4 class="service-title">Tắm & Spa Thư Giãn</h4>
                            <p class="content-desc" style="font-size: 14px;">Gói vệ sinh cơ bản giúp bé thơm tho, sạch sẽ và hạn chế các bệnh về da.</p>
                            <ul class="service-features">
                                <li>Tắm bằng sữa tắm chuyên dụng</li>
                                <li>Vắt tuyến hôi, làm sạch tai</li>
                                <li>Sấy khô và chải tơi lông</li>
                                <li>Cắt mài móng chân an toàn</li>
                            </ul>
                        </div>
                        <div>
                            <div class="service-price">Từ 150.000đ</div>
                            <a href="${classpath}/contact" class="btn btn-outline-warning" style="border-radius: 20px; font-weight: 600; color: #ff8e2b; border-color: #ff8e2b; padding: 8px 25px;">Đặt lịch ngay</a>
                        </div>
                    </div>
                </div>

                <!-- Gói dịch vụ 2 -->
                <div class="col-lg-4 col-md-6 mb-4">
                    <div class="service-card" style="border-color: #ff8e2b; box-shadow: 0 5px 15px rgba(255,142,43,0.1);">
                        <div>
                            <span class="service-icon">✂️</span>
                            <h4 class="service-title">Cắt Tỉa & Tạo Kiểu Lông</h4>
                            <p class="content-desc" style="font-size: 14px;">Tạo kiểu tóc thời trang phù hợp với ngoại hình từng dòng chó, mèo khác nhau.</p>
                            <ul class="service-features">
                                <li>Bao gồm tất cả bước của gói tắm spa</li>
                                <li>Gỡ rối lông chuyên sâu</li>
                                <li>Cắt tỉa tạo kiểu theo yêu cầu</li>
                                <li>Xịt nước hoa dưỡng lông cao cấp</li>
                            </ul>
                        </div>
                        <div>
                            <div class="service-price">Từ 250.000đ</div>
                            <a href="${classpath}/contact" class="btn btn-warning" style="border-radius: 20px; font-weight: 600; background-color: #ff8e2b; border-color: #ff8e2b; color: white; padding: 8px 25px;">Đặt lịch ngay</a>
                        </div>
                    </div>
                </div>

                <!-- Gói dịch vụ 3 -->
                <div class="col-lg-4 col-md-6 mb-4">
                    <div class="service-card">
                        <div>
                            <span class="service-icon">🏨</span>
                            <h4 class="service-title">Khách Sạn Thú Cưng</h4>
                            <p class="content-desc" style="font-size: 14px;">Nơi gửi gắm thú cưng an toàn, đầy đủ tiện nghi khi bạn bận rộn hoặc đi du lịch xa.</p>
                            <ul class="service-features">
                                <li>Phòng riêng sạch sẽ, máy lạnh 24/24</li>
                                <li>Chế độ ăn dinh dưỡng 2 bữa/ngày</li>
                                <li>Vui chơi tự do trong khu vực chung</li>
                                <li>Cập nhật tình hình qua video hàng ngày</li>
                            </ul>
                        </div>
                        <div>
                            <div class="service-price">Từ 200.000đ<span style="font-size: 14px; font-weight: normal; color: #666;">/ngày</span></div>
                            <a href="${classpath}/contact" class="btn btn-outline-warning" style="border-radius: 20px; font-weight: 600; color: #ff8e2b; border-color: #ff8e2b; padding: 8px 25px;">Đặt lịch ngay</a>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- CONTACT BANNER -->
    <section class="section-p1 about-contact">
        <div class="container">
            <div class="row">
                <div class="col-12 text-center">
                    <span class="title1">BẠN CÓ CÂU HỎI GÌ KHÔNG?</span> 
                    <span class="title2">LIÊN HỆ VỚI CHÚNG TÔI NGAY</span> 
                    <span class="content" style="display: block; margin-bottom: 20px;">Đội ngũ thân thiện của chúng tôi mong muốn liên hệ lại với bạn trong vòng 48 giờ.</span> 
                    <a href="${classpath}/contact" class="btn-contact-custom" title="LIÊN HỆ CHÚNG TÔI" style="padding: 12px 30px; background: #ff8e2b; color: white; border-radius: 30px; font-weight: bold; text-decoration: none; display: inline-block; transition: all 0.3s;">LIÊN HỆ CHÚNG TÔI</a>
                </div>
            </div>
        </div>
    </section>

    <!-- FEATURES -->
    <section class="section-p1">
        <div class="container">
            <div id="feature" class="row">
                <div class="col-lg-2 col-md-4 col-6">
                    <div class="fe-box">
                        <img src="${classpath}/frontend/img/features/f1.png" alt="Miễn phí vận chuyển">
                        <h6>Miễn phí vận chuyển</h6>
                    </div>
                </div>
                <div class="col-lg-2 col-md-4 col-6">
                    <div class="fe-box">
                        <img src="${classpath}/frontend/img/features/f2.png" alt="Đặt hàng trực tuyến">
                        <h6>Đặt hàng trực tuyến</h6>
                    </div>
                </div>
                <div class="col-lg-2 col-md-4 col-6">
                    <div class="fe-box">
                        <img src="${classpath}/frontend/img/features/f3.png" alt="Tiết kiệm chi phí">
                        <h6>Tiết kiệm chi phí</h6>
                    </div>
                </div>
                <div class="col-lg-2 col-md-4 col-6">
                    <div class="fe-box">
                        <img src="${classpath}/frontend/img/features/f4.png" alt="Khuyến mãi hấp dẫn">
                        <h6>Khuyến mãi hấp dẫn</h6>
                    </div>
                </div>
                <div class="col-lg-2 col-md-4 col-6">
                    <div class="fe-box">
                        <img src="${classpath}/frontend/img/features/f5.png" alt="Trải nghiệm tuyệt vời">
                        <h6>Trải nghiệm tuyệt vời</h6>
                    </div>
                </div>
                <div class="col-lg-2 col-md-4 col-6">
                    <div class="fe-box">
                        <img src="${classpath}/frontend/img/features/f6.png" alt="Hỗ trợ 24/7">
                        <h6>Hỗ trợ 24/7</h6>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- NEWSLETTER -->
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