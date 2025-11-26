<%@ page import="javax.servlet.http.*, javax.servlet.*" %>
<%@ page session="false" %>

<%
    HttpSession adminSession = request.getSession(false);

    if (adminSession == null || adminSession.getAttribute("adminUser") == null) {
        response.sendRedirect("admin.jsp?error=1");
        return;
    }

    String adminName = adminSession.getAttribute("adminUser").toString();
%>

<!DOCTYPE html>
<html>
<head>
    <title>Admin Dashboard</title>

    <style>
        body {
            margin: 0;
            font-family: Arial, sans-serif;
            background: #f4f7fc;
        }

        .header {
            background: #007bff;
            padding: 20px;
            color: white;
            text-align: center;
            font-size: 28px;
            font-weight: bold;
            box-shadow: 0 2px 6px rgba(0,0,0,0.2);
        }

        .container {
            width: 90%;
            margin: 40px auto;
            background: white;
            padding: 25px;
            border-radius: 10px;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
        }

        .menu {
            margin-top: 20px;
            display: flex;
            justify-content: center;
            gap: 25px;
        }

        .menu a {
            text-decoration: none;
            padding: 12px 20px;
            background: #007bff;
            color: white;
            font-weight: bold;
            border-radius: 6px;
            transition: 0.3s;
        }

        .menu a:hover {
            background: #0056b3;
        }

        .logout {
            background: red !important;
        }

        .logout:hover {
            background: darkred !important;
        }
    </style>
</head>

<body>

    <div class="header">
        Welcome Admin: <%= adminName %>
    </div>

    <div class="container">
        <h2 style="text-align:center;">Admin Controls</h2>

        <div class="menu">
            <a href="index.jsp">Add Books</a>
            <a href="view.jsp">View Books</a>
            <a href="issue.jsp">Issue Books</a>
            <a href="viewIssued.jsp">View Issued Books</a>
            <a class="logout" href="logout.jsp">Logout</a>
        </div>
    </div>

</body>
</html>
