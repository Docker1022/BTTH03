package Dao;

import Test.User;

public interface UserDao {
	// login
    User get(String username) throws Exception;
    
    // register
    void insert(User user) throws Exception;
    boolean checkExistEmail(String email) throws Exception;
    boolean checkExistUsername(String username) throws Exception;
    boolean checkExistPhone(String phone) throws Exception;
    
    // forget password
    User getByEmail(String email) throws Exception;
    void updatePassword(User user) throws Exception;
}