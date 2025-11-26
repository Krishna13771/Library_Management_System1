package library;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.*;
import java.io.IOException;
import java.sql.*;

@WebServlet("/issueBook")
public class IssueBookServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse res) throws IOException {

        String bookTitle = req.getParameter("title");
        String studentName = req.getParameter("student");
        String issueDate = req.getParameter("issue_date");
        String expiryDate = req.getParameter("expiry_date");

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            Connection con = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/librarydb?useSSL=false&allowPublicKeyRetrieval=true",
                    "root",
                    "Krish@1679"     // your correct MySQL password
            );

            PreparedStatement ps = con.prepareStatement(
                    "INSERT INTO issued_books(book_title, student_name, issue_date, expiry_date, status) VALUES (?,?,?,?,?)"
            );

            ps.setString(1, bookTitle);
            ps.setString(2, studentName);
            ps.setString(3, issueDate);
            ps.setString(4, expiryDate);
            ps.setString(5, "Issued");

            ps.executeUpdate();

            res.sendRedirect("viewIssued.jsp");
        }
        catch (Exception e) {
            e.printStackTrace();
            res.getWriter().println("Error: " + e.getMessage());
        }
    }
}
