<%-- 
    Document   : dashboard
    Created on : May 19, 2026, 3:29:16 PM
    Author     : user
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.lab.bean.StudentBean"%>
<%
    // 1. Session Verification Security Check
    response.setContentType("text/html;charset=UTF-8");
    StudentBean user = (StudentBean) session.getAttribute("loggedUser");
    
    // Redirect unauthenticated traffic back to safety point
    if (user == null) {
        response.sendRedirect("login.html");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Student Dashboard</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <style>
        body {
            font-family: 'Poppins', sans-serif;
            background: linear-gradient(135deg, #0f172a 0%, #1e293b 100%);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 20px;
        }
        .dashboard-card {
            background: rgba(255, 255, 255, 0.04);
            backdrop-filter: blur(10px);
            border: 1px solid rgba(255, 255, 255, 0.08);
            border-radius: 20px;
            padding: 40px;
            width: 100%;
            max-width: 600px;
            box-shadow: 0 20px 40px rgba(0, 0, 0, 0.3);
        }
        .profile-img {
            width: 150px;
            height: 150px;
            object-fit: cover;
            border: 4px solid #38bdf8; /* Premium Cyan Border Line */
            box-shadow: 0 0 20px rgba(56, 189, 248, 0.3);
            transition: transform 0.3s ease;
        }
        .profile-img:hover {
            transform: scale(1.05);
        }
        .welcome-title {
            color: #f8fafc;
            font-weight: 700;
            letter-spacing: -0.5px;
        }
        .info-label {
            color: #94a3b8;
            font-size: 0.95rem;
        }
        .info-value {
            color: #38bdf8;
            font-weight: 600;
        }
        .custom-hr {
            border-top: 1px solid rgba(255, 255, 255, 0.1);
            margin: 30px 0;
        }
        /* Premium Buttons Styling */
        .btn-manage {
            background: linear-gradient(135deg, #0284c7 0%, #0369a1 100%);
            color: #ffffff;
            border: none;
            transition: all 0.2s ease;
        }
        .btn-manage:hover {
            background: linear-gradient(135deg, #0ea5e9 0%, #0284c7 100%);
            color: #ffffff;
            box-shadow: 0 0 15px rgba(56, 189, 248, 0.4);
            transform: translateY(-1px);
        }
        .btn-logout {
            background-color: #334155;
            color: #f1f5f9;
            border: 1px solid #475569;
            transition: all 0.2s ease;
        }
        .btn-logout:hover {
            background-color: #475569;
            color: #ffffff;
            transform: translateY(-1px);
        }
        .btn-delete-acc {
            background-color: rgba(239, 68, 68, 0.1);
            color: #fca5a5;
            border: 1px solid rgba(239, 68, 68, 0.3);
            transition: all 0.2s ease;
        }
        .btn-delete-acc:hover {
            background-color: #ef4444;
            color: #ffffff;
            box-shadow: 0 0 15px rgba(239, 68, 68, 0.4);
            transform: translateY(-1px);
        }
    </style>
</head>
<body>

    <div class="dashboard-card text-center">
        <img src="data:image/jpeg;base64,<%= user.getBase64Image() %>" 
             alt="Profile Picture" class="profile-img rounded-circle mb-4" />
        
        <h2 class="welcome-title mb-2">Welcome, <%= user.getFullname() %>!</h2>
        <p class="info-label mb-0">Matric Number: <span class="info-value"><%= user.getMatricNo() %></span></p>
        
        <div class="custom-hr"></div>
        
        <div class="d-flex justify-content-center gap-3 flex-wrap">
            <a href="SubjectServlet?action=view" class="btn btn-manage px-4 py-2 fw-semibold shadow-sm rounded-3">
                Manage Subjects
            </a>
            
            <a href="UserServlet?action=logout" class="btn btn-logout px-4 py-2 fw-semibold rounded-3">
                Logout
            </a>
            
            <a href="UserServlet?action=delete" 
               onclick="return confirm('WARNING: Are you sure you want to delete your account permanently?');" 
               class="btn btn-delete-acc px-4 py-2 fw-semibold rounded-3">
                Delete Account
            </a>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>