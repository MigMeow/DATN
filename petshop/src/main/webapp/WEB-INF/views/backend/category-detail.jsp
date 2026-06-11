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
	<title>Chi tiết danh mục Pet | ${title}</title>

	<jsp:include page="/WEB-INF/views/common/variables.jsp"></jsp:include>
	<jsp:include page="/WEB-INF/views/backend/layout/css.jsp"></jsp:include>
	<link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600&display=swap" rel="stylesheet">

	<style>
		.form-label { font-weight: 600; color: #495057; }
		.readonly-field { background-color: #f8f9fa !important; cursor: not-allowed; }
		.card-header-pet { background: #fff4e6; border-bottom: 1px solid #ffe8cc; }
		.badge-id { font-size: 0.9rem; background: #34495e; color: white; padding: 5px 10px; border-radius: 5px; }
	</style>
</head>

<body>
	<div class="wrapper">
		<jsp:include page="/WEB-INF/views/backend/layout/sidebar.jsp"></jsp:include>

		<div class="main">
			<jsp:include page="/WEB-INF/views/backend/layout/navbar.jsp"></jsp:include>

			<main class="content">
				<div class="container-fluid p-0">

					<div class="d-flex justify-content-between align-items-center mb-3">
						<h1 class="h3 mb-0">🐾 Chi tiết danh mục: <strong>${category.name}</strong></h1>
						<span class="badge-id">ID: #${category.id}</span>
					</div>

					<div class="row">
						<div class="col-12 col-xl-10">
							<div class="card">
								<div class="card-header card-header-pet">
									<h5 class="card-title mb-0 text-dark">Thông tin cập nhật</h5>
								</div>
								<div class="card-body">
									<sf:form action="${classpath}/admin/category/edit-save" method="post" 
											 modelAttribute="category">
										
										<%-- Quan trọng: Giữ ID để Server biết đang update bản ghi nào --%>
										<sf:hidden path="id" />

										<div class="row">
											<!-- Tên danh mục -->
											<div class="col-md-6">
												<div class="mb-4">
													<label class="form-label">Tên danh mục Pet</label>
													<sf:input path="name" class="form-control form-control-lg" placeholder="Ví dụ: Đồ chơi cho chó..." />
												</div>
											</div>

											<!-- Danh mục cha (MỚI THÊM) -->
											<div class="col-md-3">
												<div class="mb-4">
													<label class="form-label" for="parentCategory">Thuộc danh mục cha</label>
													<sf:select path="parent.id" class="form-select form-select-lg" id="parentCategory">
														<sf:option value="">--- Là danh mục gốc ---</sf:option>
														<!-- Hiển thị các danh mục hiện có để làm danh mục cha -->
														<sf:options items="${parentCategories}" itemValue="id" itemLabel="name" />
													</sf:select>
												</div>
											</div>

											<!-- Trạng thái -->
											<div class="col-md-3">
												<div class="mb-4">
													<label class="form-label">Trạng thái hiện tại</label>
													<sf:select path="status" class="form-select form-select-lg">
														<sf:option value="ACTIVE">Kích hoạt</sf:option>
														<sf:option value="INACTIVE">Tạm khóa</sf:option>
													</sf:select>
												</div>
											</div>
										</div>

										<div class="row">
											<!-- NGƯỜI TẠO: Để Readonly (Chỉ xem) -->
											<div class="col-md-6">
												<div class="mb-4">
													<label class="form-label text-muted">Người tạo hệ thống</label>
													<sf:select path="userCreateCategory.id" class="form-select readonly-field" onfocus="this.blur()">
														<sf:options items="${users}" itemValue="id" itemLabel="username" />
													</sf:select>
												</div>
											</div>
											<!-- NGƯỜI CẬP NHẬT: Cho phép chọn người vừa sửa -->
											<div class="col-md-6">
												<div class="mb-4">
													<label class="form-label">Người cập nhật cuối</label>
													<sf:select path="userUpdateCategory.id" class="form-select">
														<sf:options items="${users}" itemValue="id" itemLabel="username" />
													</sf:select>
												</div>
											</div>
										</div>

										<div class="row">
											<!-- NGÀY TẠO: Khóa không cho sửa -->
											<div class="col-md-6">
												<div class="mb-4">
													<label class="form-label text-muted">Ngày tạo ban đầu</label>
													<sf:input path="createDate" type="date" class="form-control readonly-field" readonly="true" />
												</div>
											</div>
											<!-- NGÀY CẬP NHẬT: Cho phép sửa -->
											<div class="col-md-6">
												<div class="mb-4">
													<label class="form-label">Ngày cập nhật chỉnh sửa</label>
													<sf:input path="updateDate" type="date" class="form-control" />
												</div>
											</div>
										</div>

										<div class="row">
											<div class="col-md-12">
												<div class="mb-4">
													<label class="form-label">Mô tả danh mục</label>
													<sf:textarea path="description" class="form-control" rows="3" />
												</div>
											</div>
										</div>

										<div class="mt-4 pt-2 border-top">
											<a href="${classpath}/admin/category/list" class="btn btn-secondary me-2">
												<i class="align-middle" data-feather="corner-up-left"></i> Trở về danh sách
											</a>
											<%-- NÚT CẬP NHẬT --%>
											<button type="submit" class="btn btn-warning px-4">
												<i class="align-middle" data-feather="save"></i> Lưu thay đổi
											</button>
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