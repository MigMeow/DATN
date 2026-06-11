<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<!DOCTYPE html>
<html lang="vi">

<head>
	<meta charset="utf-8">
	<meta http-equiv="X-UA-Compatible" content="IE=edge">
	<meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no">
	<!-- Đổi tiêu đề cho Pet Shop -->
	<title>Quản Trị Pet Shop | ${title}</title>

	<link rel="preconnect" href="https://fonts.gstatic.com">
	<link rel="shortcut icon" href="${classpath}/backend/img/icons/icon-48x48.png" />
	
	<jsp:include page="/WEB-INF/views/common/variables.jsp"></jsp:include>
	<jsp:include page="/WEB-INF/views/backend/layout/css.jsp"></jsp:include>
	<link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600&display=swap" rel="stylesheet">
	
	<style>
		/* Phong cách cho Pet Shop: Thân thiện và hiện đại */
		:root { --pet-orange: #f39c12; --pet-blue: #3498db; }
		.stat-card { border-left: 4px solid var(--pet-orange); border-radius: 8px; transition: transform 0.2s; }
		.stat-card:hover { transform: translateY(-5px); }
		.stat-icon { background: #fff4e6; padding: 10px; border-radius: 50%; color: var(--pet-orange) !important; }
		.img-pet { object-fit: cover; border-radius: 50%; border: 2px solid #eee; }
		.badge-pet { background-color: #e67e22; color: white; font-size: 0.9rem; padding: 6px 10px; }
		.font-weight-bold { font-weight: bold; }
	</style>
</head>

<body>
	<div class="wrapper">
		<jsp:include page="/WEB-INF/views/backend/layout/sidebar.jsp"></jsp:include>

		<div class="main">
			<jsp:include page="/WEB-INF/views/backend/layout/navbar.jsp"></jsp:include>

			<main class="content">
				<div class="container-fluid p-0">
					<div class="row mb-3">
						<div class="col-auto">
							<h1 class="h3"><strong>Thống kê</strong> Pet Shop 🐾</h1>
						</div>
					</div>

					<div class="row">
						<div class="col-xl-6 col-xxl-5 d-flex">
							<div class="w-100">
								<div class="row">
									<!-- Sản phẩm/Thú cưng -->
									<div class="col-sm-6">
										<div class="card stat-card">
											<div class="card-body">
												<div class="row">
													<div class="col mt-0"><h5 class="card-title">Sản phẩm và Pets</h5></div>
													<div class="col-auto">
														<div class="stat stat-icon"><i data-feather="package"></i></div>
													</div>
												</div>
												<h1 class="mt-1 mb-3">${not empty totalProducts ? totalProducts : 0}</h1>
												<div class="mb-0"><span class="text-muted small">Đang kinh doanh</span></div>
											</div>
										</div>
										<!-- Khách hàng / Sen -->
										<div class="card stat-card">
											<div class="card-body">
												<div class="row">
													<div class="col mt-0"><h5 class="card-title">Khách hàng (Sen)</h5></div>
													<div class="col-auto">
														<div class="stat stat-icon"><i data-feather="heart"></i></div>
													</div>
												</div>
												<h1 class="mt-1 mb-3">${not empty visitors ? visitors : 0}</h1>
											</div>
										</div>
									</div>
									<div class="col-sm-6">
										<!-- Doanh thu -->
										<div class="card stat-card" style="border-left-color: #2ecc71;">
											<div class="card-body">
												<div class="row">
													<div class="col mt-0"><h5 class="card-title">Doanh thu</h5></div>
													<div class="col-auto">
														<div class="stat text-success"><i data-feather="dollar-sign"></i></div>
													</div>
												</div>
												<h1 class="mt-1 mb-3 text-success">
													<fmt:formatNumber value="${not empty totalSales ? totalSales : 0}" pattern="#,##0₫" />
												</h1>
											</div>
										</div>
										<!-- Đơn hàng -->
										<div class="card stat-card" style="border-left-color: #9b59b6;">
											<div class="card-body">
												<div class="row">
													<div class="col mt-0"><h5 class="card-title">Đơn hàng</h5></div>
													<div class="col-auto">
														<div class="stat text-info"><i data-feather="shopping-bag"></i></div>
													</div>
												</div>
												<h1 class="mt-1 mb-3">${not empty orders ? orders : 0}</h1>
											</div>
										</div>
									</div>
								</div>
							</div>
						</div>

						<!-- Biểu đồ -->
						<div class="col-xl-6 col-xxl-7">
							<div class="card flex-fill w-100">
								<div class="card-header d-flex justify-content-between align-items-center">
									<h5 class="card-title mb-0">Tăng trưởng năm 
										<span class="badge bg-primary">${param.year != null ? param.year : '2026'}</span>
									</h5>
									<form method="get" class="d-flex align-items-center">
										<!-- Lọc từ năm 2025 và mặc định chọn năm 2026 nếu chưa có param.year -->
										<select name="year" id="yearSelector" class="form-select form-select-sm me-2" style="width: 100px;">
											<c:forEach var="y" begin="2025" end="2028">
												<option value="${y}" ${(param.year == y || (empty param.year && y == '2026')) ? 'selected' : ''}>${y}</option>
											</c:forEach>
										</select>
										<button class="btn btn-sm btn-dark me-2">Lọc</button>
										
										<!-- NÚT XUẤT EXCEL CAO CẤP -->
										<button type="button" class="btn btn-sm btn-success d-flex align-items-center" onclick="exportExcel()">
											<i data-feather="file-text" class="me-1" style="width: 15px; height: 15px;"></i> Xuất Excel
										</button>
									</form>
								</div>
								<div class="card-body">
									<div class="chart chart-sm">
										<canvas id="chartjs-dashboard-revenue"></canvas>
									</div>
								</div>
							</div>
						</div>
					</div>

					<!-- Bảng sản phẩm bán chạy nhất -->
					<div class="row">
						<div class="col-12 col-lg-12 d-flex">
							<div class="card flex-fill">
								<div class="card-header">
									<h5 class="card-title mb-0">🏆 Top 5 Sản Phẩm và Thú Cưng Bán Chạy</h5>
								</div>
								<table class="table table-hover my-0">
									<thead>
										<tr>
											<th>STT</th>
											<th>Tên sản phẩm / Pet</th>
											<th class="d-none d-md-table-cell">Hình ảnh</th>
											<th>Số lượng đã bán</th>
											<th>Đơn giá</th>
											<th>Tổng doanh thu</th>
											<th>Trạng thái</th>
										</tr>
									</thead>
									<tbody>
										<c:forEach items="${topSellingProducts}" var="p" varStatus="loop">
											<!-- Logic kiểm tra giá thông minh (Ưu tiên salePrice, sau đó là price) -->
											<c:set var="finalPrice" value="${not empty p.salePrice && p.salePrice > 0 ? p.salePrice : p.price}" />
											
											<tr>
												<td>${loop.index + 1}</td>
												<td><strong>${p.name}</strong></td>
												<td class="d-none d-md-table-cell">
													<img src="${classpath}/FileUploads/${p.avatar}" 
														 class="img-pet" width="45" height="45"
														 onerror="this.src='https://via.placeholder.com/45?text=Pet'">
												</td>
												<td><span class="badge badge-pet">${p.productQuantity}</span></td>
												
												<!-- Đơn giá sản phẩm (Có kiểm tra rỗng) -->
												<td>
													<c:choose>
														<c:when test="${not empty finalPrice && finalPrice > 0}">
															<fmt:formatNumber value="${finalPrice}" pattern="#,##0₫" />
														</c:when>
														<c:otherwise>
															<span class="text-muted italic">Liên hệ</span>
														</c:otherwise>
													</c:choose>
												</td>
												
												<!-- Doanh thu tự động tính toán phòng ngừa rỗng -->
												<td class="text-success font-weight-bold">
													<c:choose>
														<c:when test="${not empty finalPrice && finalPrice > 0}">
															<fmt:formatNumber value="${finalPrice * p.productQuantity}" pattern="#,##0₫" />
														</c:when>
														<c:otherwise>
															<span class="text-muted">Thương lượng</span>
														</c:otherwise>
													</c:choose>
												</td>
												
												<!-- Trạng thái đẳng cấp -->
												<td>
													<c:choose>
														<c:when test="${loop.index == 0}">
															<span class="badge bg-danger">Bán chạy nhất 🔥</span>
														</c:when>
														<c:otherwise>
															<span class="badge bg-success">Còn hàng</span>
														</c:otherwise>
													</c:choose>
												</td>
											</tr>
										</c:forEach>
									</tbody>
								</table>
							</div>
						</div>
					</div>

				</div>
			</main>

			<jsp:include page="/WEB-INF/views/backend/layout/footer.jsp"></jsp:include>
		</div>
	</div>

	<jsp:include page="/WEB-INF/views/backend/layout/js.jsp"></jsp:include>
	
	<!-- SCRIPT XỬ LÝ SỰ KIỆN XUẤT FILE EXCEL -->
	<script type="text/javascript">
		function exportExcel() {
			var selectedYear = document.getElementById("yearSelector").value;
			// Chuyển hướng yêu cầu tới URL xuất file Excel trên Backend kèm năm lọc
			window.location.href = "${base}/admin/export-revenue-excel?year=" + selectedYear;
		}
	</script>
</body>
</html>