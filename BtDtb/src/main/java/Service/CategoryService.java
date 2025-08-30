package Service;

import java.util.List;
import Test.Category;

public interface CategoryService {
    void insert(Category category) throws Exception;
    void edit(Category category) throws Exception;
    void delete(int id) throws Exception;
    Category get(int id) throws Exception;
    Category get(String name) throws Exception;
    List<Category> getAll() throws Exception;
    List<Category> search(String keyword) throws Exception;
    List<Category> getByUserId(int userId) throws Exception;
}