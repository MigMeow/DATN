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

<title>Cập nhật đơn hàng Pet Shop | ${title }</title>
<!-- variables -->
<jsp:include page="/WEB-INF/views/common/variables.jsp"></jsp:include>
<!-- Custome css resource file -->
<jsp:include page="/WEB-INF/views/backend/layout/css.jsp"></jsp:include>
<link
	href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600&display=swap"
	rel="stylesheet">

</head>

<body>
	<div class="wrapper">
		<!-- Sidebar -->
		<jsp:include page="/WEB-INF/views/backend/layout/sidebar.jsp"></jsp:include>

		<div class="main">
			<jsp:include page="/WEB-INF/views/backend/layout/navbar.jsp"></jsp:include>

			<main class="content">
				<div class="container-fluid p-0">

					<h1 class="h1 mb-3" style="font-weight: 700;">Chỉnh sửa đơn hàng</h1>

					<div class="container-fluid p-0">
						<div class="row">
							<div class="col-12">
								<div class="card border shadow-none">
									<div class="card-body">
										<sf:form class="form"
											action="${classpath }/admin/order/edit-save" method="post"
											modelAttribute="saleOrder">

											<div class="form-body">
												<!-- Sử dụng ID ẩn phục vụ cập nhật -->
												<sf:hidden path="id" />

												<div class="row">
													<div class="col-md-6">
														<div class="form-group mb-4">
															<label for="code" class="form-label fw-bold">Số đơn hàng</label>
															<!-- Mã đơn hàng khóa không cho sửa trực tiếp -->
															<sf:input path="code" type="text" class="form-control bg-light"
																id="code" placeholder="Mã đơn hàng" readonly="true"></sf:input>
														</div>
													</div>

													<div class="col-md-6">
														<div class="form-group mb-4">
															<label for="customerName" class="form-label fw-bold">Tên khách hàng</label>
															<!-- Khóa tên khách hàng để giữ tính chính xác của hóa đơn -->
															<sf:input path="customerName" type="text"
																class="form-control bg-light" id="customerName"
																placeholder="Tên khách nhận" readonly="true"></sf:input>
														</div>
													</div>
												</div>

												<div class="row">
													<div class="col-md-6">
														<div class="form-group mb-4">
															<label for="customerMobile" class="form-label fw-bold">Số điện thoại</label>
															<sf:input path="customerMobile" type="text"
																id="customerMobile" class="form-control" 
																placeholder="Số điện thoại liên lạc"></sf:input>
														</div>
													</div>

													<div class="col-md-6">
														<div class="form-group mb-4">
															<label for="customerAddress" class="form-label fw-bold">Địa chỉ giao nhận</label>
															<sf:input path="customerAddress" type="text"
																autocomplete="off" id="customerAddress"
																class="form-control" placeholder="Địa chỉ giao hàng"></sf:input>
														</div>
													</div>
												</div>

												<div class="row">
													<div class="col-md-6">
														<div class="form-group mb-4">
															<label for="total" class="form-label fw-bold">Thành tiền (đ)</label>
															<sf:input path="total" type="number" autocomplete="off"
																id="total" class="form-control bg-light"
																placeholder="Tổng tiền đơn hàng" readonly="true"></sf:input>
														</div>
													</div>

													<div class="col-md-6">
														<div class="form-group mb-4">
															<!-- Khớp label for và dùng class form-select -->
															<label for="userCreateSaleOrder" class="form-label fw-bold">Người tạo đơn</label>
															<sf:select path="userCreateSaleOrder.id"
																class="form-select" id="userCreateSaleOrder">
																<sf:options items="${users }" itemValue="id"
																	itemLabel="username"></sf:options>
															</sf:select>
														</div>
													</div>
												</div>

												<div class="row">
													<div class="col-md-6">
														<div class="form-group mb-4">
															<label for="createDate" class="form-label fw-bold">Ngày tạo đơn</label>
															<sf:input path="createDate" class="form-control"
																type="date" id="createDate"></sf:input>
														</div>
													</div>

													<div class="col-md-6">
														<div class="form-group mb-4">
															<!-- Khớp label for -->
															<label for="updateDate" class="form-label fw-bold">Ngày giao hàng</label>
															<sf:input path="updateDate" class="form-control"
																type="date" id="updateDate"></sf:input>
														</div>
													</div>
												</div>
												
												<div class="row">
													<div class="col-md-12">
														<div class="form-group mb-4">
															<label for="note" class="form-label fw-bold">Ghi chú nội bộ / Ghi chú đơn</label>
															<sf:textarea path="note" id="note"
																class="form-control" rows="3" placeholder="Ghi chú thêm thông tin giao hàng..."></sf:textarea>
														</div>
													</div>
												</div>
												
												<div class="row">
													<div class="col-md-6 col-lg-4">
														<div class="form-group mb-4">
															<!-- Đổi chữ tiếng Anh Status thành Trạng thái đơn hàng và dùng class form-select -->
															<label for="status" class="form-label fw-bold text-primary">Trạng thái đơn hàng</label>
															<sf:select path="status" class="form-select" id="status">
															    <!-- SỬA LỖI LOGIC: category.status -> saleOrder.status -->
															    <option value="PENDING_PROCESSING"
															     <c:if test="${saleOrder.status == 'PENDING_PROCESSING'}">selected</c:if>>Chờ xử lý</option>
															    <option value="PROCESSED"
															     <c:if test="${saleOrder.status == 'PROCESSED'}">selected</c:if>>Đã xử lý</option>
															    <option value="ON_DELIVERY" 
															     <c:if test="${saleOrder.status == 'ON_DELIVERY'}">selected</c:if>>Đang giao hàng</option>
															    <option value="DELIVERED"
															     <c:if test="${saleOrder.status == 'DELIVERED'}">selected</c:if>>Đã giao hàng</option>
															</sf:select>
														</div>
													</div>
												</div>

												<div class="row pt-2">
													<div class="col-md-12">
														<div class="form-group">
															<a href="${classpath }/admin/order/list"
																class="btn btn-secondary" role="button">Trở lại</a>
															<button type="submit" class="btn btn-primary px-4">Cập nhật đơn hàng</button>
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