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
	<title>Quản lý Liên hệ Khách hàng | ${title}</title>

	<jsp:include page="/WEB-INF/views/common/variables.jsp"></jsp:include>
	<jsp:include page="/WEB-INF/views/backend/layout/css.jsp"></jsp:include>
	<link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600&display=swap" rel="stylesheet">
	
	<style>
		/* Tránh vỡ table khi tin nhắn quá dài */
		.message-truncate {
			max-width: 200px;
			white-space: nowrap;
			overflow: hidden;
			text-overflow: ellipsis;
			color: #666;
			font-style: italic;
		}
		.badge-unread { background-color: #fff3cd; color: #856404; border: 1px solid #ffeeba; }
		.badge-read { background-color: #d1e7dd; color: #0f5132; border: 1px solid #badbcc; }
		.table td { vertical-align: middle; }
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
						<h1 class="h3 mb-0">📞 Danh sách <strong>Liên hệ và Tư vấn</strong></h1>
						<div class="text-muted small">Tổng số: <strong>${contactSearch.totalItems}</strong> yêu cầu</div>
					</div>

					<div class="card shadow-none border">
						<div class="card-body">
							<form action="${classpath}/admin/customer-contact" method="get" id="formSearch">
								<!-- Luôn dùng hidden cho currentPage -->
								<input type="hidden" id="currentPage" name="currentPage" value="${contactSearch.currentPage}" />

								<!-- Bộ lọc tìm kiếm -->
								<div class="row g-2 mb-4 p-3 bg-light rounded">
									<div class="col-md-2">
										<label class="form-label small">Trạng thái</label>
										<select class="form-select" name="status">
											<option value="ALL">Tất cả liên hệ</option>
											<option value="ACTIVE" ${contactSearch.status == 'ACTIVE' ? 'selected' : ''}>Chưa xử lý (Mới)</option>
											<option value="INACTIVE" ${contactSearch.status == 'INACTIVE' ? 'selected' : ''}>Đã phản hồi</option>
										</select>
									</div>
									<div class="col-md-4">
										<label class="form-label small">Thời gian nhận</label>
										<div class="input-group">
											<input class="form-control" type="date" name="beginDate" value="${contactSearch.beginDate}" />
											<span class="input-group-text">~</span>
											<input class="form-control" type="date" name="endDate" value="${contactSearch.endDate}" />
										</div>
									</div>
									<div class="col-md-4">
										<label class="form-label small">Tìm kiếm nhanh</label>
										<input type="text" class="form-control" name="keyword" 
											   placeholder="Tên khách, SĐT, Email..." value="${contactSearch.keyword}" />
									</div>
									<div class="col-md-2 d-flex align-items-end">
										<button type="submit" id="btnSearch" class="btn btn-primary w-100">
											<i class="align-middle" data-feather="search"></i> Tìm kiếm
										</button>
									</div>
								</div>

								<div class="table-responsive">
									<table class="table table-hover my-0">
										<thead class="table-light">
											<tr>
												<th class="text-center">STT</th>
												<th>Thông tin khách</th>
												<th>Địa chỉ</th>
												<th>Nội dung yêu cầu</th>
												<th>Thời gian nhận</th>
												<th class="text-center">Trạng thái</th>
												<th class="text-center">Thao tác</th>
											</tr>
										</thead>
										<tbody>
											<!-- Tính toán số thứ tự bắt đầu dựa trên trang hiện tại -->
											<c:set var="currentPage" value="${not empty contactSearch.currentPage ? contactSearch.currentPage : 1}" />
											<c:set var="pageSize" value="${not empty contactSearch.sizeOfPage ? contactSearch.sizeOfPage : 10}" />
											<c:set var="startIndex" value="${(currentPage - 1) * pageSize}" />

											<c:forEach var="contact" items="${customerContacts}" varStatus="loop">
												<tr>
													<!-- Số thứ tự chính xác khi qua trang -->
													<td class="text-center">${startIndex + loop.index + 1}</td>
													<td>
														<div class="fw-bold"><c:out value="${contact.name}"/></div>
														<div class="small text-muted">
															<i class="align-middle" data-feather="phone" style="width:12px"></i> 
															<c:out value="${contact.mobile}"/>
														</div>
														<div class="small text-muted">
															<i class="align-middle" data-feather="mail" style="width:12px"></i> 
															<c:out value="${contact.email}"/>
														</div>
													</td>
													<td class="small text-wrap" style="max-width: 150px;">
														<c:out value="${contact.address}"/>
													</td>
													<td>
														<div class="message-truncate" title="<c:out value="${contact.message}"/>">
															<c:out value="${contact.message}"/>
														</div>
													</td>
													<td>
														<small><fmt:formatDate value="${contact.createDate}" pattern="dd/MM/yyyy HH:mm" /></small>
													</td>
													<td class="text-center">
														<c:choose>
															<c:when test="${contact.status == 'ACTIVE'}">
																<span class="badge badge-unread text-dark">Chưa xử lý</span>
															</c:when>
															<c:otherwise>
																<span class="badge badge-read text-dark">Đã liên hệ</span>
															</c:otherwise>
														</c:choose>
													</td>
													<td class="text-center">
														<a href="${classpath}/admin/customer-contact/detail/${contact.id}" 
														   class="btn btn-sm btn-info text-white" title="Xem chi tiết">
															<i class="align-middle" data-feather="eye"></i>
														</a>
														
														<!-- Sử dụng HTML5 data-* attributes để truyền dữ liệu an toàn vào jQuery -->
														<button type="button" class="btn btn-sm btn-outline-danger btn-delete" title="Xóa"
																data-id="${contact.id}"
																data-name="<c:out value="${contact.name}"/>">
															<i class="align-middle" data-feather="trash-2"></i>
														</button>
													</td>
												</tr>
											</c:forEach>
											<c:if test="${empty customerContacts}">
												<tr><td colspan="7" class="text-center py-5 text-muted">Không có yêu cầu liên hệ nào phù hợp.</td></tr>
											</c:if>
										</tbody>
									</table>
								</div>

								<!-- Phân trang -->
								<div class="mt-4">
									<div id="paging" class="pagination justify-content-center"></div>
								</div>
							</form>
						</div>
					</div>
				</div>
			</main>

			<jsp:include page="/WEB-INF/views/backend/layout/footer.jsp"></jsp:include>
		</div>
	</div>

	<!-- Form ẩn dùng để POST yêu cầu xóa nhằm nâng cao tính bảo mật -->
	<form id="deleteForm" method="post" style="display: none;">
		<!-- Nếu dự án của bạn sử dụng Spring Security và có kích hoạt CSRF, hãy bỏ chú thích dòng dưới -->
		<%-- <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/> --%>
	</form>

	<jsp:include page="/WEB-INF/views/backend/layout/js.jsp"></jsp:include>
	
	<script type="text/javascript">
		$(document).ready(function() {
			// Khởi tạo phân trang
			$("#paging").pagination({
				currentPage: ${not empty contactSearch.currentPage ? contactSearch.currentPage : 1},
				items: ${not empty contactSearch.totalItems ? contactSearch.totalItems : 0},
				itemsOnPage: ${not empty contactSearch.sizeOfPage ? contactSearch.sizeOfPage : 10},
				cssStyle: 'light-theme',
				onPageClick: function(pageNumber, event) {
					event.preventDefault();
					$('#currentPage').val(pageNumber);
					$('#formSearch').submit();
				},
			});

			// Xử lý sự kiện click nút xóa bằng jQuery Event Delegation
			$(document).on('click', '.btn-delete', function() {
				var contactId = $(this).data('id');
				var contactName = $(this).data('name');
				
				if (confirm("Bạn có chắc chắn muốn xóa liên hệ của khách hàng: " + contactName + "?")) {
					var form = document.getElementById('deleteForm');
					form.action = "${classpath}/admin/customer-contact/delete/" + contactId;
					form.submit();
				}
			});
		});
	</script>
</body>
</html>