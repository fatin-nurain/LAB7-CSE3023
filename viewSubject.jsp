<%-- 
    Document   : viewSubject
    Created on : May 19, 2026, 3:25:26 PM
    Author     : user
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.lab.bean.StudentBean"%>
<%@page import="com.lab.bean.SubjectBean"%>
<%@page import="java.util.List"%>
<%
    // 1. Session Validation Security Check
    StudentBean user = (StudentBean) session.getAttribute("loggedUser");
    if (user == null) {
        response.sendRedirect("../login.html");
        return;
    }

    // Mengikut MVC, data senarai diambil daripada Request Attribute yang dihantar oleh Servlet
    List<SubjectBean> subjectList = (List<SubjectBean>) request.getAttribute("subjectList");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Subjects</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <style>
        body {
            font-family: 'Poppins', sans-serif;
            background: linear-gradient(135deg, #0f172a 0%, #1e293b 100%);
            min-height: 100vh;
            color: #f8fafc;
            padding: 40px 20px;
        }
        .premium-container {
            max-width: 1000px;
            margin: 0 auto;
        }
        .header-section {
            background: rgba(255, 255, 255, 0.02);
            backdrop-filter: blur(10px);
            border: 1px solid rgba(255, 255, 255, 0.05);
            border-radius: 16px;
            padding: 24px;
        }
        .table-card {
            background: rgba(255, 255, 255, 0.04);
            backdrop-filter: blur(10px);
            border: 1px solid rgba(255, 255, 255, 0.08);
            border-radius: 16px;
            box-shadow: 0 20px 40px rgba(0, 0, 0, 0.3);
        }
        .table {
            color: #f8fafc;
            margin-bottom: 0;
        }
        .table th {
            background-color: rgba(15, 23, 42, 0.6) !important;
            color: #38bdf8 !important;
            font-weight: 600;
            border-bottom: 1px solid #334155;
            padding: 16px;
        }
        .table td {
            padding: 16px;
            border-bottom: 1px solid rgba(255, 255, 255, 0.05);
            color: #e2e8f0;
        }
        .table-hover tbody tr:hover {
            background-color: rgba(255, 255, 255, 0.02);
        }
        /* Buttons Styling */
        .btn-premium-add {
            background: linear-gradient(135deg, #0284c7 0%, #0369a1 100%);
            color: #ffffff;
            border: none;
            transition: all 0.2s ease;
        }
        .btn-premium-add:hover {
            background: linear-gradient(135deg, #0ea5e9 0%, #0284c7 100%);
            color: #ffffff;
            box-shadow: 0 0 15px rgba(56, 189, 248, 0.4);
        }
        .btn-premium-back {
            background-color: #334155;
            color: #f1f5f9;
            border: 1px solid #475569;
            transition: all 0.2s ease;
        }
        .btn-premium-back:hover {
            background-color: #475569;
            color: #ffffff;
        }
        .btn-edit {
            background-color: rgba(245, 158, 11 0.1);
            color: #fbbf24;
            border: 1px solid rgba(245, 158, 11, 0.3);
        }
        .btn-edit:hover {
            background-color: #f59e0b;
            color: #0f172a;
        }
        .btn-delete {
            background-color: rgba(239, 68, 68, 0.1);
            color: #fca5a5;
            border: 1px solid rgba(239, 68, 68, 0.3);
        }
        .btn-delete:hover {
            background-color: #ef4444;
            color: #ffffff;
            box-shadow: 0 0 10px rgba(239, 68, 68, 0.3);
        }
    </style>
</head>
<body>

    <div class="premium-container">
        <div class="header-section d-flex flex-column flex-md-row justify-content-between align-items-md-center gap-3 mb-4">
            <div>
                <h2 class="fw-bold m-0 text-white" style="letter-spacing: -0.5px;">Subject Management</h2>
                <p class="text-muted m-0 mt-1">Student: <span style="color: #38bdf8; font-weight: 500;"><%= user.getFullname() %> (<%= user.getMatricNo() %>)</span></p>
            </div>
            <div class="d-flex gap-2">
                <a href="subject/registerSubject.jsp" class="btn btn-premium-add fw-semibold px-4 py-2 rounded-3">+ Register Subject</a>
                <a href="dashboard.jsp" class="btn btn-premium-back fw-semibold px-4 py-2 rounded-3">Profile Dashboard</a>
            </div>
        </div>

        <div class="card table-card overflow-hidden">
            <table class="table table-hover align-middle">
                <thead>
                    <tr>
                        <th style="width: 10%;">#</th>
                        <th style="width: 25%;">Subject Code</th>
                        <th style="width: 45%;">Subject Name</th>
                        <th style="width: 20%;" class="text-center">Actions</th>
                    </tr>
                </thead>
                <tbody>
    <%
        if (subjectList == null || subjectList.isEmpty()) {
    %>
    <tr>
        <td colspan="4" class="text-center text-muted py-5">
            No subjects registered yet. Click "+ Register Subject" to start.
        </td>
    </tr>
    <%
        } else {
            int count = 1;
            for (SubjectBean subject : subjectList) {
    %>
    <tr class="text-white">
        <td style="color: #f1f5f9;"><%= count++ %></td>
        
        <td class="fw-bold" style="color: #38bdf8;"><%= subject.getSubjectCode() %></td>
        
        <td class="fw-medium" style="color: #38bdf8;"><%= subject.getSubjectName() %></td>
        
        <td class="text-center">
            <a href="SubjectServlet?action=editForm&id=<%= subject.getId() %>" class="btn btn-sm btn-edit fw-semibold px-3 me-1 rounded-2">Edit</a>
            <a href="SubjectServlet?action=delete&id=<%= subject.getId() %>" 
               onclick="return confirm('Remove this subject assignment?');" 
               class="btn btn-sm btn-delete fw-semibold px-3 rounded-2">Delete</a>
        </td>
    </tr>
    <%
            }
        }
    %>
</tbody>
            </table>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>