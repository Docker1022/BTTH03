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
@WebServlet(urlPatterns = "/forget")
public class ForgetController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if (session != null && session.getAttribute("account") != null) {
            resp.sendRedirect(req.getContextPath() + "/waiting");
            return;
        }
        req.getRequestDispatcher("/views/forget.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        resp.setContentType("text/html");
        resp.setCharacterEncoding("UTF-8");
        req.setCharacterEncoding("UTF-8");

        String email = req.getParameter("email");
        String alertMsg = "";

        if (email == null || email.isEmpty() || !email.matches("^[^\s@]+@[^\s@]+\\.[^\s@]+$")) {
            alertMsg = "Vui lòng nhập email hợp lệ!";
            req.setAttribute("alert", alertMsg);
            req.getRequestDispatcher("/views/forget.jsp").forward(req, resp);
            return;
        }

        try {
            UserService service = new UserServiceImpl();
            String otp = service.generateOTP(email);
            if (otp != null) {
                HttpSession session = req.getSession();
                session.setAttribute("OTP_" + email, otp); 
                session.setMaxInactiveInterval(300); 
                session.setAttribute("lastEmail", email); 
                req.setAttribute("displayOtp", otp); 
                req.setAttribute("otpMessage", "Mã OTP của bạn là: " + otp + ". Vui lòng kiểm tra và nhập vào trang đặt lại mật khẩu.");
                req.getRequestDispatcher("/views/reset.jsp").forward(req, resp);
            } else {
                alertMsg = "Email không tồn tại!";
                req.setAttribute("alert", alertMsg);
                req.getRequestDispatcher("/views/forget.jsp").forward(req, resp);
            }
        } catch (Exception e) {
            e.printStackTrace();
            alertMsg = "Có lỗi xảy ra, vui lòng thử lại!";
            req.setAttribute("alert", alertMsg);
            req.getRequestDispatcher("/views/forget.jsp").forward(req, resp);
        }
    }
}