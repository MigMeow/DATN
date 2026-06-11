<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!-- directive của JSTL -->
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<%@ taglib prefix="sf" uri="http://www.springframework.org/tags/form"%>
<!DOCTYPE html>
<html lang="vi">

<head>
<meta charset="utf-8">
<meta http-equiv="X-UA-Compatible" content="IE=edge">
<meta name="viewport"
	content="width=device-width, initial-scale=1, shrink-to-fit=no">
<meta name="description"
	content="Responsive Admin và Dashboard Template based on Bootstrap 5">
<meta name="author" content="AdminKit">
<meta name="keywords"
	content="adminkit, bootstrap, bootstrap 5, admin, dashboard, template, responsive, css, sass, html, theme, front-end, ui kit, web">

<link rel="preconnect" href="https://fonts.gstatic.com">
<link rel="shortcut icon"
	href="${classpath }/backend/img/icons/icon-48x48.png" />

<link rel="canonical"
	href="https://demo-basic.adminkit.io/pages-blank.html" />

<title>Chi tiết thông tin tài khoản | ${title }</title>
<!-- variables -->
<jsp:include page="/WEB-INF/views/common/variables.jsp"></jsp:include>
<!-- Custome css resource file -->
<jsp:include page="/WEB-INF/views/backend/layout/css.jsp"></jsp:include>
<link
	href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600&display=swap"
	rel="stylesheet">

<style>
	/* CSS tinh chỉnh giao diện Form Xem Chi Tiết Thân Thiện */
	.form-card {
		border: 1px solid #e9ecef;
		border-radius: 15px;
		background-color: #ffffff;
		box-shadow: 0 5px 15px rgba(0,0,0,0.02);
	}
	.section-title {
		font-size: 1rem;
		font-weight: 700;
		color: #495057;
		border-left: 4px solid #ffc107; /* Tông màu vàng cam của Pet Shop */
		padding-left: 10px;
		margin-bottom: 20px;
		margin-top: 10px;
	}
	.form-label {
		font-size: 0.85rem;
		color: #495057;
	}
	.avatar-preview {
		width: 150px;
		height: 150px;
		object-fit: cover;
		border-radius: 50%;
		border: 4px solid #ffc107; /* Viền màu đặc trưng Pet Shop */
		box-shadow: 0 4px 10px rgba(0,0,0,0.1);
	}
</style>

</head>

