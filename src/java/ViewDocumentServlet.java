

import connection.Dbconnection;
import java.io.*;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/view_document")
public class ViewDocumentServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String idParam = request.getParameter("id");
        if (idParam == null) {
            response.getWriter().println("Missing document id.");
            return;
        }

        Connection conn = null;
        PreparedStatement pst = null;
        ResultSet rs = null;

        try {
            Dbconnection db = new Dbconnection();
            conn = db.getConnection();
            pst = conn.prepareStatement("SELECT file_path FROM student_documents WHERE id = ?");
            pst.setInt(1, Integer.parseInt(idParam));
            rs = pst.executeQuery();

            if (!rs.next()) {
                response.getWriter().println("Document not found.");
                return;
            }

            String filePath = rs.getString("file_path");
            File file = new File(filePath);

            if (!file.exists()) {
                response.getWriter().println("File not found on server.");
                return;
            }

            // Get MIME type
            String mimeType = getServletContext().getMimeType(file.getName());
            if (mimeType == null) {
                mimeType = "application/octet-stream";
            }

            // Set content type and disposition (inline for viewing)
            response.setContentType(mimeType);
            response.setHeader("Content-Disposition", "inline; filename=\"" + file.getName() + "\"");
            response.setContentLengthLong(file.length());

            // Stream the file to browser
            try (BufferedInputStream in = new BufferedInputStream(new FileInputStream(file));
                 BufferedOutputStream out = new BufferedOutputStream(response.getOutputStream())) {

                byte[] buffer = new byte[4096];
                int bytesRead;
                while ((bytesRead = in.read(buffer)) != -1) {
                    out.write(buffer, 0, bytesRead);
                }
                out.flush();
            }

        } catch (Exception e) {
            e.printStackTrace(response.getWriter());
        } finally {
            try { if (rs != null) rs.close(); } catch (Exception ignore) {}
            try { if (pst != null) pst.close(); } catch (Exception ignore) {}
            try { if (conn != null) conn.close(); } catch (Exception ignore) {}
        }
    }
}
