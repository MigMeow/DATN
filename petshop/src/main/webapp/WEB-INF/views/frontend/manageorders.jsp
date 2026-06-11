<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<!DOCTYPE html>
<html lang="vi">

<head>
    <meta charset="UTF-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${title}</title>
    <link rel="icon" type="image/x-icon" href="${classpath}/frontend/img/favicon.webp">
    
    <!-- Css hệ thống -->
    <jsp:include page="/WEB-INF/views/frontend/layout/css.jsp"></jsp:include>
    
    <style>
        /* CSS NÂNG CẤP GIAO DIỆN HIỆN ĐẠI CHO PETSHOP */
        .page-header-orders {
            background-color: #f8f9fa;
            padding: 25px 0;
            border-bottom: 1px solid #e9ecef;
            margin-bottom: 25px;
        }
        .order-card-container {
            background: #fff;
            border-radius: 12px;
            box-shadow: 0 4px 20px rgba(0, 0, 0, 0.05);
            border: 1px solid #eef0f2;
            padding: 25px;
        }
        .product-title-custom {
            font-size: 20px;
            font-weight: 700;
            color: #333;
            border-left: 4px solid #f7a000;
            padding-left: 12px;
            margin-bottom: 20px;
        }
        
        /* Định dạng lại bảng cho hiện đại */
        .order-table-modern thead {
            background-color: #f7a000; /* Màu ấm của cửa hàng thú cưng */
            color: #fff;
        }
        .order-table-modern th {
            font-weight: 600;
            border: none;
            padding: 15px 10px;
        }
        .order-table-modern td {
            padding: 15px 10px;
            vertical-align: middle !important;
        }

        /* Nút xem chi tiết dạng thẻ <a> cải tiến tránh xung đột */
        .btn-details-modern {
            background-color: #f7a000 !important;
            color: #fff !important;
            border-radius: 20px !important;
            padding: 6px 16px !important;
            font-size: 13px !important;
            font-weight: bold !important;
            transition: all 0.2s ease;
            text-decoration: none !important;
            display: inline-flex;
            align-items: center;
            gap: 5px;
            cursor: pointer !important;
        }
        .btn-details-modern:hover {
            background-color: #e09100 !important;
            transform: translateY(-1px);
            color: #fff !important;
        }

        /* Giao diện Modal chi tiết đơn hàng cao cấp */
        .modal-content-custom {
            border-radius: 16px;
            border: none;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
        }
        .modal-header-custom {
            border-bottom: 1px solid #f1f3f5;
            padding: 18px 24px;
            background-color: #fff;
            border-top-left-radius: 16px;
            border-top-right-radius: 16px;
        }
        .modal-body-custom {
            padding: 24px;
        }
        
        /* Cột trái: Thông tin nhận hàng */
        .shipping-info-box {
            background-color: #f8f9fa;
            border-radius: 10px;
            padding: 18px;
            border: 1px solid #eef0f2;
            height: 100%;
        }
        .shipping-info-title {
            font-size: 14px;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            color: #495057;
            font-weight: 700;
            border-bottom: 2px solid #f7a000;
            padding-bottom: 8px;
            margin-bottom: 15px;
        }
        .info-item {
            font-size: 13.5px;
            color: #495057;
            margin-bottom: 10px;
            line-height: 1.5;
        }
        .info-item strong {
            color: #212529;
        }

        /* Danh sách sản phẩm dạng Row phẳng hiện đại */
        .product-list-container {
            max-height: 320px;
            overflow-y: auto;
            padding-right: 5px;
        }
        .product-list-container::-webkit-scrollbar {
            width: 5px;
        }
        .product-list-container::-webkit-scrollbar-thumb {
            background-color: #dee2e6;
            border-radius: 3px;
        }
        .product-item-row {
            display: flex;
            align-items: center;
            padding: 12px 0;
            border-bottom: 1px dashed #e9ecef;
        }
        .product-item-row:last-child {
            border-bottom: none;
        }
        .modal-product-img {
            width: 60px;
            height: 60px;
            object-fit: cover;
            border-radius: 8px;
            border: 1px solid #eef0f2;
            margin-right: 15px;
        }
        .product-meta-name {
            font-size: 13.5px;
            font-weight: 700;
            color: #212529;
            margin-bottom: 3px;
            line-height: 1.4;
        }
        .product-meta-sub {
            font-size: 11.5px;
            color: #6c757d;
        }
        .product-item-price {
            text-align: right;
            margin-left: auto;
            padding-left: 15px;
        }
        .price-single {
            font-size: 13.5px;
            font-weight: 700;
            color: #212529;
            display: block;
        }
        .price-total-item {
            font-size: 11px;
            color: #868e96;
            display: block;
        }

        /* Khối tổng hợp hóa đơn */
        .order-total-summary {
            background-color: #fdfaf4;
            border: 1px solid #fdf0d5;
            border-radius: 8px;
            padding: 15px;
            margin-top: 15px;
        }
        .summary-row {
            display: flex;
            justify-content: space-between;
            font-size: 13px;
            color: #495057;
            margin-bottom: 6px;
        }
        .summary-row:last-child {
            margin-bottom: 0;
        }
    </style>
