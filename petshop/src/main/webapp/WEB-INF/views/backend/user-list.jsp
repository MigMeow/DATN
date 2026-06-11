<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!-- directive của JSTL -->
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="utf-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no">
    <title><c:out value="${title}" /></title>
    
    <jsp:include page="/WEB-INF/views/common/variables.jsp"></jsp:include>
    <jsp:include page="/WEB-INF/views/backend/layout/css.jsp"></jsp:include>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600&display=swap" rel="stylesheet">
    
    <style>
        /* CSS đồng bộ phong cách Pet Shop hiện đại */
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
        .avatar-img {
            object-fit: cover;
            border-radius: 50%;
            border: 2px solid #f8f9fa;
            box-shadow: 0 4px 6px rgba(0,0,0,0.05);
        }
        .badge-active {
            background-color: #d1e7dd;
            color: #0f5132;
            border: 1px solid #badbcc;
            font-size: 0.75rem;
            padding: 4px 8px;
            border-radius: 30px;
        }
        .badge-inactive {
            background-color: #f8d7da;
            color: #842029;
            border: 1px solid #f5c2c7;
            font-size: 0.75rem;
            padding: 4px 8px;
            border-radius: 30px;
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
    </style>
</head>

<body>
    <div class="wrapper">
        <jsp:include page="/WEB-INF/views/backend/layout/sidebar.jsp"></jsp:include>
        
        <div class="main">
            <jsp:include page="/WEB-INF/views/backend/layout/navbar.jsp"></jsp:include>

            <main class="content">
                <div class="container-fluid p-0">
                    
                    <!-- Tiêu đề trang chính -->
                    <div class="d-flex align-items-center justify-content-between mb-4">
                        <h1 class="h3 mb-0" style="font-weight: 700; color: #212529;">👥 Quản lý tài khoản nhân viên Pet Shop</h1>
                        <a href="${classpath}/admin/user/add" class="btn btn-pet-primary px-4 py-2 shadow-sm">
                            <i class="align-middle me-1" data-feather="user-plus"></i> Thêm tài khoản mới
                        </a>
                    </div>

                    <!-- Bộ lọc Tìm kiếm nâng cao -->
                    <div class="card filter-card mb-4">
                        <div class="card-body p-4">
                            <form action="${classpath}/admin/user/list" method="get" id="formSearch">
                                
                                <!-- Input ẩn để lưu trang hiện tại -->
                                <input type="hidden" id="currentPage" name="currentPage" value="${userSearch.currentPage}" />

                                <!-- Hàng thông tin tổng quan -->
                                <div class="row align-items-center mb-3 pb-3 border-bottom border-light">
                                    <div class="col-md-6">
                                        <h5 class="card-title mb-0 text-muted">
                                            <i class="align-middle me-1" data-feather="users"></i> 
                                            Tổng số thành viên: <strong class="text-dark">${userSearch.totalItems}</strong> tài khoản
                                        </h5>
                                    </div>
                                </div>

                                <!-- Các trường lọc thông tin -->
                                <div class="row g-3">
                                    <div class="col-md-3 col-lg-2">
                                        <label class="form-label small fw-bold text-muted">Trạng thái hoạt động</label>
                                        <!-- Thay thế form-control thô sơ bằng form-select Bootstrap 5 chuẩn xác -->
                                        <select class="form-select" name="status">
                                            <option value="ALL">Tất cả trạng thái</option>
                                            <option value="ACTIVE" ${userSearch.status == 'ACTIVE' ? 'selected' : ''}>Kích hoạt</option>
                                            <option value="INACTIVE" ${userSearch.status == 'INACTIVE' ? 'selected' : ''}>Không kích hoạt</option>
                                        </select>
                                    </div>
                                    
                                    <div class="col-md-3 col-lg-2">
                                        <label class="form-label small fw-bold text-muted">Từ ngày tạo</label>
                                        <input class="form-control" type="date" name="beginDate" value="${userSearch.beginDate}" />
                                    </div>
                                    
                                    <div class="col-md-3 col-lg-2">
                                        <label class="form-label small fw-bold text-muted">Đến ngày tạo</label>
                                        <input class="form-control" type="date" name="endDate" value="${userSearch.endDate}" />
                                    </div>
                                    
                                    <div class="col-md-9 col-lg-5">
                                        <label class="form-label small fw-bold text-muted">Từ khóa tìm kiếm</label>
                                        <input type="text" class="form-control" name="keyword" placeholder="Tìm theo tên, email, số điện thoại..." value="<c:out value='${userSearch.keyword}' />" />
                                    </div>
                                    
                                    <div class="col-md-3 col-lg-1 d-flex align-items-end">
                                        <button type="submit" id="btnSearch" class="btn btn-dark w-100 py-2">Tìm kiếm</button>
                                    </div>
                                </div>
                            </form>
                        </div>
                    </div>

                    <!-- Bảng Danh Sách Tài Khoản -->
                    <div class="card border-0 shadow-sm" style="border-radius: 15px; overflow: hidden;">
                        <div class="card-body p-0">
                            <div class="table-responsive">
                                <table class="table table-hover align-middle mb-0">
                                    <thead>
                                        <tr>
                                            <th class="text-center" style="width: 60px;">STT</th>
                                            <th class="text-center" style="width: 80px;">Ảnh</th>
                                            <th>Tài khoản</th>
                                            <th>Họ và tên</th>
                                            <th>Thông tin liên hệ</th>
                                            <th>Nhật ký khởi tạo</th>
                                            <th class="text-center">Trạng thái</th>
                                            <th class="text-center" style="width: 200px;">Hành động</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <c:forEach var="user" items="${users}" varStatus="loop">
                                            <tr>
                                                <!-- 1. STT -->
                                                <td class="text-center fw-bold text-muted">${loop.index + 1}</td>
                                                
                                                <!-- 2. Ảnh Đại Diện -->
                                                <td class="text-center">
                                                    <c:choose>
                                                        <c:when test="${not empty user.avatar}">
                                                            <img width="42" height="42" src="${classpath}/FileUploads/${user.avatar}" class="avatar-img">
                                                        </c:when>
                                                        <c:otherwise>
                                                            <img width="42" height="42" src="${classpath}/backend/img/avatars/avatar.jpg" class="avatar-img">
                                                        </c:otherwise>
                                                    </c:choose>
                                                </td>
                                                
                                                <!-- 3. Tài Khoản (Username) -->
                                                <td>
                                                    <span class="fw-bold text-dark"><c:out value="${user.username}"/></span>
                                                </td>
                                                
                                                <!-- 4. Họ và Tên -->
                                                <td><c:out value="${user.name}"/></td>
                                                
                                                <!-- 5. Thông Tin Liên Hệ -->
                                                <td>
                                                    <div class="small">
                                                        <span class="text-muted"><i class="align-middle me-1" data-feather="mail" style="width: 14px; height: 14px;"></i></span> 
                                                        <span class="text-secondary"><c:out value="${user.email}"/></span><br>
                                                        
                                                        <span class="text-muted"><i class="align-middle me-1" data-feather="phone" style="width: 14px; height: 14px;"></i></span> 
                                                        <span class="text-secondary"><c:out value="${user.mobile}"/></span>
                                                    </div>
                                                </td>
                                                
                                                <!-- 6. Nhật Ký Khởi Tạo (Gộp Người Tạo + Ngày Tạo để tiết kiệm không gian) -->
                                                <td>
                                                    <div class="small">
                                                        <span class="text-dark fw-bold">
                                                            <i class="align-middle me-1" data-feather="user" style="width: 14px; height: 14px;"></i>
                                                            <c:out value="${not empty user.userCreateUser ? user.userCreateUser.username : 'System'}"/>
                                                        </span><br>
                                                        <span class="text-muted" style="font-size: 11px;">
                                                            <i class="align-middle me-1" data-feather="calendar" style="width: 14px; height: 14px;"></i>
                                                            <fmt:formatDate value="${user.createDate}" pattern="dd-MM-yyyy" />
                                                        </span>
                                                    </div>
                                                </td>
                                                
                                                <!-- 7. Trạng Thái -->
                                                <td class="text-center">
                                                    <c:choose>
                                                        <c:when test="${user.status == 'ACTIVE'}">
                                                            <span class="badge badge-active">Kích hoạt</span>
                                                        </c:when>
                                                        <c:otherwise>
                                                            <span class="badge badge-inactive">Khóa</span>
                                                        </c:otherwise>
                                                    </c:choose>
                                                </td>
                                                
                                                <!-- 8. Hành Động -->
                                                <td class="text-center">
                                                    <div class="btn-group" role="group">
                                                        <a href="${classpath}/admin/user/detail/${user.id}" class="btn btn-sm btn-outline-info" title="Xem chi tiết">
                                                            <i class="align-middle" data-feather="eye"></i>
                                                        </a>
                                                        <c:if test="${SuperAdmin}">
                                                            <a href="${classpath}/admin/user/edit/${user.id}" class="btn btn-sm btn-outline-primary" title="Chỉnh sửa">
                                                                <i class="align-middle" data-feather="edit-2"></i>
                                                            </a>
                                                            <a href="${classpath}/admin/user/delete/${user.id}" 
                                                               class="btn btn-sm btn-outline-danger" title="Xóa tài khoản"
                                                               onclick="return confirm('Bạn có chắc chắn muốn xóa tài khoản [${user.username}]?');">
                                                                <i class="align-middle" data-feather="trash"></i>
                                                            </a>
                                                        </c:if>
                                                    </div>
                                                </td>
                                            </tr>
                                        </c:forEach>
                                        <c:if test="${empty users}">
                                            <tr>
                                                <td colspan="8" class="text-center p-5 text-muted">
                                                    <i class="align-middle me-2" data-feather="frown" style="width: 40px; height: 40px;"></i>
                                                    <p class="mt-2 mb-0">Không tìm thấy tài khoản nhân viên nào phù hợp.</p>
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
                                    Hiển thị tối đa <span class="fw-bold">${userSearch.sizeOfPage}</span> tài khoản mỗi trang.
                                </div>
                                <div class="col-md-6 d-flex justify-content-end">
                                    <div id="paging"></div>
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
    <script>
        $(document).ready(function() {
            // Khởi tạo Pagination an toàn để tránh lỗi cú pháp Javascript khi dữ liệu trống
            $("#paging").pagination({
                currentPage: ${userSearch.currentPage != null ? userSearch.currentPage : 1},
                items: ${userSearch.totalItems != null ? userSearch.totalItems : 0},
                itemsOnPage: ${userSearch.sizeOfPage != null ? userSearch.sizeOfPage : 10},
                cssStyle: 'light-theme',
                onPageClick: function(pageNumber) {
                    $('#currentPage').val(pageNumber);
                    $('#formSearch').submit();
                },
            });
        });
    </script>
</body>
</html>