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
	<title>Chỉnh sửa danh mục | ${title}</title>

	<jsp:include page="/WEB-INF/views/common/variables.jsp"></jsp:include>
	<jsp:include page="/WEB-INF/views/backend/layout/css.jsp"></jsp:include>
	<link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600&display=swap" rel="stylesheet">

	<style>
		.form-label { font-weight: 600; color: #495057; }
		/* Style cho các trường không được sửa */
		.readonly-input { background-color: #e9ecef !important; opacity: 1; cursor: not-allowed; border: 1px dashed #ced4da; }
		.card-edit { border-top: 5px solid #f39c12; border-radius: 10px; }
		.error-text { color: #d9534f; font-size: 0.85rem; }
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
						<h1 class="h3 d-inline align-middle">🐾 Chỉnh sửa danh mục Pet Shop</h1>
						<nav aria-label="breadcrumb" class="d-inline-block ms-2">
							<ol class="breadcrumb bg-transparent p-0">
								<li class="breadcrumb-item"><a href="#">Danh mục</a></li>
								<li class="breadcrumb-item active">Chỉnh sửa</li>
							</ol>
						</nav>
					</div>

					<div class="row">
						<div class="col-12 col-lg-10">
							<div class="card card-edit">
								<div class="card-body">
									<sf:form action="${classpath}/admin/category/edit-save" method="post" 
											 modelAttribute="category" enctype="multipart/form-data">
										
										<%-- Quan trọng nhất: Giữ ID --%>
										<sf:hidden path="id" />

										<div class="row mb-4">
											<!-- Tên danh mục -->
											<div class="col-md-6">
												<label class="form-label" for="name">Tên danh mục thú cưng</label>
												<sf:input path="name" class="form-control form-control-lg" id="name" />
												<sf:errors path="name" cssClass="error-text" />
											</div>

											<!-- Danh mục cha -->
											<div class="col-md-3">
												<label class="form-label" for="parentCategory">Thuộc danh mục cha</label>
												<sf:select path="parent.id" class="form-select form-select-lg" id="parentCategory">
													<option value="">--- Là danh mục gốc ---</option>
													
													<!-- TỐI ƯU HÓA AN TOÀN: Chỉ hiển thị danh mục gốc thực sự, loại trừ chính nó và các con của nó -->
													<c:forEach items="${parentCategories}" var="parentCat">
														<c:if test="${empty parentCat.parent && parentCat.id != category.id}">
															<option value="${parentCat.id}" ${parentCat.id == category.parent.id ? 'selected' : ''}>
																📦 ${parentCat.name}
															</option>
														</c:if>
													</c:forEach>
												</sf:select>
											</div>

											<!-- Trạng thái -->
											<div class="col-md-3">
												<label class="form-label" for="status">Trạng thái</label>
												<sf:select path="status" class="form-select form-select-lg">
													<sf:option value="ACTIVE">✅ Đang hoạt động</sf:option>
													<sf:option value="INACTIVE">❌ Đang tạm ẩn</sf:option>
												</sf:select>
											</div>
										</div>

										<div class="row mb-4">
											<div class="col-md-6">
												<%-- NGƯỜI TẠO: Không cho sửa, chỉ để xem --%>
												<label class="form-label text-muted">Người tạo (Không thể sửa)</label>
												<sf:select path="userCreateCategory.id" class="form-select readonly-input" onfocus="this.blur()">
													<sf:options items="${users}" itemValue="id" itemLabel="username" />
												</sf:select>
											</div>
											<div class="col-md-6">
												<%-- NGƯỜI CẬP NHẬT: Cho phép sửa --%>
												<label class="form-label">Người cập nhật lần này</label>
												<sf:select path="userUpdateCategory.id" class="form-select">
													<sf:options items="${users}" itemValue="id" itemLabel="username" />
												</sf:select>
											</div>
										</div>

										<div class="row mb-4">
											<div class="col-md-6">
												<%-- NGÀY TẠO: Khóa cứng --%>
												<label class="form-label text-muted">Ngày khởi tạo</label>
												<sf:input path="createDate" type="date" class="form-control readonly-input" readonly="true" />
											</div>
											<div class="col-md-6">
												<%-- NGÀY CẬP NHẬT: Mặc định lấy ngày hôm nay --%>
												<label class="form-label">Ngày cập nhật</label>
												<sf:input path="updateDate" type="date" class="form-control" />
											</div>
										</div>

										<div class="row mb-4">
											<div class="col-md-12">
												<label class="form-label">Mô tả danh mục</label>
												<sf:textarea path="description" class="form-control" rows="3" placeholder="Thông tin thêm về danh mục..." />
											</div>
										</div>

										<div class="border-top pt-3 d-flex justify-content-between">
											<a href="${classpath}/admin/category/list" class="btn btn-outline-secondary">
												<i class="align-middle" data-feather="arrow-left"></i> Quay lại
											</a>
											<button type="submit" class="btn btn-primary px-5">
												<i class="align-middle" data-feather="check-circle"></i> Xác nhận Cập nhật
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