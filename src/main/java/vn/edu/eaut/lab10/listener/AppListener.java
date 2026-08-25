package vn.edu.eaut.lab10.listener;

import jakarta.servlet.ServletContextEvent;
import jakarta.servlet.ServletContextListener;
import jakarta.servlet.annotation.WebListener;
import vn.edu.eaut.lab10.config.JPAUtil;
import vn.edu.eaut.lab10.model.Role;
import vn.edu.eaut.lab10.model.User;
import vn.edu.eaut.lab10.repository.UserRepository;

@WebListener
public class AppListener implements ServletContextListener {
    @Override
    public void contextInitialized(ServletContextEvent sce) {
        UserRepository repo = new UserRepository();
        // Khởi tạo tài khoản ADMIN mẫu nếu chưa tồn tại
        if (repo.findByEmail("admin@eaut.vn") == null) {
            User admin = new User();
            admin.setEmail("admin@eaut.vn");
            admin.setPassword("123456");
            admin.setFullName("Administrator");
            admin.setRole(Role.ADMIN);
            admin.setActive(true);
            repo.save(admin);
        }
    }

    @Override
    public void contextDestroyed(ServletContextEvent sce) {
        JPAUtil.shutdown();
    }
}