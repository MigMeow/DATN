<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@ taglib prefix="sf" uri="http://www.springframework.org/tags/form"%>

<!DOCTYPE html>
<html lang="vi">

<head>
    <meta charset="utf-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no">
    <title>Thêm tin tức mới | <c:out value="${title}" default="Petshop Admin" /></title>

    <link rel="preconnect" href="https://fonts.gstatic.com">
    <link rel="shortcut icon" href="${classpath}/backend/img/icons/icon-48x48.png" />
    <link rel="canonical" href="https://demo-basic.adminkit.io/pages-blank.html" />

    <!-- Variables & Layout CSS -->
    <jsp:include page="/WEB-INF/views/common/variables.jsp"></jsp:include>
    <jsp:include page="/WEB-INF/views/backend/layout/css.jsp"></jsp:include>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600&display=swap" rel="stylesheet">

    <!-- TinyMCE CDN -->
    <script src="https://cdn.tiny.cloud/1/88ep7y8fyla5766jwnlteaiax66wxn7khb3yljln9yiftcec/tinymce/7/tinymce.min.js"></script>

    <!-- CSS Tối Ưu Hóa Giao Diện CMS -->
    <style>
        .form-label-custom {
            font-weight: 600;
            color: #495057;
            font-size: 0.875rem;
            margin-bottom: 6px;
        }
        /* Custom vùng chọn và xem trước hình ảnh đại diện */
        .avatar-upload-zone {
            border: 2px dashed #dee2e6;
            border-radius: 8px;
            padding: 20px;
            text-align: center;
            cursor: pointer;
            background: #f8f9fa;
            transition: all 0.2s ease;
            position: relative;
        }
        .avatar-upload-zone:hover {
            background: #f1f3f5;
            border-color: #ff8e2b;
        }
        .avatar-preview {
            max-width: 100%;
            max-height: 220px;
            border-radius: 6px;
            object-fit: cover;
            display: none;
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.05);
            margin: 0 auto;
        }
        .upload-icon {
            font-size: 30px;
            color: #adb5bd;
            margin-bottom: 8px;
        }
        /* Styling Sidebar Card */
        .sidebar-widget {
            border: 1px solid #e9ecef;
            border-radius: 10px;
            background: #fff;
            box-shadow: 0 2px 8px rgba(0,0,0,0.02);
            margin-bottom: 20px;
        }
        .sidebar-widget .card-header {
            font-weight: 700;
            font-size: 14px;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            border-bottom: 1px solid #f1f3f5;
            padding: 15px 20px;
            color: #333;
            background-color: #fdf8f4;
            border-radius: 10px 10px 0 0;
        }
        .sidebar-widget .card-body {
            padding: 20px;
        }
    </style>
</head>

