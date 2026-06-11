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
	content="Responsive Admin và Dashboard Template based on Bootstrap 5">
<meta name="author" content="AdminKit">

<link rel="preconnect" href="https://fonts.gstatic.com">
<link rel="shortcut icon"
	href="${classpath }/backend/img/icons/icon-48x48.png" />

<title>Danh sách quyền quản trị | ${title }</title>
<!-- variables -->
<jsp:include page="/WEB-INF/views/common/variables.jsp"></jsp:include>
<!-- Custome css resource file -->
<jsp:include page="/WEB-INF/views/backend/layout/css.jsp"></jsp:include>
<link
	href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600&display=swap"
	rel="stylesheet">

<style>
	/* Custom styling mang hơi hướng Pet Shop hiện đại */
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
		padding: 16px !important;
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
	.role-name-title {
		font-weight: 600;
		background-color: #fff3cd;
		color: #664d03;
		padding: 4px 10px;
		border-radius: 6px;
		display: inline-block;
		font-size: 0.8rem;
		border: 1px solid #ffeeba;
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

	/* Tính năng ghim cố định cột Hành động khi màn hình nhỏ */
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
		box-shadow: -8px 0 10px -5px rgba(0, 0, 0, 0.08);
	}
	th.sticky-action-col {
		background-color: #f8f9fa !important;
		z-index: 6;
	}
	tr:hover .sticky-action-col {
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

					<!-- Tiêu đề trang chính -->
					<div class="d-flex align-items-center justify-content-between mb-4">
						<h1 class="h3 mb-0" style="font-weight: 700; color: #212529;">🔑 Quản lý quyền hệ thống Pet Shop</h1>
						<a href="${classpath }/admin/role/add" class="btn btn-pet-primary px-4 py-2 shadow-sm">
							<i class="align-middle me-1" data-feather="plus-circle"></i> Thêm quyền mới
						</a>
					</div>

					<div class="container-fluid p-0">
						<!-- Bộ lọc Tìm kiếm nâng cao -->
						<div class="card filter-card mb-4">
							<div class="card-body p-4">
								<form action="${classpath }/admin/role/list" method="get">
									
									<!-- Input ẩn lưu trang hiện tại -->
									<input type="hidden" id="currentPage" name="currentPage" value="${roleSearch.currentPage }" />

									<!-- Hàng thông tin tổng quan -->
									<div class="row align-items-center mb-3 pb-3 border-bottom border-light">
										<div class="col-md-6">
											<h5 class="card-title mb-0 text-muted">
												<i class="align-middle me-1" data-feather="database"></i> 
												Tổng số quyền hạn hiện có: <strong class="text-dark">${roleSearch.totalItems }</strong>
											</h5>
										</div>
									</div>

									<!-- Khu vực điền thông tin tìm kiếm -->
									<div class="row g-3">
										<div class="col-md-3 col-lg-2">
											<label class="form-label small fw-bold text-muted">Trạng thái quyền</label>
											<select class="form-select" id="status" name="status">
												<option value="ALL">Tất cả quyền</option>
												<option value="ACTIVE" <c:if test="${roleSearch.status == 'ACTIVE' }">selected</c:if>>Kích hoạt</option>
												<option value="INACTIVE" <c:if test="${roleSearch.status == 'INACTIVE' }">selected</c:if>>Không kích hoạt</option>
											</select>
										</div>

										<div class="col-md-3 col-lg-2">
											<label class="form-label small fw-bold text-muted">Từ ngày tạo</label>
											<input class="form-control" type="date" id="beginDate"
												name="beginDate" value="${roleSearch.beginDate }" />
										</div>

										<div class="col-md-3 col-lg-2">
											<label class="form-label small fw-bold text-muted">Đến ngày tạo</label>
											<input class="form-control" type="date" id="endDate"
												name="endDate" value="${roleSearch.endDate }" />
										</div>

										<div class="col-md-9 col-lg-5">
											<label class="form-label small fw-bold text-muted">Từ khóa tìm kiếm</label>
											<input type="text" class="form-control" id="keyword"
												name="keyword" placeholder="Nhập tên quyền, mô tả cần tìm..." value="${roleSearch.keyword }" />
										</div>

										<div class="col-md-3 col-lg-1 d-flex align-items-end">
											<button type="submit" id="btnSearch" name="btnSearch"
												class="btn btn-dark w-100 py-2">Lọc</button>
										</div>
									</div>
								</form>
							</div>
						</div>

						<!-- Bảng Danh Sách Quyền Hạn Tối Ưu UI/UX -->
						<div class="card border-0 shadow-sm" style="border-radius: 15px; overflow: hidden;">
							<div class="card-body p-0">
								<div class="table-responsive">
									<table class="table table-hover align-middle mb-0" id="zero_config">
										<thead>
											<tr>
												<th class="text-center" style="width: 60px;">STT</th>
												<th style="width: 100px;">Mã quyền</th>
												<th style="min-width: 150px;">Tên vai trò / Quyền</th>
												<th style="min-width: 200px;">Mô tả chi tiết</th>
												<th style="min-width: 130px;">Nhật ký tạo lập</th>
												<th style="min-width: 130px;">Nhật ký cập nhật</th>
												<th class="text-center" style="min-width: 100px;">Trạng thái</th>
												<!-- Ghim cột hành động -->
												<th class="text-center sticky-action-col" style="width: 150px; min-width: 150px;">Hành động</th>
											</tr>
										</thead>
										<tbody>
											<c:forEach var="role" items="${roles }" varStatus="loop">
												<tr>
													<!-- 1. STT -->
													<td class="text-center fw-bold text-muted">${loop.index + 1 }</td>
													
													<!-- 2. Mã Quyền -->
													<td class="fw-bold text-secondary">#${role.id }</td>
													
													<!-- 3. Tên Quyền -->
													<td>
														<span class="role-name-title">${role.name }</span>
													</td>
													
													<!-- 4. Mô tả chi tiết -->
													<td class="text-muted small">
														<div class="text-truncate-2" style="display: -webkit-box; -webkit-line-clamp: 2; -webkit-box-orient: vertical; overflow: hidden;" title="${role.description }">
															${role.description }
														</div>
													</td>

													<!-- 5. Nhật ký tạo lập (Gộp người tạo + ngày tạo) -->
													<td>
														<div class="small">
															<span class="text-dark fw-bold">${role.userCreateRole.username }</span><br>
															<span class="text-muted" style="font-size: 11px;">
																📅 <fmt:formatDate value="${role.createDate }" pattern="dd/MM/yyyy" />
															</span>
														</div>
													</td>

													<!-- 6. Nhật ký cập nhật (Gộp người cập nhật + ngày cập nhật) -->
													<td>
														<div class="small">
															<span class="text-dark fw-bold">${role.userUpdateRole.username }</span><br>
															<span class="text-muted" style="font-size: 11px;">
																📅 <fmt:formatDate value="${role.updateDate }" pattern="dd/MM/yyyy" />
															</span>
														</div>
													</td>

													<!-- 7. Trạng thái -->
													<td class="text-center">
														<c:choose>
															<c:when test="${role.status == 'ACTIVE' }">
																<span class="badge badge-active">Kích hoạt</span>
															</c:when>
															<c:otherwise>
																<span class="badge badge-inactive">Khóa</span>
															</c:otherwise>
														</c:choose>
													</td>

													<!-- 8. Hành động (Cố định ở rìa phải) -->
													<td class="text-center sticky-action-col">
														<div class="btn-group" role="group">
															<a href="${classpath }/admin/role/detail/${role.id }"
																class="btn btn-sm btn-outline-info" title="Xem chi tiết">
																<i class="align-middle" data-feather="eye"></i>
															</a> 
															<a href="${classpath }/admin/role/edit/${role.id }"
																class="btn btn-sm btn-outline-primary" title="Sửa thông tin">
																<i class="align-middle" data-feather="edit-2"></i>
															</a> 
															<a href="${classpath }/admin/role/delete/${role.id }"
																class="btn btn-sm btn-outline-danger" title="Xóa quyền hạn"
																onclick="return confirm('Bạn có chắc chắn muốn xóa quyền này không?')">
																<i class="align-middle" data-feather="trash"></i>
															</a>
														</div>
													</td>
												</tr>
											</c:forEach>
											<c:if test="${empty roles}">
												<tr>
													<td colspan="8" class="text-center p-5 text-muted">
														<i class="align-middle me-2" data-feather="frown" style="width: 40px; height: 40px;"></i>
														<p class="mt-2 mb-0">Không tìm thấy quyền quản trị phù hợp nào.</p>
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
										Hiển thị tối đa <span class="fw-bold">${roleSearch.sizeOfPage}</span> phân quyền mỗi trang.
									</div>
									<div class="col-md-6 d-flex justify-content-end">
										<div id="paging"></div>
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
	
	<!-- pagination -->
	<script type="text/javascript">
		$(document).ready(function() {
			// Khởi tạo Pagination an toàn
			$("#paging").pagination({
				currentPage: ${roleSearch.currentPage != null ? roleSearch.currentPage : 1}, 
				items: ${roleSearch.totalItems != null ? roleSearch.totalItems : 0}, 
				itemsOnPage: ${roleSearch.sizeOfPage != null ? roleSearch.sizeOfPage : 10},
				cssStyle: 'light-theme',
				onPageClick: function(pageNumber, event) {
					event.preventDefault();
					$('#currentPage').val(pageNumber);
					$('#btnSearch').trigger('click');
				}
			});
		});
	</script>
</body>

</html>