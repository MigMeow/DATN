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

    <!-- variables -->
    <jsp:include page="/WEB-INF/views/common/variables.jsp"></jsp:include>
    <!-- Css -->
    <jsp:include page="/WEB-INF/views/frontend/layout/css.jsp"></jsp:include>
    
    <style>
        .form-password-card {
            background: #fff;
            padding: 35px;
            border-radius: 12px;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.05);
            border: 1px solid #eee;
        }
        .form-group-custom {
            position: relative;
            margin-bottom: 20px;
        }
        .form-group-custom label {
            font-weight: 600;
            color: #495057;
            margin-bottom: 6px;
        }
        .form-group-custom .form-control {
            padding-right: 40px;
            height: 45px;
            border-radius: 8px;
            border: 1px solid #ced4da;
            transition: all 0.2s;
        }
        .form-group-custom .form-control:focus {
            border-color: #f7a000;
            box-shadow: 0 0 0 0.2rem rgba(247, 160, 0, 0.15);
        }
        /* Style cho ô Username khi ở trạng thái chỉ đọc */
        .form-control:read-only {
            background-color: #e9ecef;
            cursor: not-allowed;
            color: #6c757d;
        }
        .input-icon-btn {
            position: absolute;
            right: 12px;
            bottom: 12px;
            width: 20px;
            height: 20px;
            cursor: pointer;
            opacity: 0.6;
            transition: opacity 0.2s;
            object-fit: contain;
        }
        .input-icon-btn:hover {
            opacity: 1;
        }
        .form-message {
            font-size: 12px;
            color: #ff4d4f;
            display: block;
            margin-top: 5px;
            font-weight: 500;
        }
        .btn-submit-custom {
            background-color: #f7a000;
            border: none;
            height: 45px;
            border-radius: 25px;
            font-weight: bold;
            font-size: 16px;
            transition: all 0.2s ease;
        }
        .btn-submit-custom:hover {
            background-color: #e09100;
            transform: translateY(-1px);
        }
    </style>
</head>

<body>
    <!-- Header -->
    <jsp:include page="/WEB-INF/views/frontend/layout/header.jsp"></jsp:include>

    <main class="bg-light pb-5">
        <div class="section-p1">
            <div class="container">
                <div class="row">
                    <nav aria-label="breadcrumb" class="col-12 mb-3">
                        <ol class="breadcrumb bg-transparent p-0 m-0">
                            <li class="breadcrumb-item"><a href="${classpath}/index" class="text-decoration-none text-muted">Trang chủ</a></li>
                            <li class="breadcrumb-item active text-dark" aria-current="page">Đổi mật khẩu</li>
                        </ol>
                    </nav>
                </div>
                
                <div class="row justify-content-center pt-3">
                    <div class="col-12 col-md-8 col-lg-6 col-xl-5">
                        <div class="form-password-card">
                            <div class="mb-4 text-center">
                                <h3 class="font-weight-bold text-dark">Đổi mật khẩu</h3>
                                <p class="text-muted small m-0">Bảo mật tài khoản của bạn</p>
                            </div>
                            
                            <form action="${classpath}/change-password" method="post" id="change-password">
                                <!-- Bảo mật chống lỗi 403 bằng CSRF Token của Spring Security -->
                                <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                                
                                <c:if test="${not empty errorMessage}">
                                    <div class="alert alert-danger font-weight-bold small rounded" role="alert">${errorMessage}</div>
                                </c:if>
                                <c:if test="${not empty message}">
                                    <div class="alert alert-success font-weight-bold small rounded" role="alert">${message}</div>
                                </c:if>
                            
                                <!-- KHẮC PHỤC LỖI LOGIC: Tự động lấy tên tài khoản đăng nhập và KHÓA CHẶT bằng 'readonly' -->
                                <div class="form-group-custom">
                                    <label for="username">Tên tài khoản</label> 
                                    <input type="text" class="form-control" id="username" name="username" 
                                           value="${pageContext.request.userPrincipal.name}" readonly> 
                                    <img src="${classpath}/frontend/img/icon/user.png" class="input-icon-btn" style="cursor: not-allowed;"> 
                                    <span class="form-message"></span>
                                </div>
                                
                                <!-- Mật khẩu cũ -->
                                <div class="form-group-custom">
                                    <label for="oldpassword">Mật khẩu cũ</label> 
                                    <input type="password" class="form-control" id="oldpassword" name="oldpassword"> 
                                    <img src="${classpath}/frontend/img/icon/hide.png" class="input-icon-btn eye-oldpassword"> 
                                    <span class="form-message"></span>
                                </div>
                                
                                <!-- Mật khẩu mới -->
                                <div class="form-group-custom">
                                    <label for="newpassword">Mật khẩu mới</label> 
                                    <input type="password" class="form-control" id="newpassword" name="newpassword"> 
                                    <img src="${classpath}/frontend/img/icon/hide.png" class="input-icon-btn eye-newpassword"> 
                                    <span class="form-message"></span>
                                </div>
                                
                                <!-- Nhập lại mật khẩu mới -->
                                <div class="form-group-custom">
                                    <label for="retypenewpassword">Nhập lại mật khẩu mới</label> 
                                    <input type="password" id="retypenewpassword" name="retypenewpassword" class="form-control"> 
                                    <img src="${classpath}/frontend/img/icon/hide.png" class="input-icon-btn eye-retypenewpassword"> 
                                    <span class="form-message"></span>
                                </div>
                                
                                <button type="submit" class="col-12 btn btn-submit-custom text-white btn-block mt-4">
                                    Lưu thay đổi
                                </button>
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
    
    <!-- Script xử lý ẩn hiện mật khẩu -->
    <script type="text/javascript">
        let oldPasswordInput = document.querySelector('#oldpassword');
        let newPasswordInput = document.querySelector('#newpassword');
        let retypeNewPasswordInput = document.querySelector('#retypenewpassword');
        
        let eyeOldPassword = document.querySelector('.eye-oldpassword');
        let eyeNewPassword = document.querySelector('.eye-newpassword');
        let eyeRetypePassword = document.querySelector('.eye-retypenewpassword');
        
        function togglePasswordVisibility(input, eyeIcon) {
            if (input.type === 'password') {
                input.type = 'text';
                eyeIcon.src = '${classpath}/frontend/img/icon/visible.png';
            } else {
                input.type = 'password';
                eyeIcon.src = '${classpath}/frontend/img/icon/hide.png';
            }
        }
        
        eyeOldPassword.addEventListener('click', () => {
            togglePasswordVisibility(oldPasswordInput, eyeOldPassword);
        });
        eyeNewPassword.addEventListener('click', () => {
            togglePasswordVisibility(newPasswordInput, eyeNewPassword);
        });
        eyeRetypePassword.addEventListener('click', () => {
            togglePasswordVisibility(retypeNewPasswordInput, eyeRetypePassword);
        });
    </script>
    
    <script src="${classpath}/frontend/js/validator.js"></script>
    
    <script type="text/javascript">
        Validator({
            form : '#change-password',
            errorSelector : '.form-message',
            rules : [ 
                Validator.isRequired('#username'),
                Validator.isRequired('#oldpassword'),
                Validator.minLength('#oldpassword', 3),
                Validator.isRequired('#newpassword'),
                Validator.minLength('#newpassword', 3), 
                Validator.isRequired('#retypenewpassword'),
                Validator.minLength('#retypenewpassword', 3),     
                Validator.isConfirmed('#retypenewpassword', function() {
                    return document.querySelector('#newpassword').value;
                }, 'Mật khẩu nhập lại không chính xác')
            ]
        });
    </script>
</body>
</html>