<body>
    <div class="wrapper">
        <!-- Sidebar -->
        <jsp:include page="/WEB-INF/views/backend/layout/sidebar.jsp"></jsp:include>

		<div class="main">
			<jsp:include page="/WEB-INF/views/backend/layout/navbar.jsp"></jsp:include>

			<main class="content">
				<div class="container-fluid p-0">

					<!-- Tiêu đề và nút quay lại đồng bộ -->
					<div class="d-flex justify-content-between align-items-center mb-4">
                        <h1 class="h3 mb-0">📰 Thêm bài viết <strong>Cẩm nang mới</strong></h1>
                        <a href="${classpath}/admin/news/list" class="btn btn-outline-secondary">
                            <i class="align-middle" data-feather="arrow-left"></i> Trở về danh sách
                        </a>
                    </div>

                    <div class="container-fluid p-0">
                        <!-- Form bọc ngoài cấu trúc lưới -->
                        <sf:form class="form" action="${classpath}/admin/news/add-save" method="post" modelAttribute="news" enctype="multipart/form-data">
                            <div class="row">
                                
                                <!-- CỘT TRÁI (CHIẾM 8 PHẦN): NỘI DUNG CHÍNH BÀI VIẾT -->
                                <div class="col-lg-8">
                                    <div class="card shadow-none border mb-4" style="border-radius: 10px;">
                                        <div class="card-body p-4">
                                            
                                            <!-- Tiêu đề bài viết (Design nổi bật dạng Headline) -->
                                            <div class="form-group mb-4">
                                                <label for="title" class="form-label form-label-custom">Tiêu đề bài viết</label>
                                                <sf:input path="title" type="text" class="form-control form-control-lg"
                                                          id="title" placeholder="Nhập tiêu đề tin tức nổi bật..." 
                                                          style="font-size: 1.15rem; font-weight: 600; border-radius: 8px;"></sf:input>
                                            </div>

                                            <!-- Sơ lược tóm tắt -->
                                            <div class="form-group mb-4">
                                                <label for="summary" class="form-label form-label-custom">Sơ lược ngắn (Tóm tắt bài viết)</label>
                                                <sf:textarea path="summary" class="form-control" id="summary" rows="3"
                                                             placeholder="Mô tả tóm tắt nội dung chính sẽ hiển thị ở danh sách bài viết..." 
                                                             style="border-radius: 8px; resize: none;"></sf:textarea>
                                            </div>

                                            <!-- Trình soạn thảo văn bản TinyMCE -->
                                            <div class="form-group mb-0">
                                                <label for="content" class="form-label form-label-custom">Nội dung chi tiết bài viết</label>
                                                <sf:textarea path="content" id="content" class="form-control" rows="18"></sf:textarea>
                                            </div>
                                            
                                        </div>
                                    </div>
                                </div>

                                <!-- CỘT PHẢI (CHIẾM 4 PHẦN): THANH QUẢN LÝ THUỘC TÍNH (SIDEBAR WIDGETS) -->
                                <div class="col-lg-4">
                                    
                                    <!-- Widget 1: Hành động xuất bản -->
                                    <div class="card sidebar-widget">
                                        <div class="card-header">Xuất bản & Trạng thái</div>
                                        <div class="card-body">
                                            <div class="form-group mb-3">
                                                <label for="status" class="form-label form-label-custom">Trạng thái hiển thị</label>
                                                <sf:select path="status" class="form-select" id="status" style="border-radius: 6px;">
                                                    <option value="ACTIVE" <c:if test="${news.status == 'ACTIVE'}">selected</c:if>>Kích hoạt (Hiển thị ngay)</option>
                                                    <option value="INACTIVE" <c:if test="${news.status == 'INACTIVE'}">selected</c:if>>Lưu tạm (Ẩn khỏi Client)</option>
                                                </sf:select>
                                            </div>
                                            
                                            <!-- Cụm nút bấm xuất bản -->
                                            <div class="d-grid gap-2 pt-2">
                                                <button type="submit" class="btn btn-primary btn-lg shadow-sm" style="border-radius: 6px; font-weight: 600; background-color: #ff8e2b; border-color: #ff8e2b;">
                                                    <i class="align-middle me-1" data-feather="check-circle"></i> Đăng bài viết
                                                </button>
                                            </div>
                                        </div>
                                    </div>

                                    <!-- Widget 2: Ảnh đại diện (Hình ảnh đại diện bài viết với Trình xem trước) -->
                                    <div class="card sidebar-widget">
                                        <div class="card-header">Ảnh đại diện bài viết</div>
                                        <div class="card-body">
                                            <div class="form-group mb-0 text-center">
                                                <!-- Vùng bấm tải ảnh / Xem trước ảnh trực quan -->
                                                <div class="avatar-upload-zone" id="uploadZone" onclick="document.getElementById('avatarFile').click()">
                                                    <img id="avatarPreview" src="#" alt="Xem trước ảnh" class="avatar-preview" />
                                                    <div id="uploadInstruction">
                                                        <div class="upload-icon">
                                                            <i class="align-middle" data-feather="image" style="width: 32px; height: 32px;"></i>
                                                        </div>
                                                        <span class="text-muted small d-block">Bấm vào đây để chọn ảnh đại diện</span>
                                                        <span class="text-muted small" style="font-size: 11px;">(Định dạng: JPG, PNG, WEBP)</span>
                                                    </div>
                                                </div>
                                                
                                                <!-- Thẻ input file gốc được ẩn đi -->
                                                <input id="avatarFile" name="avatarFile" type="file" class="d-none" accept="image/*" />
                                            </div>
                                        </div>
                                    </div>

                                    <!-- Widget 3: Thông tin Audit & Quyền tác giả -->
                                    <div class="card sidebar-widget">
                                        <div class="card-header">Thông tin tác giả & Thời gian</div>
                                        <div class="card-body">
                                            
                                            <!-- Người tạo & Người cập nhật -->
                                            <div class="row g-2 mb-3">
                                                <div class="col-6">
                                                    <label for="createBy" class="form-label form-label-custom">Người tạo</label>
                                                    <sf:select path="userCreateNews.id" class="form-select form-select-sm" id="createBy" style="border-radius: 6px;">
                                                        <sf:options items="${users}" itemValue="id" itemLabel="username"></sf:options>
                                                    </sf:select>
                                                </div>
                                                <div class="col-6">
                                                    <label for="updateBy" class="form-label form-label-custom">Người sửa</label>
                                                    <sf:select path="userUpdateNews.id" class="form-select form-select-sm" id="updateBy" style="border-radius: 6px;">
                                                        <sf:options items="${users}" itemValue="id" itemLabel="username"></sf:options>
                                                    </sf:select>
                                                </div>
                                            </div>

                                            <!-- Ngày tạo & Ngày sửa -->
                                            <div class="row g-2">
                                                <div class="col-6">
                                                    <label for="createDate" class="form-label form-label-custom">Ngày tạo</label>
                                                    <sf:input path="createDate" class="form-control form-control-sm" type="date" id="createDate" style="border-radius: 6px;"></sf:input>
                                                </div>
                                                <div class="col-6">
                                                    <label for="updateDate" class="form-label form-label-custom">Ngày sửa</label>
                                                    <sf:input path="updateDate" class="form-control form-control-sm" type="date" id="updateDate" style="border-radius: 6px;"></sf:input>
                                                </div>
                                            </div>

                                        </div>
                                    </div>

                                </div>
                            </div>
                        </sf:form>
                    </div>
				</div>
			</main>

			<!-- Footer -->
			<jsp:include page="/WEB-INF/views/backend/layout/footer.jsp"></jsp:include>
		</div>
	</div>

	<jsp:include page="/WEB-INF/views/backend/layout/js.jsp"></jsp:include>

	<!-- Script Khởi Tạo TinyMCE và Image Preview -->
	<script>
        // Khởi tạo TinyMCE cho TextArea
		tinymce.init({
			selector : '#content',
			plugins : 'anchor autolink charmap codesample emoticons image link lists media searchreplace table visualblocks wordcount linkchecker',
			toolbar : 'undo redo | blocks fontfamily fontsize | bold italic underline strikethrough | link image media table | align lineheight | numlist bullist indent outdent | emoticons charmap | removeformat',
			height: 480,
            border_radius: '8px'
		});

        // Xử lý sự kiện xem trước ảnh đại diện (Image Preview) bằng JS
        document.getElementById('avatarFile').addEventListener('change', function(event) {
            const file = event.target.files[0];
            if (file) {
                const reader = new FileReader();
                reader.onload = function(e) {
                    const preview = document.getElementById('avatarPreview');
                    const instruction = document.getElementById('uploadInstruction');
                    
                    preview.src = e.target.result;
                    preview.style.display = 'block'; // Hiển thị thẻ img
                    instruction.style.display = 'none'; // Ẩn chữ hướng dẫn tải
                }
                reader.readAsDataURL(file);
            }
        });
	</script>
</body>

</html>