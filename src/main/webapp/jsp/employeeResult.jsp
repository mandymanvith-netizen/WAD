<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Employee Search Result</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        body {
            font-family: 'Arial', sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 20px;
        }
        
        .result-container {
            background: white;
            border-radius: 10px;
            box-shadow: 0 10px 40px rgba(0, 0, 0, 0.2);
            padding: 40px;
            width: 100%;
            max-width: 600px;
        }
        
        h1 {
            color: #333;
            margin-bottom: 30px;
            text-align: center;
        }
        
        .success {
            background: #d4edda;
            border: 2px solid #28a745;
            border-radius: 5px;
            color: #155724;
            padding: 15px;
            margin-bottom: 20px;
        }
        
        .error {
            background: #f8d7da;
            border: 2px solid #dc3545;
            border-radius: 5px;
            color: #721c24;
            padding: 15px;
            margin-bottom: 20px;
        }
        
        .employee-details {
            background: #f9f9f9;
            border: 1px solid #ddd;
            border-radius: 5px;
            padding: 20px;
        }
        
        .detail-row {
            display: flex;
            justify-content: space-between;
            padding: 12px 0;
            border-bottom: 1px solid #eee;
        }
        
        .detail-row:last-child {
            border-bottom: none;
        }
        
        .detail-label {
            font-weight: bold;
            color: #555;
            min-width: 150px;
        }
        
        .detail-value {
            color: #333;
        }
        
        .back-link {
            display: block;
            text-align: center;
            margin-top: 20px;
            color: #667eea;
            text-decoration: none;
            font-weight: bold;
        }
        
        .back-link:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>
    <div class="result-container">
        <h1>Employee Details</h1>
        
        <%
            Boolean found = (Boolean) request.getAttribute("found");
            if (found != null && found) {
        %>
        <div class="success">
            <strong>✓ Employee Found!</strong>
        </div>
        
        <div class="employee-details">
            <div class="detail-row">
                <span class="detail-label">Employee ID:</span>
                <span class="detail-value"><%= request.getAttribute("empId") %></span>
            </div>
            <div class="detail-row">
                <span class="detail-label">Name:</span>
                <span class="detail-value"><%= request.getAttribute("empName") %></span>
            </div>
            <div class="detail-row">
                <span class="detail-label">Department:</span>
                <span class="detail-value"><%= request.getAttribute("department") %></span>
            </div>
            <div class="detail-row">
                <span class="detail-label">Salary:</span>
                <span class="detail-value">₹ <%= request.getAttribute("salary") %></span>
            </div>
            <div class="detail-row">
                <span class="detail-label">Email:</span>
                <span class="detail-value"><%= request.getAttribute("email") %></span>
            </div>
            <div class="detail-row">
                <span class="detail-label">Phone:</span>
                <span class="detail-value"><%= request.getAttribute("phone") %></span>
            </div>
        </div>
        
        <%
            } else {
        %>
        <div class="error">
            <strong>✗ <%= request.getAttribute("message") %></strong>
        </div>
        
        <%
            }
        %>
        
        <a href="employeeSearch.jsp" class="back-link">← Search Again</a>
        <a href="${pageContext.request.contextPath}/" class="back-link">← Back to Home</a>
    </div>
</body>
</html>
