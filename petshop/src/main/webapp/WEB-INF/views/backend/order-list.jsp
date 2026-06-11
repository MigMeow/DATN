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
<meta name="keywords"
	content="adminkit, bootstrap, bootstrap 5, admin, dashboard, template, responsive, css, sass, html, theme, front-end, ui kit, web">

<link rel="preconnect" href="https://fonts.gstatic.com">
<link rel="shortcut icon"
	href="${classpath}/backend/img/icons/icon-48x48.png" />

<link rel="canonical"
	href="https://demo-basic.adminkit.io/pages-blank.html" />

<title>Danh sách đơn hàng Pet Shop | ${title}</title>
<!-- variables -->
<jsp:include page="/WEB-INF/views/common/variables.jsp"></jsp:include>
<!-- Custome css resource file -->
<jsp:include page="/WEB-INF/views/backend/layout/css.jsp"></jsp:include>
<link
	href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600&display=swap"
	rel="stylesheet">

<style>
    /* Đồng bộ phong cách chuyên nghiệp */
    .table { 
        vertical-align: middle; 
    }
    .filter-section { 
        background: #f8f9fa; 
        border-radius: 10px; 
        padding: 20px; 
        border: 1px solid #e9ecef; 
    }
    .btn-action { 
        width: 32px; 
        height: 32px; 
        padding: 0; 
        display: inline-flex; 
        align-items: center; 
        justify-content: center; 
        border-radius: 5px; 
        margin: 2px; 
        transition: all 0.2s ease;
    }
    .btn-action:hover {
        transform: translateY(-1px);
        box-shadow: 0 4px 6px rgba(0,0,0,0.1);
    }
    .product-img-mini { 
        width: 45px; 
        height: 45px; 
        object-fit: cover; 
        border-radius: 6px; 
        border: 1px solid #dee2e6;
    }
    .badge-status { 
        font-size: 0.75rem; 
        padding: 0.3em 0.6em; 
        border-radius: 5px;
        display: inline-block;
    }

    /* CSS tối ưu cuộn bảng và Ghim cố định cột Hành động bên phải */
    .table-responsive {
        position: relative;
        overflow-x: auto;
    }
    .sticky-col-header-right {
        position: sticky !important;
        right: 0;
        background-color: #f8f9fa !important;
        z-index: 3;
        box-shadow: -6px 0 10px -5px rgba(0, 0, 0, 0.12);
    }
    .sticky-col-body-right {
        position: sticky !important;
        right: 0;
        background-color: #ffffff !important;
        z-index: 2;
        box-shadow: -6px 0 10px -5px rgba(0, 0, 0, 0.12);
    }
    tr:hover .sticky-col-body-right {
        background-color: #f1f3f5 !important; 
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

					<div class="d-flex justify-content-between align-items-center mb-4">
						<h1 class="h3 mb-0">📦 Quản lý <strong>Đơn hàng Pet Shop</strong></h1>
					</div>

					<div class="card border shadow-none">
						<div class="card-body">
							<form action="${classpath}/admin/order/list" method="get" id="formSearch">
								<!-- Chuyển currentPage thành trường ẩn -->
								<input type="hidden" id="currentPage" name="currentPage" value="${saleOrderSearch.currentPage}" />

								<div class="filter-section mb-4">
									<div class="row mb-3 align-items-center">
										<div class="col-md-6">
											<h3 class="mb-0" style="font-size: 1.1rem; font-weight: 600;">
												Tổng số đơn hàng: <span class="text-primary">${saleOrderSearch.totalItems}</span>
											</h3>
										</div>
										<div class="col-md-6 text-md-end">
											<button type="button" class="btn btn-outline-secondary btn-sm" onclick="clearFilters()">
												<i class="align-middle me-1" data-feather="refresh-cw" style="width: 14px; height: 14px;"></i>Xóa bộ lọc
											</button>
										</div>
									</div>

									<!-- Khu vực tìm kiếm/lọc -->
									<div class="row g-3">
										<div class="col-md-3">
											<label class="form-label small fw-bold">Trạng thái đơn</label>
											<select class="form-select" id="status" name="status">
												<option value="ALL">Tất cả đơn hàng</option>
												<option value="PENDING_PROCESSING" <c:if test="${saleOrderSearch.status == 'PENDING_PROCESSING'}">selected</c:if>>Chờ xác nhận</option>
												<option value="PROCESSED" <c:if test="${saleOrderSearch.status == 'PROCESSED'}">selected</c:if>>Đã xác nhận</option>
												<option value="ON_DELIVERY" <c:if test="${saleOrderSearch.status == 'ON_DELIVERY'}">selected</c:if>>Đang giao hàng</option>
												<option value="DELIVERED" <c:if test="${saleOrderSearch.status == 'DELIVERED'}">selected</c:if>>Đã giao hàng</option>
												<option value="PAID" <c:if test="${saleOrderSearch.status == 'PAID'}">selected</c:if>>Đã thanh toán</option>
												<option value="UNPAID" <c:if test="${saleOrderSearch.status == 'UNPAID'}">selected</c:if>>Chưa thanh toán</option>
												<option value="CANCELED" <c:if test="${saleOrderSearch.status == 'CANCELED'}">selected</c:if>>Hủy đơn hàng</option>
											</select>
										</div>

										<div class="col-md-3">
											<label class="form-label small fw-bold">Từ ngày - Đến ngày</label>
											<div class="input-group">
												<input class="form-control" type="date" id="beginDate" name="beginDate" value="${saleOrderSearch.beginDate}" />
												<span class="input-group-text">~</span>
												<input class="form-control" type="date" id="endDate" name="endDate" value="${saleOrderSearch.endDate}" />
											</div>
										</div>

										<div class="col-md-4">
											<label class="form-label small fw-bold">Tìm kiếm từ khóa</label>
											<input type="text" class="form-control" id="keyword" name="keyword" 
												   placeholder="Tìm mã đơn, tên, sđt khách hàng..." 
												   value="<c:out value='${saleOrderSearch.keyword}' />" />
										</div>

										<div class="col-md-2 d-flex align-items-end">
											<button type="submit" id="btnSearch" class="btn btn-dark w-100">
												<i class="align-middle me-1" data-feather="search"></i>Tìm kiếm
											</button>
										</div>
									</div>
								</div>

								<!-- Bảng Danh sách Đơn hàng đã Tối ưu hóa cột -->
								<div class="table-responsive">
									<table id="zero_config" class="table table-hover my-0">
										<thead>
											<tr>
												<th class="text-center" style="width: 60px;">STT</th>
												<th>Thông tin đơn hàng</th>
												<th>Khách hàng & Nhận hàng</th>
												<th class="text-end">Tổng thanh toán</th>
												<th>Thời gian đặt</th>
												<th class="text-center sticky-col-header-right" style="width: 150px;">Hành động</th>
											</tr>
										</thead>
										<tbody>
											<c:forEach var="saleOrder" items="${saleOrders}" varStatus="loop">
												<tr>
													<!-- 1. Số thứ tự -->
													<td class="text-center text-muted">
														${(saleOrderSearch.currentPage - 1) * saleOrderSearch.sizeOfPage + loop.index + 1}
													</td>

													<!-- 2. Thông tin đơn (Mã đơn + Trạng thái gộp chung) -->
													<td>
														<div class="font-monospace fw-bold text-primary mb-1" style="font-size: 0.95rem;">
															#<c:out value="${saleOrder.code}" />
														</div>
														<div>
															<c:choose>
																<c:when test="${saleOrder.status == 'PENDING_PROCESSING'}">
																	<span class="badge badge-status bg-warning text-dark">Chờ xác nhận</span>
																</c:when>
																<c:when test="${saleOrder.status == 'PROCESSED'}">
																	<span class="badge badge-status bg-info text-dark">Đã xác nhận</span>
																</c:when>
																<c:when test="${saleOrder.status == 'ON_DELIVERY'}">
																	<span class="badge badge-status bg-primary">Đang giao</span>
																</c:when>
																<c:when test="${saleOrder.status == 'DELIVERED'}">
																	<span class="badge badge-status bg-success">Đã giao</span>
																</c:when>
																<c:when test="${saleOrder.status == 'UNPAID'}">
																	<span class="badge badge-status bg-dark">Chưa thanh toán</span>
																</c:when>
																<c:when test="${saleOrder.status == 'PAID'}">
																	<span class="badge badge-status bg-success">Đã thanh toán</span>
																</c:when>
																<c:when test="${saleOrder.status == 'CANCELED'}">
																	<span class="badge badge-status bg-danger">Đã hủy đơn</span>
																</c:when>
																<c:otherwise>
																	<span class="badge badge-status bg-secondary">Không rõ</span>
																</c:otherwise>
															</c:choose>
														</div>
													</td>

													<!-- 3. Khách hàng & Địa chỉ nhận hàng -->
													<td>
														<div class="fw-bold text-dark"><c:out value="${saleOrder.customerName}" /></div>
														<div class="text-muted small mb-1">
															<i class="align-middle me-1 text-secondary" data-feather="phone" style="width: 12px; height: 12px;"></i><c:out value="${saleOrder.customerMobile}" />
														</div>
														<div class="text-muted small text-truncate" style="max-width: 280px;" title="<c:out value='${saleOrder.customerAddress}' />">
															<i class="align-middle me-1 text-secondary" data-feather="map-pin" style="width: 12px; height: 12px;"></i><c:out value="${saleOrder.customerAddress}" />
														</div>
													</td>

													<!-- 4. Tổng thanh toán + Phương thức thanh toán -->
													<td class="text-end">
														<div class="fw-bold text-dark mb-1" style="font-size: 0.95rem;">
															<fmt:formatNumber value="${saleOrder.total}" pattern="#,##0₫" />
														</div>
														<div>
															<c:choose>
																<c:when test="${saleOrder.paymentMethod}">
																	<span class="badge bg-light text-primary border border-primary-subtle" style="font-size: 0.65rem; padding: 0.2em 0.4em;">VNPAY</span>
																</c:when>
																<c:otherwise>
																	<span class="badge bg-light text-secondary border border-secondary-subtle" style="font-size: 0.65rem; padding: 0.2em 0.4em;">COD</span>
																</c:otherwise>
															</c:choose>
														</div>
													</td>

													<!-- 5. Ngày đặt + Người tạo -->
													<td>
														<div class="text-dark small mb-1">
															<i class="align-middle me-1 text-secondary" data-feather="calendar" style="width: 12px; height: 12px;"></i>
															<fmt:formatDate pattern="dd/MM/yyyy" value="${saleOrder.createDate}" />
														</div>
														<div class="text-muted small">
															<i class="align-middle me-1 text-secondary" data-feather="user" style="width: 12px; height: 12px;"></i>
															<c:out value="${not empty saleOrder.userCreateSaleOrder ? saleOrder.userCreateSaleOrder.username : 'Online'}" />
														</div>
													</td>

													<!-- 6. Hành động (Được Ghim Sticky) -->
													<td class="text-center sticky-col-body-right">
														<!-- Nút xem chi tiết -->
														<a href="${classpath}/admin/order/detail/${saleOrder.id}" 
														   class="btn btn-action btn-success text-white" title="Xem chi tiết đơn">
															<i data-feather="eye" style="width: 15px; height: 15px;"></i>
														</a>

														<!-- Nút mở Modal cập nhật trạng thái -->
														<button type="button" class="btn btn-action btn-primary"
																data-bs-toggle="modal"
																data-bs-target="#staticBackdrop${loop.index}" title="Cập nhật trạng thái">
															<i data-feather="edit-2" style="width: 15px; height: 15px;"></i>
														</button>

														<!-- Nút xóa đơn -->
														<a href="${classpath}/admin/order/delete/${saleOrder.id}" 
														   class="btn btn-action btn-danger" title="Xóa đơn"
														   onclick="return confirm('❗ CẢNH BÁO: Bạn có thực sự muốn xóa hóa đơn này khỏi hệ thống?');">
															<i data-feather="trash-2" style="width: 15px; height: 15px;"></i>
														</a>
													</td>
												</tr>
											</c:forEach>
										</tbody>
									</table>
								</div>

								<!-- Footer: Tổng kết doanh thu & Phân trang -->
								<div class="row mt-4">
									<div class="col-md-6 mb-3 mb-md-0">
										<div class="p-3 border rounded bg-light d-inline-block">
											<h4 class="mb-0 text-primary fw-bold">
												Doanh thu lọc đơn: 
												<span class="text-dark">
													<fmt:formatNumber value="${totalSales}" pattern="#,##0₫" />
												</span>
											</h4>
										</div>
									</div>

									<div class="col-md-6">
										<div class="pagination justify-content-center justify-content-md-end">
											<div id="paging"></div>
										</div>
									</div>
								</div>
							</form>
						</div>
					</div>
				</div>
			</main>

			<!-- KHU VỰC CHỨA MODAL: Đã nằm ngoài bảng tránh lỗi backdrop -->
			<c:forEach var="saleOrder" items="${saleOrders}" varStatus="loop">
				<div class="modal fade"
					id="staticBackdrop${loop.index}"
					data-bs-backdrop="static" data-bs-keyboard="false"
					tabindex="-1" aria-labelledby="staticBackdropLabel${loop.index}"
					aria-hidden="true">
					<div class="modal-dialog modal-lg">
						<div class="modal-content text-start">
							<div class="modal-header">
								<h5 class="modal-title fw-bold" id="staticBackdropLabel${loop.index}">
									Cập nhật đơn hàng #<c:out value="${saleOrder.code}" />
								</h5>
								<button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
							</div>
							<div class="modal-body">
								<table class="table table-hover align-middle">
									<thead>
										<tr>
											<th class="text-center">STT</th>
											<th>Sản phẩm đặt mua</th>
											<th class="text-center">Hình ảnh</th>
											<th class="text-center">Số lượng</th>
											<th class="text-end">Giá bán</th>
											<th class="text-end">Thành tiền</th>
										</tr>
									</thead>
									<tbody>
										<c:forEach var="item" items="${orderProductMap[saleOrder.id]}" varStatus="innerLoop">
											<tr>
												<td class="text-center text-muted">${innerLoop.index + 1}</td>
												<td>
													<strong><c:out value="${item.product.name}" /></strong>
													<c:if test="${not empty item.size}">
														- <span class="badge bg-secondary"><c:out value="${item.size}" /></span>
													</c:if>
												</td>
												<td class="text-center">
													<c:choose>
														<c:when test="${not empty item.product.avatar}">
															<img class="product-img-mini" src="${classpath}/FileUploads/${item.product.avatar}" alt="Product">
														</c:when>
														<c:otherwise>
															<span class="text-muted small">Không ảnh</span>
														</c:otherwise>
													</c:choose>
												</td>
												<td class="text-center">${item.quantity}</td>
												<td class="text-end">
													<c:choose>
														<c:when test="${not empty item.product.salePrice}">
															<fmt:formatNumber value="${item.product.salePrice}" pattern="#,##0₫" />
														</c:when>
														<c:otherwise>
															<fmt:formatNumber value="${item.product.price}" pattern="#,##0₫" />
														</c:otherwise>
													</c:choose>
												</td>
												<td class="text-end fw-bold">
													<c:choose>
														<c:when test="${not empty item.product.salePrice}">
															<fmt:formatNumber value="${item.product.salePrice * item.quantity}" pattern="#,##0₫" />
														</c:when>
														<c:otherwise>
															<fmt:formatNumber value="${item.product.price * item.quantity}" pattern="#,##0₫" />
														</c:otherwise>
													</c:choose>
												</td>
											</tr>
										</c:forEach>
									</tbody>
								</table>

								<div class="text-end py-2 px-3 bg-light rounded fw-bold text-primary">
									Tổng cộng đơn: <fmt:formatNumber value="${saleOrder.total}" pattern="#,##0₫" />
								</div>
							</div>
							<div class="modal-footer justify-content-start">
								<!-- Logic nút xử lý trạng thái -->
								<c:choose>
									<c:when test="${saleOrder.status == 'PENDING_PROCESSING'}">
										<a href="${classpath}/admin/order/status/${saleOrder.id}" role="button" class="btn btn-primary">Xác nhận</a>
										<a href="${classpath}/admin/order/delete/${saleOrder.id}" role="button" class="btn btn-danger">Hủy đơn</a>
									</c:when>
									<c:when test="${saleOrder.status == 'PROCESSED'}">
										<a href="${classpath}/admin/order/status/${saleOrder.id}" role="button" class="btn btn-primary">Giao hàng</a>
										<a href="${classpath}/admin/order/delete/${saleOrder.id}" role="button" class="btn btn-danger">Hủy đơn</a>
									</c:when>
									<c:when test="${saleOrder.status == 'ON_DELIVERY'}">
										<a href="${classpath}/admin/order/status/${saleOrder.id}" role="button" class="btn btn-primary">Giao thành công</a>
										<a href="${classpath}/admin/order/delete/${saleOrder.id}" role="button" class="btn btn-danger">Hủy đơn</a>
									</c:when>
									<c:when test="${saleOrder.status == 'DELIVERED'}">
										<button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Đóng</button>																		    
									</c:when>
									<c:when test="${saleOrder.status == 'UNPAID'}">
										<a href="${classpath}/admin/order/delete/${saleOrder.id}" role="button" class="btn btn-danger">Hủy đơn</a>
									</c:when>
									<c:when test="${saleOrder.status == 'PAID'}">
										<a href="${classpath}/admin/order/status/${saleOrder.id}" role="button" class="btn btn-primary">Giao hàng</a>
										<a href="${classpath}/admin/order/delete/${saleOrder.id}" role="button" class="btn btn-danger">Hủy đơn</a>
									</c:when>
									<c:otherwise>
										<button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Đóng</button>
									</c:otherwise>
								</c:choose>
							</div>
						</div>
					</div>
				</div>
			</c:forEach>

			<!-- Footer -->
			<jsp:include page="/WEB-INF/views/backend/layout/footer.jsp"></jsp:include>
		</div>
	</div>

	<jsp:include page="/WEB-INF/views/backend/layout/js.jsp"></jsp:include>
	
	<!-- Scripts điều khiển -->
	<script type="text/javascript">
		$(document).ready(function() {
			// Cấu hình phân trang
			var totalItems = parseInt("${not empty saleOrderSearch.totalItems ? saleOrderSearch.totalItems : 0}");
			var itemsOnPage = parseInt("${not empty saleOrderSearch.sizeOfPage ? saleOrderSearch.sizeOfPage : 10}");
			var currentPage = parseInt("${not empty saleOrderSearch.currentPage ? saleOrderSearch.currentPage : 1}");

			if (totalItems > itemsOnPage) {
				$("#paging").pagination({
					currentPage: currentPage,
					items: totalItems,
					itemsOnPage: itemsOnPage,
					cssStyle: 'light-theme',
					prevText: '&laquo;',
					nextText: '&raquo;',
					onPageClick: function(pageNumber, event) {
						event.preventDefault();
						$('#currentPage').val(pageNumber);
						$('#formSearch').submit(); // Gửi form tìm kiếm
					}
				});
			}
		});

		// Hàm xóa bộ lọc nhanh chóng
		function clearFilters() {
			$('#status').val('ALL');
			$('#beginDate').val('');
			$('#endDate').val('');
			$('#keyword').val('');
			$('#currentPage').val(1);
			$('#formSearch').submit();
		}
	</script>

</body>

</html>