package Service;

import java.sql.Date;	
import java.util.Random;

import Dao.UserDao;
import Dao.UserDaoImpl;
import Test.User;

public class UserServiceImpl implements UserService {
    UserDao userDao = new UserDaoImpl();
    private static final int OTP_LENGTH = 6;
    // login
    @Override
    public User login(String username, String password) throws Exception {
        User user = this.get(username);
        if (user != null && password.equals(user.getPassWord())) {  
            return user;
        }
        return null;
    }

    @Override
    public User get(String username) throws Exception {
        return userDao.get(username);
    }
    
    // register
    @Override
    public void insert(User user) throws Exception {
        userDao.insert(user);
    }

    @Override
    public boolean register(String username, String password, String email, String fullname, String phone) throws Exception {
        if (checkExistUsername(username) || checkExistEmail(email) || checkExistPhone(phone)) {
            return false;
        }
        long millis = System.currentTimeMillis();
        Date date = new Date(millis);
        User user = new User();
        user.setUserName(username);
        user.setPassWord(password);
        user.setEmail(email);
        user.setFullName(fullname);
        user.setPhone(phone);
        user.setCreatedDate(date);
        user.setRoleid(5); 
        user.setAvatar(null); 
        insert(user);
        return true;
    }

    @Override
    public boolean checkExistEmail(String email) throws Exception {
        return userDao.checkExistEmail(email);
    }

    @Override
    public boolean checkExistUsername(String username) throws Exception {
        return userDao.checkExistUsername(username);
    }

    @Override
    public boolean checkExistPhone(String phone) throws Exception {
        return userDao.checkExistPhone(phone);
    }
    
    // forget password
    @Override
    public String generateOTP(String email) throws Exception {
        User user = userDao.getByEmail(email);
        if (user == null) return null;
        return generateRandomOTP(); // Chỉ tạo OTP, không lưu session
    }

    @Override
    public boolean resetPassword(String email, String newPassword) throws Exception {
        User user = userDao.getByEmail(email);
        if (user == null) return false;
        user.setPassWord(newPassword);
        userDao.updatePassword(user);
        return true;
    }

    private String generateRandomOTP() {
        String numbers = "0123456789";
        Random random = new Random();
        StringBuilder otp = new StringBuilder();
        for (int i = 0; i < OTP_LENGTH; i++) {
            otp.append(numbers.charAt(random.nextInt(numbers.length())));
        }
        return otp.toString();
    }
}
