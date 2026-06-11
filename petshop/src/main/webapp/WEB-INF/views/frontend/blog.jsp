<%@ page language="java" contentType="text/html; charset=utf-8"
	pageEncoding="utf-8"%>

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
<title>${title }</title>
<link class="lazyload" rel="icon" type="image/x-icon"
	href="${classpath }/frontend/img/favicon.webp">
<!-- Css -->
<jsp:include page="/WEB-INF/views/frontend/layout/css.jsp"></jsp:include>
</head>

<body>
	<!-- Header -->
	<jsp:include page="/WEB-INF/views/frontend/layout/header.jsp"></jsp:include>
	
	<section id="page-header" class="blog-header">
        <div class="container">
            <h2>#goc-chia-se</h2>
            <p>Đọc ngay những cẩm nang bổ ích để chăm sóc tốt nhất cho thú cưng của bạn!</p>
        </div>
    </section>

    <section id="blog">
        <div class="container">
            <!-- Bài viết 1 -->
            <div class="row blog-box align-items-center">
                <div class="blog-img col-sm-6 mb-4">
                    <!-- Đã sửa ${Classpath} thành ${classpath} -->
                    <img src="${classpath }/frontend/img/blog/imgi_172_cute-little-dog-with-owners-pet-shop-1024x819.jpg" alt="Chọn thức ăn cho mèo">
                </div>
                <div class="blog-details col-sm-6">
                    <h4>Bí quyết chọn thức ăn hạt giàu dinh dưỡng cho mèo con</h4>
                    <p>
                        Việc lựa chọn thức ăn hạt phù hợp cho mèo con dưới 12 tháng tuổi cực kỳ quan trọng. 
                        Cùng PetShop tìm hiểu các thành phần dinh dưỡng thiết yếu giúp bé phát triển xương và cơ bắp toàn diện...
                    </p>
                    <a href="#">Đọc tiếp</a>
                </div>
                <h1>13/01</h1>  
            </div>
            
            <!-- Bài viết 2 -->
            <div class="row blog-box align-items-center">
                <div class="blog-img col-sm-6 mb-4">
                    <img src="${classpath }/frontend/img/blog/b22.jpg" alt="Chăm sóc lông cún">
                </div>
                <div class="blog-details col-sm-6">
                    <h4>Hướng dẫn chi tiết cách tự tắm và chải lông cún tại nhà</h4>
                    <p>
                        Tắm cho cún không chỉ đơn giản là làm sạch bụi bẩn. Làm sao để cún không sợ nước, 
                        chọn sữa tắm nào để tránh viêm da và cách chải lông hạn chế xơ rối sẽ được bật mí ngay...
                    </p>
                    <a href="#">Đọc tiếp</a>
                </div>
                <h1>13/04</h1>  
            </div>
            
            <!-- Bài viết 3 -->
            <div class="row blog-box align-items-center">
                <div class="blog-img col-sm-6 mb-4">
                    <img src="${classpath }/frontend/img/blog/b3.jpg" alt="Đồ chơi cho thú cưng">
                </div>
                <div class="blog-details col-sm-6">
                    <h4>Top 5 món đồ chơi kích thích trí thông minh của thú cưng</h4>
                    <p>
                        Thú cưng của bạn thường xuyên cắn phá đồ đạc? Đó là dấu hiệu bé đang thừa năng lượng và stress. 
                        Khám phá ngay những món đồ chơi thông minh giúp bé vừa chơi vừa học cực kỳ hiệu quả...
                    </p>
                    <a href="#">Đọc tiếp</a>
                </div>
                <h1>12/01</h1>  
            </div>
            
            <!-- Bài viết 4 -->
            <div class="row blog-box align-items-center">
                <div class="blog-img col-sm-6 mb-4">
                    <img src="${classpath }/frontend/img/blog/b44.jpg" alt="Nhận biết thú cưng bị ốm">
                </div>
                <div class="blog-details col-sm-6">
                    <h4>Những dấu hiệu cảnh báo sức khỏe thú cưng đang gặp nguy hiểm</h4>
                    <p>
                        Chó mèo thường có xu hướng che giấu cơn đau. Hãy chú ý những thay đổi nhỏ trong sinh hoạt hằng ngày 
                        như bỏ ăn, lờ đờ, hay uống nhiều nước để kịp thời đưa bé đến bác sĩ thú y...
                    </p>
                    <a href="#">Đọc tiếp</a>
                </div>
                <h1>16/01</h1>  
            </div>
            
            <!-- Bài viết 5 -->
            <div class="row blog-box align-items-center">
                <div class="blog-img col-sm-6 mb-4">
                    <img src="${classpath }/frontend/img/blog/b6.jpg" alt="Chăm sóc thú cưng mùa lạnh">
                </div>
                <div class="blog-details col-sm-6">
                    <h4>Lưu ý quan trọng khi chăm sóc chó mèo vào thời điểm giao mùa</h4>
                    <p>
                        Thời tiết thay đổi thất thường rất dễ khiến thú cưng mắc các bệnh về đường hô hấp và tiêu hóa. 
                        Hãy chuẩn bị cho bé một chế độ dinh dưỡng tăng sức đề kháng và giữ ấm đúng cách...
                    </p>
                    <a href="#">Đọc tiếp</a>
                </div>
                <h1>10/03</h1>  
            </div>
        </div>
    </section>
	
	<section id="newsletter" class="section-p1 section-m1">
		<div class="container">
			<div class="row">
				<div class="col-md-6">
					<div class="newstext">
						<h4>Đăng ký nhận Bản Tin</h4>
						<p>
							Nhận thông tin cập nhật qua Email về các bài viết bổ ích và <span>ưu đãi đặc biệt từ PetShop.</span>
						</p>
					</div>
				</div>
				<div class="col-md-6">
					<div class="form">
						<input type="text" placeholder="Địa chỉ email của bạn">
						<button class="normal">Đăng ký</button>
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