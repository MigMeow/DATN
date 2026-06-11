<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!-- directive của JSTL -->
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
    <!-- variables -->
    <jsp:include page="/WEB-INF/views/common/variables.jsp"></jsp:include>
    <!-- Css -->
    <jsp:include page="/WEB-INF/views/frontend/layout/css.jsp"></jsp:include>
    
    <style>
        /* CSS nâng cấp giao diện đặt hàng */
        .checkout-container {
            background-color: #fff;
            border-radius: 12px;
            box-shadow: 0 4px 20px rgba(0, 0, 0, 0.05);
            padding: 30px;
            border: 1px solid #eef0f2;
        }
        .form-control:focus {
            border-color: #ff9f43;
            box-shadow: 0 0 0 0.2rem rgba(255, 159, 67, 0.15);
        }
        .input-group-text {
            background-color: #f8f9fa;
            border-right: none;
            color: #6c757d;
        }
        .form-control.border-left-0 {
            border-left: none;
        }
        .order-summary-card {
            background-color: #fff;
            border-radius: 12px;
            padding: 25px;
            border: 1px solid #eef0f2;
            box-shadow: 0 4px 20px rgba(0, 0, 0, 0.03);
        }
        .order-summary-card h3 {
            font-size: 1.25rem;
            font-weight: 700;
            border-bottom: 2px solid #ff9f43; /* Màu cam Petshop */
            padding-bottom: 12px;
            margin-bottom: 20px;
            color: #333;
        }
        
        /* Phương thức thanh toán kiểu mới */
        .payment-option {
            border: 1px solid #dee2e6;
            border-radius: 8px;
            padding: 15px;
            margin-bottom: 12px;
            cursor: pointer;
            transition: all 0.25s ease;
            position: relative;
        }
        .payment-option:hover {
            border-color: #ff9f43;
            background-color: #fffdfa;
        }
        .payment-option input[type="radio"] {
            position: absolute;
            opacity: 0;
            cursor: pointer;
        }
        .payment-option label {
            margin: 0;
            cursor: pointer;
            font-weight: 600;
            color: #495057;
            display: flex;
            align-items: center;
            width: 100%;
            user-select: none;
        }
        /* Style khi phương thức thanh toán được chọn */
        .payment-option.active {
            border-color: #ff9f43;
            background-color: #fffdfa;
            box-shadow: 0 0 0 3px rgba(255, 159, 67, 0.1);
        }
        .payment-option .check-icon {
            color: #ff9f43;
            font-size: 1.2rem;
            display: none;
        }
        .payment-option.active .check-icon {
            display: block;
        }

        .btn-checkout-submit {
            background-color: #ff9f43;
            color: #fff;
            font-weight: bold;
            padding: 14px;
            border-radius: 30px;
            border: none;
            width: 100%;
            transition: all 0.3s ease;
            font-size: 1rem;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }
        .btn-checkout-submit:hover:not(:disabled) {
            background-color: #e0852b;
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(255, 159, 67, 0.3);
        }
        .btn-checkout-submit:disabled {
            background-color: #cccccc;
            cursor: not-allowed;
        }

        /* Hiệu ứng Checkmark Vẽ Động Chuyên Nghiệp */
        .success-checkmark {
            width: 80px;
            height: 80px;
            margin: 0 auto 25px;
        }
        .check-icon-svg {
            width: 80px;
            height: 80px;
            position: relative;
            border-radius: 50%;
            box-sizing: content-box;
            border: 4px solid #4CAF50;
            animation: scaleIn 0.4s ease-in-out forwards;
        }
        .check-icon-svg::after {
            content: '';
            position: absolute;
            top: 16px;
            left: 30px;
            width: 18px;
            height: 34px;
            border: solid #4CAF50;
            border-width: 0 5px 5px 0;
            transform: scale(0) rotate(45deg);
            transform-origin: bottom left;
            animation: drawCheck 0.5s ease-in-out 0.3s forwards;
        }
        @keyframes scaleIn {
            0% { transform: scale(0); opacity: 0; }
            100% { transform: scale(1); opacity: 1; }
        }
        @keyframes drawCheck {
            0% { transform: scale(0) rotate(45deg); }
            100% { transform: scale(1) rotate(45deg); }
        }

        .bill-table th {
            background-color: #f8f9fa;
            font-weight: bold;
        }
        .modal-header-success {
            background-color: #28a745;
            color: white;
            border-top-left-radius: .3rem;
            border-top-right-radius: .3rem;
        }
    </style>
