<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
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
	<meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no">
	<meta name="description" content="Responsive Admin và Dashboard Template based on Bootstrap 5">
	<meta name="author" content="AdminKit">
	<meta name="keywords" content="adminkit, bootstrap, bootstrap 5, admin, dashboard, template, responsive, css, sass, html, theme, front-end, ui kit, web">

	<link rel="preconnect" href="https://fonts.gstatic.com">
	<link rel="shortcut icon" href="${classpath }/backend/img/icons/icon-48x48.png" />

	<link rel="canonical" href="https://demo-basic.adminkit.io/pages-blank.html" />

	<title>Thêm tài khoản nhân viên mới | ${title }</title>
	<!-- variables -->
    <jsp:include page="/WEB-INF/views/common/variables.jsp"></jsp:include>
	<!-- Custome css resource file -->
    <jsp:include page="/WEB-INF/views/backend/layout/css.jsp"></jsp:include>
	<link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600&display=swap" rel="stylesheet">
	
	<style>
		/* CSS tinh chỉnh giao diện Form Thêm Mới Thân Thiện */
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
			border-left: 4px solid #ffc107; /* Tông màu vàng ấm áp của Pet Shop */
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
						<h1 class="h3 mb-0" style="font-weight: 700; color: #212529;">👤 Thêm tài khoản thành viên mới</h1>
					</div>

					<div class="row">
                        <div class="col-12">
                            <div class="card form-card">
                                <div class="card-body p-4 p-md-5">
                                    <sf:form class="form" action="${classpath }/admin/user/add-save" method="post" modelAttribute="user" enctype="multipart/form-data">
	                        		 <div class="form-body">
	                        		 
										<!-- PHẦN 1: PHÂN QUYỀN VÀ TRẠNG THÁI -->
										<div class="section-title">1. Phân quyền và Trạng thái</div>
	                        		 	<div class="row">
	                                    	<div class="col-md-6">
												<div class="form-group mb-4">
			                                        <label for="roleId" class="form-label fw-bold">Quyền hạn tài khoản</label>
			                                        <select class="form-select" id="roleId" name="roleId">
			                                        	<c:forEach items="${roles }" var="role">
															<!-- Sửa lỗi logic không hiển thị chữ của Option -->
			                                            	<option value="${role.id }">${role.name }</option>
			                                            </c:forEach>
			                                        </select>
                                        		</div>
	                                    	</div>
	                                    	
	                                    	<div class="col-md-6">
												<div class="form-group mb-4">
													<label for="status" class="form-label fw-bold">Trạng thái hoạt động:</label>
													<sf:select path="status" class="form-select" id="status">
														<sf:option value="ACTIVE">Kích hoạt</sf:option>
														<sf:option value="INACTIVE">Không kích hoạt</sf:option>
													</sf:select>		                                       
                                        		</div>
	                                    	</div>
										</div>
	                        		 
										<!-- PHẦN 2: THÔNG TIN ĐĂNG NHẬP -->
										<div class="section-title">2. Thông tin tài khoản đăng nhập</div>
	                        			<div class="row">
	                        		 		<div class="col-md-6">
												<div class="form-group mb-4">
			                                        <label for="username" class="form-label fw-bold">Tên tài khoản (Username)</label>
			                                        <sf:input path="username" type="text" class="form-control" id="username" placeholder="Nhập tên tài khoản đăng nhập..."></sf:input>
                                        		</div>
	                                    	</div>
	                                    	
	                        		 		<div class="col-md-6">
												<div class="form-group mb-4">
			                                        <label for="password" class="form-label fw-bold">Mật khẩu (Password)</label>
													<!-- Sửa lỗi logic viết sai chính tả type="passward" làm lộ mật khẩu -->
			                                        <sf:input path="password" type="password" class="form-control" id="password" placeholder="Nhập mật khẩu bảo mật..."></sf:input>
                                        		</div>
	                                    	</div>
										</div>
										
										<!-- PHẦN 3: THÔNG TIN CÁ NHÂN -->
										<div class="section-title">3. Thông tin cá nhân người dùng</div>
										<div class="row">
	                        		 		<div class="col-md-6">
												<div class="form-group mb-4">
			                                        <label for="name" class="form-label fw-bold">Họ và tên</label>
			                                        <sf:input path="name" type="text" class="form-control" id="name" placeholder="Nhập họ và tên đầy đủ..."></sf:input>
                                        		</div>
	                                    	</div>
	                                    	
	                        		 		<div class="col-md-6">
												<div class="form-group mb-4">
			                                        <label for="mobile" class="form-label fw-bold">Số điện thoại</label>
			                                        <sf:input path="mobile" type="text" class="form-control" id="mobile" placeholder="Nhập số điện thoại liên lạc..."></sf:input>
                                        		</div>
	                                    	</div>
										</div>
										
										<div class="row">
	                        		 		<div class="col-md-6">
												<div class="form-group mb-4">
			                                        <label for="email" class="form-label fw-bold">Thư điện tử (Email)</label>
			                                        <sf:input path="email" type="text" class="form-control" id="email" placeholder="Ví dụ: nhanvien@gmail.com"></sf:input>
                                        		</div>
	                                    	</div>
	                                    	
	                        		 		<div class="col-md-6">
												<div class="form-group mb-4">
			                                        <label for="address" class="form-label fw-bold">Địa chỉ cư trú</label>
			                                        <sf:input path="address" type="text" class="form-control" id="address" placeholder="Nhập địa chỉ nhà hiện tại..."></sf:input>
                                        		</div>
	                                    	</div>
										</div>
										
										<!-- PHẦN 4: NHẬT KÝ HỆ THỐNG -->
										<div class="section-title">4. Nhật ký hệ thống</div>
										<div class="row">
	                        		 		<div class="col-md-6">
												<div class="form-group mb-4">
			                                        <label for="userCreateUser" class="form-label fw-bold">Nhân viên tạo tài khoản</label>
			                                        <sf:select path="userCreateUser.id" class="form-select" id="userCreateUser">
			                                            <sf:options items="${users }" itemValue="id" itemLabel="username"></sf:options>
			                                        </sf:select>
                                        		</div>
	                                    	</div>
									
											<div class="col-md-6">
												<div class="form-group mb-4">
			                                        <label for="userUpdateUser" class="form-label fw-bold">Nhân viên cập nhật</label>
			                                        <sf:select path="userUpdateUser.id" class="form-select" id="userUpdateUser">
			                                            <sf:options items="${users }" itemValue="id" itemLabel="username"></sf:options>
			                                        </sf:select>
                                        		</div>
	                                    	</div>
										</div>
										
										<div class="row">
	                        		 		<div class="col-md-6">
												<div class="form-group mb-4">
			                                        <label for="createDate" class="form-label fw-bold">Ngày tạo tài khoản</label>
			                                        <sf:input path="createDate" class="form-control" type="date" id="createDate"></sf:input>
                                        		</div>
	                                    	</div>
									
											<div class="col-md-6">
												<div class="form-group mb-4">
			                                        <label for="updateDate" class="form-label fw-bold">Ngày cập nhật gần nhất</label>
			                                        <sf:input path="updateDate" class="form-control" type="date" id="updateDate"></sf:input>
                                        		</div>
	                                    	</div>
										</div>
										
										<div class="row">
	                        		 		<div class="col-md-12">
												<div class="form-group mb-4">
			                                        <label for="description" class="form-label fw-bold">Mô tả thông tin thêm</label>
			                                        <sf:textarea path="description" id="description"
																class="form-control" rows="3" placeholder="Nhập ghi chú hoặc mô tả về vai trò nhân viên này..."></sf:textarea>
                                        		</div>
	                                    	</div>
										</div>
										
										<div class="row">
	                        		 		<div class="col-md-12">
												<div class="form-group mb-4">
			                                        <label for="avatarFile" class="form-label fw-bold">Ảnh đại diện thành viên</label>
													<!-- Sửa lỗi logic loại bỏ multiple="multiple" vì mỗi user chỉ chọn 1 ảnh avatar duy nhất -->
                                    				<input id="avatarFile" name="avatarFile" type="file" class="form-control">
                                        		</div>
	                                    	</div>
										</div>
										
										<!-- KHU VỰC NÚT ĐIỀU HƯỚNG -->
										<div class="row pt-3 border-top border-light">
	                        		 		<div class="col-md-12">
												<div class="form-group mb-0">
			                                        <a href="${classpath }/admin/user/list" class="btn btn-secondary px-4 me-2" role="button">
			                                        	Trở lại
			                                        </a>
                                    				<button type="submit" class="btn btn-pet-primary px-4">Tạo tài khoản</button>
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