<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>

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
        /* Tối ưu hóa con trỏ cho icon ẩn/hiện mật khẩu */
        .eye-password {
            cursor: pointer;
        }
        /* Thay thế inline style cho nút submit (nếu muốn) */
        .btn-login {
            font-size: 20px;
        }
    </style>
</head>
<body>
    <!-- Header -->
    <jsp:include page="/WEB-INF/views/frontend/layout/header.jsp"></jsp:include>

    <main class="bg-light">
        <div class="section-p1">
            <div class="container">
                <div class="row justify-content-center">
                    <div class="col-12 col-lg-10 col-xl-8 contents">
                        <div class="wrap d-md-flex">
                            <!-- Phần chào mừng bên phải -->
                            <div class="text-wrap p-4 p-lg-5 text-center d-flex align-items-center order-md-last">
                                <div class="text w-100">
                                    <h2>Chào mừng bạn đến với Petshop</h2>
                                    <p>Bạn chưa có tài khoản cho thú cưng của mình?</p>
                                    <a href="${classpath}/signup" class="btn btn-white btn-outline-white">
                                        Đăng ký ngay <i class="fa-solid fa-arrow-right"></i>
                                    </a>
                                </div>
                            </div>
                            
                            <!-- Form đăng nhập bên trái -->
                            <div class="form-block p-lg-5">
                                <div class="mb-4 text-center text-uppercase">
                                    <h3>Đăng nhập</h3>
                                </div>
                                <form action="${classpath}/login_processing_url" method="POST" id="login-form">
                                    <c:if test="${not empty param.login_error}">
                                        <div class="alert alert-danger" role="alert">
                                            Đăng nhập không thành công, vui lòng kiểm tra lại tài khoản hoặc mật khẩu!
                                        </div>
                                    </c:if>

                                    <!-- Username -->
                                    <div class="form-group first mb-3">
                                        <label for="username">Tên tài khoản</label> 
                                        <input type="text" class="form-control" id="username" name="username" placeholder="Nhập tên tài khoản"> 
                                        <img src="${classpath}/frontend/img/icon/user.png" class="form-icon" alt="User Icon"> 
                                        <span class="form-message text-danger"></span>
                                    </div>

                                    <!-- Password -->
                                    <div class="form-group last mb-3 position-relative">
                                        <label for="password">Mật khẩu</label> 
                                        <input type="password" class="form-control" id="password" name="password" placeholder="Nhập mật khẩu"> 
                                        <img src="${classpath}/frontend/img/icon/hide.png" id="eye-toggle" class="eye-password" alt="Toggle Password"> 
                                        <span class="form-message text-danger"></span>
                                    </div>

                                    <!-- Check box remember-me -->
                                    <div class="d-flex mb-3 align-items-center">
                                        <label class="control control--checkbox mb-0"> 
                                            <input type="checkbox" id="remember-me" name="remember-me" class="checkbox" checked> 
                                            <span class="caption">Ghi nhớ đăng nhập</span>
                                        </label>
                                    </div>
                                    
                                    <button type="submit" id="submit" class="btn btn-primary btn-login w-100">Đăng nhập</button>
                                </form>
                            </div>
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
</body>

<script>
    // JS ẨN/HIỆN MẬT KHẨU (Đã tối ưu hóa phạm vi biến và tên hàm)
    document.addEventListener("DOMContentLoaded", function() {
        const passwordInput = document.querySelector('#password');
        const eyeIcon = document.querySelector('#eye-toggle');

        if (eyeIcon && passwordInput) {
            eyeIcon.addEventListener('click', function() {
                if (passwordInput.type === 'password') {
                    passwordInput.type = 'text';
                    eyeIcon.src = '${classpath}/frontend/img/icon/visible.png';
                } else {
                    passwordInput.type = 'password';
                    eyeIcon.src = '${classpath}/frontend/img/icon/hide.png';
                }
            });
        }
    });
</script>

<script src="${classpath}/frontend/js/validator.js"></script>
<script>
    // Validator cấu hình
    Validator({
        form : '#login-form',
        errorSelector : '.form-message',
        rules : [ 
            Validator.isRequired('#username'),
            Validator.isRequired('#password'),
            Validator.minLength('#password', 3)
        ]
    });
</script>
</html>