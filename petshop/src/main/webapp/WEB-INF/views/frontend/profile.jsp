<%@ page language="java" contentType="text/html; charset=utf-8"
	pageEncoding="utf-8"%>

<!-- directive của JSTL -->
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
<title>Thông tin cá nhân | ${title }</title>
<link rel="icon" type="image/x-icon"
	href="${classpath }/frontend/img/favicon.webp">

<!-- variables -->
<jsp:include page="/WEB-INF/views/common/variables.jsp"></jsp:include>
<!-- Css -->
<jsp:include page="/WEB-INF/views/frontend/layout/css.jsp"></jsp:include>

<style>
	/* CSS GIAO DIỆN PROFILE HIỆN ĐẠI */
	.profile-card {
		background: #ffffff;
		border-radius: 15px;
		box-shadow: 0 4px 20px rgba(0, 0, 0, 0.05);
		padding: 30px;
		border: 1px solid #eef2f6;
	}
	
	.profile-img-container {
		position: relative;
		width: 150px;
		height: 150px;
		margin: 0 auto;
		border-radius: 50%;
		overflow: hidden;
		border: 4px solid #fff;
		box-shadow: 0 4px 10px rgba(0,0,0,0.1);
	}
	
	.profile-img-container img {
		width: 100%;
		height: 100%;
		object-fit: cover;
		transition: all 0.3s ease;
	}
	
	/* Hiệu ứng hover đổi ảnh mượt mà */
	.avatar-overlay {
		position: absolute;
		top: 0;
		left: 0;
		width: 100%;
		height: 100%;
		background: rgba(0, 0, 0, 0.5);
		display: flex;
		flex-direction: column;
		justify-content: center;
		align-items: center;
		color: #fff;
		opacity: 0;
		transition: opacity 0.3s ease;
		cursor: pointer;
	}
	
	.profile-img-container:hover .avatar-overlay {
		opacity: 1;
	}
	
	.profile-img-container:hover img {
		transform: scale(1.05);
	}

	.profile-name {
		font-size: 1.25rem;
		font-weight: 700;
		color: #212529;
		margin-top: 15px;
	}
	
	.profile-email {
		font-size: 0.85rem;
		color: #6c757d;
	}
	
	.form-group {
		margin-bottom: 20px;
	}
	
	.form-group label {
		font-weight: 600;
		color: #495057;
		font-size: 0.85rem;
		margin-bottom: 6px;
		display: block;
	}
	
	.form-control {
		border-radius: 8px;
		border: 1px solid #ced4da;
		padding: 10px 15px;
		font-size: 0.9rem;
	}
	
	.form-control:focus {
		border-color: #ffc107;
		box-shadow: 0 0 0 0.2rem rgba(255, 193, 7, 0.25);
	}
	
	.btn-save-profile {
		background-color: #ffc107;
		border-color: #ffc107;
		color: #212529;
		font-weight: 600;
		padding: 12px;
		border-radius: 8px;
		transition: all 0.2s ease;
	}
	
	.btn-save-profile:hover {
		background-color: #ffb300;
		border-color: #ffb300;
		color: #212529;
	}
	
	.text-error-val {
		color: #dc3545;
		font-size: 0.8rem;
		margin-top: 4px;
		display: block;
	}
</style>
</head>

