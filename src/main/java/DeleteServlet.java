package library;



import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.*;
import java.io.IOException;
import java.sql.*;

@WebServlet("/delete")
public class DeleteServlet extends HttpServlet {

    protected void doGet(HttpServletRequest req, HttpServletResponse res) throws IOException {
        String id = req.getParameter("id");

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            Connection con = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/librarydb?useSSL=false&allowPublicKeyRetrieval=true",
                    "root",
                    "Krish@1679"
            );

            PreparedStatement ps = con.prepareStatement("DELETE FROM books WHERE id=?");
            ps.setString(1, id);
            ps.executeUpdate();

            res.sendRedirect("view.jsp");
        }
        catch (Exception e) {
            res.getWriter().println("Error: " + e.getMessage());
        }
    }
}
