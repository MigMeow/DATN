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
    <link class="eye-password" rel="icon" type="image/x-icon" href="${classpath}/frontend/img/favicon.webp">
    
    <!-- variables -->
    <jsp:include page="/WEB-INF/views/common/variables.jsp"></jsp:include>
    <!-- css -->
    <jsp:include page="/WEB-INF/views/frontend/layout/css.jsp"></jsp:include>

    <style>
        /* Tối ưu hóa con trỏ cho icon mật khẩu */
        .eye-password, .eye-retypepassword {
            cursor: pointer;
        }
        .btn-register {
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
                    <div class="col-md-12 col-lg-10 contents">
                        <div class="wrap d-md-flex">
                            <!-- Banner chào mừng bên trái -->
                            <div class="text-wrap p-4 p-lg-5 text-center d-flex align-items-center">
                                <div class="text w-100">
                                    <h2>GIA NHẬP PETSHOP</h2>
                                    <p>Đăng ký tài khoản ngay hôm nay để nhận nhiều ưu đãi đặc biệt dành cho thú cưng của bạn!</p>
                                    <a href="${classpath}/login" class="btn btn-white btn-outline-white">
                                        <i class="fa-solid fa-arrow-left"></i> Đăng nhập
                                    </a>
                                </div>
                            </div>
                            
                            <!-- Form đăng ký bên phải -->
                            <div class="form-block p-lg-5">
                                <div class="mb-4 text-center text-uppercase">
                                    <h3>Đăng ký thành viên</h3>
                                </div>
                                <form action="${classpath}/register" method="post" id="register-form">
                                    <!-- Họ và tên -->
                                    <div class="form-group first mb-3">
                                        <label for="name">Họ và tên</label> 
                                        <input type="text" class="form-control" id="name" name="name" placeholder="Nhập họ và tên của bạn" />
                                        <span class="form-message text-danger"></span>
                                    </div>
                                    
                                    <!-- Email -->
                                    <div class="form-group mb-3">
                                        <label for="email">Email</label> 
                                        <input type="email" class="form-control" id="email" name="email" placeholder="Nhập địa chỉ email" />
                                        <span class="form-message text-danger"></span>
                                    </div>
                                    
                                    <!-- Số điện thoại -->
                                    <div class="form-group mb-3">
                                        <label for="mobile">Số điện thoại</label> 
                                        <input type="text" class="form-control" id="mobile" name="mobile" placeholder="Nhập số điện thoại" />
                                        <span class="form-message text-danger"></span>
                                    </div>
                                    
                                    <!-- Địa chỉ -->
                                    <div class="form-group mb-3">
                                        <label for="address">Địa chỉ</label> 
                                        <input type="text" class="form-control" id="address" name="address" placeholder="Nhập địa chỉ của bạn" />
                                        <span class="form-message text-danger"></span>
                                    </div>
                                    
                                    <!-- Tên tài khoản -->
                                    <div class="form-group mb-3">
                                        <label for="username">Tên tài khoản</label> 
                                        <input type="text" class="form-control" id="username" name="username" placeholder="Nhập tên tài khoản mong muốn" />
                                        <span class="form-message text-danger"></span>
                                    </div>
                                    
                                    <!-- Mật khẩu -->
                                    <div class="form-group mb-3 position-relative">
                                        <label for="password">Mật khẩu</label> 
                                        <input type="password" class="form-control input" id="password" name="password" placeholder="Nhập mật khẩu" />
                                        <img src="${classpath}/frontend/img/icon/hide.png" class="eye-password" alt="Show/Hide Password"> 
                                        <span class="form-message text-danger"></span>
                                    </div>
                                    
                                    <!-- Nhập lại mật khẩu -->
                                    <div class="form-group last mb-4 position-relative">
                                        <label for="retypepassword">Nhập lại mật khẩu</label> 
                                        <input type="password" id="retypepassword" name="retypepassword" class="form-control input" placeholder="Xác nhận lại mật khẩu" /> 
                                        <img src="${classpath}/frontend/img/icon/hide.png" class="eye-retypepassword" alt="Show/Hide Retype Password"> 
                                        <span class="form-message text-danger"></span>
                                    </div>
                                    
                                    <button type="submit" class="btn btn-primary btn-register btn-lg w-100">Đăng ký</button>
                                    
                                    <span class="d-block text-center my-4 text-muted">Bạn đã có tài khoản rồi? 
                                        <a href="${classpath}/login" class="colorgreen font-weight-bold">Đăng nhập ngay</a>
                                    </span>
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
document.addEventListener("DOMContentLoaded", function() {
    // Lấy các phần tử cần thiết từ DOM bên trong phạm vi an toàn
    const passwordInput = document.querySelector('#password');
    const retypePasswordInput = document.querySelector('#retypepassword');
    const eyePassword = document.querySelector('.eye-password');
    const eyeRetypePassword = document.querySelector('.eye-retypepassword');

    // Hàm xử lý ẩn/hiện mật khẩu
    function togglePasswordVisibility(input, eyeIcon) {
        if (input && eyeIcon) {
            if (input.type === 'password') {
                input.type = 'text';
                eyeIcon.src = '${classpath}/frontend/img/icon/visible.png';
            } else {
                input.type = 'password';
                eyeIcon.src = '${classpath}/frontend/img/icon/hide.png';
            }
        }
    }

    // Đăng ký sự kiện click
    if (eyePassword && passwordInput) {
        eyePassword.addEventListener('click', () => {
            togglePasswordVisibility(passwordInput, eyePassword);
        });
    }

    if (eyeRetypePassword && retypePasswordInput) {
        eyeRetypePassword.addEventListener('click', () => {
            togglePasswordVisibility(retypePasswordInput, eyeRetypePassword);
        });
    }
});
</script>

<script src="${classpath}/frontend/js/validator.js"></script>
<script>
    // Giữ nguyên logic Validate hoạt động ổn định của hệ thống
    Validator({
        form: '#register-form',
        errorSelector: '.form-message',
        rules: [
            Validator.isRequired('#name'),
            Validator.isRequired('#email'),
            Validator.isEmail('#email'),
            Validator.isRequired('#mobile'),
            Validator.isMobile('#mobile'),
            Validator.isRequired('#address'),
            Validator.isRequired('#username'),
            Validator.isRequired('#password'),
            Validator.minLength('#password', 3),
            Validator.isRequired('#retypepassword'),
            Validator.isConfirmed('#retypepassword', function(){
                return document.querySelector('#register-form #password').value;
            }, 'Mật khẩu nhập lại không chính xác'),
        ]
    });
</script>
</html>