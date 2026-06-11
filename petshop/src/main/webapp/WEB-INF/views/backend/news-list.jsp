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
<title>Danh sách tin tức Pet Shop | ${title}</title>
<jsp:include page="/WEB-INF/views/common/variables.jsp"></jsp:include>
<jsp:include page="/WEB-INF/views/backend/layout/css.jsp"></jsp:include>
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600&display=swap" rel="stylesheet">

<style>
    .table { vertical-align: middle; }
    .text-description {
        max-width: 250px;
        overflow: hidden;
        text-overflow: ellipsis;
        white-space: nowrap;
        color: #6c757d;
        font-size: 0.85rem;
    }
    .filter-section { background: #f8f9fa; border-radius: 10px; padding: 20px; border: 1px solid #e9ecef; }
    .badge-active { background-color: #d4edda; color: #155724; border: 1px solid #c3e6cb; }
    .badge-inactive { background-color: #f8d7da; color: #721c24; border: 1px solid #f5c6cb; }
    .btn-action { width: 32px; height: 32px; padding: 0; display: inline-flex; align-items: center; justify-content: center; border-radius: 5px; margin: 2px; }
    .news-avatar { width: 60px; height: 60px; object-fit: cover; border-radius: 5px; border: 1px solid #dee2e6; }
</style>
</head>

<body>
	<div class="wrapper">
		<jsp:include page="/WEB-INF/views/backend/layout/sidebar.jsp"></jsp:include>

		<div class="main">
			<jsp:include page="/WEB-INF/views/backend/layout/navbar.jsp"></jsp:include>

			<main class="content">
				<div class="container-fluid p-0">

					<div class="d-flex justify-content-between align-items-center mb-4">
                        <h1 class="h3 mb-0">📰 Quản lý <strong>Tin tức và Cẩm nang Thú cưng</strong></h1>
                        <a href="${classpath}/admin/news/add" class="btn btn-primary shadow-sm">
                            <i class="align-middle" data-feather="plus"></i> Thêm tin tức mới
                        </a>
                    </div>

					<div class="card shadow-none border">
						<div class="card-body">
							<form action="${classpath}/admin/news/list" method="get" id="formSearch" class="filter-section mb-4">
								<input type="hidden" id="currentPage" name="currentPage" value="${newsSearch.currentPage}" />
								
								<div class="row g-3">
									<div class="col-md-2">
										<label class="form-label small fw-bold">Trạng thái bài viết</label>
										<select class="form-select" id="status" name="status">
											<option value="ALL">--- Tất cả ---</option>
											<option value="ACTIVE" ${newsSearch.status == 'ACTIVE' ? 'selected' : ''}>Kích hoạt</option>
											<option value="INACTIVE" ${newsSearch.status == 'INACTIVE' ? 'selected' : ''}>Đang ẩn</option>
										</select>
									</div>

									<div class="col-md-4">
										<label class="form-label small fw-bold">Từ ngày - Đến ngày</label>
										<div class="input-group">
											<input class="form-control" type="date" id="beginDate" name="beginDate" value="${newsSearch.beginDate}" />
											<span class="input-group-text">~</span>
											<input class="form-control" type="date" id="endDate" name="endDate" value="${newsSearch.endDate}" />
										</div>
									</div>

									<div class="col-md-4">
										<label class="form-label small fw-bold">Tìm kiếm từ khóa</label>
										<input type="text" class="form-control" id="keyword" name="keyword" 
											   placeholder="Tìm tiêu đề, sơ lược tin tức..." 
											   value="<c:out value='${newsSearch.keyword}' />" />
									</div>

									<div class="col-md-2 d-flex align-items-end">
										<button type="submit" id="btnSearch" class="btn btn-dark w-100">
											<i class="align-middle" data-feather="search"></i> Lọc dữ liệu
										</button>
									</div>
								</div>
							</form>

							<div class="table-responsive">
								<div class="mb-2 text-muted small">
                                    Hiển thị <strong>${fn:length(news)}</strong> trên tổng số <strong>${newsSearch.totalItems}</strong> tin tức cẩm nang
                                </div>
                                
								<table id="zero_config" class="table table-hover my-0">
									<thead>
										<tr>
											<th class="text-center">STT</th>
											<th>Bài viết Thú cưng</th>
											<th class="text-center">Hình ảnh</th>
											<th>Sơ lược cẩm nang</th>
											<th>Thông tin Audit</th>
											<th class="text-center">Trạng thái</th>
											<th class="text-center">Hành động</th>
										</tr>
									</thead>
									<tbody>
										<c:forEach var="item" items="${news}" varStatus="loop">
											<tr>
												<td class="text-center text-muted">
													${(newsSearch.currentPage - 1) * newsSearch.sizeOfPage + loop.index + 1}
												</td>
												
												<td>
													<div class="d-flex align-items-center">
														<div class="stat me-2" style="background: #e0eafc; width: 30px; height: 30px; border-radius: 5px;">
                                                            <i class="align-middle text-primary" data-feather="file-text" style="width: 14px;"></i>
                                                        </div>
														<strong><c:out value="${item.title}" /></strong>
													</div>
													<small class="text-muted">Mã tin: #<c:out value="${item.id}" /></small>
												</td>
												
												<td class="text-center">
													<c:choose>
														<c:when test="${not empty item.avatar}">
															<img src="${classpath}/FileUploads/${item.avatar}" class="news-avatar" alt="Avatar">
														</c:when>
														<c:otherwise>
															<span class="text-muted small">Không có ảnh</span>
														</c:otherwise>
													</c:choose>
												</td>
												
												<td>
													<div class="text-description" title="<c:out value='${item.summary}' />">
														<c:out value="${item.summary}" />
													</div>
												</td>
												
												<td>
													<div class="small">
                                                        <i class="align-middle me-1" data-feather="user" style="width: 12px;"></i>
                                                        <c:out value="${not empty item.userCreateNews ? item.userCreateNews.username : 'System'}" />
                                                    </div>
                                                    <div class="small text-muted">
                                                        <i class="align-middle me-1" data-feather="calendar" style="width: 12px;"></i>
                                                        <fmt:formatDate value="${item.createDate}" pattern="dd/MM/yyyy" />
                                                    </div>
												</td>
												
												<td class="text-center">
													<c:choose>
														<c:when test="${item.status == 'ACTIVE'}">
															<span class="badge badge-active">Hoạt động</span>
														</c:when>
														<c:otherwise>
															<span class="badge badge-inactive">Đang ẩn</span>
														</c:otherwise>
													</c:choose>
												</td>
												
												<td class="text-center">
													<!-- Nút Chi tiết -->
													<a href="${classpath}/admin/news/detail/${item.id}" 
                                                       class="btn btn-action btn-info text-white" title="Chi tiết">
                                                        <i data-feather="eye" style="width: 16px;"></i>
                                                    </a>
                                                    
                                                    <!-- Nút Ẩn/Hiện bài viết nhanh (Mới bổ sung) -->
                                                    <a href="${classpath}/admin/news/toggle-status/${item.id}" 
                                                       class="btn btn-action ${item.status == 'ACTIVE' ? 'btn-warning text-white' : 'btn-success'}" 
                                                       title="${item.status == 'ACTIVE' ? 'Ẩn bài viết' : 'Hiện bài viết'}">
                                                        <i data-feather="${item.status == 'ACTIVE' ? 'eye-off' : 'eye'}" style="width: 16px;"></i>
                                                    </a>

                                                    <!-- Nút Chỉnh sửa -->
                                                    <a href="${classpath}/admin/news/edit/${item.id}" 
                                                       class="btn btn-action btn-primary" title="Chỉnh sửa">
                                                        <i data-feather="edit-2" style="width: 16px;"></i>
                                                    </a>
                                                    
                                                    <!-- Nút Xóa (Sẽ gọi API xóa vật lý khỏi DB) -->
                                                    <a href="${classpath}/admin/news/delete/${item.id}" 
                                                       class="btn btn-action btn-danger" title="Xóa hoàn toàn"
                                                       onclick="return confirm('⚠️ CẢNH BÁO CỰC KỲ QUAN TRỌNG: Bạn có chắc chắn muốn XÓA HOÀN TOÀN bài viết cẩm nang này khỏi cơ sở dữ liệu? Hành động này không thể hoàn tác!');">
                                                        <i data-feather="trash-2" style="width: 16px;"></i>
                                                    </a>
												</td>
											</tr>
										</c:forEach>
										
										<c:if test="${empty news}">
                                            <tr>
                                                <td colspan="7" class="text-center py-5 text-muted">
                                                    <i class="d-block mb-2" data-feather="file" style="width: 40px; height: 40px; margin: 0 auto; opacity: 0.3;"></i>
                                                    Không tìm thấy bài viết nào phù hợp với bộ lọc.
                                                </td>
                                            </tr>
                                        </c:if>
									</tbody>
								</table>

								<div class="card-footer bg-white border-top-0 pt-4">
                                    <nav aria-label="Page navigation">
                                        <div id="paging" class="pagination justify-content-center"></div>
                                    </nav>
                                </div>
							</div>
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
			var totalItems = parseInt("${not empty newsSearch.totalItems ? newsSearch.totalItems : 0}");
			var itemsOnPage = parseInt("${not empty newsSearch.sizeOfPage ? newsSearch.sizeOfPage : 10}");
			var currentPage = parseInt("${not empty newsSearch.currentPage ? newsSearch.currentPage : 1}");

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
						$('#formSearch').submit();
					}
				});
			}
		});
	</script>
</body>
</html>