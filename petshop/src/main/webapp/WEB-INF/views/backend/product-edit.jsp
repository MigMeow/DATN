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

<link rel="preconnect" href="https://fonts.gstatic.com">
<link rel="shortcut icon"
	href="${classpath }/backend/img/icons/icon-48x48.png" />

<title>Chỉnh sửa sản phẩm Pet Shop | ${title }</title>
<!-- variables -->
<jsp:include page="/WEB-INF/views/common/variables.jsp"></jsp:include>
<!-- Custome css resource file -->
<jsp:include page="/WEB-INF/views/backend/layout/css.jsp"></jsp:include>
<link
	href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600&display=swap"
	rel="stylesheet">

<style>
	/* Đồng bộ tông màu ấm áp cho Pet Shop */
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
	.preview-container {
		display: flex;
		flex-wrap: wrap;
		gap: 8px;
		margin-top: 8px;
	}
	.preview-image {
		width: 80px;
		height: 80px;
		object-fit: cover;
		border-radius: 8px;
		border: 1px solid #dee2e6;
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

					<div class="d-flex align-items-center mb-4">
						<h1 class="h3 mb-0" style="font-weight: 700; color: #212529;">🐶 Chỉnh sửa sản phẩm Pet Shop</h1>
					</div>

					<div class="container-fluid p-0">
						<div class="row">
							<div class="col-12">
								<div class="card border-0 shadow-sm" style="border-radius: 15px;">
									<div class="card-body p-4">
										<sf:form class="form"
											action="${classpath }/admin/product/edit-save" method="post"
											modelAttribute="product" enctype="multipart/form-data">

											<div class="form-body">

												<!-- Khóa chính ẩn -->
												<sf:hidden path="id" />
												
												<!-- ẨN CÁC THÔNG TIN KIỂM TOÁN ĐỂ TRÁNH SỬA THỦ CÔNG (LOGIC BẢO MẬT) -->
												<sf:hidden path="userCreateProduct.id" />
												<sf:hidden path="userUpdateProduct.id" />
												<sf:hidden path="createDate" />
												<sf:hidden path="updateDate" />

												<div class="row">
													<div class="col-md-6">
														<div class="form-group mb-4">
															<label for="category" class="form-label fw-bold">Danh mục thú cưng / phụ kiện</label>
															
															<!-- PHẦN ĐÃ ĐƯỢC TỐI ƯU HÓA BẰNG THẺ OPTGROUP -->
															<sf:select path="category.id" class="form-select" id="category">
																<option value="">-- Chọn danh mục thú cưng / phụ kiện --</option>
																<c:forEach items="${categories}" var="cat">
																	<%-- Nếu là danh mục Cha (không có parent) --%>
																	<c:if test="${empty cat.parent}">
																		<optgroup label="📦 ${cat.name}">
																			<%-- Lặp qua để tìm các danh mục Con trực thuộc cha này --%>
																			<c:forEach items="${categories}" var="subCat">
																				<c:if test="${not empty subCat.parent && subCat.parent.id == cat.id}">
																					<option value="${subCat.id}" ${subCat.id == product.category.id ? 'selected' : ''}>
																						${subCat.name}
																					</option>
																				</c:if>
																			</c:forEach>
																		</optgroup>
																	</c:if>
																</c:forEach>
															</sf:select>
															<sf:errors path="category.id" cssClass="text-danger small mt-1 d-block"/>
														</div>
													</div>
													
													<div class="col-md-6">
														<div class="form-group mb-4">
															<label for="name" class="form-label fw-bold">Tên sản phẩm</label>
															<sf:input path="name" type="text" class="form-control"
																id="name" placeholder="Nhập tên sản phẩm thú cưng..."></sf:input>
															<sf:errors path="name" cssClass="text-danger small mt-1 d-block"/>
														</div>
													</div>
												</div>

												<div class="row">
													<div class="col-md-6">
														<div class="form-group mb-4">
															<label for="productQuantity" class="form-label fw-bold">Số lượng trong kho</label>
															<sf:input path="productQuantity" type="number" class="form-control"
																id="productQuantity" placeholder="Nhập số lượng sản phẩm"></sf:input>
															<sf:errors path="productQuantity" cssClass="text-danger small mt-1 d-block"/>
														</div>
													</div>

													<div class="col-md-6">
														<div class="form-group mb-4">
															<label for="size" class="form-label fw-bold">Trọng lượng / Kích thước (nếu có)</label>
															<sf:input path="size" type="text" id="size"
																class="form-control" placeholder="Ví dụ: 5kg, Size L, 500ml..."></sf:input>
														</div>
													</div>
												</div>

												<div class="row">
													<div class="col-md-6">
														<div class="form-group mb-4">
															<label for="price" class="form-label fw-bold">Giá bán gốc (đ)</label>
															<sf:input path="price" type="number" autocomplete="off"
																id="price" class="form-control"
																placeholder="Ví dụ: 150000"></sf:input>
															<sf:errors path="price" cssClass="text-danger small mt-1 d-block"/>
														</div>
													</div>

													<div class="col-md-6">
														<div class="form-group mb-4">
															<label for="salePrice" class="form-label fw-bold">Giá khuyến mãi (đ)</label>
															<sf:input path="salePrice" type="number"
																autocomplete="off" id="salePrice"
																class="form-control" placeholder="Ví dụ: 120000 (nếu có)"></sf:input>
															<sf:errors path="salePrice" cssClass="text-danger small mt-1 d-block"/>
														</div>
													</div>
												</div>

												<!-- CHỈ HIỂN THỊ ĐỂ XEM THÔNG TIN KIỂM TOÁN (READONLY), KHÔNG CHO SỬA -->
												<div class="row bg-light p-3 rounded mb-4 mx-0" style="font-size: 0.85rem;">
													<div class="col-md-6">
														<span class="text-muted d-block">Tạo bởi: <strong>${product.userCreateProduct.username}</strong></span>
														<span class="text-muted d-block mt-1">Ngày tạo: <strong><fmt:formatDate value="${product.createDate}" pattern="dd/MM/yyyy HH:mm:ss"/></strong></span>
													</div>
													<div class="col-md-6">
														<span class="text-muted d-block">Cập nhật lần cuối: <strong>${product.userUpdateProduct.username}</strong></span>
														<span class="text-muted d-block mt-1">Ngày cập nhật: <strong><fmt:formatDate value="${product.updateDate}" pattern="dd/MM/yyyy HH:mm:ss"/></strong></span>
													</div>
												</div>

												<div class="row">
													<div class="col-md-12">
														<div class="form-group mb-4">
															<label for="shortDescription" class="form-label fw-bold">Mô tả ngắn</label>
															<sf:textarea path="shortDescription"
																id="shortDescription"
																class="form-control" rows="3"
																placeholder="Nhập mô tả ngắn gọn về sản phẩm..."></sf:textarea>
														</div>
													</div>
												</div>

												<div class="row">
													<div class="col-md-12">
														<div class="form-group mb-4">
															<label for="detailDescription" class="form-label fw-bold">Mô tả chi tiết</label>
															<sf:textarea path="detailDescription"
																id="detailDescription"
																class="form-control" rows="3"
																placeholder="Mô tả chi tiết sản phẩm..."></sf:textarea>
														</div>
													</div>
												</div>

												<div class="row align-items-center">
													<div class="col-md-6">
														<!-- Checkbox Switch của Bootstrap 5 -->
														<div class="form-check form-switch mb-4">
															<sf:checkbox path="isHot" class="form-check-input" id="isHot"></sf:checkbox>
															<label class="form-check-label fw-bold" for="isHot">🔥 Là sản phẩm nổi bật? (Hiển thị trang chủ)</label>
														</div>
													</div>
													
													<div class="col-md-6">
														<div class="form-group mb-4">
															<label for="status" class="form-label fw-bold">Trạng thái bán</label>
															<sf:select path="status" class="form-select" id="status" style="max-width: 200px;">
																<sf:option value="ACTIVE">Kích hoạt</sf:option>
																<sf:option value="INACTIVE">Không kích hoạt</sf:option>
															</sf:select>
														</div>
													</div>
												</div>
	
												<!-- KHU VỰC QUẢN LÝ HÌNH ẢNH SẢN PHẨM -->
												<div class="row mb-5">
													<div class="col-md-6 mb-3 mb-md-0">
														<div class="form-group p-3 border rounded bg-white">
															<label for="avatarFile" class="form-label fw-bold text-primary">📸 Hình đại diện sản phẩm</label> 
															<input id="avatarFile" name="avatarFile" type="file" class="form-control mb-2" onchange="previewAvatar(this)">
															
															<!-- Vùng hiển thị ảnh xem trước động -->
															<div id="avatar-preview" class="preview-container"></div>

															<!-- Hiển thị ảnh đại diện hiện tại -->
															<c:if test="${not empty product.avatar}">
																<div class="mt-2 pt-2 border-top">
																	<span class="text-muted d-block small mb-1">Ảnh hiện tại trên server:</span>
																	<img class="img-thumbnail" style="max-width: 120px; max-height: 120px; object-fit: cover;"
																		src="${classpath }/FileUploads/${product.avatar }" alt="Avatar">
																</div>
															</c:if>
														</div>
													</div>

													<div class="col-md-6">
														<div class="form-group p-3 border rounded bg-white">
															<label for="imageFiles" class="form-label fw-bold text-success">🖼️ Album hình ảnh chi tiết (Chọn nhiều)</label> 
															<input id="imageFiles" name="imageFiles" type="file" class="form-control mb-2" multiple="multiple" onchange="previewMultipleImages(this)">
															
															<!-- Vùng hiển thị album xem trước động -->
															<div id="multiple-preview" class="preview-container"></div>

															<!-- Hiển thị các ảnh chi tiết hiện tại -->
															<c:if test="${not empty images}">
																<div class="mt-2 pt-2 border-top">
																	<span class="text-muted d-block small mb-1">Album hiện tại trên server:</span>
																	<div class="d-flex flex-wrap gap-2">
																		<c:forEach items="${images}" var="image">
																			<img class="img-thumbnail" style="width: 55px; height: 55px; object-fit: cover;"
																				src="${classpath }/FileUploads/${image.path}" alt="${image.title}">
																		</c:forEach>
																	</div>
																</div>
															</c:if>
														</div>
													</div>
												</div>

												<div class="row">
													<div class="col-md-12">
														<div class="form-group border-top pt-3">
															<a href="${classpath }/admin/product/list"
																class="btn btn-secondary px-4 me-2" role="button">Trở lại</a>
															<button type="submit" class="btn btn-pet-primary px-4">Cập nhật sản phẩm</button>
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

	<!-- Thư viện TinyMCE -->
	<script src="https://cdnjs.cloudflare.com/ajax/libs/tinymce/7.0.0/tinymce.min.js" crossorigin="anonymous"></script>
	<script>
		if (typeof tinymce !== 'undefined') {
			tinymce.init({
				selector : '#detailDescription',
				plugins : 'anchor autolink charmap codesample emoticons image link lists media searchreplace table visualblocks wordcount',
				toolbar : 'undo redo | blocks fontfamily fontsize | bold italic underline strikethrough | link image media table | align lineheight | numlist bullist indent outdent | emoticons charmap | removeformat',
				height: 320,
				branding: false
			});
		} else {
			console.warn("Không thể kết nối tới thư viện TinyMCE.");
		}

		// JAVASCRIPT XỬ LÝ XEM TRƯỚC HÌNH ẢNH (REAL-TIME PREVIEW)
		function previewAvatar(input) {
			const container = document.getElementById('avatar-preview');
			container.innerHTML = ''; // Reset vùng xem trước cũ
			if (input.files && input.files[0]) {
				const reader = new FileReader();
				reader.onload = function(e) {
					const img = document.createElement('img');
					img.src = e.target.result;
					img.className = 'preview-image';
					container.appendChild(img);
				};
				reader.readAsDataURL(input.files[0]);
			}
		}

		function previewMultipleImages(input) {
			const container = document.getElementById('multiple-preview');
			container.innerHTML = ''; // Reset vùng xem trước cũ
			if (input.files) {
				Array.from(input.files).forEach(file => {
					const reader = new FileReader();
					reader.onload = function(e) {
						const img = document.createElement('img');
						img.src = e.target.result;
						img.className = 'preview-image';
						container.appendChild(img);
					};
					reader.readAsDataURL(file);
				});
			}
		}
	</script>
</body>

</html>