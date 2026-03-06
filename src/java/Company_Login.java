
import connection.Dbconnection;
import java.io.IOException;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/Company_Login")
public class Company_Login extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String otpEntered = request.getParameter("otp");

        try {
            // ✅ Verify OTP
            Object otpSession = session.getAttribute("otp");
            Object emailSession = session.getAttribute("email");

            if (otpSession == null || emailSession == null || !email.equals(emailSession.toString())) {
                session.setAttribute("msg", "Invalid session or OTP expired!");
                response.sendRedirect("student_login.jsp");
                return;
            }

            if (!otpEntered.equals(otpSession.toString())) {
                session.setAttribute("msg", "Invalid OTP!");
                response.sendRedirect("Company_Login.jsp?otp=sent&email=" + email);
                return;
            }

            // ✅ Check password
            Dbconnection db = new Dbconnection();
            Connection conn = db.getConnection();
            PreparedStatement pst = conn.prepareStatement(
                "SELECT * FROM company_register WHERE email=? AND password=?"
            );
            pst.setString(1, email);
            pst.setString(2, password);
            ResultSet rs = pst.executeQuery();

            if (rs.next()) {
                // ✅ Login success
                int id=rs.getInt("id");
                session.setAttribute("id",id);
                System.out.println("Id:"+id);
                String company_name=rs.getString("company_name");
                session.setAttribute("company_name", company_name);
                 System.out.println("company_name:"+company_name);
              session.setAttribute("email", email);
                session.setAttribute("msg","Successfully Login");
                // Clear OTP
                session.removeAttribute("otp");
                

                response.sendRedirect("Company_Home.jsp");
            } else {
                session.setAttribute("msg", "Invalid password!");
                response.sendRedirect("Company_Login.jsp?otp=sent&email=" + email);
            }

        } catch (Exception e) {
            e.printStackTrace();
            session.setAttribute("msg", "Login error occurred!");
            response.sendRedirect("Company_Login.jsp");
        }
    }
}
