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
    <title>Danh sách danh mục Pet Shop | ${title}</title>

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
        
        /* CSS Phân cấp Tree-Table mới */
        .row-parent {
            background-color: #fdfaf4 !important; /* Nền vàng nhẹ ấm áp */
            border-left: 4px solid #f39c12 !important; /* Viền vàng đậm danh mục gốc */
        }
        .row-parent .category-title {
            font-weight: 700;
            color: #212529;
            font-size: 0.95rem;
        }
        
        .row-child {
            border-left: 4px solid #dee2e6 !important; /* Viền xám danh mục con */
        }
        .row-child .category-title {
            font-weight: 500;
            color: #495057;
            font-size: 0.9rem;
        }
        
        .tree-branch {
            color: #adb5bd;
            font-weight: bold;
            margin-left: 15px;
            margin-right: 5px;
            font-family: monospace;
            font-size: 1.1rem;
        }
        
        .badge-parent-info {
            background-color: #fff3cd;
            color: #856404;
            border: 1px solid #ffeeba;
            font-size: 10px;
            padding: 1px 6px;
            border-radius: 4px;
        }
        .badge-root-info {
            background-color: #e2e3e5;
            color: #383d41;
            border: 1px solid #d6d8db;
            font-size: 10px;
            padding: 1px 6px;
            border-radius: 4px;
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
                    <div class="d-flex justify-content-between align-items-center mb-4">
                        <h1 class="h3 mb-0">📦 Quản lý <strong>Danh mục Pet Shop</strong></h1>
                        <a href="${classpath}/admin/category/add" class="btn btn-primary shadow-sm">
                            <i class="align-middle" data-feather="plus"></i> Thêm danh mục mới
                        </a>
                    </div>

                    <div class="card shadow-none border">
                        <div class="card-body">
                            <!-- Bộ lọc tìm kiếm nâng cao -->
                            <form action="${classpath}/admin/category/list" method="get" id="formSearch" class="filter-section mb-4">
                                <input type="hidden" id="currentPage" name="currentPage" value="${categorySearch.currentPage}" />
                                
                                <div class="row g-3">
                                    <div class="col-md-2">
                                        <label class="form-label small fw-bold">Trạng thái</label>
                                        <select class="form-select" name="status">
                                            <option value="ALL">--- Tất cả ---</option>
                                            <option value="ACTIVE" ${categorySearch.status == 'ACTIVE' ? 'selected' : ''}>Kích hoạt</option>
                                            <option value="INACTIVE" ${categorySearch.status == 'INACTIVE' ? 'selected' : ''}>Đã ẩn</option>
                                        </select>
                                    </div>
                                    <div class="col-md-4">
                                        <label class="form-label small fw-bold">Từ ngày - Đến ngày</label>
                                        <div class="input-group">
                                            <input class="form-control" type="date" name="beginDate" value="${categorySearch.beginDate}" />
                                            <span class="input-group-text">~</span>
                                            <input class="form-control" type="date" name="endDate" value="${categorySearch.endDate}" />
                                        </div>
                                    </div>
                                    <div class="col-md-4">
                                        <label class="form-label small fw-bold">Từ khóa tìm kiếm</label>
                                        <input type="text" class="form-control" name="keyword" 
                                               placeholder="Tên danh mục, mô tả..." 
                                               value="<c:out value='${categorySearch.keyword}' />" />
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
                                    Hiển thị <strong>${fn:length(categories)}</strong> trên tổng số <strong>${categorySearch.totalItems}</strong> danh mục
                                </div>
                                
                                <table id="zero_config" class="table table-hover my-0">
                                    <thead>
                                        <tr>
                                            <th class="text-center" style="width: 70px;">STT</th>
                                            <th>Tên danh mục Pet</th>
                                            <th style="width: 200px;">Thông tin Audit</th>
                                            <th class="text-center" style="width: 150px;">Trạng thái</th>
                                            <th class="d-none d-md-table-cell">Mô tả</th>
                                            <th class="text-center" style="width: 180px;">Hành động</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <c:forEach var="category" items="${categories}" varStatus="loop">
                                            <c:choose>
                                                <%-- TRƯỜNG HỢP 1: DANH MỤC GỐC (CHA) --%>
                                                <c:when test="${empty category.parent}">
                                                    <tr class="row-parent">
                                                        <td class="text-center text-muted fw-bold">${loop.index + 1}</td>
                                                        <td>
                                                            <div class="d-flex align-items-center">
                                                                <div class="stat me-2" style="background: #fff3cd; width: 30px; height: 30px; border-radius: 5px; display: flex; align-items: center; justify-content: center;">
                                                                    <i class="align-middle text-warning" data-feather="folder" style="width: 15px; height: 15px;"></i>
                                                                </div>
                                                                <div>
                                                                    <span class="category-title"><c:out value="${category.name}" /></span>
                                                                    <span class="badge badge-root-info ms-2">Danh mục gốc</span>
                                                                </div>
                                                            </div>
                                                            <small class="text-muted ms-5">Mã danh mục: #${category.id}</small>
                                                        </td>
                                                        <td>
                                                            <div class="small">
                                                                <i class="align-middle me-1" data-feather="user" style="width: 12px;"></i>
                                                                <c:out value="${not empty category.userCreateCategory ? category.userCreateCategory.username : 'System'}" />
                                                            </div>
                                                            <div class="small text-muted">
                                                                <i class="align-middle me-1" data-feather="calendar" style="width: 12px;"></i>
                                                                <fmt:formatDate value="${category.createDate}" pattern="dd/MM/yyyy" />
                                                            </div>
                                                        </td>
                                                        <td class="text-center">
                                                            <span class="badge ${category.status == 'ACTIVE' ? 'badge-active' : 'badge-inactive'}">
                                                                ${category.status == 'ACTIVE' ? 'Hoạt động' : 'Đang ẩn'}
                                                            </span>
                                                        </td>
                                                        <td class="d-none d-md-table-cell">
                                                            <div class="text-description" title="<c:out value='${category.description}' />">
                                                                <c:out value="${category.description}" />
                                                            </div>
                                                        </td>
                                                        <td class="text-center">
                                                            <a href="${classpath}/admin/category/detail/${category.id}" 
                                                               class="btn btn-action btn-info text-white" title="Chi tiết">
                                                                <i data-feather="eye" style="width: 16px;"></i>
                                                            </a>
                                                            <a href="${classpath}/admin/category/edit/${category.id}" 
                                                               class="btn btn-action btn-primary" title="Chỉnh sửa">
                                                                <i data-feather="edit-2" style="width: 16px;"></i>
                                                            </a>
                                                            <a href="${classpath}/admin/category/delete/${category.id}" 
                                                               class="btn btn-action btn-danger" title="Xóa"
                                                               onclick="return confirm('❗ CẢNH BÁO: Bạn có chắc chắn muốn xóa danh mục GỐC này? Toàn bộ danh mục con và sản phẩm thú cưng thuộc nhóm này có thể bị ảnh hưởng rất nghiêm trọng!');">
                                                                <i data-feather="trash-2" style="width: 16px;"></i>
                                                            </a>
                                                        </td>
                                                    </tr>
                                                </c:when>

                                                <%-- TRƯỜNG HỢP 2: DANH MỤC CON --%>
                                                <c:otherwise>
                                                    <tr class="row-child">
                                                        <td class="text-center text-muted">${loop.index + 1}</td>
                                                        <td>
                                                            <div class="d-flex align-items-center">
                                                                <!-- Tạo nhánh thụt lề trực quan -->
                                                                <span class="tree-branch">↳</span>
                                                                <div class="stat me-2" style="background: #e0eafc; width: 26px; height: 26px; border-radius: 5px; display: flex; align-items: center; justify-content: center;">
                                                                    <i class="align-middle text-primary" data-feather="tag" style="width: 12px; height: 12px;"></i>
                                                                </div>
                                                                <div>
                                                                    <span class="category-title"><c:out value="${category.name}" /></span>
                                                                    <span class="badge badge-parent-info ms-2">Thuộc: ${category.parent.name}</span>
                                                                </div>
                                                            </div>
                                                            <small class="text-muted" style="margin-left: 50px;">Mã danh mục: #${category.id}</small>
                                                        </td>
                                                        <td>
                                                            <div class="small">
                                                                <i class="align-middle me-1" data-feather="user" style="width: 12px;"></i>
                                                                <c:out value="${not empty category.userCreateCategory ? category.userCreateCategory.username : 'System'}" />
                                                            </div>
                                                            <div class="small text-muted">
                                                                <i class="align-middle me-1" data-feather="calendar" style="width: 12px;"></i>
                                                                <fmt:formatDate value="${category.createDate}" pattern="dd/MM/yyyy" />
                                                            </div>
                                                        </td>
                                                        <td class="text-center">
                                                            <span class="badge ${category.status == 'ACTIVE' ? 'badge-active' : 'badge-inactive'}">
                                                                ${category.status == 'ACTIVE' ? 'Hoạt động' : 'Đang ẩn'}
                                                            </span>
                                                        </td>
                                                        <td class="d-none d-md-table-cell">
                                                            <div class="text-description" title="<c:out value='${category.description}' />">
                                                                <c:out value="${category.description}" />
                                                            </div>
                                                        </td>
                                                        <td class="text-center">
                                                            <a href="${classpath}/admin/category/detail/${category.id}" 
                                                               class="btn btn-action btn-info text-white" title="Chi tiết">
                                                                <i data-feather="eye" style="width: 16px;"></i>
                                                            </a>
                                                            <a href="${classpath}/admin/category/edit/${category.id}" 
                                                               class="btn btn-action btn-primary" title="Chỉnh sửa">
                                                                <i data-feather="edit-2" style="width: 16px;"></i>
                                                            </a>
                                                            <a href="${classpath}/admin/category/delete/${category.id}" 
                                                               class="btn btn-action btn-danger" title="Xóa"
                                                               onclick="return confirm('❗ CẢNH BÁO: Bạn có chắc chắn muốn xóa danh mục này? Hãy chắc chắn rằng không còn sản phẩm thú cưng nào đang liên kết với danh mục này.');">
                                                                <i data-feather="trash-2" style="width: 16px;"></i>
                                                            </a>
                                                        </td>
                                                    </tr>
                                                </c:otherwise>
                                            </c:choose>
                                        </c:forEach>
                                        
                                        <c:if test="${empty categories}">
                                            <tr>
                                                <td colspan="6" class="text-center py-5 text-muted">
                                                    <i class="d-block mb-2" data-feather="box" style="width: 40px; height: 40px; margin: 0 auto; opacity: 0.3;"></i>
                                                    Không tìm thấy danh mục nào phù hợp với bộ lọc.
                                                </td>
                                            </tr>
                                        </c:if>
                                    </tbody>
                                </table>

                                <!-- Pagination Area -->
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
            // Khởi tạo phân trang với xử lý an toàn dữ liệu
            var totalItems = parseInt("${not empty categorySearch.totalItems ? categorySearch.totalItems : 0}");
            var itemsOnPage = parseInt("${not empty categorySearch.sizeOfPage ? categorySearch.sizeOfPage : 10}");
            var currentPage = parseInt("${not empty categorySearch.currentPage ? categorySearch.currentPage : 1}");

            if (totalItems > itemsOnPage) {
                $("#paging").pagination({
                    currentPage: currentPage,
                    items: totalItems,
                    itemsOnPage: itemsOnPage,
                    cssStyle: 'light-theme',
                    prevText: '<i class="fas fa-chevron-left"></i>',
                    nextText: '<i class="fas fa-chevron-right"></i>',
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