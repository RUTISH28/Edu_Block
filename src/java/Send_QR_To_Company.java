import java.io.IOException;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import connection.Dbconnection;
import java.io.PrintWriter;

@WebServlet("/Send_QR_To_Company")
public class Send_QR_To_Company extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();

        String studentEmail = request.getParameter("student_email");
        String studentName = request.getParameter("student_name");
        String companyEmail = request.getParameter("company_email");
        String companyName = request.getParameter("company_name");
        String docType = request.getParameter("doc_type");
        String hashValue = request.getParameter("hash_value");
        String qrCode = request.getParameter("qr_code");
        String doc_id = request.getParameter("doc_id");
        String student_id = request.getParameter("student_id");

        Connection conn = null;
        PreparedStatement pst = null;
        PreparedStatement pstUpdate = null;

        try {
            Dbconnection db = new Dbconnection();
            conn = db.getConnection();

            // ------------------------------------------
            // 1️⃣ INSERT QR RESPONSE (student sending QR)
            // ------------------------------------------
            String sql = "INSERT INTO student_qr_responses "
                    + "(student_email, student_name, company_email, company_name, doc_type, hash_value, qr_code, doc_id, student_id) "
                    + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";

            pst = conn.prepareStatement(sql);
            pst.setString(1, studentEmail);
            pst.setString(2, studentName);
            pst.setString(3, companyEmail);
            pst.setString(4, companyName);
            pst.setString(5, docType);
            pst.setString(6, hashValue);
            pst.setString(7, qrCode);
            pst.setString(8, doc_id);
            pst.setString(9, student_id);

            int row = pst.executeUpdate();

            if (row > 0) {

                // ------------------------------------------------------
                // 2️⃣ UPDATE STATUS → sent_to_company (3rd action)
                // ------------------------------------------------------
                String updateSQL = "UPDATE doc_requesting_mail "
                        + "SET status = 'sent_to_company' "
                        + "WHERE student_email = ? AND company_email = ? AND doc_id = ?";

                pstUpdate = conn.prepareStatement(updateSQL);
                pstUpdate.setString(1, studentEmail);
                pstUpdate.setString(2, companyEmail);
                pstUpdate.setString(3, doc_id);

                pstUpdate.executeUpdate();

                // SUCCESS
                request.getSession().setAttribute("qrSendSuccess",
                        "QR Code sent to " + companyName + " and status updated!");
                response.sendRedirect("company_doc_req.jsp");

            } else {
                request.getSession().setAttribute("qrSendError", "Failed to send QR code.");
                response.sendRedirect("company_doc_req.jsp");
            }

        } catch (Exception e) {
            e.printStackTrace();
            request.getSession().setAttribute("qrSendError", "Error: " + e.getMessage());
            response.sendRedirect("company_doc_req.jsp");

        } finally {
            try { if (pst != null) pst.close(); } catch (Exception ignored) {}
            try { if (pstUpdate != null) pstUpdate.close(); } catch (Exception ignored) {}
            try { if (conn != null) conn.close(); } catch (Exception ignored) {}
        }
    }
}