<body>
	<!-- Header -->
	<jsp:include page="/WEB-INF/views/frontend/layout/header.jsp"></jsp:include>
	
	<main class="bg-light py-5">
		<div class="section-p1">
			<div class="container">
				<div class="row mb-4">
					<nav aria-label="breadcrumb">
						<ol class="breadcrumb bg-transparent p-0 m-0">
							<li class="breadcrumb-item"><a href="${classpath}/index" class="text-decoration-none text-muted">Trang chủ</a></li>
							<li class="breadcrumb-item active text-dark fw-bold" aria-current="page">Thông tin cá nhân</li>
						</ol>
					</nav>
				</div>
				
				<sf:form class="form" action="${classpath }/profile/edit-save"
					method="post" modelAttribute="currentUser"
					enctype="multipart/form-data">
					<sf:hidden path="id" />
					
					<div class="row justify-content-center">
						<!-- Cột trái: Ảnh đại diện -->
						<div class="col-lg-4 col-xl-3 mb-4">
							<div class="profile-card text-center">
								<div class="profile-img-container">
									<!-- Tự động fallback ảnh đại diện mặc định nếu chưa có -->
									<c:choose>
										<c:when test="${not empty currentUser.avatar}">
											<img id="preview" src="${classpath }/FileUploads/${currentUser.avatar }" alt="Avatar">
										</c:when>
										<c:otherwise>
											<!-- Avatar mặc định cute hình thú cưng -->
											<img id="preview" src="https://cdn-icons-png.flaticon.com/512/194/194279.png" alt="Default Avatar">
										</c:otherwise>
									</c:choose>
									
									<!-- Label đóng vai trò nút nhấn ẩn để upload ảnh mượt mà -->
									<label for="avatarFile" class="avatar-overlay">
										<i class="fa-solid fa-camera fa-lg mb-2"></i>
										<span class="small fw-bold">Thay ảnh</span>
										<input id="avatarFile" name="avatarFile" type="file"
											class="form-control-file" onchange="previewImage(this);" hidden="true">
									</label>
								</div>
								
								<div class="profile-name"><c:out value="${currentUser.username }" /></div>
								<div class="profile-email"><c:out value="${currentUser.email }" /></div>
								
								<!-- ĐÃ ĐỒNG BỘ ĐÚNG ĐƯỜNG DẪN: Viết liền không dấu gạch ngang -->
								<div class="mt-4 pt-3 border-top border-light">
									<a href="${classpath}/changepassword" class="btn btn-sm btn-outline-secondary w-100 py-2">
										<i class="fa-solid fa-key me-1"></i> Đổi mật khẩu
									</a>
								</div>
							</div>
						</div>
						
						<!-- Cột phải: Thông tin chi tiết -->
						<div class="col-lg-6 col-xl-5">
							<div class="profile-card">
								<h3 class="mb-4 fw-bold text-center text-lg-start">Thông tin chi tiết</h3>
								
								<!-- Thông báo cập nhật thành công -->
								<c:if test="${not empty message }">
									<div class="alert alert-success alert-dismissible fade show" role="alert" id="success-alert">
										<i class="fa-solid fa-circle-check me-2"></i> ${message }
									</div>
								</c:if>
								
								<!-- Họ và tên -->
								<div class="form-group">
									<label for="name">Họ và tên</label>
									<sf:input path="name" type="text" class="form-control" id="name" placeholder="Nhập họ và tên..." />
									<sf:errors path="name" cssClass="text-error-val" />
								</div>

								<!-- Email -->
								<div class="form-group">
									<label for="email">Địa chỉ Email</label>
									<sf:input path="email" type="text" class="form-control" id="email" placeholder="Nhập email..." />
									<sf:errors path="email" cssClass="text-error-val" />
								</div>

								<!-- SĐT -->
								<div class="form-group">
									<label for="mobile">Số điện thoại</label>
									<sf:input path="mobile" type="text" class="form-control" id="mobile" placeholder="Nhập số điện thoại..." />
									<sf:errors path="mobile" cssClass="text-error-val" />
								</div>

								<!-- Địa chỉ -->
								<div class="form-group mb-4">
									<label for="address">Địa chỉ giao hàng</label>
									<sf:input path="address" type="text" class="form-control" id="address" placeholder="Nhập địa chỉ của bạn..." />
									<sf:errors path="address" cssClass="text-error-val" />
								</div>
								
								<!-- Nút Lưu -->
								<button type="submit" class="btn btn-save-profile w-100 shadow-sm">
									<i class="fa-solid fa-floppy-disk me-1"></i> Lưu thông tin thay đổi
								</button>
							</div>
						</div>
					</div>
				</sf:form>
			</div>
		</div>
	</main>
	
	<!-- Footer -->
	<jsp:include page="/WEB-INF/views/frontend/layout/footer.jsp"></jsp:include>
	<!-- Js -->
	<jsp:include page="/WEB-INF/views/frontend/layout/js.jsp"></jsp:include>
	
	<script type="text/javascript">
		// Xem trước ảnh đại diện real-time khi chọn file
	    function previewImage(input) {
	        var preview = document.getElementById('preview');
	        var file = input.files[0];
	        var reader = new FileReader();
	
	        reader.onloadend = function () {
	            preview.src = reader.result;
	        }
	
	        if (file) {
	            reader.readAsDataURL(file);
	        } else {
	            // Giữ lại ảnh đại diện cũ hoặc ảnh mặc định nếu hủy chọn
	            <c:choose>
	                <c:when test="${not empty currentUser.avatar}">
	                    preview.src = '${classpath}/FileUploads/${currentUser.avatar}';
	                </c:when>
	                <c:otherwise>
	                    preview.src = 'https://cdn-icons-png.flaticon.com/512/194/194279.png';
	                </c:otherwise>
	            </c:choose>
	        }
	    }

	    // Tự động ẩn thông báo thành công sau 4 giây để trải nghiệm mượt hơn
	    window.addEventListener('DOMContentLoaded', (event) => {
	        var alert = document.getElementById('success-alert');
	        if (alert) {
	            setTimeout(function() {
	                alert.style.transition = "opacity 0.6s ease";
	                alert.style.opacity = "0";
	                setTimeout(function() {
	                    alert.remove();
	                }, 600);
	            }, 4000);
	        }
	    });
	</script>
</body>
</html>