</head>

<body>
    <!-- Header -->
    <jsp:include page="/WEB-INF/views/frontend/layout/header.jsp"></jsp:include>
    
    <main class="bg-light pb-5">
        <!-- Đường dẫn Breadcrumb hiện đại -->
        <div class="page-header-orders">
            <div class="container">
                <nav aria-label="breadcrumb">
                    <ol class="breadcrumb bg-transparent p-0 m-0">
                        <li class="breadcrumb-item"><a href="${classpath}/index" class="text-decoration-none text-muted">Trang chủ</a></li>
                        <li class="breadcrumb-item active text-dark" aria-current="page">Đơn đặt hàng</li>
                    </ol>
                </nav>
            </div>
        </div>

        <div id="myorder">
            <div class="container">
                <div class="row">
                    <div class="col-12">
                        <div class="order-card-container">
                            <div class="product-title-custom">
                                Đơn hàng của bạn
                            </div>
                            
                            <form action="get">
                                <input type="hidden" id="currentPage" name="currentPage" value="${orrderSearch.currentPage}">
                                
                                <div class="table-responsive">
                                    <table class="table table-hover order-table-modern mb-0">
                                        <thead>
                                            <tr>
                                                <th scope="col" class="text-center" style="width: 70px;">STT</th>
                                                <th scope="col" class="text-center" style="width: 130px;">NGÀY ĐẶT</th>
                                                <th scope="col" class="text-right" style="width: 140px;">THÀNH TIỀN</th>
                                                <th scope="col">ĐỊA CHỈ</th>
                                                <th scope="col" class="text-center" style="width: 140px;">SỐ ĐIỆN THOẠI</th>
                                                <th scope="col" class="text-center" style="width: 150px;">TRẠNG THÁI</th>
                                                <th scope="col" class="text-center" style="width: 120px;">HÀNH ĐỘNG</th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            <c:forEach var="saleOrder" items="${saleOrders}" varStatus="loop">
                                                <tr>
                                                    <td class="text-center font-weight-bold text-secondary">${loop.index + 1}</td>
                                                    <td class="text-center text-secondary">
                                                        <fmt:formatDate pattern="dd-MM-yyyy" value="${saleOrder.createDate}" />
                                                    </td>
                                                    <td class="text-right font-weight-bold text-danger">
                                                        <fmt:formatNumber value="${saleOrder.total}" pattern="#,##0" />₫
                                                    </td>
                                                    <td class="text-secondary text-truncate" style="max-width: 250px;">${saleOrder.customerAddress}</td>
                                                    <td class="text-center text-secondary">${saleOrder.customerMobile}</td>
                                                    
                                                    <!-- Nhãn Trạng thái sinh động -->
                                                    <td class="text-center">
                                                        <c:choose>
                                                            <c:when test="${saleOrder.status == 'PENDING_PROCESSING'}">
                                                                <span class="badge badge-warning px-2 py-1">Chờ xác nhận</span>
                                                            </c:when>
                                                            <c:when test="${saleOrder.status == 'PROCESSED'}">
                                                                <span class="badge badge-info px-2 py-1">Đã xác nhận</span>
                                                            </c:when>
                                                            <c:when test="${saleOrder.status == 'ON_DELIVERY'}">
                                                                <span class="badge badge-primary px-2 py-1">Đang giao hàng</span>
                                                            </c:when>
                                                            <c:when test="${saleOrder.status == 'DELIVERED'}">
                                                                <span class="badge badge-success px-2 py-1">Đã giao hàng</span>
                                                            </c:when>
                                                            <c:when test="${saleOrder.status == 'UNPAID'}">
                                                                <span class="badge badge-secondary px-2 py-1">Chưa thanh toán</span>
                                                            </c:when>
                                                            <c:when test="${saleOrder.status == 'PAID'}">
                                                                <span class="badge badge-success px-2 py-1">Đã thanh toán</span>
                                                            </c:when>
                                                            <c:when test="${saleOrder.status == 'CANCELED'}">
                                                                <span class="badge badge-danger px-2 py-1">Hủy đơn hàng</span>
                                                            </c:when>
                                                            <c:otherwise>
                                                                <span class="badge badge-dark px-2 py-1">Không xác định</span>
                                                            </c:otherwise>
                                                        </c:choose>
                                                    </td>
                                                    
                                                    <td class="text-center">
                                                        <!-- NÚT KÍCH HOẠT (Sử dụng thẻ <a> chuẩn gốc để KHÔNG BỊ LỖI CLICK) -->
                                                        <a type="button" class="btn-details-modern" 
                                                           data-toggle="modal" 
                                                           data-target="#exampleModalCenter${loop.index}">
                                                            <i class="fa-solid fa-eye"></i> Xem
                                                        </a>

                                                        <!-- MODAL CHI TIẾT ĐƠN HÀNG ĐÃ ĐƯỢC THIẾT KẾ ĐẸP -->
                                                        <div class="modal fade" id="exampleModalCenter${loop.index}" tabindex="-1" role="dialog" aria-hidden="true">
                                                            <!-- Giữ nguyên class modal-order gốc để nhận diện CSS của theme -->
                                                            <div class="modal-dialog modal-dialog-centered modal-order modal-lg" role="document">
                                                                <div class="modal-content modal-content-custom text-left">
                                                                    <div class="modal-header modal-header-custom align-items-center d-flex justify-content-between">
                                                                        <h5 class="modal-title font-weight-bold m-0" style="color: #212529;">
                                                                            <i class="fa-solid fa-receipt text-warning mr-2"></i>Chi tiết đặt hàng
                                                                        </h5>
                                                                        <button type="button" class="close m-0 p-0" data-dismiss="modal" aria-label="Close" style="font-size: 28px; border:none; background:none;">
                                                                            <span aria-hidden="true">&times;</span>
                                                                        </button>
                                                                    </div>
                                                                    
                                                                    <div class="modal-body modal-body-custom">
                                                                        <div class="row">
                                                                            <!-- Cột trái: Thông tin nhận hàng của Petshop -->
                                                                            <div class="col-12 col-md-5 mb-3 mb-md-0">
                                                                                <div class="shipping-info-box">
                                                                                    <div class="shipping-info-title">
                                                                                        <i class="fa-solid fa-truck mr-1"></i>Thông tin nhận hàng
                                                                                    </div>
                                                                                    <div class="info-item">
                                                                                        <strong>Mã đơn hàng:</strong> <span class="badge badge-dark">#${saleOrder.id}</span>
                                                                                    </div>
                                                                                    <div class="info-item">
                                                                                        <strong>Địa chỉ giao:</strong> ${saleOrder.customerAddress}
                                                                                    </div>
                                                                                    <div class="info-item">
                                                                                        <strong>Số điện thoại:</strong> ${saleOrder.customerMobile}
                                                                                    </div>
                                                                                </div>
                                                                            </div>

                                                                            <!-- Cột phải: Danh sách sản phẩm mua dạng Row đẹp -->
                                                                            <div class="col-12 col-md-7">
                                                                                <div class="shipping-info-title" style="border-bottom-color: #343a40;">
                                                                                    <i class="fa-solid fa-box-open mr-1"></i>Sản phẩm đã đặt
                                                                                </div>
                                                                                
                                                                                <div class="product-list-container">
                                                                                    <c:forEach var="item" items="${orderProductMap[saleOrder.id]}" varStatus="innerLoop">
                                                                                        <div class="product-item-row">
                                                                                            <img src="${classpath}/FileUploads/${item.product.avatar}" class="modal-product-img shadow-sm" alt="${item.product.name}">
                                                                                            <div class="product-meta-info">
                                                                                                <div class="product-meta-name text-truncate" style="max-width: 180px;" title="${item.product.name}">
                                                                                                    ${item.product.name}
                                                                                                </div>
                                                                                                <div class="product-meta-sub">
                                                                                                    Size: <span class="badge badge-light border">${not empty item.size ? item.size : 'Mặc định'}</span>
                                                                                                    <span class="mx-1">|</span>
                                                                                                    SL: <strong class="text-dark">${item.quantity}</strong>
                                                                                                </div>
                                                                                            </div>
                                                                                            
                                                                                            <!-- Giá sản phẩm -->
                                                                                            <div class="product-item-price">
                                                                                                <span class="price-single">
                                                                                                    <c:choose>
                                                                                                        <c:when test="${not empty item.product.salePrice}">
                                                                                                            <fmt:formatNumber value="${item.product.salePrice}" pattern="#,##0" />₫
                                                                                                        </c:when>
                                                                                                        <c:otherwise>
                                                                                                            <fmt:formatNumber value="${item.product.price}" pattern="#,##0" />₫
                                                                                                        </c:otherwise>
                                                                                                    </c:choose>
                                                                                                </span>
                                                                                            </div>
                                                                                        </div>
                                                                                    </c:forEach>
                                                                                </div>

                                                                                <!-- Khối tổng hóa đơn góc phải -->
                                                                                <div class="order-total-summary">
                                                                                    <div class="summary-row align-items-center" style="font-size: 14px;">
                                                                                        <span class="font-weight-bold text-dark">Tổng thành tiền:</span>
                                                                                        <span class="font-weight-bold text-danger h5 m-0">
                                                                                            <fmt:formatNumber value="${saleOrder.total}" pattern="#,##0" />₫
                                                                                        </span>
                                                                                    </div>
                                                                                </div>
                                                                            </div>
                                                                        </div>
                                                                    </div>
                                                                </div>
                                                            </div>
                                                        </div>
                                                        <!-- KẾT THÚC MODAL -->
                                                    </td>
                                                </tr>
                                            </c:forEach>
                                        </tbody>
                                    </table>
                                </div>
                                
                                <div class="mt-4">
                                    <div class="pagination justify-content-center">
                                        <div id="paging"></div>
                                    </div>
                                </div>
                            </form>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </main>

    <!-- Footer -->
    <jsp:include page="/WEB-INF/views/frontend/layout/footer.jsp"></jsp:include>
    <!-- Js -->
    <jsp:include page="/WEB-INF/views/frontend/layout/js.jsp"></jsp:include>
    
    <!-- pagination -->
    <script type="text/javascript">
        $(document).ready(function() {    
            $("#paging").pagination({
                currentPage: ${orrderSearch.currentPage},
                items: ${orrderSearch.totalItems},
                itemsOnPage: ${orrderSearch.sizeOfPage},
                cssStyle: 'light-theme',
                onPageClick: function(pageNumber, event) {
                    event.preventDefault();
                    $('#currentPage').val(pageNumber);
                    window.location.href = "${paginationUrl}" + pageNumber;
                },
            });
        });
    </script>
</body>
</html>