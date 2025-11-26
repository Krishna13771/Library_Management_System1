package library;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.*;
import java.io.IOException;
import java.sql.*;

@WebServlet("/adminLogin")
public class AdminLoginServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse res) throws IOException {
        String username = req.getParameter("username").trim();
        String password = req.getParameter("password").trim();

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            Connection con = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/librarydb",
                    "root",
                    "Krish@1679"
            );

            PreparedStatement ps = con.prepareStatement(
                    "SELECT * FROM admin WHERE LOWER(username)=LOWER(?) AND password=?"
            );

            ps.setString(1, username);
            ps.setString(2, password);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                HttpSession session = req.getSession();
                session.setAttribute("adminUser", username);

                res.sendRedirect("adminHome.jsp");
            } else {
                res.sendRedirect("admin.jsp?error=1");
            }

        } catch (Exception e) {
            res.getWriter().println("Error: " + e.getMessage());
        }
    }
}
