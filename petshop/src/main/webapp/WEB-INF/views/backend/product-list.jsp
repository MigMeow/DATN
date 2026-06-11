<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!-- directive của JSTL -->
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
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

<title>Danh sách sản phẩm Pet Shop | ${title }</title>
<!-- variables -->
<jsp:include page="/WEB-INF/views/common/variables.jsp"></jsp:include>
<!-- Custome css resource file -->
<jsp:include page="/WEB-INF/views/backend/layout/css.jsp"></jsp:include>
<link
	href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600&display=swap"
	rel="stylesheet">

<style>
	/* Custom styling mang hơi hướng Pet Shop hiện đại */
	.pet-avatar {
		width: 48px;
		height: 48px;
		object-fit: cover;
		border-radius: 10px;
		border: 2px solid #f8f9fa;
		box-shadow: 0 4px 6px rgba(0,0,0,0.05);
	}
	.table th {
		font-weight: 600;
		text-transform: uppercase;
		font-size: 0.75rem;
		letter-spacing: 0.5px;
		background-color: #f8f9fa !important;
		color: #495057;
		padding: 12px 16px !important;
	}
	.table td {
		padding: 14px 16px !important;
		vertical-align: middle;
	}
	.badge-active {
		background-color: #d1e7dd;
		color: #0f5132;
		border: 1px solid #badbcc;
		font-size: 0.72rem;
		padding: 4px 8px;
		border-radius: 30px;
	}
	.badge-inactive {
		background-color: #f8d7da;
		color: #842029;
		border: 1px solid #f5c2c7;
		font-size: 0.72rem;
		padding: 4px 8px;
		border-radius: 30px;
	}
	.badge-hot {
		background-color: #fff3cd;
		color: #664d03;
		border: 1px solid #ffecb5;
		font-size: 0.72rem;
		padding: 4px 8px;
		border-radius: 30px;
	}
	.text-price {
		font-weight: 600;
		color: #dc3545;
	}
	.text-old-price {
		font-size: 0.75rem;
		text-decoration: line-through;
		color: #6c757d;
	}
	.product-name-title {
		font-weight: 600;
		color: #212529;
		margin-bottom: 2px;
	}
	.product-cat-sub {
		font-size: 0.72rem;
		color: #fd7e14; /* Tông màu cam ấm áp hơn cho Pet */
		font-weight: 500;
	}
	/* Custom Bộ lọc tìm kiếm */
	.filter-card {
		border: 1px solid #e9ecef;
		border-radius: 15px;
		background-color: #ffffff;
		box-shadow: 0 5px 15px rgba(0,0,0,0.02);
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

	/* CSS GIẢI QUYẾT LỖI CUỘN TRANG: Cố định cột Hành động (Sticky Column) */
	.table-responsive {
		position: relative;
		overflow-x: auto;
	}
	.sticky-action-col {
		position: -webkit-sticky;
		position: sticky;
		right: 0;
		background-color: #ffffff !important;
		z-index: 5;
		box-shadow: -8px 0 10px -5px rgba(0, 0, 0, 0.08); /* Đổ bóng nhẹ bên trái để phân tách */
	}
	th.sticky-action-col {
		background-color: #f8f9fa !important; /* Trùng màu nền với header chung */
		z-index: 6;
	}
	tr:hover .sticky-action-col {
		background-color: #f1f3f5 !important; /* Đổi màu nền khi hover dòng */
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

					<!-- Tiêu đề trang chính -->
					<div class="d-flex align-items-center justify-content-between mb-4">
						<h1 class="h3 mb-0" style="font-weight: 700; color: #212529;">🐶 Quản lý danh sách sản phẩm Pet Shop</h1>
						<a href="${classpath }/admin/product/add" class="btn btn-pet-primary px-4 py-2 shadow-sm">
							<i class="align-middle me-1" data-feather="plus-circle"></i> Thêm mới sản phẩm
						</a>
					</div>

					<!-- Bộ lọc Tìm kiếm nâng cao -->
					<div class="card filter-card mb-4">
						<div class="card-body p-4">
							<form action="${classpath }/admin/product/list" method="get">
								
								<!-- Input ẩn lưu trang hiện tại -->
								<input type="hidden" id="currentPage" name="currentPage" value="${productSearch.currentPage }" />

								<!-- Hàng thông tin tổng quan -->
								<div class="row align-items-center mb-3 pb-3 border-bottom border-light">
									<div class="col-md-6">
										<h5 class="card-title mb-0 text-muted">
											<i class="align-middle me-1" data-feather="pie-chart"></i> 
											Tổng số sản phẩm đang có: <strong class="text-dark">${productSearch.totalItems}</strong>
										</h5>
									</div>
								</div>

								<!-- Các ô tìm kiếm chính -->
								<div class="row g-3">
									<div class="col-md-3 col-lg-2">
										<label class="form-label small fw-bold text-muted">Trạng thái bán</label>
										<select class="form-select" id="status" name="status">
											<option value="ALL">Tất cả trạng thái</option>
											<option value="ACTIVE" <c:if test="${productSearch.status == 'ACTIVE' }">selected</c:if>>Kích hoạt</option>
											<option value="INACTIVE" <c:if test="${productSearch.status == 'INACTIVE' }">selected</c:if>>Không kích hoạt</option>
										</select>
									</div>

									<div class="col-md-3 col-lg-2">
										<label class="form-label small fw-bold text-muted">Danh mục sản phẩm</label>
										<select class="form-select" id="categoryId" name="categoryId">
											<option value="0">Tất cả danh mục</option>
											<c:forEach items="${categories }" var="category">
												<option value="${category.id }" <c:if test="${category.id eq productSearch.categoryId}">selected</c:if>>${category.name }</option>
											</c:forEach>
										</select>
									</div>

									<div class="col-md-3 col-lg-2">
										<label class="form-label small fw-bold text-muted">Từ ngày tạo</label>
										<input class="form-control" type="date" id="beginDate"
											name="beginDate" value="${productSearch.beginDate }" />
									</div>

									<div class="col-md-3 col-lg-2">
										<label class="form-label small fw-bold text-muted">Đến ngày tạo</label>
										<input class="form-control" type="date" id="endDate"
											name="endDate" value="${productSearch.endDate }" />
									</div>

									<div class="col-md-9 col-lg-3">
										<label class="form-label small fw-bold text-muted">Từ khóa tìm kiếm</label>
										<input type="text" class="form-control" id="keyword"
											name="keyword" placeholder="Nhập tên sản phẩm, mã..." value="${productSearch.keyword }" />
									</div>

									<div class="col-md-3 col-lg-1 d-flex align-items-end">
										<button type="submit" id="btnSearch" name="btnSearch"
											class="btn btn-dark w-100 py-2">Lọc</button>
									</div>
								</div>
							</form>
						</div>
					</div>

					<!-- Bảng Danh Sách Sản Phẩm Tối Ưu UI/UX -->
					<div class="card border-0 shadow-sm" style="border-radius: 15px; overflow: hidden;">
						<div class="card-body p-0">
							<div class="table-responsive">
								<table class="table table-hover align-middle mb-0" id="zero_config">
									<thead>
										<tr>
											<th class="text-center" style="width: 50px;">STT</th>
											<th style="width: 80px;">Mã SP</th>
											<th style="min-width: 200px;">Sản phẩm</th>
											<th style="min-width: 120px;">Quy cách / Kho</th>
											<th class="text-end" style="min-width: 100px;">Giá bán</th>
											<th style="min-width: 130px;">Nhật ký tạo</th>
											<th class="text-center" style="min-width: 100px;">Đặc điểm</th>
											<!-- Cột Hành động đã được thêm class sticky -->
											<th class="text-center sticky-action-col" style="width: 130px; min-width: 130px;">Hành động</th>
										</tr>
									</thead>
									<tbody>
										<c:forEach var="product" items="${products }" varStatus="loop">
											<tr>
												<!-- 1. STT -->
												<td class="text-center fw-bold text-muted">${loop.index + 1 }</td>
												
												<!-- 2. Mã SP -->
												<td class="fw-bold text-secondary">#${product.id }</td>
												
												<!-- 3. Sản phẩm -->
												<td>
													<div class="d-flex align-items-center">
														<c:choose>
															<c:when test="${not empty product.avatar}">
																<img src="${classpath }/FileUploads/${product.avatar }" class="pet-avatar me-3" alt="product">
															</c:when>
															<c:otherwise>
																<div class="pet-avatar me-3 bg-light d-flex align-items-center justify-content-center text-muted" style="font-size: 10px;">No image</div>
															</c:otherwise>
														</c:choose>
														<div>
															<div class="product-name-title text-truncate" style="max-width: 180px;" title="${product.name }">${product.name }</div>
															<span class="product-cat-sub">🧸 ${product.category.name }</span>
														</div>
													</div>
												</td>
												
												<!-- 4. Quy cách & Kho -->
												<td>
													<div class="small">
														<span class="text-muted">Size:</span> <span class="fw-bold text-dark">${not empty product.size ? product.size : 'N/A' }</span><br>
														<span class="text-muted">Kho:</span> <span class="badge bg-secondary-subtle text-secondary-emphasis fw-bold">${product.productQuantity } cái</span>
													</div>
												</td>
												
												<!-- 5. Giá cả -->
												<td class="text-end">
													<c:choose>
														<c:when test="${not empty product.salePrice && product.salePrice > 0}">
															<div class="text-price">
																<fmt:formatNumber value="${product.salePrice}" pattern="#,##0₫" />
															</div>
															<div class="text-old-price">
																<fmt:formatNumber value="${product.price}" pattern="#,##0₫" />
															</div>
														</c:when>
														<c:otherwise>
															<div class="text-price text-dark">
																<fmt:formatNumber value="${product.price}" pattern="#,##0₫" />
															</div>
														</c:otherwise>
													</c:choose>
												</td>

												<!-- ĐÃ BỎ CỘT MÔ TẢ NGẮN KHỎI BẢNG ĐỂ TRÁNH QUÁ TẢI KHÔNG GIAN -->
												
												<!-- 6. Nhật ký tạo -->
												<td>
													<div class="small">
														<span class="text-dark fw-bold">${product.userCreateProduct.username }</span><br>
														<span class="text-muted" style="font-size: 11px;">
															📅 <fmt:formatDate value="${product.createDate }" pattern="dd/MM/yyyy" />
														</span>
													</div>
												</td>

												<!-- 7. Trạng thái & Nổi bật -->
												<td class="text-center">
													<div class="d-flex flex-column gap-1 align-items-center">
														<c:choose>
															<c:when test="${product.status == 'ACTIVE' }">
																<span class="badge badge-active">Kích hoạt</span>
															</c:when>
															<c:otherwise>
																<span class="badge badge-inactive">Khóa</span>
															</c:otherwise>
														</c:choose>

														<c:if test="${product.isHot }">
															<span class="badge badge-hot">⭐ Nổi bật</span>
														</c:if>
													</div>
												</td>

												<!-- 8. Hành động (Được cố định ở rìa phải bằng class sticky-action-col) -->
												<td class="text-center sticky-action-col">
													<div class="btn-group" role="group">
														<a href="${classpath }/admin/product/detail/${product.id }"
															class="btn btn-sm btn-outline-info" title="Xem chi tiết">
															<i class="align-middle" data-feather="eye"></i>
														</a> 
														<a href="${classpath }/admin/product/edit/${product.id }"
															class="btn btn-sm btn-outline-primary" title="Sửa thông tin">
															<i class="align-middle" data-feather="edit-2"></i>
														</a> 
														<a href="${classpath }/admin/product/delete/${product.id }"
															class="btn btn-sm btn-outline-danger" title="Xóa sản phẩm"
															onclick="return confirm('Bạn có chắc chắn muốn xóa sản phẩm này không?')">
															<i class="align-middle" data-feather="trash"></i>
														</a>
													</div>
												</td>
											</tr>
										</c:forEach>
										<c:if test="${empty products}">
											<tr>
												<td colspan="8" class="text-center p-5 text-muted">
													<i class="align-middle me-2" data-feather="frown" style="width: 40px; height: 40px;"></i>
													<p class="mt-2 mb-0">Không tìm thấy sản phẩm phù hợp nào.</p>
												</td>
											</tr>
										</c:if>
									</tbody>
								</table>
							</div>
						</div>
						
						<!-- Phân trang cuối Card -->
						<div class="card-footer bg-white border-0 py-3 px-4">
							<div class="row align-items-center">
								<div class="col-md-6 text-muted small">
									Hiển thị tối đa <span class="fw-bold">${productSearch.sizeOfPage}</span> sản phẩm mỗi trang.
								</div>
								<div class="col-md-6 d-flex justify-content-end">
									<div id="paging"></div>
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
	
	<!-- Xử lý phân trang thông qua JS -->
	<script type="text/javascript">
		$(document).ready(function() {
			// Gán an toàn giá trị cho bộ lọc khi load trang
			var currentCategoryId = '${productSearch.categoryId != null ? productSearch.categoryId : 0}';
			$("#categoryId").val(currentCategoryId);
			
			// Khởi tạo Pagination
			$("#paging").pagination({
				currentPage: ${productSearch.currentPage != null ? productSearch.currentPage : 1}, 
				items: ${productSearch.totalItems != null ? productSearch.totalItems : 0}, 
				itemsOnPage: ${productSearch.sizeOfPage != null ? productSearch.sizeOfPage : 10},
				cssStyle: 'light-theme',
				onPageClick: function(pageNumber, event) {
					$('#currentPage').val(pageNumber);
					$('#btnSearch').trigger('click');
				}
			});
		});
	</script>

</body>

</html>