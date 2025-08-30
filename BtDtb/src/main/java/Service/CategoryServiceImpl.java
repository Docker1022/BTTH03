package Service;

import Dao.CategoryDao;	
import Dao.CategoryDaoImpl;
import Test.Category;

import java.util.List;

public class CategoryServiceImpl implements CategoryService {
    CategoryDao categoryDao = new CategoryDaoImpl();
    

    @Override
    public void insert(Category category) throws Exception {
        categoryDao.insert(category); 
    }

    @Override
    public void edit(Category category) throws Exception {
        categoryDao.edit(category);
    }

    @Override
    public void delete(int id) throws Exception {
        categoryDao.delete(id);
    }

    @Override
    public Category get(int id) throws Exception {
        return categoryDao.get(id);
    }

    @Override
    public Category get(String name) throws Exception {
        return categoryDao.get(name);
    }

    @Override
    public List<Category> getAll() throws Exception {
        return categoryDao.getAll();
    }

    @Override
    public List<Category> search(String keyword) throws Exception {
        return categoryDao.search(keyword);
    }

    @Override
    public List<Category> getByUserId(int userId) throws Exception {
        return categoryDao.getByUserId(userId);
    }
}