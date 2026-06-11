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

	<link rel="preconnect" href="https://fonts.gstatic.com">
	<link rel="shortcut icon" href="${classpath }/backend/img/icons/icon-48x48.png" />

	<title>Chỉnh sửa quyền quản trị | ${title }</title>
	<!-- variables -->
    <jsp:include page="/WEB-INF/views/common/variables.jsp"></jsp:include>
	<!-- Custome css resource file -->
    <jsp:include page="/WEB-INF/views/backend/layout/css.jsp"></jsp:include>
	<link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600&display=swap" rel="stylesheet">
	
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
						<h1 class="h3 mb-0" style="font-weight: 700; color: #212529;">🔑 Chỉnh sửa thông tin quyền</h1>
					</div>

					<div class="row">
                        <div class="col-12">
                            <div class="card form-card">
                                <div class="card-body p-4 p-md-5">
                                    <!-- ĐÃ BỎ enctype="multipart/form-data" do form này không có upload file -->
                                    <sf:form class="form" action="${classpath }/admin/role/edit-save" method="post" modelAttribute="role">
	                        		 <div class="form-body">
	                        		 
	                        		 	<!-- Khóa chính ID luôn luôn gửi lên -->
	                        		 	<sf:hidden path="id"/>
	                        		 	
	                        		 	<!-- ĐÃ THAY THẾ: Kiểm tra và binding dữ liệu kiểm toán an toàn bằng JSTL -->
										<c:if test="${not empty role.userCreateRole && role.userCreateRole.id != null}">
											<input type="hidden" name="userCreateRole.id" value="${role.userCreateRole.id}" />
										</c:if>
										
										<c:if test="${not empty role.userUpdateRole && role.userUpdateRole.id != null}">
											<input type="hidden" name="userUpdateRole.id" value="${role.userUpdateRole.id}" />
										</c:if>
										
										<c:if test="${role.createDate != null}">
											<input type="hidden" name="createDate" value="<fmt:formatDate value="${role.createDate}" pattern="yyyy-MM-dd" />" />
										</c:if>
										
										<c:if test="${role.updateDate != null}">
											<input type="hidden" name="updateDate" value="<fmt:formatDate value="${role.updateDate}" pattern="yyyy-MM-dd" />" />
										</c:if>
	                        		 	
										<!-- PHẦN 1: TÊN QUYỀN HẠN -->
										<div class="section-title">1. Định danh quyền hạn</div>
										<div class="row">
	                        		 		<div class="col-md-6">
												<div class="form-group mb-4">
			                                        <label for="name" class="form-label fw-bold">Tên quyền hạn</label>
			                                        <sf:input path="name" type="text" class="form-control" id="name" placeholder="Ví dụ: ROLE_ADMIN, ROLE_STAFF..."></sf:input>
			                                        <!-- Thêm thông báo lỗi validation -->
			                                        <sf:errors path="name" cssClass="text-danger small mt-1 d-block" />
                                        		</div>
	                                    	</div>
										</div>
										
										<!-- PHẦN 2: THIẾT LẬP NHẬT KÝ HỆ THỐNG (CHUYỂN THÀNH CHỈ ĐỌC - READ ONLY) -->
										<div class="section-title">2. Nhật ký hệ thống</div>
										<div class="row bg-light p-3 rounded mb-4 mx-0" style="font-size: 0.85rem;">
											<div class="col-md-6">
												<span class="text-muted d-block mb-1">
													👤 Nhân viên tạo lập: 
													<strong>
														<c:choose>
															<c:when test="${not empty role.userCreateRole.username}">${role.userCreateRole.username}</c:when>
															<c:otherwise>Hệ thống / Chưa xác định</c:otherwise>
														</c:choose>
													</strong>
												</span>
												<span class="text-muted d-block">
													📅 Ngày tạo hệ thống: 
													<strong>
														<c:choose>
															<c:when test="${role.createDate != null}"><fmt:formatDate value="${role.createDate}" pattern="dd/MM/yyyy HH:mm:ss"/></c:when>
															<c:otherwise>Chưa xác định</c:otherwise>
														</c:choose>
													</strong>
												</span>
											</div>
											<div class="col-md-6">
												<span class="text-muted d-block mb-1">
													👤 Nhân viên cập nhật: 
													<strong>
														<c:choose>
															<c:when test="${not empty role.userUpdateRole.username}">${role.userUpdateRole.username}</c:when>
															<c:otherwise>Chưa xác định</c:otherwise>
														</c:choose>
													</strong>
												</span>
												<span class="text-muted d-block">
													📅 Ngày cập nhật cuối: 
													<strong>
														<c:choose>
															<c:when test="${role.updateDate != null}"><fmt:formatDate value="${role.updateDate}" pattern="dd/MM/yyyy HH:mm:ss"/></c:when>
															<c:otherwise>Chưa cập nhật</c:otherwise>
														</c:choose>
													</strong>
												</span>
											</div>
										</div>
										
										<!-- PHẦN 3: MÔ TẢ VÀ TRẠNG THÁI -->
										<div class="section-title">3. Chi tiết mô tả và Trạng thái</div>
										<div class="row">
	                        		 		<div class="col-md-12">
												<div class="form-group mb-4">
			                                        <label for="description" class="form-label fw-bold">Mô tả chức năng của quyền</label>
			                                        <sf:textarea path="description" id="description"
																class="form-control" rows="3" placeholder="Mô tả quyền hạn..."></sf:textarea>
													<sf:errors path="description" cssClass="text-danger small mt-1 d-block" />
                                        		</div>
	                                    	</div>
										</div>
										
										<div class="row">
	                                    	<div class="col-md-4 col-lg-3">
												<div class="form-group mb-4">
													<label for="status" class="form-label fw-bold">Trạng thái hoạt động</label>
													<sf:select path="status" class="form-select" id="status">
														<sf:option value="ACTIVE">Kích hoạt</sf:option>
														<sf:option value="INACTIVE">Không kích hoạt</sf:option>
													</sf:select>		                                       
                                        		</div>
	                                    	</div>
										</div>
										
										<!-- HÀNG NÚT ĐIỀU HƯỚNG -->
										<div class="row pt-3 border-top border-light">
	                        		 		<div class="col-md-12">
												<div class="form-group mb-0">
			                                        <a href="${classpath }/admin/role/list" class="btn btn-secondary px-4 me-2" role="button">
			                                        	Trở lại
			                                        </a>
                                    				<button type="submit" class="btn btn-pet-primary px-4">Cập nhật quyền</button>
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