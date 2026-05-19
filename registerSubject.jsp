<%-- 
    Document   : registerSubject
    Created on : May 19, 2026, 3:24:23 PM
    Author     : user
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.lab.bean.StudentBean"%>
<%
    // Session Validation Security Check
    StudentBean user = (StudentBean) session.getAttribute("loggedUser");
    if (user == null) {
        // Keluar ke direktori utama sekiranya fail ini berada di dalam sub-folder
        response.sendRedirect(request.getContextPath() + "/login.html");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Register Subject</title>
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
        .register-card {
            background: rgba(255, 255, 255, 0.04);
            backdrop-filter: blur(10px);
            border: 1px solid rgba(255, 255, 255, 0.08);
            border-radius: 16px;
            padding: 40px;
            width: 100%;
            max-width: 480px;
            box-shadow: 0 20px 40px rgba(0, 0, 0, 0.3);
        }
        .brand-title {
            color: #f8fafc;
            font-weight: 600;
            letter-spacing: -0.5px;
        }
        .brand-subtitle {
            color: #94a3b8;
            font-size: 0.9rem;
        }
        .form-label {
            color: #cbd5e1;
            font-weight: 500;
            font-size: 0.85rem;
            margin-bottom: 6px;
        }
        .form-control {
            background-color: rgba(15, 23, 42, 0.6);
            border: 1px solid #334155;
            color: #f8fafc;
            border-radius: 8px;
            padding: 12px 16px;
            transition: all 0.3s ease;
        }
        .form-control:focus {
            background-color: rgba(15, 23, 42, 0.8);
            border-color: #38bdf8;
            color: #f8fafc;
            box-shadow: 0 0 0 4px rgba(56, 189, 248, 0.15);
        }
        .form-control::placeholder {
            color: #475569;
        }
        .btn-premium-add {
            background: linear-gradient(135deg, #0284c7 0%, #0369a1 100%);
            color: #ffffff;
            border: none;
            border-radius: 8px;
            padding: 12px;
            font-weight: 600;
            letter-spacing: 0.5px;
            transition: all 0.2s ease;
        }
        .btn-premium-add:hover {
            background: linear-gradient(135deg, #0ea5e9 0%, #0284c7 100%);
            color: #ffffff;
            box-shadow: 0 0 15px rgba(56, 189, 248, 0.4);
            transform: translateY(-1px);
        }
        .btn-premium-cancel {
            background-color: transparent;
            color: #94a3b8;
            border: 1px solid #334155;
            border-radius: 8px;
            padding: 12px;
            font-weight: 500;
            transition: all 0.2s ease;
            text-decoration: none;
            text-align: center;
            display: block;
        }
        .btn-premium-cancel:hover {
            background-color: rgba(255, 255, 255, 0.05);
            color: #f1f5f9;
            border-color: #475569;
        }
    </style>
</head>
<body>

    <div class="register-card">
        <div class="text-center mb-4">
            <h2 class="brand-title mb-1">Register Subject</h2>
            <p class="brand-subtitle">Add a new academic subject to your semester tracking</p>
        </div>
        
        <form action="${pageContext.request.contextPath}/SubjectServlet" method="POST">
            <input type="hidden" name="action" value="add">
            
            <div class="mb-3">
                <label for="subjectCode" class="form-label">Subject Code</label>
                <input type="text" class="form-control" id="subjectCode" name="subjectCode" 
                       placeholder="e.g. CSE3023" required>
            </div>
            
            <div class="mb-4">
                <label for="subjectName" class="form-label">Subject Name</label>
                <input type="text" class="form-control" id="subjectName" name="subjectName" 
                       placeholder="e.g. Web-Based Application Development" required>
            </div>
            
            <div class="d-grid gap-2">
                <button type="submit" class="btn btn-premium-add">Add Subject</button>
                <a href="${pageContext.request.contextPath}/SubjectServlet?action=view" class="btn btn-premium-cancel">Cancel & Back</a>
            </div>
        </form>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>