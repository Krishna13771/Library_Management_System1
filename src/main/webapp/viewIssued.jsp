<!DOCTYPE html>
<html>
<head>
    <title>Issued Books List</title>

    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f7f7f7;
            display: flex;
            justify-content: center;
            margin-top: 40px;
        }

        .container {
            background: white;
            width: 80%;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0px 3px 15px rgba(0,0,0,0.15);
        }

        h2 {
            text-align: center;
            margin-bottom: 20px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }

        th {
            background: #007bff;
            color: white;
            padding: 10px;
            font-size: 18px;
        }

        td {
            padding: 10px;
            border-bottom: 1px solid #ddd;
            font-size: 16px;
            text-align: center;
        }

        tr:hover {
            background: #f1f1f1;
        }

        .links {
            margin-top: 25px;
        }

        .links a {
            display: block;
            font-size: 18px;
            margin-top: 10px;
            text-decoration: none;
            color: #007bff;
        }

        .links a:hover {
            text-decoration: underline;
        }

        .error {
            color: red;
            font-size: 16px;
            margin-bottom: 10px;
            text-align: center;
        }
    </style>

</head>
<body>

<div class="container">

    <h2>Issued Books List</h2>

    <%
        String error = (String) request.getAttribute("error");
        if(error != null){
    %>
        <div class="error"><%= error %></div>
    <%
        }
    %>

    <table>
        <tr>
            <th>ID</th>
            <th>Book Title</th>
            <th>Student Name</th>
            <th>Issue Date</th>
            <th>Expiry Date</th>
            <th>Status</th>
        </tr>

        <%
            java.sql.Connection con = null;
            java.sql.PreparedStatement ps = null;
            java.sql.ResultSet rs = null;

            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                con = java.sql.DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/librarydb",
                    "root",
                    "Krish@1679"    // <-- change if your MySQL password is different
                );

                ps = con.prepareStatement("SELECT * FROM issued_books");
                rs = ps.executeQuery();

                while(rs.next()){
        %>
                    <tr>
                        <td><%= rs.getInt("id") %></td>
                        <td><%= rs.getString("book_title") %></td>
                        <td><%= rs.getString("student_name") %></td>
                        <td><%= rs.getString("issue_date") %></td>
                        <td><%= rs.getString("expiry_date") %></td>
                        <td><%= rs.getString("status") %></td>
                    </tr>

        <%
                }
            } catch(Exception e){
        %>
                <tr><td colspan="6" class="error"><%= e.getMessage() %></td></tr>
        <%
            }
        %>
    </table>

    <div class="links">
        <a href="issue.jsp">Issue Another Book</a>
        <a href="index.jsp">Back to Home</a>
    </div>

</div>

</body>
</html>
