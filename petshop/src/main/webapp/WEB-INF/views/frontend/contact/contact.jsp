<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<!DOCTYPE html>
<html lang="vi">

<head>
    <meta charset="UTF-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${title}</title>
    <link rel="icon" type="image/x-icon" href="${classpath}/frontend/img/favicon.webp">
    <!-- Css -->
    <jsp:include page="/WEB-INF/views/frontend/layout/css.jsp"></jsp:include>
</head>

<body>
    <!-- Header -->
    <jsp:include page="/WEB-INF/views/frontend/layout/header.jsp"></jsp:include>

<section id="page-header" class="about-header" 
    style="background-image: url('${classpath}/frontend/img/about/banner-contact.jpg'); 
           background-size: 100% auto; /* Ép chiều rộng bằng khung nhưng chiều cao tự động theo tỉ lệ */
           background-repeat: no-repeat;
           background-position: center; 
           height: 300px; /* Cố định chiều cao này để không bị vỡ ảnh */
           display: flex; 
           flex-direction: column; 
           justify-content: center; 
           align-items: center; 
           text-align: center;
           background-color: #f8f9fa;"> <!-- Thêm màu nền nhạt nếu ảnh không che hết -->
    <div class="container">
        <h2 style="color: white; text-shadow: 2px 2px 4px rgba(0,0,0,0.6);">KẾT NỐI YÊU THƯƠNG</h2>
        <p style="color: white; font-weight: 500; text-shadow: 1px 1px 3px rgba(0,0,0,0.6);">CHÚNG TÔI LUÔN SẴN SÀNG LẮNG NGHE BẠN VÀ THÚ CƯNG!</p>
    </div>
</section>

    <section class="section-m1">
        <div class="container">
            <div class="row">
                <nav aria-label="breadcrumb">
                    <ol class="breadcrumb">
                        <li class="breadcrumb-item"><a href="${classpath}/index">Trang chủ</a></li>
                        <li class="breadcrumb-item active" aria-current="page">Liên hệ</li>
                    </ol>
                </nav>
            </div>
        </div>
    </section>

    <section id="contact-details" class="section-p1">
        <div class="container">
            <div class="row">
                <div class="col-12 col-md-6 details">
                    <span>THÔNG TIN LIÊN HỆ</span>
                    <h2>Ghé thăm cửa hàng thú cưng của chúng tôi hoặc liên hệ tư vấn ngay</h2>
                    <h3>Cửa hàng chính (Pet Shop Center)</h3>
                    <ul>
                        <li>
                            <i class="fa-regular fa-map"></i>
                            <p>478 Đội Cấn, Ngọc Hà, Ba Đình, Hà Nội</p>
                        </li>
                        <li>
                            <i class="fa-regular fa-envelope"></i>
                            <p>hotro@petshop.vn</p>
                        </li>
                        <li>
                            <i class="fa-solid fa-phone"></i>
                            <p>+84 987 654 321 (Zalo tư vấn)</p>
                        </li>
                        <li>
                            <i class="fa-regular fa-clock"></i>
                            <p>Thứ 2 - Chủ Nhật: 8:00 - 21:00</p>
                        </li>
                    </ul>
                </div>
                <div class="col-12 col-md-6 map">
                   <iframe
    src="https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d3723.940115915931!2d105.8105703!3d21.0350811!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x3135ab1329a288df%3A0x6960893322f56306!2zNDc4IMSQ4buZaSBD4bqlbiwgVsSpbmggUGjDuiwgQmEgxJDDrG5oLCBIw6AgTuG7mWksIFZp4buHdCBOYW0!5e0!3m2!1svi!2s!4v1715849500000!5m2!1svi!2s"
    width="100%" 
    height="350" 
    style="border: 0; border-radius: 10px;" 
    allowfullscreen="" 
    loading="lazy" 
    referrerpolicy="no-referrer-when-downgrade">
