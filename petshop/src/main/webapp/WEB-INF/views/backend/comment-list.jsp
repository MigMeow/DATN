<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<!DOCTYPE html>
<html lang="vi">

<head>
	<meta charset="utf-8">
	<meta http-equiv="X-UA-Compatible" content="IE=edge">
	<meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no">
	<title>Quản lý đánh giá Pet Shop | ${title}</title>

	<jsp:include page="/WEB-INF/views/common/variables.jsp"></jsp:include>
	<jsp:include page="/WEB-INF/views/backend/layout/css.jsp"></jsp:include>
	<link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600&display=swap" rel="stylesheet">
	<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css" />

	<style>
		.star-rating { color: #ffc107; font-size: 0.9rem; }
		.star-muted { color: #e4e5e9; }
		.comment-text { max-width: 250px; font-style: italic; color: #555; }
		.product-img { object-fit: cover; border-radius: 4px; border: 1px solid #eee; }
		.badge-active { background-color: #d1e7dd; color: #0f5132; }
		.badge-inactive { background-color: #f8d7da; color: #842029; }
	</style>
</head>

<body>
	<div class="wrapper">
		<jsp:include page="/WEB-INF/views/backend/layout/sidebar.jsp"></jsp:include>

		<div class="main">
			<jsp:include page="/WEB-INF/views/backend/layout/navbar.jsp"></jsp:include>

			<main class="content">
				<div class="container-fluid p-0">

					<div class="d-flex justify-content-between align-items-center mb-3">
						<h1 class="h3 mb-0">⭐ Quản lý <strong>Đánh giá và Bình luận</strong></h1>
						<div class="text-muted">Tổng số: <strong>${commentSearch.totalItems}</strong> đánh giá</div>
					</div>

					<div class="card shadow-sm">
						<div class="card-body">
							<form action="${classpath}/admin/comment/list" method="get" id="formSearch">
								<!-- SỬA LỖI: Chuyển sang hidden để không hiện lên giao diện -->
								<input type="hidden" id="currentPage" name="currentPage" value="${commentSearch.currentPage}" />

								<!-- Bộ lọc -->
								<div class="row g-2 mb-4">
									<div class="col-md-2">
										<select class="form-select" name="status">
											<option value="ALL">Tất cả trạng thái</option>
											<option value="ACTIVE" ${commentSearch.status == 'ACTIVE' ? 'selected' : ''}>Kích hoạt</option>
											<option value="INACTIVE" ${commentSearch.status == 'INACTIVE' ? 'selected' : ''}>Đã khóa</option>
										</select>
									</div>
									<div class="col-md-4">
										<div class="input-group">
											<span class="input-group-text small">Từ ngày</span>
											<input class="form-control" type="date" name="beginDate" value="${commentSearch.beginDate}" />
											<span class="input-group-text small">Đến</span>
											<input class="form-control" type="date" name="endDate" value="${commentSearch.endDate}" />
										</div>
									</div>
									<div class="col-md-4">
										<input type="text" class="form-control" name="keyword" placeholder="Tìm tên khách, sản phẩm, nội dung..." value="${commentSearch.keyword}" />
									</div>
									<div class="col-md-2">
										<button type="submit" id="btnSearch" class="btn btn-dark w-100">
											<i class="fa-solid fa-magnifying-glass"></i> Lọc kết quả
										</button>
									</div>
								</div>

								<div class="table-responsive">
									<table class="table table-hover border-top">
										<thead class="table-light">
											<tr>
												<th class="text-center">STT</th>
												<th>Khách hàng</th>
												<th>Sản phẩm Pet</th>
												<th class="text-center">Đánh giá</th>
												<th>Nội dung bình luận</th>
												<th>Ngày gửi</th>
												<th class="text-center">Trạng thái</th>
												<th class="text-center">Thao tác</th>
											</tr>
										</thead>
										<tbody>
											<c:forEach var="comment" items="${comments}" varStatus="loop">
												<tr>
													<td class="text-center text-muted">${loop.index + 1}</td>
													<td><strong>${comment.user.name}</strong></td>
													<td>
														<div class="d-flex align-items-center">
															<img width="35" height="35" src="${classpath}/FileUploads/${comment.product.avatar}" class="product-img me-2">
															<span class="small">${comment.product.name}</span>
														</div>
													</td>
													<td class="text-center">
														<div class="star-rating">
															<%-- Logic hiển thị sao 5 mức chuẩn --%>
															<c:forEach var="i" begin="1" end="5">
																<i class="fa-star ${i <= (comment.productRating / 2) ? 'fa-solid' : 'fa-regular star-muted'}"></i>
															</c:forEach>
														</div>
														<small class="text-muted">${comment.productRating}/10</small>
													</td>
													<td>
														<div class="comment-text text-truncate" title="${comment.comment}">
															"${comment.comment}"
														</div>
													</td>
													<td>
														<small><fmt:formatDate value="${comment.createDate}" pattern="dd/MM/yyyy HH:mm" /></small>
													</td>
													<td class="text-center">
														<span class="badge ${comment.status == 'ACTIVE' ? 'badge-active' : 'badge-inactive'}">
															${comment.status == 'ACTIVE' ? 'Kích hoạt' : 'Đã khóa'}
														</span>
													</td>
													<td class="text-center">
														<a href="${classpath}/admin/comment/delete/${comment.id}" 
														   class="btn btn-sm btn-outline-danger"
														   onclick="return confirm('Bạn có chắc chắn muốn xóa đánh giá này của khách hàng ${comment.user.name}?');">
															<i class="fa-solid fa-trash-can"></i>
														</a>
													</td>
												</tr>
											</c:forEach>
											<c:if test="${empty comments}">
												<tr><td colspan="8" class="text-center py-4">Chưa có đánh giá nào phù hợp.</td></tr>
											</c:if>
										</tbody>
									</table>
								</div>

								<!-- Phân trang -->
								<div class="mt-4 d-flex justify-content-center">
									<div id="paging"></div>
								</div>
							</form>
						</div>
					</div>
				</div>
			</main>

			<jsp:include page="/WEB-INF/views/backend/layout/footer.jsp"></jsp:include>
		</div>
	</div>

	<jsp:include page="/WEB-INF/views/backend/layout/js.jsp"></jsp:include>
	
	<script type="text/javascript">
		$(document).ready(function() {
			$("#paging").pagination({
				currentPage: ${not empty commentSearch.currentPage ? commentSearch.currentPage : 1},
				items: ${not empty commentSearch.totalItems ? commentSearch.totalItems : 0},
				itemsOnPage: ${not empty commentSearch.sizeOfPage ? commentSearch.sizeOfPage : 10},
				cssStyle: 'light-theme',
				prevText: '<i class="fa-solid fa-chevron-left"></i>',
				nextText: '<i class="fa-solid fa-chevron-right"></i>',
				onPageClick: function(pageNumber, event) {
					event.preventDefault();
					$('#currentPage').val(pageNumber);
					$('#formSearch').submit();
				},
			});
		});
	</script>
</body>
</html>