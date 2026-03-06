import connection.Dbconnection;
import java.io.IOException;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/Process_Verification_Request")
public class Process_Verification_Request extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
       

        Integer collegeId = (Integer) session.getAttribute("id");

        String action = request.getParameter("action"); // Approve or Reject
        String requestIdStr = request.getParameter("request_id");

        if (requestIdStr == null || action == null || (!action.equals("Approve") && !action.equals("Reject"))) {
            session.setAttribute("msg", "Invalid request!");
            response.sendRedirect("View_company_req.jsp");
            return;
        }

        int requestId = Integer.parseInt(requestIdStr);

        Connection conn = null;
        PreparedStatement pst = null;

        try {
            Dbconnection db = new Dbconnection();
            conn = db.getConnection();

            // Verify the request belongs to the logged-in college
            pst = conn.prepareStatement("SELECT college_id FROM verification_requests WHERE id = ?");
            pst.setInt(1, requestId);
            ResultSet rs = pst.executeQuery();

            if (!rs.next()) {
                session.setAttribute("msg", "Request not found!");
                response.sendRedirect("View_company_req.jsp");
                return;
            }

            int requestCollegeId = rs.getInt("college_id");
            if (!collegeId.equals(requestCollegeId)) {
                session.setAttribute("msg", "You are not authorized to process this request!");
                response.sendRedirect("View_company_req.jsp");
                return;
            }
            rs.close();
            pst.close();

            // Update the request status
            pst = conn.prepareStatement("UPDATE verification_requests SET status = ? WHERE id = ?");
            pst.setString(1, action);
            pst.setInt(2, requestId);
            int updated = pst.executeUpdate();

            if (updated > 0) {
                session.setAttribute("msg", "Request " + action + "d successfully!");
            } else {
                session.setAttribute("msg", "Failed to update request status!");
            }

            response.sendRedirect("View_company_req.jsp");

        } catch (Exception e) {
            e.printStackTrace();
            session.setAttribute("msg", "Error processing request: " + e.getMessage());
            response.sendRedirect("View_company_req.jsp");
        } finally {
            try { if (pst != null) pst.close(); } catch (Exception ignore) {}
            try { if (conn != null) conn.close(); } catch (Exception ignore) {}
        }
    }
}
