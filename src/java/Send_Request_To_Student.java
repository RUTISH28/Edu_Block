

import connection.Dbconnection;
import java.io.*;
import java.sql.*;
import javax.mail.*;
import javax.mail.internet.*;
import javax.servlet.*;
import javax.servlet.http.*;
import java.util.Properties;
import javax.servlet.annotation.WebServlet;
@WebServlet("/Send_Request_To_Student")
public class Send_Request_To_Student extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(true);

        int studentId = Integer.parseInt(request.getParameter("student_id"));
        String studentEmail = request.getParameter("student_email");
        String studentName = request.getParameter("student_name");
        String companyEmail = request.getParameter("company_email");
        String companyName = request.getParameter("company_name");
        String docType = request.getParameter("doc_type");
        String doc_id = request.getParameter("doc_id");
         String hash_value = request.getParameter("hash_value");
        
 Connection conn = null;
       PreparedStatement pstInsert = null;
        PreparedStatement pstUpdate = null;

        try {
            Dbconnection db = new Dbconnection();
            conn = db.getConnection();

                String sql = "INSERT INTO doc_requesting_mail (student_id, student_email, student_name, company_name, company_email, doc_type, requested_at,doc_id,hash_value,status) VALUES (?, ?, ?, ?, ?, ?, NOW(),?,?,'pending')";
            pstInsert = conn.prepareStatement(sql);
            pstInsert.setInt(1, studentId);
            pstInsert.setString(2, studentEmail);
            pstInsert.setString(3, studentName);
            pstInsert.setString(4, companyName);
            pstInsert.setString(5, companyEmail);
            pstInsert.setString(6, docType);
            pstInsert.setString(7, doc_id);
            pstInsert.setString(8, hash_value);
            
            
            
            int rows = pstInsert.executeUpdate();
            // Email notification to student
           if (rows > 0) {

                // -------------------------------------------------------
                // 2️⃣ AFTER INSERT → UPDATE STATUS TO requested
                // -------------------------------------------------------
                String updateSQL = "UPDATE doc_requesting_mail "
                        + "SET status='requested' "
                        + "WHERE student_email=? AND doc_id=? AND company_email=? "
                        + "ORDER BY id DESC LIMIT 1";

                pstUpdate = conn.prepareStatement(updateSQL);
                pstUpdate.setString(1, studentEmail);
                pstUpdate.setString(2, doc_id);
                pstUpdate.setString(3, companyEmail);
                pstUpdate.executeUpdate();

                // -------------------------------------------------------
                // 3️⃣ SEND EMAIL
                // -------------------------------------------------------
                sendEmail(studentEmail, companyName, companyEmail, docType);

                session.setAttribute("msg", "Document Request Sent Successfully!");
                response.sendRedirect("company_verification_results.jsp?msg=success");
            } else {
                session.setAttribute("msg", "Failed to send request.");
                response.sendRedirect("company_verification_results.jsp?msg=error");
            }

        } catch (Exception e) {
            e.printStackTrace();
            session.setAttribute("msg", "Requesting Error: " + e.getMessage());
            response.sendRedirect("company_verification_results.jsp?msg=error");

        } finally {
            try { if (pstInsert != null) pstInsert.close(); } catch (Exception ignored) {}
            try { if (pstUpdate != null) pstUpdate.close(); } catch (Exception ignored) {}
            try { if (conn != null) conn.close(); } catch (Exception ignored) {}
        }
    }

    private void sendEmail(String to, String companyName, String companyEmail, String docType) {
        final String from = "rasurirutish3@gmail.com"; // replace with sender mail
        final String password = "agqyhosfjbxbqvzk"; // enable less-secure apps or use App Password

        Properties props = new Properties();
        props.put("mail.smtp.host", "smtp.gmail.com");
        props.put("mail.smtp.port", "587");
        props.put("mail.smtp.auth", "true");
        props.put("mail.smtp.starttls.enable", "true");

        Session session = Session.getInstance(props, new javax.mail.Authenticator() {
            protected PasswordAuthentication getPasswordAuthentication() {
                return new PasswordAuthentication(from, password);
            }
        });

        try {
            Message message = new MimeMessage(session);
            message.setFrom(new InternetAddress(from));
            message.setRecipients(Message.RecipientType.TO, InternetAddress.parse(to));
            message.setSubject("Education Verify: New Document Request from " + companyName);
            message.setText("Dear Student,\n\n"
                    + companyName + " (" + companyEmail + ") has requested additional verification for your document: " + docType
                    + ". Please log in to your Education Verify dashboard to respond.\n\nThank you,\nEducation Verify Team");

            Transport.send(message);

        } catch (MessagingException e) {
            e.printStackTrace();
        }
    }
}
