<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<style>
    /* CSS NÂNG CẤP GIAO DIỆN CHÂN TRANG PETSHOP */
    footer {
        background-color: #f9fafb;
        border-top: 1px solid #e9ecef;
        padding-top: 50px !important;
        padding-bottom: 40px !important;
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    }
    
    .logo-footer {
        display: inline-flex;
        align-items: center;
        text-decoration: none !important;
        margin-bottom: 20px;
    }
    .logo-icon-pet-footer {
        font-size: 26px;
        color: #f7a000;
        margin-right: 8px;
    }
    .logo-text-pet-footer {
        font-size: 22px;
        font-weight: 850;
        color: #222;
        letter-spacing: 0.5px;
    }
    .logo-highlight-pet-footer {
        color: #f7a000;
    }
    
    footer h4 {
        font-size: 16px;
        font-weight: 700;
        color: #212529;
        margin-bottom: 20px;
    }
    footer p {
        font-size: 13.5px;
        color: #6c757d;
        line-height: 1.6;
        margin-bottom: 12px;
    }
    footer p strong {
        color: #495057;
    }
    
    .colu {
        display: flex;
        flex-direction: column;
    }
    .colu a {
        font-size: 13.5px;
        color: #6c757d !important;
        text-decoration: none !important;
        margin-bottom: 12px;
        transition: all 0.2s ease;
        width: fit-content;
    }
    .colu a:hover {
        color: #f7a000 !important;
        transform: translateX(4px);
    }
    
    .follow {
        margin-top: 20px;
    }
    .follow h4 {
        margin-bottom: 12px;
    }
    .follow .icon a {
        display: inline-flex;
        align-items: center;
        justify-content: center;
        width: 32px;
        height: 32px;
        background-color: #e9ecef;
        color: #495057 !important;
        border-radius: 50%;
        margin-right: 8px;
        transition: all 0.2s ease;
        text-decoration: none !important;
        font-size: 14px;
    }
    .follow .icon a:hover {
        background-color: #f7a000;
        color: #fff !important;
        transform: translateY(-2px);
    }
    
    .install img {
        border-radius: 6px;
        border: 1px solid #dee2e6;
        margin-bottom: 10px;
        transition: transform 0.2s ease;
        max-width: 100%;
    }
    .install img:hover {
        transform: translateY(-2px);
    }
    
    /* Nút cuộn lên đầu trang */
    #scrollTop {
        position: fixed;
        bottom: 85px; 
        right: 25px;
        width: 42px;
        height: 42px;
        background-color: #fff;
        border: 1px solid #dee2e6;
        border-radius: 50%;
        display: inline-flex;
        align-items: center;
        justify-content: center;
        box-shadow: 0 4px 12px rgba(0,0,0,0.1);
        cursor: pointer;
        transition: all 0.2s ease;
        z-index: 999;
    }
    #scrollTop:hover {
        background-color: #f7a000;
        border-color: #f7a000;
    }
    #scrollTop:hover i {
        color: #fff !important;
    }

    /* ========================================================== */
    /* CẤU HÌNH AI CHATBOT VÀ TRỰC QUAN GIAO DIỆN (MỚI) */
    /* ========================================================== */
    
    /* Đồng bộ màu sắc thương hiệu PetShop cho Dialogflow Widget */
    df-messenger {
        --df-messenger-brand-color: #f7a000;
        --df-messenger-font-color: #333;
        --df-messenger-chat-background-color: #fafafa;
        --df-messenger-user-message-background-color: #ffe6cc;
        --df-messenger-adjacent-user-message-background-color: #ffe6cc;
        --df-messenger-button-titlebar-color: #f7a000;
        --df-messenger-button-titlebar-font-color: #fff;
        --df-messenger-send-icon: #f7a000;
        z-index: 9999;
    }

    /* Bong bóng thoại gợi ý phía trên chatbot */
    .chat-bubble-hint {
        position: fixed;
        bottom: 155px; /* Nằm ngay trên nút chat mặc định */
        right: 25px;
        background-color: #fff;
        color: #333;
        padding: 10px 14px;
        border-radius: 12px;
        box-shadow: 0 4px 15px rgba(0,0,0,0.15);
        font-size: 13px;
        font-weight: 600;
        z-index: 9998;
        display: flex;
        align-items: center;
        border: 2px solid #f7a000;
        animation: chatBubbleBounce 2.5s infinite;
        cursor: pointer;
    }
    .chat-bubble-hint::after {
        content: '';
        position: absolute;
        bottom: -8px;
        right: 20px;
        border-width: 8px 8px 0;
        border-style: solid;
        border-color: #fff transparent;
        display: block;
        width: 0;
    }
    .chat-bubble-hint::before {
        content: '';
        position: absolute;
        bottom: -11px;
        right: 19px;
        border-width: 9px 9px 0;
        border-style: solid;
        border-color: #f7a000 transparent;
        display: block;
        width: 0;
        z-index: -1;
    }
    .chat-bubble-hint button {
        background: none;
        border: none;
        color: #999;
        font-size: 14px;
        margin-left: 8px;
        cursor: pointer;
        padding: 0;
        line-height: 1;
    }
    .chat-bubble-hint button:hover {
        color: #333;
    }

    @keyframes chatBubbleBounce {
        0%, 20%, 50%, 80%, 100% { transform: translateY(0); }
        40% { transform: translateY(-8px); }
        60% { transform: translateY(-4px); }
    }

    /* Gợi ý hỏi nhanh tích hợp tại Footer */
    .quick-ask-container {
        margin-top: 15px;
    }
    .quick-ask-badge {
        display: inline-block;
        background-color: #fff0d6;
        color: #d47a00 !important;
        padding: 5px 10px;
        border-radius: 15px;
        font-size: 12px;
        font-weight: 600;
        margin-right: 5px;
        margin-bottom: 8px;
        border: 1px solid #ffe1b5;
        cursor: pointer;
        transition: all 0.2s ease;
    }
    .quick-ask-badge:hover {
        background-color: #f7a000;
        color: #fff !important;
        transform: translateY(-2px);
    }
