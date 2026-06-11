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

<!-- Di chuyển Script TinyMCE lên Head và bỏ referrerpolicy -->
<script src="https://cdn.tiny.cloud/1/88ep7y8fyla5766jwnlteaiax66wxn7khb3yljln9yiftcec/tinymce/7/tinymce.min.js"></script>

</head>

<body>
	<div class="wrapper">
		<!-- Sidebar -->
		<jsp:include page="/WEB-INF/views/backend/layout/sidebar.jsp"></jsp:include>

		<div class="main">
			<jsp:include page="/WEB-INF/views/backend/layout/navbar.jsp"></jsp:include>

			<main class="content">
				<div class="container-fluid p-0">

					<h1 class="h1 mb-3" style="font-weight: 700;">Chỉnh sửa tin tức</h1>

					<div class="row">
						<div class="col-12">
							<div class="card">
								<div class="card-body">
									<sf:form class="form"
										action="${classpath }/admin/news/edit-save" method="post"
										modelAttribute="news" enctype="multipart/form-data">
										<div class="form-body">

											<sf:hidden path="id" />

											<div class="row">
												<div class="col-md-6">
													<div class="form-group mb-4">
														<!-- Sửa 'for' khớp với 'id' -->
														<label for="title" class="form-label">Tiêu đề</label>
														<sf:input path="title" type="text" class="form-control"
															id="title" placeholder="Nhập tiêu đề tin tức"></sf:input>
													</div>
												</div>

												<div class="col-md-6">
													<div class="form-group mb-4">
														<!-- Sửa 'for' khớp với 'id' -->
														<label for="summary" class="form-label">Sơ lược</label>
														<sf:input path="summary" type="text" class="form-control"
															id="summary" placeholder="Nhập sơ lược bài viết"></sf:input>
													</div>
												</div>
											</div>

											<div class="row">
												<div class="col-md-12">
													<div class="form-group mb-4">
														<label for="content" class="form-label">Nội dung</label>
														<sf:textarea path="content" id="content"
															class="form-control" rows="10" placeholder="Nội dung bài viết..."></sf:textarea>
													</div>
												</div>
											</div>

											<div class="row">
												<div class="col-md-6">
													<div class="form-group mb-4">
														<!-- Sửa nhãn 'for' và dùng class 'form-select' -->
														<label for="createBy" class="form-label">Người tạo</label>
														<sf:select path="userCreateNews.id" class="form-select"
															id="createBy">
															<sf:options items="${users }" itemValue="id"
																itemLabel="username"></sf:options>
														</sf:select>
													</div>
												</div>

												<div class="col-md-6">
													<div class="form-group mb-4">
														<!-- Sửa nhãn 'for' và dùng class 'form-select' -->
														<label for="updateBy" class="form-label">Người cập nhật</label>
														<sf:select path="userUpdateNews.id" class="form-select"
															id="updateBy">
															<sf:options items="${users }" itemValue="id"
																itemLabel="username"></sf:options>
														</sf:select>
													</div>
												</div>
											</div>

											<div class="row">
												<div class="col-md-6">
													<div class="form-group mb-4">
														<label for="createDate" class="form-label">Ngày tạo</label>
														<sf:input path="createDate" class="form-control"
															type="date" id="createDate"></sf:input>
													</div>
												</div>

												<div class="col-md-6">
													<div class="form-group mb-4">
														<label for="updateDate" class="form-label">Ngày cập nhật</label>
														<sf:input path="updateDate" class="form-control"
															type="date" id="updateDate"></sf:input>
													</div>
												</div>
											</div>

											<div class="row">
												<div class="col-md-4 col-lg-3">
													<div class="form-group mb-4">
														<label for="status" class="form-label">Trạng thái:</label>
														<!-- Dùng class 'form-select' -->
														<sf:select path="status" class="form-select" id="status">
															<option value="ACTIVE"
																<c:if test="${news.status == 'ACTIVE'}">selected</c:if>>Kích hoạt</option>
															<option value="INACTIVE"
																<c:if test="${news.status == 'INACTIVE'}">selected</c:if>>Không kích hoạt</option>
														</sf:select>
													</div>
												</div>
											</div>

											<!-- BỔ SUNG: Hiển thị hình ảnh hiện tại của bài viết -->
											<c:if test="${not empty news.avatar}">
												<div class="row">
													<div class="col-md-12">
														<div class="form-group mb-4">
															<label class="form-label fw-bold d-block">Hình ảnh đại diện hiện tại</label>
															<img class="img-thumbnail" style="max-width: 150px; max-height: 150px; object-fit: cover;"
																src="${classpath}/FileUploads/${news.avatar}" alt="Current Avatar">
														</div>
													</div>
												</div>
											</c:if>

											<div class="row">
												<div class="col-md-12">
													<div class="form-group mb-4">
														<!-- Đổi nhãn text từ "Sản phẩm" sang "Tin tức" và đổi class chuẩn Bootstrap 5 -->
														<label for="avatarFile" class="form-label">Chọn hình đại diện tin tức mới (nếu muốn thay đổi)</label> 
														<input id="avatarFile" name="avatarFile" type="file"
															class="form-control">
													</div>
												</div>
											</div>

											<div class="row pt-2">
												<div class="col-md-12">
													<div class="form-group">
														<a href="${classpath }/admin/news/list"
															class="btn btn-secondary" role="button">Trở lại</a>
														<button type="submit" class="btn btn-primary px-4">Cập nhật</button>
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

	<!-- Script khởi tạo TinyMCE đặt ở cuối trang -->
	<script>
		tinymce.init({
			selector : '#content',
			plugins : 'anchor autolink charmap codesample emoticons image link lists media searchreplace table visualblocks wordcount linkchecker',
			toolbar : 'undo redo | blocks fontfamily fontsize | bold italic underline strikethrough | link image media table | align lineheight | numlist bullist indent outdent | emoticons charmap | removeformat',
			height: 350
		});
	</script>
</body>
</html>