import connection.Dbconnection;
import java.io.*;
import java.security.MessageDigest;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import com.google.zxing.*;
import com.google.zxing.qrcode.QRCodeWriter;
import com.google.zxing.client.j2se.MatrixToImageWriter;
import com.google.zxing.common.BitMatrix;
import java.awt.image.BufferedImage;
import java.util.Properties;
import javax.imageio.ImageIO;
import javax.mail.Message;
import javax.mail.PasswordAuthentication;
import javax.mail.Session;
import javax.mail.Transport;
import javax.mail.internet.InternetAddress;
import javax.mail.internet.MimeMessage;

@WebServlet("/Upload_student_details")
@MultipartConfig(maxFileSize = 1024 * 1024 * 50)
public class Upload_student_details extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");
        HttpSession session = request.getSession(false);
        PrintWriter out = response.getWriter();

        if (session == null || session.getAttribute("id") == null) {
            out.println("<script>alert('Session expired. Please login.'); window.location='college_login.jsp';</script>");
            return;
        }

        Integer collegeId = (Integer) session.getAttribute("id");
        String collegeEmail = (String) session.getAttribute("email");

        String uniRollNo = request.getParameter("uni_roll_no");
        String cid_value = request.getParameter("cid_value");
        String docType = request.getParameter("doc_type");
        Part filePart = request.getPart("document");

        if (uniRollNo == null || uniRollNo.trim().isEmpty()) {
            out.println("<script>alert('University register number is required'); history.back();</script>");
            return;
        }
        if (filePart == null || filePart.getSize() == 0) {
            out.println("<script>alert('Please select a file to upload'); history.back();</script>");
            return;
        }

        Connection conn = null;
        PreparedStatement pst = null;
        ResultSet rs = null;

        try {
            Dbconnection db = new Dbconnection();
            conn = db.getConnection();

            // Verify student exists
            pst = conn.prepareStatement("SELECT id, name, email, institution, branch, passedout_yr FROM student_register WHERE uni_num = ?");
            pst.setString(1, uniRollNo);
            rs = pst.executeQuery();

            if (!rs.next()) {
                out.println("<script>alert('No student found for the given university registered number.'); history.back();</script>");
                return;
            }

            int studentId = rs.getInt("id");
            String studentName = rs.getString("name");
            String studentEmail = rs.getString("email");
            String institution = rs.getString("institution");
            String branch = rs.getString("branch");
            String passedOut = rs.getString("passedout_yr");

            rs.close();
            pst.close();

            // Save uploaded file
            File uploadDir = determineUploadDirectory(request);
            if (!uploadDir.exists()) uploadDir.mkdirs();

            String submittedName = new File(filePart.getSubmittedFileName()).getName();
            String savedFileName = System.currentTimeMillis() + "_" + submittedName;
            File savedFile = new File(uploadDir, savedFileName);

            try (InputStream is = filePart.getInputStream(); FileOutputStream fos = new FileOutputStream(savedFile)) {
                byte[] buffer = new byte[4096];
                int read;
                while ((read = is.read(buffer)) != -1) {
                    fos.write(buffer, 0, read);
                }
            }

            // Compute SHA-512
            String hash = computeSHA512(savedFile);

            // Check duplicates
            pst = conn.prepareStatement("SELECT id FROM student_documents WHERE hash_value = ?");
            pst.setString(1, hash);
            rs = pst.executeQuery();
            if (rs.next()) {
                savedFile.delete();
                out.println("<script>alert('This document already exists in the system.'); history.back();</script>");
                return;
            }
            rs.close();
            pst.close();

            // Generate QR CODE with all student details
            // Generate QR CODE with all student details in human-readable format
String qrData = "University Register No: " + uniRollNo + "\n"
        + "Student Name: " + studentName + "\n"
        + "Email: " + studentEmail + "\n"
        + "Institution: " + institution + "\n"
        + "Branch: " + branch + "\n"
        + "Passed Out Year: " + passedOut + "\n"
        + "Document Type: " + docType + "\n"
         + "cid_value: " + cid_value + "\n"
        + "Hash: " + hash;

byte[] qrBytes = generateQRBytes(qrData);


            // Insert record with QR BLOB
            pst = conn.prepareStatement(
                    "INSERT INTO student_documents (uni_roll_no, student_name, email, institution, branch, passedout_yr, doc_type, file_path, hash_value, uploaded_at, student_id, college_id, college_email, qr_bytes,cid_value) "
                            + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, NOW(), ?, ?, ?, ?,?)"
            );
            pst.setString(1, uniRollNo);
            pst.setString(2, studentName);
            pst.setString(3, studentEmail);
            pst.setString(4, institution);
            pst.setString(5, branch);
            pst.setString(6, passedOut);
            pst.setString(7, docType);
            pst.setString(8, savedFile.getAbsolutePath());
            pst.setString(9, hash);
            pst.setInt(10, studentId);
            pst.setInt(11, collegeId);
            pst.setString(12, collegeEmail);
            pst.setBytes(13, qrBytes); // store full details QR
            pst.setString(14, cid_value);

            int rows = pst.executeUpdate();

            if (rows > 0) {
                sendEmailNotification(studentEmail, studentName, docType, collegeEmail, institution);
                session.setAttribute("msg", "Upload successful with full details QR stored!");
                response.sendRedirect("Upload_student_details.jsp");
            } else {
                savedFile.delete();
                out.println("<script>alert('Upload failed. Try again.'); history.back();</script>");
            }

        } catch (Exception e) {
            e.printStackTrace();
            out.println("<script>alert('Server error: " + e.getMessage().replace("'", "") + "'); history.back();</script>");
        } finally {
            try { if (rs != null) rs.close(); } catch (Exception ignore) {}
            try { if (pst != null) pst.close(); } catch (Exception ignore) {}
            try { if (conn != null) conn.close(); } catch (Exception ignore) {}
        }
    }

    private File determineUploadDirectory(HttpServletRequest request) {
        String webappUploads = request.getServletContext().getRealPath("/uploads");
        File f = new File(webappUploads);
        if (!f.exists()) f.mkdirs();
        return f;
    }

    private String computeSHA512(File file) throws Exception {
        MessageDigest md = MessageDigest.getInstance("SHA-512");
        try (InputStream fis = new FileInputStream(file)) {
            byte[] buffer = new byte[4096];
            int read;
            while ((read = fis.read(buffer)) != -1) md.update(buffer, 0, read);
        }
        byte[] digest = md.digest();
        StringBuilder sb = new StringBuilder();
        for (byte b : digest) sb.append(String.format("%02x", b));
        return sb.toString();
    }

    private byte[] generateQRBytes(String data) throws Exception {
        QRCodeWriter qrWriter = new QRCodeWriter();
        BitMatrix bitMatrix = qrWriter.encode(data, BarcodeFormat.QR_CODE, 250, 250);
        BufferedImage qrImage = MatrixToImageWriter.toBufferedImage(bitMatrix);

        ByteArrayOutputStream baos = new ByteArrayOutputStream();
        ImageIO.write(qrImage, "png", baos);
        return baos.toByteArray();
    }
    private void sendEmailNotification(String toEmail, String studentName, String docType, String collegeEmail, String institution) {
        final String fromEmail = "rasurirutish3@gmail.com";  // 🔹 replace with your sender email
        final String password = "agqyhosfjbxbqvzk";     // 🔹 Gmail App Password (not normal password)

       
        Properties props = new Properties();
        props.put("mail.smtp.host", "smtp.gmail.com");
        props.put("mail.smtp.port", "587");
        props.put("mail.smtp.auth", "true");
        props.put("mail.smtp.starttls.enable", "true");

        Session mailSession = Session.getInstance(props, new javax.mail.Authenticator() {
            protected PasswordAuthentication getPasswordAuthentication() {
                return new PasswordAuthentication(fromEmail, password);
            }
        });

        try {
            Message msg = new MimeMessage(mailSession);
            msg.setFrom(new InternetAddress(fromEmail, institution + " - Verification System"));
            msg.setRecipients(Message.RecipientType.TO, InternetAddress.parse(toEmail));
            msg.setSubject("Your " + docType + " has been uploaded by " + institution);
            msg.setText("Dear " + studentName + ",\n\n"
                    + "We are pleased to inform you that your " + docType + " has been successfully uploaded by the college management.\n\n"
                    + "You can now log in to your student portal and view your verified document.\n\n"
                    + "Best regards,\n"
                    + institution + " Verification Team\n"
                    + "Uploaded by: " + collegeEmail);

            Transport.send(msg);
            System.out.println("✅ Mail sent successfully to " + toEmail);

        } catch (Exception e) {
            e.printStackTrace();
            System.out.println("❌ Mail failed: " + e.getMessage());
        }
    }
}