</style>

<footer class="section-p1">
    <div class="container">
        <div class="row">
            <!-- Cột 1: Thông tin liên hệ -->
            <div class="col-md-4 col-lg-3">
                <a href="${classpath}/index" class="logo-footer">
                    <i class="fa-solid fa-paw logo-icon-pet-footer"></i>
                    <span class="logo-text-pet-footer">Pet<span class="logo-highlight-pet-footer">Shop</span></span>
                </a>
                
                <h4>Liên hệ</h4>
                <p>
                    <strong>Địa chỉ: </strong> 478 Đội Cấn, Ngọc Hà, Ba Đình, Hà Nội
                </p>
                <p>
                    <strong>Số điện thoại: </strong> 0397 18 2002 / (+84) 999 678 678
                </p>
                <p>
                    <strong>Giờ mở cửa: </strong> 08:30 - 21:00, Thứ 2 - Chủ Nhật
                </p>
                <div class="follow">
                    <h4>Theo dõi chúng tôi</h4>
                    <div class="icon">
                        <a href="https://www.facebook.com/tvming" target="_blank">
                            <i class="fab fa-facebook-f"></i>
                        </a> 
                        <a href="#"><i class="fab fa-twitter"></i></a> 
                        <a href="#"><i class="fab fa-instagram"></i></a> 
                        <a href="#"><i class="fab fa-pinterest-p"></i></a>
                        <a href="#"><i class="fab fa-youtube"></i></a>
                    </div>
                </div>
            </div>
            
            <!-- Cột 2: Đường dẫn Về chúng tôi -->
            <div class="col-6 col-md-4 col-lg-3 matop20">
                <div class="colu">
                    <h4>Về chúng tôi</h4>
                    <a href="${classpath}/about">Về chúng tôi</a> 
                    <a href="#">Thông tin giao hàng</a> 
                    <a href="#">Chính sách bảo mật</a> 
                    <a href="#">Điều khoản và điều kiện</a>
                    <a href="${classpath}/contact">Liên hệ chúng tôi</a>
                </div>
            </div>
            
            <!-- Cột 3: Quản lý tài khoản -->
            <div class="col-6 col-md-4 col-lg-3 matop20">
                <div class="colu">
                    <h4>Tài khoản của bạn</h4>
                    <a href="${classpath}/login">Đăng nhập</a> 
                    <a href="${classpath}/cart-view">Xem giỏ hàng</a> 
                    <a href="${classpath}/favorite">Sản phẩm yêu thích</a> 
                    <a href="${classpath}/manageorders">Theo dõi đơn hàng</a> 
                    <a href="${classpath}/contact">Trợ giúp</a>
                </div>
            </div>
            
            <!-- Cột 4: Trợ lý AI & Cài đặt ứng dụng -->
            <div class="col-md-12 col-lg-3 install">
                <h4>Trợ lý tư vấn AI 🐾</h4>
                <p>Trải nghiệm dịch vụ hỏi đáp nhanh của chúng tôi:</p>
                <div class="quick-ask-container">
                    <span class="quick-ask-badge" onclick="askAI('Cách chăm sóc mèo con?')">🐱 Chăm sóc mèo con</span>
                    <span class="quick-ask-badge" onclick="askAI('Shop có những loại thức ăn nào cho chó?')">🐶 Thức ăn cho cún</span>
                    <span class="quick-ask-badge" onclick="askAI('Chính sách giao hàng của shop thế nào?')">🚚 Phí vận chuyển</span>
                </div>
                
                <h4 class="mt-4">Cài đặt ứng dụng</h4>
                <div class="row">
                    <div class="col-6 col-lg-6 mb-2">
                        <img src="${classpath}/frontend/img/pay/app.jpg" alt="App Store">
                    </div>
                    <div class="col-6 col-lg-6 mb-2">
                        <img src="${classpath}/frontend/img/pay/play.jpg" alt="Google Play">
                    </div>
                </div>
            </div>
        </div>
    </div>
