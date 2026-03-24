package com.app.servlet;

import com.app.util.DBConnection;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

@WebServlet("/registerStudent")
public class StudentRegistrationServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String studentName = request.getParameter("studentName");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");
        String course = request.getParameter("course");
        String batchYear = request.getParameter("batchYear");
        
        Connection conn = null;
        boolean success = false;
        String message = "";
        
        try {
            conn = DBConnection.getConnection();
            
            String sql = "INSERT INTO student (student_name, email, phone, course, batch_year) VALUES (?, ?, ?, ?, ?)";
            PreparedStatement pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, studentName);
            pstmt.setString(2, email);
            pstmt.setString(3, phone);
            pstmt.setString(4, course);
            pstmt.setInt(5, Integer.parseInt(batchYear));
            
            int rowsInserted = pstmt.executeUpdate();
            if (rowsInserted > 0) {
                success = true;
                message = "Student registered successfully!";
            }
            
            pstmt.close();
            
        } catch (SQLException e) {
            message = "Database error: " + e.getMessage();
            e.printStackTrace();
        } catch (NumberFormatException e) {
            message = "Invalid input data!";
            e.printStackTrace();
        } finally {
            DBConnection.closeConnection(conn);
        }
        
        request.setAttribute("success", success);
        request.setAttribute("message", message);
        
        try {
            request.getRequestDispatcher("/jsp/studentRegistrationResult.jsp").forward(request, response);
        } catch (ServletException e) {
            e.printStackTrace();
        }
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doPost(request, response);
    }
}
