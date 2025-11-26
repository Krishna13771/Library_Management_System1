package library;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.*;
import java.io.IOException;
import java.sql.*;

@WebServlet("/addBook")
public class BookServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse res) throws IOException {
        String title = req.getParameter("title");
        String author = req.getParameter("author");

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            Connection con = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/librarydb",
                    "root",
                    "Krish@1679"
            );

            PreparedStatement ps = con.prepareStatement(
                    "INSERT INTO books(title, author) VALUES(?, ?)"
            );

            ps.setString(1, title);
            ps.setString(2, author);
            ps.executeUpdate();

            res.sendRedirect("view.jsp");
        }
        catch (Exception e) {
            res.getWriter().println("Error: " + e.getMessage());
        }
    }
}
