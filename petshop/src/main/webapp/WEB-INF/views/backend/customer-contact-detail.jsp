<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!-- directive của JSTL -->
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<%@ taglib prefix="sf" uri="http://www.springframework.org/tags/form"%>
<!DOCTYPE html>
<html lang="en">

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

<title>${title }</title>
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

					<h1 class="h1 mb-3" style="font-weight: 700;">Chi tiết liên hệ</h1>

					<div class="row">
						<div class="col-12">
							<div class="card">
								<div class="card-body">
									<!-- Thay đổi method thành POST nếu đây là form cập nhật dữ liệu -->
									<sf:form class="form"
										action="${classpath }/admin/customer-contact/detail"
										method="post" modelAttribute="customerContact">
										<div class="form-body">

											<sf:hidden path="id" />
											<!-- id > 0 => update -->

											<div class="row">
												<div class="col-md-6">
													<div class="form-group mb-4">
														<label for="name">Tên liên hệ</label>
														<sf:input path="name" type="text" class="form-control"
															id="name" placeholder="Tên liên hệ"></sf:input>
													</div>
												</div>

												<div class="col-md-6">
													<div class="form-group mb-4">
														<label for="mobile">Số điện thoại</label>
														<sf:input path="mobile" type="text" class="form-control"
															id="mobile" placeholder="Số điện thoại"></sf:input>
													</div>
												</div>
											</div>

											<div class="row">
												<div class="col-md-6">
													<div class="form-group mb-4">
														<label for="email">Email</label>
														<sf:input path="email" type="text" class="form-control"
															id="email" placeholder="Email"></sf:input>
													</div>
												</div>

												<div class="col-md-6">
													<div class="form-group mb-4">
														<label for="address">Địa chỉ</label>
														<sf:input path="address" type="text" class="form-control"
															id="address" placeholder="Địa chỉ"></sf:input>
													</div>
												</div>
											</div>

											<div class="row">
												<div class="col-md-12">
													<div class="form-group mb-4">
														<label for="message">Tin nhắn</label>
														<sf:textarea path="message" id="message"
															class="form-control" rows="3" placeholder="Tin nhắn..."></sf:textarea>
													</div>
												</div>
											</div>

											<div class="row">
												<div class="col-md-6">
													<div class="form-group mb-4">
														<label for="userCreateUser">Người tạo</label>
														<!-- Thay class thành form-select để đồng bộ Bootstrap 5 -->
														<sf:select path="userCreateCustomerContact.id"
															class="form-select" id="userCreateUser">
															<sf:options items="${users }" itemValue="id"
																itemLabel="username"></sf:options>
														</sf:select>
													</div>
												</div>

												<div class="col-md-6">
													<div class="form-group mb-4">
														<label for="createDate">Ngày tạo</label>
														<sf:input path="createDate" class="form-control"
															type="date" id="createDate"></sf:input>
													</div>
												</div>
											</div>

											<div class="row">
												<div class="col-md-6">
													<div class="form-group mb-4">
														<label for="status">Trạng thái:</label>
														<!-- Sửa lỗi logic category.status thành customerContact.status -->
														<sf:select path="status" class="form-select" id="status">
															<option value="ACTIVE"
																<c:if test="${customerContact.status == 'ACTIVE'}">selected</c:if>>Kích hoạt</option>
															<option value="INACTIVE"
																<c:if test="${customerContact.status == 'INACTIVE'}">selected</c:if>>Không kích hoạt</option>
														</sf:select>
													</div>
												</div>
											</div>

											<div class="row">
												<div class="col-md-12">
													<div class="form-group mb-4">
														<!-- Nút bấm gửi dữ liệu (nếu cần cập nhật trạng thái) -->
														<button type="submit" class="btn btn-primary">Lưu thay đổi</button>
														<a href="${classpath }/admin/customer-contact"
															class="btn btn-secondary" role="button">Trở lại</a>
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
			</main>

			<!-- Footer -->
			<jsp:include page="/WEB-INF/views/backend/layout/footer.jsp"></jsp:include>
		</div>
	</div>

	<jsp:include page="/WEB-INF/views/backend/layout/js.jsp"></jsp:include>

</body>

</html>