package com.demo;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import org.springframework.context.ApplicationContext;
import org.springframework.context.support.ClassPathXmlApplicationContext;

public class DeleteServlet extends HttpServlet {

    private ApplicationContext context;
    private DBConnection dbConnection;

    @Override
    public void init() throws ServletException {
        // Initialize Spring context once when servlet loads
        context = new ClassPathXmlApplicationContext("Config.xml");
        // Get the DBConnection bean from Spring
        dbConnection = (DBConnection) context.getBean("dbConnection");
    }

    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws IOException {

        HttpSession session = request.getSession();

        int id = (int)session.getAttribute("id");

        try {

            Connection con = dbConnection.getConnection();

            String sql = "DELETE FROM users WHERE id=?";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setInt(1, id);

            ps.executeUpdate();

            session.invalidate();

            response.sendRedirect("register");

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}