</head>

<body>
    <!-- Toast -->
    <jsp:include page="/WEB-INF/views/frontend/layout/toast.jsp"></jsp:include>
    <!-- Header -->
    <jsp:include page="/WEB-INF/views/frontend/layout/header.jsp"></jsp:include>

    <section class="section-m1" style="margin-bottom: 0px !important; padding-top: 20px;">
        <div class="container">
            <div class="row">
                <nav aria-label="breadcrumb">
                    <ol class="breadcrumb bg-transparent p-0">
                        <li class="breadcrumb-item"><a href="${classpath}/index" class="text-decoration-none text-muted">Trang chủ</a></li>
                        <li class="breadcrumb-item active text-dark font-weight-bold" aria-current="page">Đặt hàng</li>
                    </ol>
                </nav>
            </div>
        </div>
    </section>

    <section id="cart" class="section-p1 pb-5" style="padding-top: 0px !important;">
        <div class="container">
            <div class="row">
                <div class="col-12">
                    <form id="checkout-form" novalidate>
                        <div class="row">
                            <!-- Cột trái: Thông tin nhận hàng -->
                            <div class="col-12 col-md-7 mb-4">
                                <div class="checkout-container">
                                    <h4 class="font-weight-bold text-dark mb-4 pb-2 border-bottom">
                                        <i class="fa-solid fa-user-pen text-warning mr-2"></i>Thông tin nhận hàng
                                    </h4>

                                    <!-- Tên người nhận -->
                                    <div class="form-group mb-3">
                                        <label for="txtName" class="font-weight-bold text-secondary">Tên người nhận <span class="text-danger">*</span></label>
                                        <div class="input-group">
                                            <div class="input-group-prepend">
                                                <span class="input-group-text"><i class="fa-solid fa-user"></i></span>
                                            </div>
                                            <input type="text" class="form-control border-left-0 py-4" id="txtName" name="txtName" placeholder="Nhập họ và tên người nhận" value="${loginedUser.name}" required />
                                            <div class="invalid-feedback ml-5">Vui lòng nhập họ và tên người nhận.</div>
                                        </div>
                                    </div>

                                    <!-- Số điện thoại -->
                                    <div class="form-group mb-3">
                                        <label for="txtMobile" class="font-weight-bold text-secondary">Số điện thoại di động <span class="text-danger">*</span></label>
                                        <div class="input-group">
                                            <div class="input-group-prepend">
                                                <span class="input-group-text"><i class="fa-solid fa-phone"></i></span>
                                            </div>
                                            <input type="tel" class="form-control border-left-0 py-4" id="txtMobile" name="txtMobile" placeholder="Nhập số điện thoại liên hệ" value="${loginedUser.mobile}" required />
                                            <div class="invalid-feedback ml-5" id="phone-feedback">Vui lòng nhập số điện thoại liên hệ.</div>
                                        </div>
                                    </div>

                                    <!-- Email -->
                                    <div class="form-group mb-3">
                                        <label for="txtEmail" class="font-weight-bold text-secondary">Địa chỉ Email</label>
                                        <div class="input-group">
                                            <div class="input-group-prepend">
                                                <span class="input-group-text"><i class="fa-solid fa-envelope"></i></span>
                                            </div>
                                            <input type="email" class="form-control border-left-0 py-4" id="txtEmail" name="txtEmail" placeholder="Nhập địa chỉ Email (không bắt buộc)" value="${loginedUser.email}" />
                                            <div class="invalid-feedback ml-5">Định dạng email không hợp lệ.</div>
                                        </div>
                                    </div>

                                    <!-- Địa chỉ -->
                                    <div class="form-group mb-3">
                                        <label for="txtAddress" class="font-weight-bold text-secondary">Địa chỉ giao hàng <span class="text-danger">*</span></label>
                                        <div class="input-group">
                                            <div class="input-group-prepend">
                                                <span class="input-group-text"><i class="fa-solid fa-location-dot"></i></span>
                                            </div>
                                            <input type="text" class="form-control border-left-0 py-4" id="txtAddress" name="txtAddress" placeholder="Số nhà, tên đường, phường/xã, quận/huyện" value="${loginedUser.address}" required />
                                            <div class="invalid-feedback ml-5">Vui lòng cung cấp địa chỉ giao hàng.</div>
                                        </div>
                                    </div>

                                    <!-- Ghi chú -->
                                    <div class="form-group mb-4">
                                        <label for="txtNote" class="font-weight-bold text-secondary">Ghi chú đơn hàng</label>
                                        <textarea cols="30" rows="3" placeholder="Ví dụ: Giao ngoài giờ hành chính, gọi trước khi đến..." class="form-control" id="txtNote" name="txtNote"></textarea>
                                    </div>

                                    <div class="form-group m-0">
                                        <a href="${classpath}/cart-view" class="btn btn-outline-secondary px-4 py-2" style="border-radius: 20px;">
                                            <i class="fa-solid fa-arrow-left mr-2"></i>Quay lại giỏ hàng
                                        </a>
                                    </div>
                                </div>
                            </div>

                            <!-- Cột phải: Đơn hàng & Thanh toán -->
                            <div class="col-12 col-md-5 mb-4">
                                <div class="order-summary-card">
                                    <h3>Đơn hàng của bạn</h3>
                                    <div class="table-responsive">
                                        <table class="table mb-3">
                                            <thead>
                                                <tr class="text-secondary small">
                                                    <th>Sản phẩm</th>
                                                    <th class="text-right">Thành tiền</th>
                                                </tr>
                                            </thead>
                                            <tbody>
                                                <c:forEach var="item" items="${cart.productCarts}" varStatus="loop">
                                                    <tr>
                                                        <td style="max-width: 200px;" class="text-truncate">
                                                            <span class="font-weight-bold text-dark d-block text-truncate">${item.productName}</span>
                                                            <small class="text-muted">
                                                                <c:if test="${not empty item.size}">Phân loại: ${item.size} | </c:if>
                                                                SL: ${item.quantity}
                                                            </small>
                                                        </td>
                                                        <td class="text-right align-middle font-weight-bold text-secondary">
                                                            <fmt:formatNumber value="${item.price * item.quantity}" pattern="#,##0" />₫
                                                        </td>
                                                    </tr>
                                                </c:forEach>
                                            </tbody>
                                            <tfoot class="border-top">
                                                <tr class="text-secondary">
                                                    <th>Tạm tính</th>
                                                    <td class="text-right"><fmt:formatNumber value="${totalCartPrice}" pattern="#,##0" />₫</td>
                                                </tr>
                                                <tr class="h5">
                                                    <th class="font-weight-bold text-dark">Tổng tiền</th>
                                                    <td class="text-right text-danger font-weight-bold"><fmt:formatNumber value="${totalCartPrice}" pattern="#,##0" />₫</td>
                                                </tr>
                                            </tfoot>
                                        </table>
                                    </div>

                                    <!-- Phương thức thanh toán -->
                                    <div class="payment-method-section mb-4">
                                        <label class="font-weight-bold text-dark mb-2">Phương thức thanh toán <span class="text-danger">*</span></label>
                                        
                                        <!-- COD Option -->
                                        <div class="payment-option d-flex align-items-center" onclick="selectPayment('cod')">
                                            <input id="cod" type="radio" name="paymentMethod" value="0">
                                            <label for="cod" class="d-flex justify-content-between align-items-center w-100">
                                                <span><i class="fa-solid fa-truck text-success mr-3"></i>Thanh toán khi nhận hàng (COD)</span>
                                                <i class="fa-solid fa-circle-check check-icon"></i>
                                            </label>
                                        </div>
                                        
                                        <!-- VNPay Option -->
                                        <div class="payment-option d-flex align-items-center" onclick="selectPayment('vnpay')">
                                            <input id="vnpay" type="radio" name="paymentMethod" value="1">
                                            <label for="vnpay" class="d-flex justify-content-between align-items-center w-100">
                                                <span><i class="fa-solid fa-wallet text-primary mr-3"></i>Thanh toán ví VNPay</span>
                                                <i class="fa-solid fa-circle-check check-icon"></i>
                                            </label>
                                        </div>
                                        <div class="invalid-feedback d-block" id="payment-feedback" style="display: none !important;">Vui lòng chọn phương thức thanh toán.</div>
                                    </div>

                                    <button type="button" class="btn-checkout-submit" onclick="_placeOrder(event)">Đặt hàng ngay</button>

                                    <!-- Modal Hóa đơn thành công (Giao diện nâng cấp Petshop cực kỳ chuyên nghiệp) -->
                                    <div class="modal fade" id="statusSuccessModal" tabindex="-1" role="dialog" data-backdrop="static" data-bs-backdrop="static" data-keyboard="false" data-bs-keyboard="false">
                                        <div class="modal-dialog modal-dialog-centered" role="document">
                                            <div class="modal-content border-0 shadow-lg">
                                                <div class="modal-header modal-header-success" style="background-color: #ff9f43 !important;">
                                                    <h5 class="modal-title font-weight-bold text-white"><i class="fa-solid fa-paw mr-2"></i>Đặt Hàng Thành Công!</h5>
                                                    <button type="button" class="close text-white" data-dismiss="modal" data-bs-dismiss="modal" aria-label="Close" style="opacity: 0.8;">
                                                        <span aria-hidden="true">&times;</span>
                                                    </button>
                                                </div>
                                                <div class="modal-body p-4">
                                                    <!-- Checkmark Animation -->
                                                    <div class="success-checkmark">
                                                        <div class="check-icon-svg" style="border-color: #ff9f43 !important;"></div>
                                                    </div>
                                                    
                                                    <div class="text-center mb-4">
                                                        <h4 class="font-weight-bold" style="color: #ff9f43;">Cảm ơn Sen đã tin chọn Petshop! 🐾</h4>
                                                        <p class="text-muted small">Đơn hàng chuẩn bị cho các Boss yêu đã được lưu lại thành công trên hệ thống.</p>
                                                    </div>

                                                    <div class="Info-customer bg-light p-3 rounded mb-3 text-dark small" style="border-left: 4px solid #ff9f43;">
                                                        <div class="mb-1"><strong><i class="fa-solid fa-user text-secondary mr-1"></i> Người nhận:</strong> <span id="lblBillName">${loginedUser.name}</span></div>
                                                        <div class="mb-1"><strong><i class="fa-solid fa-phone text-secondary mr-1"></i> Số điện thoại:</strong> <span id="lblBillMobile">${loginedUser.mobile}</span></div>
                                                        <div class="mb-0"><strong><i class="fa-solid fa-location-dot text-secondary mr-1"></i> Địa chỉ nhận hàng:</strong> <span id="lblBillAddress">${loginedUser.address}</span></div>
                                                    </div>
                                                    
                                                    <h6 class="font-weight-bold text-dark text-uppercase text-center mb-3">CHI TIẾT HÓA ĐƠN</h6>
                                                    <div class="table-responsive">
                                                        <table class="table table-bordered bill-table text-dark small mb-3">
                                                            <thead>
                                                                <tr>
                                                                    <th scope="col">Sản phẩm</th>
                                                                    <th scope="col" class="text-center" style="width: 50px;">SL</th>
                                                                    <th scope="col" class="text-right" style="width: 110px;">Tổng</th>
                                                                </tr>
                                                            </thead>
                                                            <tbody>
                                                                <c:forEach var="item" items="${cart.productCarts}">
                                                                    <tr>
                                                                        <td>
                                                                            <strong class="text-dark">${item.productName}</strong>
                                                                            <c:if test="${not empty item.size}"><span class="text-muted">(${item.size})</span></c:if>
                                                                        </td>
                                                                        <td class="text-center">${item.quantity}</td>
                                                                        <td class="text-right"><fmt:formatNumber value="${item.price * item.quantity}" pattern="#,##0" />₫</td>
                                                                    </tr>
                                                                </c:forEach>
                                                            </tbody>
                                                        </table>
                                                    </div>
                                                    <div class="Info-total border-top pt-3">
                                                        <div class="d-flex justify-content-between font-weight-bold text-dark mb-2">
                                                            <span>Tổng giá trị đơn hàng:</span>
                                                            <span class="text-danger h5 font-weight-bold"><fmt:formatNumber value="${totalCartPrice}" pattern="#,##0" />₫</span>
                                                        </div>
                                                        <div class="text-center mt-3 text-muted small">
                                                            <div class="mb-1"><span id="orderDateTime" class="font-weight-bold text-dark"></span></div>
                                                        </div>
                                                    </div>
                                                </div>
                                                <div class="modal-footer bg-light justify-content-between border-0">
                                                    <a href="${classpath}/index" class="btn btn-secondary px-4" style="border-radius: 20px;">
                                                        <i class="fa-solid fa-arrow-left mr-1"></i>Trở về trang chủ
                                                    </a> 
                                                    <a id="btn-pdf-export" href="${classpath}/openpdf/export" class="btn btn-warning text-white px-4" style="border-radius: 20px; background-color: #ff9f43 !important; border:none;"> 
                                                        <i class="fa-solid fa-file-pdf mr-1"></i>Xuất PDF
                                                    </a>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </section>

    <!-- Tin tức -->
    <section id="newsletter" class="section-p1 section-m1 bg-light border-top border-bottom py-5">
        <div class="container">
            <div class="row align-items-center">
                <div class="col-md-6 mb-3 mb-md-0">
                    <h4 class="font-weight-bold text-dark">Đăng ký để nhận Bản Tin</h4>
                    <p class="text-muted m-0">Nhận thông tin cập nhật qua Email về cửa hàng mới nhất và các ưu đãi đặc biệt.</p>
                </div>
                <div class="col-md-6">
                    <div class="input-group">
                        <input type="email" class="form-control py-4" placeholder="Địa chỉ email của bạn" aria-label="Email Address">
                        <div class="input-group-append">
                            <button class="btn btn-warning text-white font-weight-bold px-4" type="button">Đăng ký</button>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Footer -->
    <jsp:include page="/WEB-INF/views/frontend/layout/footer.jsp"></jsp:include>
    <!-- Js -->
    <jsp:include page="/WEB-INF/views/frontend/layout/js.jsp"></jsp:include>
    
    <script type="text/javascript">
    // Hàm xử lý chọn Phương thức thanh toán trực quan
    function selectPayment(optionId) {
        // Loại bỏ class active ở các phương thức cũ
        $('.payment-option').removeClass('active');
        // Check vào radio button tương ứng
        $('#' + optionId).prop('checked', true);
        // Thêm class active cho container được chọn
        $('#' + optionId).closest('.payment-option').addClass('active');
        // Ẩn cảnh báo lỗi thanh toán nếu có
        $('#payment-feedback').hide();
    }

    // Biểu thức Regex kiểm tra định dạng
    function isValidEmail(email) {
        var pattern = /^[a-zA-Z0-9._-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,6}$/;
        return pattern.test(email);
    }

    // SỬA LỖI: Regex kiểm tra số điện thoại chuẩn Việt Nam (Bao gồm đầu 03, 05, 07, 08, 09 và 8 chữ số từ 0-9 bất kì)
    function isValidPhone(phone) {
        var pattern = /^0[35789]\d{8}$/;
        return pattern.test(phone);
    }

    // Xóa trạng thái lỗi ngay khi người dùng bắt đầu chỉnh sửa nhập liệu
    $(document).ready(function() {
        $('#txtName, #txtAddress').on('input', function() {
            if ($(this).val().trim() !== "") {
                $(this).removeClass('is-invalid');
            }
        });

        $('#txtMobile').on('input', function() {
            let val = $(this).val().trim();
            if (val !== "" && isValidPhone(val)) {
                $(this).removeClass('is-invalid');
            }
        });

        $('#txtEmail').on('input', function() {
            let val = $(this).val().trim();
            if (val === "" || isValidEmail(val)) {
                $(this).removeClass('is-invalid');
            }
        });
    });

    function _placeOrder(event) {
        event.preventDefault();
        
        let isValid = true;

        // 1. Lấy dữ liệu từ các input
        let name = $("#txtName").val().trim();
        let mobile = $("#txtMobile").val().trim();
        let address = $("#txtAddress").val().trim();
        let email = $("#txtEmail").val().trim();
        let note = $("#txtNote").val().trim();

        // 2. Validate Tên người nhận
        if (name === "") {
            $("#txtName").addClass("is-invalid");
            isValid = false;
        } else {
            $("#txtName").removeClass("is-invalid");
        }

        // 3. Validate Số điện thoại với bộ lọc chuẩn vừa sửa
        if (mobile === "") {
            $("#txtMobile").addClass("is-invalid");
            $("#phone-feedback").text("Vui lòng nhập số điện thoại liên hệ.");
            isValid = false;
        } else if (!isValidPhone(mobile)) {
            $("#txtMobile").addClass("is-invalid");
            $("#phone-feedback").text("Số điện thoại không hợp lệ (Bao gồm 10 chữ số, ví dụ: 0987654321).");
            isValid = false;
        } else {
            $("#txtMobile").removeClass("is-invalid");
        }

        // 4. Validate Email (chỉ kiểm tra nếu có nhập)
        if (email !== "" && !isValidEmail(email)) {
            $("#txtEmail").addClass("is-invalid");
            isValid = false;
        } else {
            $("#txtEmail").removeClass("is-invalid");
        }

        // 5. Validate Địa chỉ
        if (address === "") {
            $("#txtAddress").addClass("is-invalid");
            isValid = false;
        } else {
            $("#txtAddress").removeClass("is-invalid");
        }

        // 6. Validate Phương thức thanh toán
        var paymentMethod = $('input[name="paymentMethod"]:checked').val();
        if (paymentMethod === undefined) {
            $('#payment-feedback').show();
            isValid = false;
        } else {
            $('#payment-feedback').hide();
        }

        // Dừng xử lý nếu dữ liệu chưa hợp lệ
        if (!isValid) {
            $('.toast-body-error').html('Vui lòng hoàn thiện đúng thông tin bắt buộc.');
            $('.toast-error').toast('show');
            return;
        }
        
        // Chuẩn bị dữ liệu JSON gửi lên Backend
        var data = {
            txtName: name,
            txtEmail: email,
            txtMobile: mobile,
            txtAddress: address,
            txtNote: note,
        };

        // 7. Khóa nút Submit chống Double Click (Trùng đơn)
        var $btnSubmit = $(".btn-checkout-submit");
        var originalBtnHtml = $btnSubmit.html();
        $btnSubmit.prop('disabled', true).html('<i class="fa-solid fa-circle-notch fa-spin mr-2"></i> Đang xử lý...');

        // Hàm khôi phục lại nút khi có lỗi
        function unlockSubmitButton() {
            $btnSubmit.prop('disabled', false).html(originalBtnHtml);
        }

        // 8. Thực hiện gọi API đặt hàng
        if (paymentMethod == 0) {
            // Thanh toán COD
            $.ajax({
                url: "/place-order",
                type: "POST",
                contentType: "application/json",
                data: JSON.stringify(data),
                dataType: "json",
                success: function (jsonResult) {
                    if (jsonResult.isCheck) {
                        // Cập nhật lại thông tin hiển thị trên modal thành công
                        $("#lblBillName").text(name);
                        $("#lblBillMobile").text(mobile);
                        $("#lblBillAddress").text(address);
                        $('#orderDateTime').text("Thời gian đặt hàng: " + jsonResult.orderDateTime);
                        
                        // Cập nhật động đường dẫn xuất PDF với mã đơn hàng cụ thể
                        if (jsonResult.orderId) {
                            $("#btn-pdf-export").attr("href", "${classpath}/openpdf/export?orderId=" + jsonResult.orderId);
                        }

                        // Hiển thị modal thành công
                        $("#statusSuccessModal").modal("show");
                    } else {
                        $('.toast-body-error').html(jsonResult.message || 'Đặt hàng thất bại. Vui lòng thử lại.');
                        $('.toast-error').toast('show');
                        unlockSubmitButton();
                    }
                },
                error: function (jqXhr, textStatus, errorMessage) {
                    $('.toast-body-error').html('Lỗi kết nối máy chủ: ' + errorMessage);
                    $('.toast-error').toast('show');
                    unlockSubmitButton();
                }
            });
        } else if (paymentMethod == 1) {
            // Thanh toán qua cổng VNPay
            $.ajax({
                url: "/payment",
                type: "POST",
                contentType: "application/json",
                data: JSON.stringify(data),
                dataType: "json",
                success: function (jsonResult) {
                    if (jsonResult.isCheck && jsonResult.Url) {
                        // Chuyển hướng người dùng sang trang thanh toán VNPay
                        window.location.href = jsonResult.Url;
                    } else {
                        $('.toast-body-error').html(jsonResult.message || 'Không thể tạo liên kết VNPay. Vui lòng thử lại.');
                        $('.toast-error').toast('show');
                        unlockSubmitButton();
                    }
                },
                error: function (jqXhr, textStatus, errorMessage) {
                    $('.toast-body-error').html('Lỗi kết nối máy chủ: ' + errorMessage);
                    $('.toast-error').toast('show');
                    unlockSubmitButton();
                }
            });
        }
    }
    </script>
</body>
</html>