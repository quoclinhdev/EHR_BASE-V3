<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<%
    // 1. KIỂM TRA ĐĂNG NHẬP
    if (session.getAttribute("hoTen") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    // Lấy thông tin user để hiển thị
    String fullName = (String) session.getAttribute("hoTen");
    String role = (String) session.getAttribute("vaiTro");
    String avatarChar = (fullName != null && !fullName.isEmpty()) ? fullName.substring(0, 1).toUpperCase() : "U";
%>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Vinmec HIS | Hệ thống Quản lý Bệnh viện</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">

    <style>
        :root {
            --vin-blue: #0f4c81;       /* Vinmec Blue */
            --vin-blue-dark: #093155;
            --vin-gold: #cfa05a;       /* Vinmec Gold */
            --vin-gold-light: #fdf3e3;
            --bg-body: #f3f6f9;        /* Nền xám xanh nhạt */
            --text-main: #1e293b;
            --sidebar-width: 260px;
            --header-height: 70px;
            --shadow: 0 4px 20px rgba(0,0,0,0.05);
            --transition: all 0.3s ease;
        }

        body { 
            font-family: 'Inter', sans-serif; 
            background-color: var(--bg-body); 
            color: var(--text-main); 
            overflow-x: hidden; 
        }

        /* --- 1. SIDEBAR --- */
        .sidebar {
            width: var(--sidebar-width);
            background: linear-gradient(160deg, var(--vin-blue) 0%, var(--vin-blue-dark) 100%);
            color: white;
            position: fixed; top: 0; left: 0; bottom: 0;
            z-index: 1000;
            display: flex; flex-direction: column;
            transition: var(--transition);
            box-shadow: 4px 0 10px rgba(0,0,0,0.1);
        }

        .brand-box {
            height: var(--header-height);
            display: flex; align-items: center; padding: 0 24px;
            font-size: 20px; font-weight: 700; letter-spacing: 0.5px;
            border-bottom: 1px solid rgba(255,255,255,0.1);
            background: rgba(0,0,0,0.1);
        }
        .brand-box span { color: var(--vin-gold); margin-left: 5px; }

        .nav-list { flex: 1; padding: 20px 15px; overflow-y: auto; }
        .nav-header { 
            font-size: 11px; text-transform: uppercase; color: rgba(255,255,255,0.5); 
            font-weight: 700; margin: 15px 0 5px 10px; 
        }

        .nav-link {
            display: flex; align-items: center; padding: 12px 15px;
            color: rgba(255,255,255,0.8) !important; text-decoration: none;
            border-radius: 8px; margin-bottom: 5px; font-size: 14px; font-weight: 500;
            transition: var(--transition);
        }
        .nav-link i { width: 25px; font-size: 16px; margin-right: 10px; text-align: center; }
        
        .nav-link:hover, .nav-link.active {
            background: rgba(255,255,255,0.15);
            color: white !important;
            transform: translateX(5px);
        }
        .nav-link.active { border-left: 3px solid var(--vin-gold); border-radius: 4px 8px 8px 4px; }

        /* --- 2. MAIN CONTENT WRAPPER --- */
        .main-wrapper {
            margin-left: var(--sidebar-width);
            transition: var(--transition);
            min-height: 100vh;
            display: flex; flex-direction: column;
        }

        /* --- 3. TOP HEADER --- */
        .top-header {
            height: var(--header-height);
            background: white;
            display: flex; justify-content: space-between; align-items: center;
            padding: 0 30px;
            box-shadow: var(--shadow);
            position: sticky; top: 0; z-index: 900;
        }

        .toggle-btn { display: none; font-size: 22px; color: var(--vin-blue); cursor: pointer; }

        .user-profile { display: flex; align-items: center; gap: 15px; }
        .user-info { text-align: right; line-height: 1.2; }
        .u-name { font-weight: 600; color: var(--vin-blue); font-size: 14px; }
        .u-role { font-size: 11px; color: #64748b; text-transform: uppercase; letter-spacing: 0.5px; }
        
        .u-avatar {
            width: 40px; height: 40px;
            background: linear-gradient(135deg, var(--vin-gold), #e0b46a);
            color: white; border-radius: 50%;
            display: flex; align-items: center; justify-content: center;
            font-weight: 700; font-size: 18px;
            box-shadow: 0 2px 5px rgba(207, 160, 90, 0.4);
        }

        /* --- 4. CONTENT BODY --- */
        .content-body { padding: 30px; flex: 1; }

        /* Style cho Card/Form (Dùng chung cho các trang con) */
        .card-vin {
            background: white; border: none; border-radius: 12px;
            box-shadow: var(--shadow); margin-bottom: 24px;
            overflow: hidden;
        }
        .card-vin-header {
            background: white; padding: 20px 24px;
            border-bottom: 1px solid #f1f5f9;
            display: flex; justify-content: space-between; align-items: center;
        }
        .card-vin-title { font-size: 18px; font-weight: 700; color: var(--vin-blue); margin: 0; }
        .card-vin-body { padding: 24px; }

        /* Button Style */
        .btn-vin-primary {
            background-color: var(--vin-blue); border-color: var(--vin-blue); color: white;
            padding: 8px 20px; font-weight: 500; border-radius: 6px;
        }
        .btn-vin-primary:hover { background-color: var(--vin-blue-dark); color: white; }

        /* Alert Style */
        .alert { border: none; border-radius: 8px; box-shadow: 0 2px 5px rgba(0,0,0,0.05); font-size: 14px; }
        .alert-success { background-color: #f0fdf4; color: #15803d; border-left: 4px solid #15803d; }
        .alert-danger { background-color: #fef2f2; color: #b91c1c; border-left: 4px solid #b91c1c; }

        /* Responsive */
        .overlay { position: fixed; inset: 0; background: rgba(0,0,0,0.5); z-index: 950; display: none; }
        
        @media (max-width: 991.98px) {
            .sidebar { transform: translateX(-100%); }
            .sidebar.active { transform: translateX(0); }
            .main-wrapper { margin-left: 0; }
            .toggle-btn { display: block; }
            .overlay.active { display: block; }
            .u-name, .u-role { display: none; } /* Ẩn text user trên mobile */
        }
                :root {
            --vinmec-navy: #003B71;
            --vinmec-red: #BE1E2D;
            --sidebar-width: 280px;
            --sidebar-collapsed-width: 80px;
            --text-color: #ffffff;
            --hover-bg: rgba(255, 255, 255, 0.1);
            --transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        body {
            background-color: #f4f7f9;
        }

        /* --- SIDEBAR STYLE --- */
        .sidebar {
            width: var(--sidebar-width);
            height: 100vh;
            background: var(--vinmec-navy);
            color: var(--text-color);
            position: fixed;
            left: 0;
            top: 0;
            display: flex;
            flex-direction: column;
            transition: var(--transition);
            box-shadow: 4px 0 15px rgba(0,0,0,0.15);
            z-index: 1000;
        }

        .sidebar.collapsed {
            width: var(--sidebar-collapsed-width);
        }

        /* --- LOGO BOX (Đã giảm kích thước) --- */
        .brand-box {
            height: 100px; /* Chiều cao vừa phải */
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            padding: 10px;
            background: rgba(0,0,0,0.1);
            border-bottom: 1px solid rgba(255,255,255,0.05);
            white-space: nowrap;
            overflow: hidden;
            position: relative;
        }

        .logo-img {
            max-height: 50px; /* Kích thước logo nhỏ gọn */
            width: auto;
            object-fit: contain;
            transition: var(--transition);
        }

        .brand-name {
            font-size: 0.95rem;
            font-weight: 700;
            letter-spacing: 0.5px;
            margin-top: 5px;
            transition: var(--transition);
            color: #fff;
        }

        .sidebar.collapsed .brand-name {
            opacity: 0;
            transform: translateY(10px);
            pointer-events: none;
        }

        /* --- NÚT TOGGLE TRÒN (Luôn hiển thị rõ) --- */
        .toggle-btn {
            position: absolute;
            right: -1px; /* Để tâm nút nằm đúng mép */
            top: 70px;
            width: 42px;
            height: 42px;
            background: var(--vinmec-red);
            /* Màu nền trắng hoặc xanh cực nhạt */
            background: #ffffff; 
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            cursor: pointer;
            /* Màu icon chuyển sang xanh Navy để hài hòa với sidebar */
            color: var(--vinmec-navy); 
            box-shadow: 0 2px 8px rgba(0,0,0,0.15);
            border: 1px solid #e0e6ed; /* Viền mảnh thay vì viền dày */
            z-index: 1002;
            transition: all 0.3s ease;
        }

        .toggle-btn:hover {
            transform: scale(1.1);
            background: #a31a27;
        }

        .toggle-btn i {
            font-size: 18px;
            font-weight: 900;
            transition: transform 0.4s ease;
        }

        .sidebar.collapsed .toggle-btn i {
            transform: rotate(180deg);
        }

        /* --- MENU LIST --- */
        .menu-list {
            flex: 1;
            overflow-y: auto;
            overflow-x: hidden;
            padding-top: 10px;
        }

        .menu-list::-webkit-scrollbar { width: 4px; }
        .menu-list::-webkit-scrollbar-thumb { background: rgba(255,255,255,0.1); }

        .menu-cat {
            padding: 15px 25px 8px 25px;
            font-size: 0.7rem;
            text-transform: uppercase;
            font-weight: 700;
            color: rgba(255,255,255,0.4);
            letter-spacing: 1px;
            white-space: nowrap;
        }

        .sidebar.collapsed .menu-cat { opacity: 0; height: 0; padding: 0; }

        .nav-link {
            display: flex;
            align-items: center;
            padding: 14px 25px;
            color: rgba(255,255,255,0.75);
            text-decoration: none;
            transition: var(--transition);
            border-left: 4px solid transparent;
            margin-bottom: 2px;
            white-space: nowrap;
        }

        .nav-link i {
            min-width: 30px;
            font-size: 1.15rem;
            text-align: center;
        }

        .nav-text {
            margin-left: 15px;
            font-size: 1rem;
        }

        .sidebar.collapsed .nav-text { opacity: 0; }

        .nav-link:hover {
            background: var(--hover-bg);
            color: #fff;
            padding-left: 30px;
        }

        .sidebar.collapsed .nav-link:hover { padding-left: 25px; }

        .nav-link.active {
            background: rgba(255,255,255,0.12);
            color: #fff;
            border-left-color: var(--vinmec-red);
            font-weight: 600;
        }

        /* --- FOOTER / LOGOUT --- */
        .logout-section {
            padding: 15px 0;
            border-top: 1px solid rgba(255,255,255,0.1);
            background: rgba(0,0,0,0.1);
        }

        .logout-link { color: #ffb3b3 !important; }

        /* --- MAIN CONTENT --- */
        .main-content {
            margin-left: var(--sidebar-width);
            padding: 25px;
            transition: var(--transition);
        }

        .main-content.expanded {
            margin-left: var(--sidebar-collapsed-width);
        }
    </style>
</head>
<body>

    <div class="overlay" id="sidebarOverlay"></div>

<aside class="sidebar" id="sidebar">
    <div class="toggle-btn" onclick="toggleSidebar()">
        <i class="fas fa-angle-left"></i>
    </div>

    <div class="brand-box">
        <img src="https://cdn.haitrieu.com/wp-content/uploads/2023/06/Logo-Truong-Dai-hoc-Cuu-Long-MKU-1-635x402.png" alt="Vinmec Logo" class="logo-img">
        <span class="brand-name">MEKONGMEC <span style="font-weight: 300; font-size: 0.8rem;">HIS</span></span>
    </div>

    <div class="menu-list">
        <div class="menu-cat">Hệ thống</div>
        <a href="dashboard.jsp" class="nav-link ${param.page == 'dashboard' ? 'active' : ''}">
            <i class="fas fa-chart-line"></i>
            <span class="nav-text">Tổng quan hệ thống</span>
        </a>

        <div class="menu-cat">Lâm sàng</div>
        <a href="NhanKhamServlet" class="nav-link ${param.page == 'nhankham' ? 'active' : ''}">
            <i class="fas fa-user-plus"></i>
            <span class="nav-text">Tiếp nhận bệnh nhân</span>
        </a>
        <a href="ChoKhamServlet" class="nav-link ${param.page == 'chokham' ? 'active' : ''}">
            <i class="fas fa-clock"></i>
            <span class="nav-text">Danh sách chờ khám</span>
        </a>
        <a href="KhamBenhServlet" class="nav-link ${param.page == 'khambenh' ? 'active' : ''}">
            <i class="fas fa-stethoscope"></i>
            <span class="nav-text">Phòng khám bệnh</span>
        </a>

        <div class="menu-cat">Hồ sơ bệnh án</div>
        <a href="BenhNhanServlet" class="nav-link ${param.page == 'benhnhan' ? 'active' : ''}">
            <i class="fas fa-id-card"></i>
            <span class="nav-text">Hồ sơ bệnh nhân</span>
        </a>
        <a href="DanhSachHenKhamServlet" class="nav-link ${param.page == 'danhsachhenkham' ? 'active' : ''}">
            <i class="far fa-calendar-check"></i>
            <span class="nav-text">Lịch hẹn khám</span>
        </a>

        <div class="menu-cat">Quản lý kho</div>
        <a href="DanhMucThuocServlet" class="nav-link ${param.currentPage == 'danhmucthuoc' ? 'active' : ''}">
            <i class="fas fa-pills"></i>
            <span class="nav-text">Danh mục thuốc</span>
        </a>
        <a href="DanhMucCLSServlet" class="nav-link ${param.page == 'danhmuccls' ? 'active' : ''}">
            <i class="fas fa-flask"></i>
            <span class="nav-text">Dịch vụ cận lâm sàng</span>
        </a>
        <%-- ===== THÊM MỚI ===== --%>
        <a href="KetQuaCLSServlet" class="nav-link ${param.page == 'ketquacls' ? 'active' : ''}">
            <i class="fas fa-microscope"></i>
            <span class="nav-text">Kết quả CLS</span>
        </a>

        <div class="menu-cat">Cấu hình</div>
        <a href="#" class="nav-link">
            <i class="fas fa-users-cog"></i>
            <span class="nav-text">Phân quyền người dùng</span>
        </a>
    </div>

    <div class="logout-section">
        <a href="LogoutServlet" class="nav-link logout-link">
            <i class="fas fa-sign-out-alt"></i>
            <span class="nav-text">Đăng xuất hệ thống</span>
        </a>
    </div>
</aside>

    <div class="main-wrapper">
        
        <header class="top-header">
            <div class="d-flex align-items-center">
                <i class="fas fa-bars toggle-btn me-3" id="toggleSidebar"></i>
                <h5 class="m-0 fw-bold d-none d-md-block" style="color: var(--vin-blue);">HỆ THỐNG QUẢN LÝ THÔNG TIN BỆNH VIỆN</h5>
            </div>
            
            <div class="user-profile">
                <div class="user-info">
                    <div class="u-name"><%= fullName %></div>
                    <div class="u-role"><%= role %></div>
                </div>
                <div class="u-avatar"><%= avatarChar %></div>
            </div>
        </header>

        <div class="content-body">
            
            <c:if test="${not empty sessionScope.success}">
                <div class="alert alert-success alert-dismissible fade show mb-4" role="alert">
                    <i class="fas fa-check-circle me-2"></i> ${sessionScope.success}
                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                </div>
                <% session.removeAttribute("success"); %>
            </c:if>
            <c:if test="${not empty sessionScope.error}">
                <div class="alert alert-danger alert-dismissible fade show mb-4" role="alert">
                    <i class="fas fa-exclamation-triangle me-2"></i> ${sessionScope.error}
                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                </div>
                <% session.removeAttribute("error"); %>
            </c:if>

            <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script>
    const toggleBtn = document.getElementById('toggleSidebar');
    const sidebar = document.getElementById('sidebar');
    const overlay = document.getElementById('sidebarOverlay');

    if(toggleBtn){
        toggleBtn.addEventListener('click', () => {
            sidebar.classList.toggle('active');
            overlay.classList.toggle('active');
        });
    }
    if(overlay){
        overlay.addEventListener('click', () => {
            sidebar.classList.remove('active');
            overlay.classList.remove('active');
        });
    }
    function toggleSidebar() {
        const sidebar = document.getElementById('sidebar');
        const mainContent = document.getElementById('main-content');
        
        sidebar.classList.toggle('collapsed');
        mainContent.classList.toggle('expanded');
    }
</script>
