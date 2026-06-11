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

<title>Thêm sản phẩm Pet Shop mới | ${title }</title>
<!-- variables -->
<jsp:include page="/WEB-INF/views/common/variables.jsp"></jsp:include>
<!-- Custome css resource file -->
<jsp:include page="/WEB-INF/views/backend/layout/css.jsp"></jsp:include>
<link
	href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600&display=swap"
	rel="stylesheet">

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
						<h1 class="h3 mb-0" style="font-weight: 700; color: #212529;">🐶 Thêm sản phẩm thú cưng mới</h1>
					</div>

					<div class="container-fluid p-0">
						<div class="row">
							<div class="col-12">
								<div class="card form-card">
									<div class="card-body p-4 p-md-5">
										<sf:form class="form"
											action="${classpath }/admin/product/add-save" method="post"
											modelAttribute="product" enctype="multipart/form-data">

											<div class="form-body">
												
												<!-- PHẦN 1: THÔNG TIN CƠ BẢN -->
												<div class="section-title">1. Thông tin cơ bản sản phẩm</div>
												<div class="row">
													<div class="col-md-6">
														<div class="form-group mb-4">
															<label for="category" class="form-label fw-bold">Danh mục thú cưng / phụ kiện</label>
															
															<!-- TỐI ƯU HÓA: Phân nhóm danh mục cha con trực quan -->
															<sf:select path="category.id" class="form-select" id="category">
																<option value="">-- Chọn danh mục thú cưng / phụ kiện --</option>
																<c:forEach items="${categories}" var="cat">
																	<%-- Nếu là danh mục Cha (không có parent) --%>
																	<c:if test="${empty cat.parent}">
																		<optgroup label="📦 ${cat.name}">
																			<%-- Lặp qua các danh mục Con trực thuộc cha này --%>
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
																id="name" placeholder="Ví dụ: Thức ăn hạt cho mèo, Chuồng chó inox, Xương gặm..."></sf:input>
														</div>
													</div>
												</div>

												<!-- PHẦN 2: THÔNG SỐ VÀ GIÁ CẢ -->
												<div class="section-title">2. Quy cách, Số lượng và Giá cả</div>
												<div class="row">
													<div class="col-md-6">
														<div class="form-group mb-4">
															<label for="productQuantity" class="form-label fw-bold">Số lượng nhập kho</label>
															<sf:input path="productQuantity" type="number"
																class="form-control" id="productQuantity"
																placeholder="Nhập số lượng sản phẩm"></sf:input>
														</div>
													</div>

													<div class="col-md-6">
														<div class="form-group mb-4">
															<label for="size" class="form-label fw-bold">Trọng lượng / Kích thước (nếu có)</label>
															<sf:input path="size" type="text" id="size"
																class="form-control" placeholder="Ví dụ: 1.5kg, Size L, 60x40cm..."></sf:input>
														</div>
													</div>
												</div>

												<div class="row">
													<div class="col-md-6">
														<div class="form-group mb-4">
															<label for="price" class="form-label fw-bold">Giá bán gốc (đ)</label>
															<sf:input path="price" type="number" autocomplete="off"
																id="price" class="form-control"
																placeholder="Nhập giá bán gốc (Ví dụ: 150000)"></sf:input>
														</div>
													</div>

													<div class="col-md-6">
														<div class="form-group mb-4">
															<label for="salePrice" class="form-label fw-bold">Giá khuyến mãi (đ)</label>
															<sf:input path="salePrice" type="number"
																autocomplete="off" id="salePrice"
																class="form-control" placeholder="Để trống nếu không giảm giá"></sf:input>
														</div>
													</div>
												</div>

												<!-- PHẦN 3: THIẾT LẬP HỆ THỐNG -->
												<div class="section-title">3. Nhật ký và Trạng thái bán</div>
												<div class="row">
													<div class="col-md-6">
														<div class="form-group mb-4">
															<label for="createBy" class="form-label fw-bold">Nhân viên tạo</label>
															<sf:select path="userCreateProduct.id"
																class="form-select" id="createBy">
																<sf:options items="${users }" itemValue="id"
																	itemLabel="username"></sf:options>
															</sf:select>
														</div>
													</div>

													<div class="col-md-6">
														<div class="form-group mb-4">
															<label for="updateBy" class="form-label fw-bold">Nhân viên cập nhật</label>
															<sf:select path="userUpdateProduct.id"
																class="form-select" id="updateBy">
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

												<div class="row align-items-center mb-4">
													<div class="col-md-6">
														<!-- Switch gạt Bootstrap 5 tiện lợi -->
														<div class="form-check form-switch">
															<sf:checkbox path="isHot" class="form-check-input" id="isHot"></sf:checkbox>
															<label class="form-check-label fw-bold" for="isHot">Đánh dấu là sản phẩm nổi bật? (Hiển thị trang chủ)</label>
														</div>
													</div>
													
													<div class="col-md-6">
														<div class="form-group">
															<label for="status" class="form-label fw-bold m-0 me-2">Trạng thái bán:</label>
															<sf:select path="status" class="form-select d-inline-block w-auto" id="status">
																<sf:option value="ACTIVE">Kích hoạt</sf:option>
																<sf:option value="INACTIVE">Không kích hoạt</sf:option>
															</sf:select>
														</div>
													</div>
												</div>

												<!-- PHẦN 4: HÌNH ẢNH VÀ MÔ TẢ -->
												<div class="section-title">4. Hình ảnh và Mô tả chi tiết</div>
												
												<!-- Gộp khu vực chọn hình ảnh gọn gàng -->
												<div class="row mb-4">
													<div class="col-md-6">
														<div class="form-group">
															<label for="avatarFile" class="form-label fw-bold">Hình đại diện sản phẩm</label> 
															<input id="avatarFile" name="avatarFile" type="file" class="form-control">
														</div>
													</div>
													<div class="col-md-6">
														<div class="form-group">
															<label for="imageFiles" class="form-label fw-bold">Hình ảnh chi tiết khác (Chọn được nhiều ảnh cùng lúc)</label> 
															<input id="imageFiles" name="imageFiles" type="file" class="form-control" multiple="multiple">
														</div>
													</div>
												</div>

												<div class="row">
													<div class="col-md-12">
														<div class="form-group mb-4">
															<label for="shortDescription" class="form-label fw-bold">Mô tả ngắn sản phẩm</label>
															<sf:textarea path="shortDescription"
																id="shortDescription"
																class="form-control" rows="3"
																placeholder="Nhập đoạn mô tả nhanh gọn để hiển thị ở danh mục sản phẩm bên ngoài trang chủ..."></sf:textarea>
														</div>
													</div>
												</div>

												<div class="row">
													<div class="col-md-12">
														<div class="form-group mb-4">
															<label for="detailDescription" class="form-label fw-bold">Bài viết giới thiệu chi tiết sản phẩm</label>
															<sf:textarea path="detailDescription"
																id="detailDescription"
																class="form-control" rows="10"
																placeholder="Nhập thông tin chi tiết về sản phẩm (hướng dẫn sử dụng, công dụng, thành phần...)"></sf:textarea>
														</div>
													</div>
												</div>

												<!-- KHU VỰC NÚT ĐIỀU HƯỚNG -->
												<div class="row pt-3 border-top border-light">
													<div class="col-md-12">
														<div class="form-group">
															<a href="${classpath }/admin/product/list"
																class="btn btn-secondary px-4 me-2" role="button">Trở lại</a>
															<button type="submit" class="btn btn-pet-primary px-4">Thêm sản phẩm</button>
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
	
	<!-- Di chuyển thư viện TinyMCE xuống cuối trang để tối ưu tốc độ load và sử dụng CDN không lỗi bản quyền -->
	<script src="https://cdnjs.cloudflare.com/ajax/libs/tinymce/7.0.0/tinymce.min.js" crossorigin="anonymous"></script>
	<script>
		if (typeof tinymce !== 'undefined') {
			tinymce.init({
				selector : '#detailDescription',
				plugins : 'anchor autolink charmap codesample emoticons image link lists media searchreplace table visualblocks wordcount',
				toolbar : 'undo redo | blocks fontfamily fontsize | bold italic underline strikethrough | link image media table | align lineheight | numlist bullist indent outdent | emoticons charmap | removeformat',
				height: 350,
				branding: false
			});
		} else {
			console.warn("Không thể tải thư viện TinyMCE.");
		}
	</script>
</body>

</html>