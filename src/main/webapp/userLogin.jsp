<form action="userLogin" method="post">
    <input type="text" name="username" placeholder="User Username" required>
    <input type="password" name="password" placeholder="Password" required>
    <button type="submit">Login</button>
</form>
<% if(request.getParameter("error") != null){ %>
    <p style="color:red;">Invalid User Login</p>
<% } %>
