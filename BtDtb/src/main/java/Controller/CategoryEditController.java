package Controller;

import java.io.IOException;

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

@WebServlet(urlPatterns = "/admin/category/edit")
public class CategoryEditController extends HttpServlet {
    CategoryService categoryService = new CategoryServiceImpl();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession();
        User user = (User) session.getAttribute("account");
        if (user == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        int id = Integer.parseInt(req.getParameter("id"));
        try {
            Category category = categoryService.get(id);
            if (category.getUserId() != user.getId()) {
                resp.sendRedirect(req.getContextPath() + "/admin/category/list");
                return;
            }
            req.setAttribute("category", category);
            RequestDispatcher dispatcher = req.getRequestDispatcher("/views/admin/edit-category.jsp");
            dispatcher.forward(req, resp);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        resp.setCharacterEncoding("UTF-8");

        int id = Integer.parseInt(req.getParameter("id"));
        String name = req.getParameter("name");
        Part iconPart = req.getPart("icon");

        HttpSession session = req.getSession();
        User user = (User) session.getAttribute("account");
        if (user == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        try {
            Category category = categoryService.get(id);
            if (category.getUserId() != user.getId()) {
                resp.sendRedirect(req.getContextPath() + "/admin/category/list");
                return;
            }
            category.setCateName(name);

            String iconPath = category.getIcons();  
            if (iconPart != null && iconPart.getSize() > 0) {
                String fileName = Paths.get(iconPart.getSubmittedFileName()).getFileName().toString();
                Path uploadPath = Paths.get(req.getServletContext().getRealPath("/upload/icon"));
                if (!Files.exists(uploadPath)) {
                    Files.createDirectories(uploadPath);
                }
                iconPath = "/upload/icon/" + fileName;
                iconPart.write(uploadPath + "/" + fileName);
                category.setIcons(iconPath);
            }

            categoryService.edit(category);
            resp.sendRedirect(req.getContextPath() + "/admin/category/list");  
        } catch (Exception e) {
            e.printStackTrace();
            req.setAttribute("alert", "Lỗi hệ thống!");
            req.getRequestDispatcher("/views/admin/edit-category.jsp").forward(req, resp);
        }
    }
}