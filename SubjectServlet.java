package com.lab.controller;

import com.lab.bean.StudentBean;  
import com.lab.bean.SubjectBean;  
import com.lab.dao.SubjectDAO;
import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

public class SubjectServlet extends HttpServlet {
    private SubjectDAO subjectDAO = new SubjectDAO();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        
        // 1. Session Validation Security Check (Ditambah operator ||)
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("loggedUser") == null) {
            response.sendRedirect("login.html");
            return;
        }
        
        StudentBean loggedUser = (StudentBean) session.getAttribute("loggedUser");
        String action = request.getParameter("action");

        if ("add".equals(action)) {
            // --- 1. HANDLE SUBJECT REGISTRATION ---
            SubjectBean subject = new SubjectBean();
            subject.setMatricNo(loggedUser.getMatricNo()); 
            subject.setSubjectCode(request.getParameter("subjectCode"));
            subject.setSubjectName(request.getParameter("subjectName"));

            boolean success = subjectDAO.addSubject(subject);
            if (success) {
                // Selepas berjaya tambah, lencongkan ke doGet aksi view untuk muat semula senarai
                response.sendRedirect("SubjectServlet?action=view");
            } else {
                response.getWriter().println("Failed to register subject. <a href='subject/registerSubject.jsp'>Try again</a>");
            }
        } 
        else if ("update".equals(action)) {
            // --- 2. HANDLE SUBJECT UPDATE ---
            SubjectBean subject = new SubjectBean();
            subject.setId(Integer.parseInt(request.getParameter("id")));
            subject.setMatricNo(loggedUser.getMatricNo());
            subject.setSubjectCode(request.getParameter("subjectCode"));
            subject.setSubjectName(request.getParameter("subjectName"));

            boolean success = subjectDAO.updateSubject(subject);
            if (success) {
                response.sendRedirect("SubjectServlet?action=view");
            } else {
                response.getWriter().println("Failed to update subject. <a href='SubjectServlet?action=view'>Back to list</a>");
            }
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        
        // 1. Session Validation Security Check (Ditambah operator ||)
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("loggedUser") == null) {
            response.sendRedirect("login.html");
            return;
        }

        StudentBean loggedUser = (StudentBean) session.getAttribute("loggedUser");
        String action = request.getParameter("action");

        if ("view".equals(action)) {
            // --- 3. HANDLE VIEW SUBJECTS (Ditarik melalui DAO mengikut No Matrik) ---
            List<SubjectBean> subjectList = subjectDAO.getSubjectsByMatric(loggedUser.getMatricNo());
            
            // Simpan senarai subjek ke dalam request scope
            request.setAttribute("subjectList", subjectList);
            
            // Forward data ke viewSubject.jsp secara selamat mengikut reka bentuk MVC
            request.getRequestDispatcher("subject/viewSubject.jsp").forward(request, response);
        } 
        else if ("editForm".equals(action)) {
            // --- 4. HANDLE EDIT FORM RETRIEVAL (Wajib ada untuk butang Edit di JSP) ---
            int id = Integer.parseInt(request.getParameter("id"));
            SubjectBean subject = subjectDAO.getSubjectById(id);
            
            if (subject != null && subject.getMatricNo().equals(loggedUser.getMatricNo())) {
                request.setAttribute("subject", subject);
                request.getRequestDispatcher("subject/updateSubject.jsp").forward(request, response);
            } else {
                response.sendRedirect("SubjectServlet?action=view");
            }
        }
        else if ("delete".equals(action)) {
            // --- 5. HANDLE SUBJECT DELETION ---
            int id = Integer.parseInt(request.getParameter("id"));
            
            // Padam subjek dan buat semakan No Matrik untuk keselamatan integriti data
            subjectDAO.deleteSubject(id, loggedUser.getMatricNo());
            response.sendRedirect("SubjectServlet?action=view");
        }
    }
}