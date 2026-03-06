

import connection.Dbconnection;
import java.io.*;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/download_document")
public class DownloadDocumentServlet extends HttpServlet {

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

            // set mime type and headers
            String mime = getServletContext().getMimeType(file.getAbsolutePath());
            if (mime == null) mime = "application/octet-stream";

            response.setContentType(mime);
            response.setHeader("Content-Disposition", "attachment; filename=\"" + file.getName() + "\"");
            response.setContentLengthLong(file.length());

            // stream file
            try (BufferedInputStream in = new BufferedInputStream(new FileInputStream(file));
                 BufferedOutputStream out = new BufferedOutputStream(response.getOutputStream())) {

                byte[] buffer = new byte[4096];
                int read;
                while ((read = in.read(buffer)) != -1) {
                    out.write(buffer, 0, read);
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
