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

<style>
	/* CSS bổ trợ để khung hiển thị nội dung đẹp mắt hơn */
	.news-content-view {
		min-height: 200px;
		max-height: 500px;
		overflow-y: auto;
		border: 1px solid #ced4da;
		padding: 15px;
		background-color: #f8f9fa;
		border-radius: 0.375rem;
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

					<h1 class="h1 mb-3" style="font-weight: 700;">Chi tiết tin tức</h1>

					<div class="row">
						<div class="col-12">
							<div class="card">
								<div class="card-body">
									<!-- Loại bỏ enctype vì trang này chỉ để xem, không submit dữ liệu -->
									<sf:form class="form" action="${classpath }/admin/news/detail"
										method="get" modelAttribute="news">
										<div class="form-body">

											<sf:hidden path="id" />

											<div class="row">
												<div class="col-md-6">
													<div class="form-group mb-4">
														<label for="title" class="form-label fw-bold">Tiêu đề</label>
														<!-- Khóa trường bằng readonly="true" -->
														<sf:input path="title" type="text" class="form-control"
															id="title" readonly="true"></sf:input>
													</div>
												</div>
													
												<div class="col-md-6">
													<div class="form-group mb-4">
														<label for="summary" class="form-label fw-bold">Sơ lược</label>
														<!-- Khóa trường bằng readonly="true" -->
														<sf:input path="summary" type="text" class="form-control"
															id="summary" readonly="true"></sf:input>
													</div>
												</div>
											</div>

											<!-- THAY THẾ TINYMCE: Hiển thị nội dung trực tiếp dạng HTML -->
											<div class="row">
												<div class="col-md-12">
													<div class="form-group mb-4">
														<label class="form-label fw-bold">Nội dung bài viết</label>
														<div class="news-content-view">
															<!-- Sử dụng eltag trực tiếp để hiển thị HTML của bài viết -->
															${news.content}
														</div>
													</div>
												</div>
											</div>
					
											<div class="row">
												<div class="col-md-6">
													<div class="form-group mb-4">
														<!-- Khớp label for và khóa select bằng disabled="true" -->
														<label for="createBy" class="form-label fw-bold">Người tạo</label>
														<sf:select path="userCreateNews.id" class="form-select"
															id="createBy" disabled="true">
															<sf:options items="${users }" itemValue="id"
																itemLabel="username"></sf:options>
														</sf:select>
													</div>
												</div>

												<div class="col-md-6">
													<div class="form-group mb-4">
														<!-- Khớp label for và khóa select bằng disabled="true" -->
														<label for="updateBy" class="form-label fw-bold">Người cập nhật</label>
														<sf:select path="userUpdateNews.id" class="form-select"
															id="updateBy" disabled="true">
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
														<!-- Khóa bằng readonly="true" -->
														<sf:input path="createDate" class="form-control"
															type="date" id="createDate" readonly="true"></sf:input>
													</div>
												</div>

												<div class="col-md-6">
													<div class="form-group mb-4">
														<label for="updateDate" class="form-label fw-bold">Ngày cập nhật</label>
														<!-- Khóa bằng readonly="true" -->
														<sf:input path="updateDate" class="form-control"
															type="date" id="updateDate" readonly="true"></sf:input>
													</div>
												</div>
											</div>
											
											<div class="row">
												<div class="col-md-4 col-lg-3">
													<div class="form-group mb-4">
														<label for="status" class="form-label fw-bold">Trạng thái:</label>
														<!-- Dùng class form-select và khóa bằng disabled="true" -->
														<sf:select path="status" class="form-select" id="status" disabled="true">
															<option value="ACTIVE"
																<c:if test="${news.status == 'ACTIVE'}">selected</c:if>>Kích hoạt</option>
															<option value="INACTIVE"
																<c:if test="${news.status == 'INACTIVE'}">selected</c:if>>Không kích hoạt</option>
														</sf:select>	
													</div>
												</div>
											</div>

											<div class="row">
												<div class="col-md-12">
													<div class="form-group mb-4">
														<label class="form-label fw-bold d-block">Hình ảnh đại diện</label>
														<c:choose>
															<c:when test="${not empty news.avatar}">
																<img class="img-thumbnail" style="max-width: 250px; max-height: 250px; object-fit: cover;"
																	src="${classpath}/FileUploads/${news.avatar}" alt="Avatar">
															</c:when>
															<c:otherwise>
																<span class="text-muted small">Chưa có ảnh đại diện</span>
															</c:otherwise>
														</c:choose>
													</div>
												</div>
											</div>

											<div class="row pt-2">
												<div class="col-md-12">
													<div class="form-group">
														<a href="${classpath }/admin/news/list"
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
			</main>

			<!-- Footer -->
			<jsp:include page="/WEB-INF/views/backend/layout/footer.jsp"></jsp:include>
		</div>
	</div>
	<!-- Js -->
	<jsp:include page="/WEB-INF/views/backend/layout/js.jsp"></jsp:include>

</body>
</html>