package Controller;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import jakarta.servlet.http.Part;
import Test.Category;
import Test.User;
import Service.CategoryService;
import Service.CategoryServiceImpl;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;

@WebServlet(urlPatterns = "/admin/category/add")
public class CategoryAddController extends HttpServlet {
    CategoryService categoryService = new CategoryServiceImpl();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession();
        if (session.getAttribute("account") == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }
        RequestDispatcher dispatcher = req.getRequestDispatcher("/views/admin/add-category.jsp");
        dispatcher.forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        resp.setCharacterEncoding("UTF-8");

        String name = req.getParameter("name"); 
        System.out.println("Received name: " + name); 
        Part iconPart = req.getPart("icon");

        HttpSession session = req.getSession();
        User user = (User) session.getAttribute("account");
        System.out.println("User session: " + (user != null ? user.getId() : "null"));
        if (user == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }
        int userId = user.getId();

        String iconPath = "";
        if (iconPart != null && iconPart.getSize() > 0) {
            String fileName = Paths.get(iconPart.getSubmittedFileName()).getFileName().toString();
            Path uploadPath = Paths.get(req.getServletContext().getRealPath("/upload/icon"));
            System.out.println("Upload path: " + uploadPath.toString()); 
            try {
                if (!Files.exists(uploadPath)) {
                    Files.createDirectories(uploadPath);
                }
                iconPath = "/upload/icon/" + fileName;
                iconPart.write(uploadPath + "/" + fileName);
                System.out.println("File uploaded to: " + iconPath); 
            } catch (IOException e) {
                e.printStackTrace();
                req.setAttribute("alert", "Lỗi upload file: " + e.getMessage());
                req.getRequestDispatcher("/views/admin/add-category.jsp").forward(req, resp);
                return;
            }
        }

        if (name == null || name.trim().isEmpty()) {
            req.setAttribute("alert", "Tên category không được để trống!");
            req.getRequestDispatcher("/views/admin/add-category.jsp").forward(req, resp);
            return;
        }

        Category category = new Category();
        category.setCateName(name);
        category.setIcons(iconPath);
        category.setUserId(userId);
        System.out.println("Category to insert: " + category.getCateName() + ", userId: " + userId); 

        try {
            categoryService.insert(category);
            System.out.println("Insert completed for category: " + name); 
            resp.sendRedirect(req.getContextPath() + "/admin/category/list"); 
        } catch (Exception e) {
            e.printStackTrace();
            req.setAttribute("alert", "Lỗi hệ thống: " + e.getMessage());
            req.getRequestDispatcher("/views/admin/add-category.jsp").forward(req, resp);
        }
    }
}