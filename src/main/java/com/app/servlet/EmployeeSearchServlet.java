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
import java.sql.ResultSet;
import java.sql.SQLException;

@WebServlet("/searchEmployee")
public class EmployeeSearchServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String empId = request.getParameter("empId");
        Connection conn = null;
        
        try {
            conn = DBConnection.getConnection();
            
            String sql = "SELECT emp_id, emp_name, department, salary, email, phone FROM employee WHERE emp_id = ?";
            PreparedStatement pstmt = conn.prepareStatement(sql);
            pstmt.setInt(1, Integer.parseInt(empId));
            
            ResultSet rs = pstmt.executeQuery();
            
            if (rs.next()) {
                request.setAttribute("empId", rs.getInt("emp_id"));
                request.setAttribute("empName", rs.getString("emp_name"));
                request.setAttribute("department", rs.getString("department"));
                request.setAttribute("salary", rs.getDouble("salary"));
                request.setAttribute("email", rs.getString("email"));
                request.setAttribute("phone", rs.getString("phone"));
                request.setAttribute("found", true);
            } else {
                request.setAttribute("found", false);
                request.setAttribute("message", "Employee not found!");
            }
            
            pstmt.close();
            request.getRequestDispatcher("/jsp/employeeResult.jsp").forward(request, response);
            
        } catch (NumberFormatException e) {
            request.setAttribute("found", false);
            request.setAttribute("message", "Please enter a valid Employee ID!");
            try {
                request.getRequestDispatcher("/jsp/employeeResult.jsp").forward(request, response);
            } catch (ServletException ex) {
                ex.printStackTrace();
            }
        } catch (SQLException e) {
            e.printStackTrace();
            request.setAttribute("found", false);
            request.setAttribute("message", "Database error: " + e.getMessage());
            try {
                request.getRequestDispatcher("/jsp/employeeResult.jsp").forward(request, response);
            } catch (ServletException ex) {
                ex.printStackTrace();
            }
        } finally {
            DBConnection.closeConnection(conn);
        }
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doPost(request, response);
    }
}
