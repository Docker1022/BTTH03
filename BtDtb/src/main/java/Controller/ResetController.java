package Controller;

import java.io.IOException;		
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import Service.UserService;
import Service.UserServiceImpl;

@SuppressWarnings("serial")
@WebServlet(urlPatterns = "/reset")
public class ResetController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if (session != null && session.getAttribute("account") != null) {
            resp.sendRedirect(req.getContextPath() + "/waiting");
            return;
        }
        req.getRequestDispatcher("/views/reset.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        resp.setContentType("text/html");
        resp.setCharacterEncoding("UTF-8");
        req.setCharacterEncoding("UTF-8");

        String email = (String) req.getSession().getAttribute("lastEmail"); 
        String otp = req.getParameter("otp");
        String newPassword = req.getParameter("newPassword");
        String confirmPassword = req.getParameter("confirmPassword");
        String alertMsg = "";

        if (!newPassword.equals(confirmPassword)) {
            alertMsg = "Mật khẩu không khớp!";
            req.setAttribute("alert", alertMsg);
            req.getRequestDispatcher("/views/reset.jsp").forward(req, resp);
            return;
        }

        try {
            UserService service = new UserServiceImpl();
            HttpSession session = req.getSession(false);
            String storedOTP = (String) session.getAttribute("OTP_" + email);
            if (storedOTP != null && storedOTP.equals(otp)) {
                if (service.resetPassword(email, newPassword)) {
                    session.removeAttribute("OTP_" + email);
                    alertMsg = "Đặt lại mật khẩu thành công! Vui lòng đăng nhập lại.";
                    req.setAttribute("alert", alertMsg);
                    resp.sendRedirect(req.getContextPath() + "/login");
                } else {
                    alertMsg = "Lỗi khi cập nhật mật khẩu!";
                    req.setAttribute("alert", alertMsg);
                    req.getRequestDispatcher("/views/reset.jsp").forward(req, resp);
                }
            } else {
                alertMsg = "Mã OTP không đúng hoặc đã hết hạn!";
                req.setAttribute("alert", alertMsg);
                req.getRequestDispatcher("/views/reset.jsp").forward(req, resp);
            }
        } catch (Exception e) {
            e.printStackTrace();
            alertMsg = "Có lỗi xảy ra, vui lòng thử lại!";
            req.setAttribute("alert", alertMsg);
            req.getRequestDispatcher("/views/reset.jsp").forward(req, resp);
        }
    }
}
