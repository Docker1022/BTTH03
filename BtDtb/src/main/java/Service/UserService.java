package Service;

import Test.User;

public interface UserService {
	// login
    User login(String username, String password) throws Exception;
    User get(String username) throws Exception;
    
    // register
    void insert(User user) throws Exception;
    boolean register(String username, String password, String email, String fullname, String phone) throws Exception;
    boolean checkExistEmail(String email) throws Exception;
    boolean checkExistUsername(String username) throws Exception;
    boolean checkExistPhone(String phone) throws Exception;
    
    // forget password
    String generateOTP(String email) throws Exception; // Trả về OTP mà controller sẽ xử lý
    boolean resetPassword(String email, String newPassword) throws Exception; // Cập nhật mật khẩu
}
