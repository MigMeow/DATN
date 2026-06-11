<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@ taglib prefix="sf" uri="http://www.springframework.org/tags/form"%>

<!DOCTYPE html>
<html lang="vi">

<head>
	<meta charset="utf-8">
	<meta http-equiv="X-UA-Compatible" content="IE=edge">
	<meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no">
	<title>Thêm Danh Mục Pet Shop | ${title}</title>

	<jsp:include page="/WEB-INF/views/common/variables.jsp"></jsp:include>
	<jsp:include page="/WEB-INF/views/backend/layout/css.jsp"></jsp:include>
	<link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600&display=swap" rel="stylesheet">

	<style>
		.form-label { font-weight: 600; color: #495057; }
		.error-msg { color: #d9534f; font-size: 0.85rem; margin-top: 5px; display: block; }
		.card { border-radius: 15px; box-shadow: 0 0 20px rgba(0,0,0,0.05); }
		.btn-pet { background-color: #f39c12; border: none; color: white; padding: 10px 25px; }
		.btn-pet:hover { background-color: #e67e22; }
	</style>
</head>

<body>
	<div class="wrapper">
		<jsp:include page="/WEB-INF/views/backend/layout/sidebar.jsp"></jsp:include>

		<div class="main">
			<jsp:include page="/WEB-INF/views/backend/layout/navbar.jsp"></jsp:include>

			<main class="content">
				<div class="container-fluid p-0">

					<div class="mb-3">
						<h1 class="h3 d-inline align-middle">🐾 Quản lý Danh mục Pet Shop</h1>
						<p class="text-muted">Thêm nhóm sản phẩm mới cho các thú cưng.</p>
					</div>

					<div class="row">
						<div class="col-12 col-xl-10">
							<div class="card">
								<div class="card-header">
									<h5 class="card-title mb-0">Thông tin danh mục</h5>
								</div>
								<div class="card-body">
									<sf:form action="${classpath}/admin/category/add-save" method="post" 
											 modelAttribute="category" enctype="multipart/form-data">
										
										<div class="row">
											<!-- Tên danh mục -->
											<div class="col-md-6">
												<div class="mb-4">
													<label class="form-label" for="name">Tên danh mục (Ví dụ: Đồ ăn cho mèo, Phụ kiện chó cảnh...)</label>
													<sf:input path="name" class="form-control form-control-lg" 
															  id="name" placeholder="Nhập tên danh mục..." />
													<sf:errors path="name" cssClass="error-msg" />
												</div>
											</div>
											
											<!-- Danh mục cha (ĐÃ TỐI ƯU HÓA) -->
											<div class="col-md-3">
												<div class="mb-4">
													<label class="form-label" for="parentCategory">Thuộc danh mục cha</label>
													<sf:select path="parent.id" class="form-select form-select-lg" id="parentCategory">
														<option value="">--- Là danh mục gốc ---</option>
														
														<!-- TỐI ƯU HÓA: Chỉ lấy những danh mục gốc (chưa có parent) làm danh mục cha -->
														<c:forEach items="${parentCategories}" var="parentCat">
															<c:if test="${empty parentCat.parent}">
																<option value="${parentCat.id}">
																	📦 ${parentCat.name}
																</option>
															</c:if>
														</c:forEach>
													</sf:select>
												</div>
											</div>
											
											<!-- Trạng thái -->
											<div class="col-md-3">
												<div class="mb-4">
													<label class="form-label" for="status">Trạng thái hiển thị</label>
													<sf:select path="status" class="form-select form-select-lg">
														<sf:option value="ACTIVE">Kích hoạt (Hiện)</sf:option>
														<sf:option value="INACTIVE">Khóa (Ẩn)</sf:option>
													</sf:select>
												</div>
											</div>
										</div>

										<div class="row">
											<!-- Người tạo - Thường lấy tự động từ Session -->
											<div class="col-md-6">
												<div class="mb-4">
													<label class="form-label">Người chịu trách nhiệm</label>
													<sf:select path="userCreateCategory.id" class="form-select">
														<sf:options items="${users}" itemValue="id" itemLabel="username" />
													</sf:select>
												</div>
											</div>
											<!-- Ngày tạo -->
											<div class="col-md-6">
												<div class="mb-4">
													<label class="form-label">Ngày thiết lập</label>
													<sf:input path="createDate" type="date" class="form-control" />
													<sf:errors path="createDate" cssClass="error-msg" />
												</div>
											</div>
										</div>

										<div class="row">
											<!-- Mô tả -->
											<div class="col-md-12">
												<div class="mb-4">
													<label class="form-label">Mô tả chi tiết</label>
													<sf:textarea path="description" class="form-control" rows="4" 
																 placeholder="Mô tả về nhóm sản phẩm này..." />
												</div>
											</div>
										</div>

										<hr>

										<div class="row mt-3">
											<div class="col-md-12 text-end">
												<a href="${classpath}/admin/category/list" class="btn btn-light me-2">
													<i class="align-middle" data-feather="arrow-left"></i> Quay lại
												</a>
												<button type="submit" class="btn btn-pet">
													<i class="align-middle" data-feather="plus-circle"></i> Xác nhận thêm mới
												</button>
											</div>
										</div>

									</sf:form>
								</div>
							</div>
						</div>
					</div>

				</div>
			</main>

			<jsp:include page="/WEB-INF/views/backend/layout/footer.jsp"></jsp:include>
		</div>
	</div>

	<jsp:include page="/WEB-INF/views/backend/layout/js.jsp"></jsp:include>
</body>
</html>