<body>
	<div class="wrapper">
		<!-- Sidebar -->
		<jsp:include page="/WEB-INF/views/backend/layout/sidebar.jsp"></jsp:include>
		
		<div class="main">
			<jsp:include page="/WEB-INF/views/backend/layout/navbar.jsp"></jsp:include>

			<main class="content">
				<div class="container-fluid p-0">

					<!-- Tiêu đề trang -->
					<div class="d-flex align-items-center mb-4">
						<h1 class="h3 mb-0" style="font-weight: 700; color: #212529;">👤 Chi tiết tài khoản thành viên</h1>
					</div>

					<div class="row">
						<div class="col-12">
							<div class="card form-card">
								<div class="card-body p-4 p-md-5">
									<sf:form class="form" action="${classpath }/admin/user/detail"
										method="get" modelAttribute="user"
										enctype="multipart/form-data">
										<div class="form-body">

											<sf:hidden path="id" />

											<!-- PHẦN 1: THÔNG TIN ĐĂNG NHẬP -->
											<div class="section-title">1. Thông tin đăng nhập</div>
											<div class="row">
												<div class="col-md-6">
													<div class="form-group mb-4">
														<label for="username" class="form-label fw-bold">Tên tài khoản</label>
														<!-- Thêm readonly="true" và bg-light để khóa bảo vệ -->
														<sf:input path="username" type="text" class="form-control bg-light"
															id="username" readonly="true"></sf:input>
													</div>
												</div>

												<div class="col-md-6">
													<div class="form-group mb-4">
														<label for="password" class="form-label fw-bold">Mật khẩu</label>
														<!-- Sửa lỗi chính tả type="passward" và khóa bảo vệ mật khẩu -->
														<sf:input path="password" type="password"
															class="form-control bg-light" id="password" readonly="true"></sf:input>
													</div>
												</div>
											</div>

											<!-- PHẦN 2: THÔNG TIN CÁ NHÂN -->
											<div class="section-title">2. Thông tin cá nhân</div>
											<div class="row">
												<div class="col-md-6">
													<div class="form-group mb-4">
														<label for="name" class="form-label fw-bold">Họ và tên</label>
														<sf:input path="name" type="text" class="form-control bg-light"
															id="name" readonly="true"></sf:input>
													</div>
												</div>

												<div class="col-md-6">
													<div class="form-group mb-4">
														<label for="mobile" class="form-label fw-bold">Số điện thoại</label>
														<sf:input path="mobile" type="text" class="form-control bg-light"
															id="mobile" readonly="true"></sf:input>
													</div>
												</div>
											</div>

											<div class="row">
												<div class="col-md-6">
													<div class="form-group mb-4">
														<label for="email" class="form-label fw-bold">Thư điện tử (Email)</label>
														<sf:input path="email" type="text" class="form-control bg-light"
															id="email" readonly="true"></sf:input>
													</div>
												</div>

												<div class="col-md-6">
													<div class="form-group mb-4">
														<label for="address" class="form-label fw-bold">Địa chỉ cư trú</label>
														<sf:input path="address" type="text" class="form-control bg-light"
															id="address" readonly="true"></sf:input>
													</div>
												</div>
											</div>

											<!-- PHẦN 3: NHẬT KÝ HỆ THỐNG -->
											<div class="section-title">3. Nhật ký và Trạng thái hệ thống</div>
											<div class="row">
												<div class="col-md-6">
													<div class="form-group mb-4">
														<label for="userCreateUser" class="form-label fw-bold">Nhân viên tạo</label>
														<!-- Thay thế custom-select lỗi thời và set disabled="true" -->
														<sf:select path="userCreateUser.id" class="form-select bg-light"
															id="userCreateUser" disabled="true">
															<sf:options items="${users }" itemValue="id"
																itemLabel="username"></sf:options>
														</sf:select>
													</div>
												</div>

												<div class="col-md-6">
													<div class="form-group mb-4">
														<label for="userUpdateUser" class="form-label fw-bold">Nhân viên cập nhật gần nhất</label>
														<sf:select path="userUpdateUser.id" class="form-select bg-light"
															id="userUpdateUser" disabled="true">
															<sf:options items="${users }" itemValue="id"
																itemLabel="username"></sf:options>
														</sf:select>
													</div>
												</div>
											</div>

											<div class="row">
												<div class="col-md-6">
													<div class="form-group mb-4">
														<label for="createDate" class="form-label fw-bold">Ngày tạo tài khoản</label>
														<sf:input path="createDate" class="form-control bg-light"
															type="date" id="createDate" readonly="true"></sf:input>
													</div>
												</div>

												<div class="col-md-6">
													<div class="form-group mb-4">
														<label for="updateDate" class="form-label fw-bold">Ngày cập nhật gần nhất</label>
														<sf:input path="updateDate" class="form-control bg-light"
															type="date" id="updateDate" readonly="true"></sf:input>
													</div>
												</div>
											</div>

											<div class="row">
												<div class="col-md-12">
													<div class="form-group mb-4">
														<label for="description" class="form-label fw-bold">Mô tả thông tin thêm</label>
														<sf:textarea path="description" id="description"
															class="form-control bg-light" rows="3" readonly="true"></sf:textarea>
													</div>
												</div>
											</div>

											<div class="row">
												<div class="col-md-4 col-lg-3">
													<div class="form-group mb-4">
														<label for="status" class="form-label fw-bold">Trạng thái tài khoản:</label>
														<sf:select path="status" class="form-select bg-light" id="status" disabled="true">
															<sf:option value="ACTIVE">Kích hoạt</sf:option>
															<sf:option value="INACTIVE">Không kích hoạt</sf:option>
														</sf:select>	
													</div>
												</div>
											</div>

											<!-- PHẦN 4: ẢNH ĐẠI DIỆN THÀNH VIÊN -->
											<div class="section-title">4. Ảnh đại diện thành viên</div>
											<div class="row mb-4">
												<div class="col-md-12">
													<div class="form-group">
														<c:choose>
															<c:when test="${not empty user.avatar}">
																<img src="${classpath }/FileUploads/${user.avatar }" class="avatar-preview" alt="Avatar">
															</c:when>
															<c:otherwise>
																<div class="avatar-preview d-flex align-items-center justify-content-center bg-light text-muted">
																	<span class="small">Chưa có ảnh</span>
																</div>
															</c:otherwise>
														</c:choose>
													</div>
												</div>
											</div>

											<!-- HÀNG NÚT QUAY LẠI -->
											<div class="row pt-3 border-top border-light">
												<div class="col-md-12">
													<div class="form-group mb-0">
														<a href="${classpath }/admin/user/list"
															class="btn btn-secondary px-4" role="button">Trở lại</a>
													</div>
												</div>
											</div>

										</div>
									</sf:form>
								</div>
							</div>
						</div>
					</div>

				</div>
			</main>

			<!-- Footer -->
			<jsp:include page="/WEB-INF/views/backend/layout/footer.jsp"></jsp:include>
		</div>
	</div>

	<jsp:include page="/WEB-INF/views/backend/layout/js.jsp"></jsp:include>

</body>

</html>