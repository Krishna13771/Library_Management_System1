<%@ page import="java.sql.*" %>

<html>
<head>
    <title>All Books</title>
</head>

<body style="font-family: Arial; background: #f5f5f5; padding: 40px;">

<div style="width: 70%; margin: auto; background: white; padding: 25px; border-radius: 10px; box-shadow: 0 0 10px #ccc;">

    <h2 style="text-align:center; margin-bottom: 20px;">All Books</h2>
    <hr><br>

    <table border="1" cellpadding="10" cellspacing="0"
           style="width:100%; border-collapse: collapse; text-align:center; font-size: 16px;">

        <tr style="background:#007BFF; color:white;">
            <th>ID</th>
            <th>Title</th>
            <th>Author</th>
            <th>Action</th>
        </tr>

        <%
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/librarydb",
                    "root",
                    "Krish@1679"
            );

            Statement st = con.createStatement();
            ResultSet rs = st.executeQuery("SELECT * FROM books");

            while (rs.next()) {
        %>

        <tr style="background:#f9f9f9;">
            <td><%= rs.getInt("id") %></td>
            <td><%= rs.getString("title") %></td>
            <td><%= rs.getString("author") %></td>

            <td>
                <a href="delete?id=<%= rs.getInt("id") %>"
                   style="color:#FF0000; font-weight:bold; text-decoration:none;">
                   Delete
                </a>
            </td>
        </tr>

        <%
            }
        } catch(Exception e) {
            out.println("<tr><td colspan='4'>Error: " + e.getMessage() + "</td></tr>");
        }
        %>

    </table>

    <br><hr>

    <a href="index.jsp"
       style="font-size: 16px; color: #007BFF; text-decoration:none;">
       Add Another Book
    </a>

</div>

</body>
</html>