</iframe>
                </div>
            </div>
        </div>
    </section>

    <section id="form-details" class="section-p1">
        <div class="container">
            <div class="row">
                <div class="col-12 col-lg-8">
                    <form action="/contact-send" method="post" class="contact-form">
                        <span>GỬI TIN NHẮN TƯ VẤN</span>
                        <h2>Hãy để lại thắc mắc về thú cưng của bạn</h2>
                        <div class="row">
                            <div class="col-md-6">
                                <input type="text" placeholder="Họ và tên của bạn" id="txtName" name="txtName" value="${loginedUser.name}" class="form-control mb-3" />
                            </div>
                            <div class="col-md-6">
                                <input type="email" placeholder="Địa chỉ Email" id="txtEmail" name="txtEmail" value="${loginedUser.email}" class="form-control mb-3" />
                            </div>
                        </div>
                        <input type="text" placeholder="Số điện thoại liên hệ" id="txtMobile" name="txtMobile" value="${loginedUser.mobile}" class="form-control mb-3" />
                        <input type="text" placeholder="Địa chỉ (nếu cần tư vấn tại nhà)" id="txtAddress" name="txtAddress" value="${loginedUser.address}" class="form-control mb-3" />
                        <textarea cols="30" rows="6" placeholder="Vấn đề bạn đang gặp phải (Ví dụ: Thú cưng biếng ăn, tư vấn dịch vụ tắm...)" id="txtMessage" name="txtMessage" class="form-control mb-3"></textarea>
                        <button type="button" class="normal" onclick="_notification()">Gửi yêu cầu ngay</button>
                    </form>
                </div>

                <div class="col-12 col-lg-4 people">
                    <h4 class="mb-4">Đội ngũ chuyên gia</h4>
                    <div>
                        <img src="${classpath}/frontend/img/people/1.png" alt="Bác sĩ thú y">
                        <p>
                            <span>BS. Nguyễn Văn A</span> Trưởng khoa thú y <br> 
                            SĐT: +84 123 456 789 <br> Email: bs.anv@petshop.vn
                        </p>
                    </div>
                    <div>
                        <img src="${classpath}/frontend/img/people/2.png" alt="Chuyên gia Grooming">
                        <p>
                            <span>Ms. Hoàng Mỹ Lệ</span> Chuyên gia làm đẹp <br>
                            SĐT: +84 123 456 790 <br> Email: le.hm@petshop.vn
                        </p>
                    </div>
                    <div>
                        <img src="${classpath}/frontend/img/people/3.png" alt="Tư vấn viên">
                        <p>
                            <span>Mr. Trần Trung Kiên</span> Chuyên gia dinh dưỡng <br>
                            SĐT: +84 123 456 791 <br> Email: kien.tt@petshop.vn
                        </p>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <section id="newsletter" class="section-p1 section-m1">
        <div class="container">
            <div class="row align-items-center">
                <div class="col-md-6">
                    <div class="newstext">
                        <h4>Đăng ký nhận mẹo chăm sóc Pet</h4>
                        <p>Nhận thông tin về sản phẩm mới và các kiến thức <span>chăm sóc thú cưng hữu ích.</span></p>
                    </div>
                </div>
                <div class="col-md-6">
                    <div class="form d-flex">
                        <input type="text" placeholder="Email của bạn..." class="form-control">
                        <button class="normal ml-2">Đăng ký</button>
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

    <script type="text/javascript">
        function _notification() {
            let data = {
                txtName : jQuery("#txtName").val(),
                txtEmail : jQuery("#txtEmail").val(),
                txtMobile : jQuery("#txtMobile").val(),
                txtAddress : jQuery("#txtAddress").val(),
                txtMessage : jQuery("#txtMessage").val(),
            };

            // Kiểm tra validate cơ bản trước khi gửi
            if(!data.txtName || !data.txtMobile || !data.txtMessage) {
                $('.toast-body-error').html('Vui lòng điền đầy đủ các thông tin bắt buộc.');
                $('.toast-error').toast('show');
                return;
            }

            jQuery.ajax({
                url : "/contact-send",
                type : "POST",
                contentType : "application/json",
                data : JSON.stringify(data),
                dataType : "json",
                success : function(jsonResult) {
                    if (jsonResult.errorMessage) {
                        $('.toast-body-error').html(jsonResult.errorMessage);
                        $('.toast-error').toast('show');
                    } else {
                        $('.toast-body-success').html("Cảm ơn bạn đã liên hệ! Chúng tôi sẽ phản hồi sớm nhất.");
                        $('.toast-success').toast('show');
                        // Reset form
                        $('#txtName, #txtMobile, #txtEmail, #txtAddress, #txtMessage').val('');
                    }
                },
                error : function(jqXhr, textStatus, errorMessage) {
                    $('.toast-body-error').html('Lỗi hệ thống: ' + errorMessage);
                    $('.toast-error').toast('show');
                }
            });
        }
    </script>
</body>
</html>