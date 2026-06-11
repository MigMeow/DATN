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

<title>Chi tiết đơn hàng Pet Shop | ${title }</title>
<!-- variables -->
<jsp:include page="/WEB-INF/views/common/variables.jsp"></jsp:include>
<!-- Custome css resource file -->
<jsp:include page="/WEB-INF/views/backend/layout/css.jsp"></jsp:include>
<link
	href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600&display=swap"
	rel="stylesheet">

<style>
	/* CSS bổ trợ giúp bảng hiển thị sản phẩm đẹp mắt hơn */
	.table th { background-color: #f8f9fa; }
	.product-img { width: 50px; height: 50px; object-fit: cover; border-radius: 5px; border: 1px solid #dee2e6; }
	.invoice-title { font-weight: 700; color: #212529; }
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
						<h1 class="h3 mb-0">📦 Chi tiết <strong>Đơn đặt hàng Pet Shop</strong></h1>
						<a href="${classpath }/admin/order/list" class="btn btn-secondary shadow-sm">
							<i class="align-middle" data-feather="arrow-left"></i> Quay lại danh sách
						</a>
					</div>

					<div class="container-fluid p-0">
						<div class="row">
							<div class="col-12">
								<div class="card border shadow-none">
									<div class="card-body">
										<!-- Phân chia Thông tin Khách hàng và Đơn hàng thành 2 Card bên cạnh nhau -->
										<div class="row mb-4">
											<!-- Cột 1: Thông tin người nhận -->
											<div class="col-md-6 mb-3 mb-md-0">
												<div class="card h-100 border shadow-none mb-0">
													<div class="card-header bg-light py-2">
														<h5 class="card-title mb-0 py-1" style="font-size: 0.9rem; font-weight: 600;">
															<i class="align-middle me-2 text-primary" data-feather="user"></i>THÔNG TIN KHÁCH HÀNG
														</h5>
													</div>
													<div class="card-body">
														<p class="mb-2"><strong>Họ và tên:</strong> <c:out value="${saleOrder.customerName }" /></p>
														<p class="mb-2"><strong>Số điện thoại:</strong> <c:out value="${saleOrder.customerMobile }" /></p>
														<p class="mb-0"><strong>Địa chỉ giao hàng:</strong> <c:out value="${saleOrder.customerAddress }" /></p>
													</div>
												</div>
											</div>

											<!-- Cột 2: Thông tin đơn hàng -->
											<div class="col-md-6">
												<div class="card h-100 border shadow-none mb-0">
													<div class="card-header bg-light py-2">
														<h5 class="card-title mb-0 py-1" style="font-size: 0.9rem; font-weight: 600;">
															<i class="align-middle me-2 text-primary" data-feather="file-text"></i>THÔNG TIN ĐƠN HÀNG
														</h5>
													</div>
													<div class="card-body">
														<p class="mb-2"><strong>Mã đơn hàng:</strong> <span class="badge bg-primary">#<c:out value="${saleOrder.code }" /></span></p>
														<p class="mb-2"><strong>Ngày đặt hàng:</strong> 
															<fmt:formatDate value="${saleOrder.createDate}" pattern="dd/MM/yyyy HH:mm:ss" />
														</p>
														<p class="mb-0"><strong>Ghi chú đơn:</strong> 
															<span class="text-muted"><c:out value="${not empty saleOrder.note ? saleOrder.note : 'Không có ghi chú.'}" /></span>
														</p>
													</div>
												</div>
											</div>
										</div>

										<!-- Bảng danh sách sản phẩm thú cưng/phụ kiện đã đặt -->
										<div class="table-responsive mb-4">
											<table id="zero_config" class="table table-hover align-middle">
												<thead>
													<tr>
														<th class="text-center" style="width: 70px;">STT</th>
														<th class="text-center" style="width: 120px;">Mã sản phẩm</th>
														<th>Sản phẩm đặt mua</th>
														<th class="text-center" style="width: 150px;">Hình ảnh</th>
														<th class="text-center" style="width: 100px;">Số lượng</th>
														<th class="text-end" style="width: 150px;">Đơn giá</th>
														<th class="text-end" style="width: 180px;">Thành tiền</th>
													</tr>
												</thead>
												<tbody>
													<c:forEach var="item" items="${saleOrderProducts }" varStatus="loop">
														<tr>
															<td class="text-center text-muted">${loop.index + 1 }</td>
															<td class="text-center">#${item.product.id }</td>
															<td>
																<strong><c:out value="${item.product.name }" /></strong>
															</td>
															<td class="text-center">
																<c:choose>
																	<c:when test="${not empty item.product.avatar}">
																		<img src="${classpath }/FileUploads/${item.product.avatar }" class="product-img" alt="Product Image">
																	</c:when>
																	<c:otherwise>
																		<span class="text-muted small">Không có ảnh</span>
																	</c:otherwise>
																</c:choose>
															</td>
															<td class="text-center">${item.quantity}</td>
															<!-- Sửa class text-right thành text-end để chuẩn Bootstrap 5 -->
															<td class="text-end">
																<fmt:formatNumber value="${item.product.price}" pattern="#,##0₫" />
															</td>
															<td class="text-end fw-bold text-dark">
																<fmt:formatNumber value="${item.product.price * item.quantity}" pattern="#,##0₫" />
															</td>
														</tr>
													</c:forEach>
												</tbody>
											</table>
										</div>

										<!-- Khung tính tổng tiền thiết kế tinh gọn, căn phải -->
										<div class="row">
											<div class="col-md-12 text-end">
												<div class="py-3 px-4 border rounded bg-light d-inline-block" style="min-width: 300px;">
													<h4 class="mb-0 text-primary" style="font-weight: 700;">
														Tổng thành tiền: 
														<span class="text-dark">
															<fmt:formatNumber value="${totalSales}" pattern="#,##0₫" />
														</span>
													</h4>
												</div>
											</div>
										</div>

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