<%
    HttpSession s = request.getSession(false);
    if (s == null || s.getAttribute("user") == null) {
        response.sendRedirect("userLogin.jsp");
        return;
    }
%>

<h2>Welcome User: <%= s.getAttribute("user") %></h2>

<a href="view.jsp">View Books</a>
<a href="viewIssued.jsp">View Your Issued Books</a>
<a href="logout.jsp">Logout</a>
