<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Registration Result</title>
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
            max-width: 500px;
            text-align: center;
        }
        
        h1 {
            color: #333;
            margin-bottom: 30px;
        }
        
        .success {
            background: #d4edda;
            border: 2px solid #28a745;
            border-radius: 5px;
            color: #155724;
            padding: 20px;
            margin-bottom: 30px;
            font-size: 1.2em;
            font-weight: bold;
        }
        
        .error {
            background: #f8d7da;
            border: 2px solid #dc3545;
            border-radius: 5px;
            color: #721c24;
            padding: 20px;
            margin-bottom: 30px;
            font-size: 1.2em;
            font-weight: bold;
        }
        
        .back-link {
            display: inline-block;
            margin: 10px;
            padding: 12px 30px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            text-decoration: none;
            border-radius: 5px;
            font-weight: bold;
            transition: transform 0.3s, box-shadow 0.3s;
        }
        
        .back-link:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 20px rgba(102, 126, 234, 0.4);
        }
    </style>
</head>
<body>
    <div class="result-container">
        <h1>Registration Status</h1>
        
        <%
            Boolean success = (Boolean) request.getAttribute("success");
            String message = (String) request.getAttribute("message");
            
            if (success != null && success) {
        %>
        <div class="success">
            ✓ <%= message %>
        </div>
        <%
            } else {
        %>
        <div class="error">
            ✗ <%= message %>
        </div>
        <%
            }
        %>
        
        <a href="studentRegistration.jsp" class="back-link">Register Again</a>
        <a href="${pageContext.request.contextPath}/" class="back-link">Back to Home</a>
    </div>
</body>
</html>
