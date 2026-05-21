package com.org;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/LoginServlet")

public class LoginServlet extends HttpServlet {

    protected void doPost(

    HttpServletRequest request,

    HttpServletResponse response)

    throws ServletException, IOException {

        String email =
        request.getParameter("email");

        String password =
        request.getParameter("password");

        String role =
        request.getParameter("role");

        try {

            /* ================= ADMIN LOGIN ================= */

            if(role.equals("admin")) {

                if(email.equals("admin@gmail.com")
                &&
                password.equals("admin123")) {

                    HttpSession session =
                    request.getSession();

                    session.setAttribute(
                    "admin",
                    "Administrator");

                    session.setAttribute(
                    "role",
                    "admin");

                    response.sendRedirect(
                    "AdminDashboard.jsp");

                }

                else {

                    response.sendRedirect(
                    "Login.jsp?error=1");

                }

            }

            /* ================= USER LOGIN ================= */

            else {

                Class.forName(
                "com.mysql.cj.jdbc.Driver");

                Connection con =
                DriverManager.getConnection(

                "jdbc:mysql://localhost:3306/weddingplanner",

                "root",

                "root"

                );

                String query =
                "select * from users where email=? and password=?";

                PreparedStatement ps =
                con.prepareStatement(query);

                ps.setString(1,email);

                ps.setString(2,password);

                ResultSet rs =
                ps.executeQuery();

                if(rs.next()) {

                    HttpSession session =
                    request.getSession();

                    session.setAttribute(
                    "user",
                    rs.getString("name"));

                    session.setAttribute(
                    "role",
                    "user");

                    response.sendRedirect(
                    "index.jsp");

                }

                else {

                    response.sendRedirect(
                    "Login.jsp?error=1");

                }

                con.close();

            }

        }

        catch(Exception e) {

            e.printStackTrace();

        }

    }

}