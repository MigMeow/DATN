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

<title>Chỉnh sửa tài khoản nhân viên | ${title }</title>
<!-- variables -->
<jsp:include page="/WEB-INF/views/common/variables.jsp"></jsp:include>
<!-- Custome css resource file -->
<jsp:include page="/WEB-INF/views/backend/layout/css.jsp"></jsp:include>
<link
	href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600&display=swap"
	rel="stylesheet">

<style>
	/* CSS tinh chỉnh giao diện Form Chỉnh Sửa Thân Thiện */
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
	.btn-pet-primary {
		background-color: #ffc107;
		border-color: #ffc107;
		color: #212529;
		font-weight: 600;
	}
	.btn-pet-primary:hover {
		background-color: #ffb300;
		border-color: #ffb300;
		color: #212529;
	}
	.form-label {
		font-size: 0.85rem;
		color: #495057;
	}
	.avatar-edit-preview {
		width: 100px;
		height: 100px;
		object-fit: cover;
		border-radius: 50%;
		border: 3px solid #ffc107;
		box-shadow: 0 4px 8px rgba(0,0,0,0.1);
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
						<h1 class="h3 mb-0" style="font-weight: 700; color: #212529;">👤 Chỉnh sửa tài khoản thành viên</h1>
					</div>

					<div class="row">
						<div class="col-12">
							<div class="card form-card">
								<div class="card-body p-4 p-md-5">
									<sf:form class="form"
										action="${classpath }/admin/user/edit-save" method="post"
										modelAttribute="user" enctype="multipart/form-data">
										<div class="form-body">

											<sf:hidden path="id" />

											<!-- PHẦN 1: THÔNG TIN ĐĂNG NHẬP -->
											<div class="section-title">1. Thông tin đăng nhập</div>
											<div class="row">
												<div class="col-md-6">
													<div class="form-group mb-4">
														<label for="username" class="form-label fw-bold">Tên tài khoản</label>
														<sf:input path="username" type="text" class="form-control"
															id="username" placeholder="Nhập tên tài khoản..."></sf:input>
													</div>
												</div>

												<div class="col-md-6">
													<div class="form-group mb-4">
														<label for="password" class="form-label fw-bold">Mật khẩu</label>
														<!-- Sửa lỗi logic type="passward" gây lộ mật khẩu -->
														<sf:input path="password" type="password"
															class="form-control" id="password" placeholder="Nhập mật khẩu mới..."></sf:input>
													</div>
												</div>
											</div>

											<!-- PHẦN 2: THÔNG TIN CÁ NHÂN -->
											<div class="section-title">2. Thông tin cá nhân người dùng</div>
											<div class="row">
												<div class="col-md-6">
													<div class="form-group mb-4">
														<label for="name" class="form-label fw-bold">Họ và tên</label>
														<sf:input path="name" type="text" class="form-control"
															id="name" placeholder="Họ và tên nhân viên..."></sf:input>
													</div>
												</div>

												<div class="col-md-6">
													<div class="form-group mb-4">
														<label for="mobile" class="form-label fw-bold">Số điện thoại</label>
														<sf:input path="mobile" type="text" class="form-control"
															id="mobile" placeholder="Nhập số điện thoại..."></sf:input>
													</div>
												</div>
											</div>

											<div class="row">
												<div class="col-md-6">
													<div class="form-group mb-4">
														<label for="email" class="form-label fw-bold">Email</label>
														<sf:input path="email" type="text" class="form-control"
															id="email" placeholder="Ví dụ: name@example.com"></sf:input>
													</div>
												</div>

												<div class="col-md-6">
													<div class="form-group mb-4">
														<label for="address" class="form-label fw-bold">Địa chỉ</label>
														<sf:input path="address" type="text" class="form-control"
															id="address" placeholder="Nhập địa chỉ nhà..."></sf:input>
													</div>
												</div>
											</div>

											<!-- PHẦN 3: NHẬT KÝ HỆ THỐNG -->
											<div class="section-title">3. Nhật ký và Trạng thái bán</div>
											<div class="row">
												<div class="col-md-6">
													<div class="form-group mb-4">
														<label for="userCreateUser" class="form-label fw-bold">Nhân viên tạo</label>
														<!-- Nâng cấp lên class form-select chuẩn Bootstrap 5 -->
														<sf:select path="userCreateUser.id" class="form-select"
															id="userCreateUser">
															<sf:options items="${users }" itemValue="id"
																itemLabel="username"></sf:options>
														</sf:select>
													</div>
												</div>

												<div class="col-md-6">
													<div class="form-group mb-4">
														<label for="userUpdateUser" class="form-label fw-bold">Nhân viên cập nhật</label>
														<sf:select path="userUpdateUser.id" class="form-select"
															id="userUpdateUser">
															<sf:options items="${users }" itemValue="id"
																itemLabel="username"></sf:options>
														</sf:select>
													</div>
												</div>
											</div>

											<div class="row">
												<div class="col-md-6">
													<div class="form-group mb-4">
														<label for="createDate" class="form-label fw-bold">Ngày tạo</label>
														<sf:input path="createDate" class="form-control"
															type="date" id="createDate"></sf:input>
													</div>
												</div>

												<div class="col-md-6">
													<div class="form-group mb-4">
														<label for="updateDate" class="form-label fw-bold">Ngày cập nhật</label>
														<sf:input path="updateDate" class="form-control"
															type="date" id="updateDate"></sf:input>
													</div>
												</div>
											</div>

											<div class="row">
												<div class="col-md-12">
													<div class="form-group mb-4">
														<label for="description" class="form-label fw-bold">Mô tả</label>
														<sf:textarea path="description" id="description"
															class="form-control" rows="3"
															placeholder="Nhập ghi chú thêm..."></sf:textarea>
													</div>
												</div>
											</div>

											<div class="row">
												<div class="col-md-4 col-lg-3">
													<div class="form-group mb-4">
														<label for="status" class="form-label fw-bold">Trạng thái bán:</label>
														<sf:select path="status" class="form-select" id="status">
															<sf:option value="ACTIVE">Kích hoạt</sf:option>
															<sf:option value="INACTIVE">Không kích hoạt</sf:option>
														</sf:select>
													</div>
												</div>
											</div>

											<!-- PHẦN 4: HÌNH ẢNH ĐẠI DIỆN VÀ TẢI ẢNH MỚI -->
											<div class="section-title">4. Ảnh đại diện tài khoản</div>
											<div class="row mb-4">
												<div class="col-md-12">
													<div class="form-group mb-4">
														<label for="avatarFile" class="form-label fw-bold">Thay ảnh đại diện mới</label> 
														<!-- Sửa lỗi logic loại bỏ multiple="multiple" vì avatar chỉ cần 1 ảnh duy nhất -->
														<input id="avatarFile" name="avatarFile" type="file" class="form-control">
														
														<!-- Tích hợp tính năng xem trước ảnh đại diện hiện có -->
														<c:if test="${not empty user.avatar}">
															<div class="mt-3">
																<span class="text-muted d-block small mb-2">Ảnh đại diện hiện tại:</span>
																<img src="${classpath }/FileUploads/${user.avatar }" class="avatar-edit-preview" alt="Avatar">
															</div>
														</c:if>
													</div>
												</div>
											</div>

											<!-- HÀNG NÚT ĐIỀU HƯỚNG -->
											<div class="row pt-3 border-top border-light">
												<div class="col-md-12">
													<div class="form-group mb-0">
														<a href="${classpath }/admin/user/list"
															class="btn btn-secondary px-4 me-2" role="button"> Trở lại </a>
														<button type="submit" class="btn btn-pet-primary px-4">Cập nhật tài khoản</button>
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