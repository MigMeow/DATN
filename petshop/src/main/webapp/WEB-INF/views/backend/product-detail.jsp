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
	content="Responsive Admin &amp; Dashboard Template based on Bootstrap 5">
<meta name="author" content="AdminKit">
<meta name="keywords"
	content="adminkit, bootstrap, bootstrap 5, admin, dashboard, template, responsive, css, sass, html, theme, front-end, ui kit, web">

<link rel="preconnect" href="https://fonts.gstatic.com">
<link rel="shortcut icon"
	href="${classpath }/backend/img/icons/icon-48x48.png" />

<link rel="canonical"
	href="https://demo-basic.adminkit.io/pages-blank.html" />

<title>Chi tiết sản phẩm Pet Shop | ${title }</title>
<!-- variables -->
<jsp:include page="/WEB-INF/views/common/variables.jsp"></jsp:include>
<!-- Custome css resource file -->
<jsp:include page="/WEB-INF/views/backend/layout/css.jsp"></jsp:include>
<link
	href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600&display=swap"
	rel="stylesheet">

<style>
	/* CSS phụ trợ hiển thị chi tiết sản phẩm */
	.detail-content-view {
		min-height: 150px;
		max-height: 400px;
		overflow-y: auto;
		border: 1px solid #ced4da;
		padding: 15px;
		background-color: #f8f9fa;
		border-radius: 0.375rem;
	}
	.product-detail-img {
		width: 120px;
		height: 120px;
		object-fit: cover;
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

					<h1 class="h1 mb-3" style="font-weight: 700;">Chi tiết sản phẩm</h1>

					<div class="container-fluid p-0">
						<div class="row">
							<div class="col-12">
								<div class="card border shadow-none">
									<div class="card-body">
										<sf:form class="form"
											action="${classpath }/admin/product/detail" method="get"
											modelAttribute="product">

											<div class="form-body">

												<sf:hidden path="id" />

												<div class="row">
													<div class="col-md-6">
														<div class="form-group mb-4">
															<label for="category" class="form-label fw-bold">Danh mục thú cưng / phụ kiện</label>
															<!-- Khóa bằng disabled="true" và sử dụng form-select -->
															<sf:select path="category.id" class="form-select bg-light"
																id="category" disabled="true">
																<sf:options items="${categories }" itemValue="id"
																	itemLabel="name"></sf:options>
															</sf:select>
														</div>
													</div>

													<div class="col-md-6">
														<div class="form-group mb-4">
															<label for="name" class="form-label fw-bold">Tên sản phẩm</label>
															<!-- Khóa bằng readonly="true" -->
															<sf:input path="name" type="text" class="form-control"
																id="name" readonly="true"></sf:input>
														</div>
													</div>
												</div>

												<div class="row">
													<div class="col-md-6">
														<div class="form-group mb-4">
															<label for="productQuantity" class="form-label fw-bold">Số lượng trong kho</label>
															<!-- Khóa bằng readonly="true" -->
															<sf:input path="productQuantity" type="number"
																class="form-control" id="productQuantity" readonly="true"></sf:input>
														</div>
													</div>

													<div class="col-md-6">
														<div class="form-group mb-4">
															<!-- Điều chỉnh tên nhãn size sang dạng Pet Shop -->
															<label for="size" class="form-label fw-bold">Trọng lượng / Kích thước (nếu có)</label>
															<!-- Khóa bằng readonly="true" -->
															<sf:input path="size" type="text" class="form-control"
																id="size" readonly="true"></sf:input>
														</div>
													</div>
												</div>

												<div class="row">
													<div class="col-md-6">
														<div class="form-group mb-4">
															<label for="price" class="form-label fw-bold">Giá bán gốc (đ)</label>
															<!-- Khóa bằng readonly="true" -->
															<sf:input path="price" type="number" id="price" class="form-control" readonly="true"></sf:input>
														</div>
													</div>

													<div class="col-md-6">
														<div class="form-group mb-4">
															<label for="salePrice" class="form-label fw-bold">Giá khuyến mãi (đ)</label>
															<!-- Khóa bằng readonly="true" -->
															<sf:input path="salePrice" type="number" id="salePrice" class="form-control" readonly="true"></sf:input>
														</div>
													</div>
												</div>

												<div class="row">
													<div class="col-md-6">
														<div class="form-group mb-4">
															<!-- Sửa 'for' và khóa select -->
															<label for="createBy" class="form-label fw-bold">Nhân viên tạo</label>
															<sf:select path="userCreateProduct.id"
																class="form-select bg-light" id="createBy" disabled="true">
																<sf:options items="${users }" itemValue="id"
																	itemLabel="username"></sf:options>
															</sf:select>
														</div>
													</div>

													<div class="col-md-6">
														<div class="form-group mb-4">
															<!-- Sửa 'for' và khóa select -->
															<label for="updateBy" class="form-label fw-bold">Nhân viên cập nhật</label>
															<sf:select path="userUpdateProduct.id"
																class="form-select bg-light" id="updateBy" disabled="true">
																<sf:options items="${users }" itemValue="id"
																	itemLabel="username"></sf:options>
															</sf:select>
														</div>
													</div>
												</div>

												<div class="row">
													<div class="col-md-6">
														<div class="form-group mb-4">
															<!-- Sửa 'for' -->
															<label for="createDate" class="form-label fw-bold">Ngày tạo</label>
															<sf:input path="createDate" class="form-control"
																type="date" id="createDate" readonly="true"></sf:input>
														</div>
													</div>

													<div class="col-md-6">
														<div class="form-group mb-4">
															<!-- Sửa 'for' -->
															<label for="updateDate" class="form-label fw-bold">Ngày cập nhật</label>
															<sf:input path="updateDate" class="form-control"
																type="date" id="updateDate" readonly="true"></sf:input>
														</div>
													</div>
												</div>

												<div class="row">
													<div class="col-md-12">
														<div class="form-group mb-4">
															<!-- Sửa 'for' -->
															<label for="shortDescription" class="form-label fw-bold">Mô tả ngắn</label>
															<sf:textarea path="shortDescription"
																id="shortDescription"
																class="form-control" rows="3" readonly="true"></sf:textarea>
														</div>
													</div>
												</div>

												<!-- HIỂN THỊ TRỰC TIẾP HTML MÔ TẢ CHI TIẾT: Loại bỏ hoàn toàn trình soạn thảo TinyMCE -->
												<div class="row">
													<div class="col-md-12">
														<div class="form-group mb-4">
															<label class="form-label fw-bold">Mô tả chi tiết sản phẩm</label>
															<div class="detail-content-view">
																${product.detailDescription}
															</div>
														</div>
													</div>
												</div>

												<div class="row">
													<div class="col-md-6">
														<!-- Dùng Switch Toggle khóa ở chế độ disabled -->
														<div class="form-check form-switch mb-4">
															<sf:checkbox path="isHot" class="form-check-input" id="isHot" disabled="true"></sf:checkbox>
															<label class="form-check-label fw-bold" for="isHot">Là sản phẩm nổi bật? (Hiển thị trang chủ)</label>
														</div>
													</div>
												</div>

												<div class="row">
													<div class="col-md-4 col-lg-3">
														<div class="form-group mb-4">
															<label for="status" class="form-label fw-bold">Trạng thái bán:</label>
															<sf:select path="status" class="form-select bg-light"
																id="status" disabled="true">
																<option value="ACTIVE"
																	<c:if test="${product.status == 'ACTIVE'}">selected</c:if>>Kích hoạt</option>
																<option value="INACTIVE"
																	<c:if test="${product.status == 'INACTIVE'}">selected</c:if>>Không kích hoạt</option>
															</sf:select>
														</div>
													</div>
												</div>

												<!-- KHU VỰC HIỂN THỊ HÌNH ẢNH SẢN PHẨM TINH TẾ -->
												<div class="row mb-4">
													<div class="col-md-4 mb-3 mb-md-0">
														<label class="form-label fw-bold d-block">Hình đại diện sản phẩm</label>
														<c:choose>
															<c:when test="${not empty product.avatar}">
																<img class="img-thumbnail" style="max-width: 250px; max-height: 250px; object-fit: cover;"
																	src="${classpath }/FileUploads/${product.avatar }" alt="Avatar">
															</c:when>
															<c:otherwise>
																<span class="text-muted small">Chưa có ảnh đại diện</span>
															</c:otherwise>
														</c:choose>
													</div>
													
													<div class="col-md-8">
														<label class="form-label fw-bold d-block">Các hình ảnh chi tiết khác</label>
														<div class="d-flex flex-wrap gap-2">
															<c:forEach items="${images}" var="image">
																<img class="img-thumbnail product-detail-img"
																	src="${classpath }/FileUploads/${image.path}"
																	alt="${image.title}">
															</c:forEach>
															<c:if test="${empty images}">
																<span class="text-muted small">Chưa có ảnh chi tiết khác</span>
															</c:if>
														</div>
													</div>
												</div>

												<div class="row pt-2">
													<div class="col-md-12">
														<div class="form-group">
															<a href="${classpath }/admin/product/list"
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
				</div>
			</main>

			<!-- Footer -->
			<jsp:include page="/WEB-INF/views/backend/layout/footer.jsp"></jsp:include>
		</div>
	</div>

	<jsp:include page="/WEB-INF/views/backend/layout/js.jsp"></jsp:include>
	
</body>

</html>