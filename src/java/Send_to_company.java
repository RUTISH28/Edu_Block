// 🔁 Change this to your package

import connection.Dbconnection;
import java.io.IOException;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/Send_to_company")
public class Send_to_company extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html;charset=UTF-8");
        HttpSession session = request.getSession(true);

        Connection conn = null;
        PreparedStatement pst = null;
        ResultSet rs = null;

        try {
            // ✅ Read parameters from JSP
            String requestIdStr = request.getParameter("request_id");
            int requestId = (requestIdStr != null && !requestIdStr.isEmpty()) ? Integer.parseInt(requestIdStr) : 0;

            int studentId = Integer.parseInt(request.getParameter("student_id"));
            int collegeId = Integer.parseInt(request.getParameter("college_id"));
            String collegeEmail = request.getParameter("college_email");

            // ✅ Initialize variables
            String studentName = "";
            String studentEmail = "";
            String uniRollNo = "";
            String institution = "";
            String branch = "";
            String passedOut = "";
            String docType = "";
            String filePath = "";
            String hashValue = "";
            String companyName = "";
            String companyEmail = "";
            String doc_id=request.getParameter("docIdParam");

            Dbconnection db = new Dbconnection();
            conn = db.getConnection();

            // ✅ Step 1: Fetch verification request to get company details + doc_id
            pst = conn.prepareStatement("SELECT company_name, company_email, doc_id FROM verification_requests WHERE id = ?");
            pst.setInt(1, requestId);
            rs = pst.executeQuery();

            int docId = 0;
            if (rs.next()) {
                companyName = rs.getString("company_name");
                companyEmail = rs.getString("company_email");
                docId = rs.getInt("doc_id");
            }
            rs.close();
            pst.close();

            if (docId == 0) {
                session.setAttribute("msg", "No document found for this verification request!");
                response.sendRedirect("View_company_req.jsp?status=nodoc");
                return;
            }

            // ✅ Step 2: Fetch document details from student_documents using doc_id
            pst = conn.prepareStatement("SELECT * FROM student_documents WHERE id = ?");
            pst.setInt(1, docId);
            rs = pst.executeQuery();

            if (rs.next()) {
                studentName = rs.getString("student_name");
                studentEmail = rs.getString("email");
                uniRollNo = rs.getString("uni_roll_no");
                institution = rs.getString("institution");
                branch = rs.getString("branch");
                passedOut = rs.getString("passedout_yr");
                docType = rs.getString("doc_type");
                filePath = rs.getString("file_path");
                hashValue = rs.getString("hash_value");
            } else {
                session.setAttribute("msg", "No student document found for this request!");
                response.sendRedirect("View_company_req.jsp?status=nodata");
                return;
            }
            rs.close();
            pst.close();

            // ✅ Step 3: Update verification_requests table (mark as "Sent to Company")
            pst = conn.prepareStatement("UPDATE verification_requests SET status = 'Sent to company' WHERE id = ?");
            pst.setInt(1, requestId);
            pst.executeUpdate();
            pst.close();

            // ✅ Step 4: Insert verified record into company_verification_results (or similar)
            pst = conn.prepareStatement(
                "INSERT INTO company_verification_results (" +
                "request_id, student_id, student_name, student_email, uni_roll_no, institution, branch, passedout_yr, " +
                "college_id, college_email, company_name, company_email, doc_type, file_path, hash_value, sent_at,doc_id) " +
                "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, NOW(),?)"
            );

            pst.setInt(1, requestId);
            pst.setInt(2, studentId);
            pst.setString(3, studentName);
            pst.setString(4, studentEmail);
            pst.setString(5, uniRollNo);
            pst.setString(6, institution);
            pst.setString(7, branch);
            pst.setString(8, passedOut);
            pst.setInt(9, collegeId);
            pst.setString(10, collegeEmail);
            pst.setString(11, companyName);
            pst.setString(12, companyEmail);
            pst.setString(13, docType);
            pst.setString(14, filePath);
            pst.setString(15, hashValue);
            pst.setString(16, doc_id);
            pst.executeUpdate();
            pst.close();

            // ✅ Step 5: Redirect with success
            session.setAttribute("msg", "Document & hash value successfully sent to company!");
            response.sendRedirect("View_company_req.jsp?status=success");

        } catch (Exception e) {
            e.printStackTrace();
            session.setAttribute("msg", "Error occurred: " + e.getMessage());
            response.sendRedirect("View_company_req.jsp?status=error");
        } finally {
            try { if (rs != null) rs.close(); } catch (Exception ignored) {}
            try { if (pst != null) pst.close(); } catch (Exception ignored) {}
            try { if (conn != null) conn.close(); } catch (Exception ignored) {}
        }
    }
}
