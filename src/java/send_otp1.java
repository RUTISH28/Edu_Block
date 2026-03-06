import connection.Dbconnection;
import java.io.IOException;
import java.sql.*;
import java.util.*;
import javax.mail.*;
import javax.mail.internet.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/send_otp1")
public class send_otp1 extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");
        HttpSession session = request.getSession();

        try {
            Dbconnection db = new Dbconnection();
            Connection conn = db.getConnection();

            PreparedStatement pst = conn.prepareStatement("SELECT * FROM college_register WHERE email=?");
            pst.setString(1, email);
            ResultSet rs = pst.executeQuery();

            if (rs.next()) {
                // ✅ Generate OTP
                Random rand = new Random();
                int otp = 100000 + rand.nextInt(900000);

                // ✅ Store OTP temporarily in session
                session.setAttribute("otp", otp);
                session.setAttribute("email", email);
                if(email!=null)
                {
                    session.setAttribute("msg","Otp Sent To Registered Mail.!");
                }
                

                // ✅ Print OTP in NetBeans console (for debugging)
                System.out.println("Generated OTP for " + email + " is: " + otp);

                // ✅ Send OTP via email
                String to = email;
                String subject = "Your EduVerify Login OTP";
                String messageText = "Dear Student,\n\nYour OTP for login is: " + otp + "\n\nRegards,\nEduVerify System";

                // --- Configure JavaMail ---
                String from = "rasurirutish3@gmail.com"; // Replace with your mail
                String password = "agqyhosfjbxbqvzk";   // App Password

                Properties props = new Properties();
                props.put("mail.smtp.host", "smtp.gmail.com");
                props.put("mail.smtp.port", "587");
                props.put("mail.smtp.auth", "true");
                props.put("mail.smtp.starttls.enable", "true");

                Session mailSession = Session.getInstance(props, new Authenticator() {
                    @Override
                    protected PasswordAuthentication getPasswordAuthentication() {
                        return new PasswordAuthentication(from, password);
                    }
                });

                Message msg = new MimeMessage(mailSession);
                msg.setFrom(new InternetAddress(from));
                msg.setRecipient(Message.RecipientType.TO, new InternetAddress(to));
                msg.setSubject(subject);
                msg.setText(messageText);

                Transport.send(msg);

                // ✅ Redirect to OTP entry page
                response.sendRedirect("College_login.jsp?otp=sent&email=" + email);

            } else {
                session.setAttribute("msg", "Email not registered!");
                response.sendRedirect("College_login.jsp");
            }

        } catch (Exception e) {
            e.printStackTrace();
            session.setAttribute("msg", "Error sending OTP. Try again.");
            response.sendRedirect("College_login.jsp");
        }
    }
}