</footer>

<!-- Bong bóng thoại gợi ý chủ động -->
<div id="chat-bubble-hint" class="chat-bubble-hint" onclick="openChat()">
    <span>⚡ Chat với trợ lý PetAI 🐾</span>
    <button onclick="closeHint(event)">&times;</button>
</div>

<!-- Chatbot AI (Dialogflow gốc với các tùy chỉnh nhận diện) -->
<script src="https://www.gstatic.com/dialogflow-console/fast/messenger/bootstrap.js?v=1"></script>
<!-- Ghi chú: Đã thay đổi icon thành chú cún dễ thương -->
<df-messenger
  intent="WELCOME"
  chat-title="Trợ Lý Thú Cưng PetAI"
  agent-id="9b5761e4-392a-41b3-af41-8d344b4151d5"
  language-code="vi"
  chat-icon="https://cdn-icons-png.flaticon.com/512/194/194279.png"
></df-messenger>

<!-- Nút cuộn lên đầu trang -->
<a id="scrollTop">
    <i class="fa-solid fa-chevron-up" style="color: #6c757d;"></i>
</a>

<!-- JavaScript điều khiển sự kiện cho Chatbot -->
<script>
    // Hàm mở chatbot và gửi câu hỏi tự động
    function askAI(question) {
        const dfMessenger = document.querySelector('df-messenger');
        if (dfMessenger) {
            // Mở khung chat nếu đang đóng
            if (!dfMessenger.expand) {
                dfMessenger.setAttribute('expand', 'true');
            }
            // Gửi truy vấn trực tiếp đến Dialogflow Agent
            dfMessenger.sendRequest([{type: 'text', text: question}]);
            
            // Ẩn bóng thoại gợi ý sau khi người dùng đã click tương tác
            hideHint();
        }
    }

    // Hàm mở khung chat khi nhấn trực tiếp vào bóng thoại
    function openChat() {
        const dfMessenger = document.querySelector('df-messenger');
        if (dfMessenger) {
            dfMessenger.setAttribute('expand', 'true');
            hideHint();
        }
    }

    // Hàm đóng bóng thoại khi bấm nút 'x'
    function closeHint(event) {
        event.stopPropagation(); // Ngăn chặn kích hoạt hàm openChat() khi nhấn nút đóng
        hideHint();
    }

    function hideHint() {
        const hint = document.getElementById('chat-bubble-hint');
        if (hint) {
            hint.style.display = 'none';
        }
    }

    // Tự động ẩn bóng thoại sau 15 giây để không làm phiền trải nghiệm người dùng
    setTimeout(() => {
        hideHint();
    }, 15000);
</script>