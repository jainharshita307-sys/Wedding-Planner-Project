package com.org;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;



@WebServlet("/ContactServlet")
public class ContactServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String name = request.getParameter("name");

        String email = request.getParameter("email");

        String phone = request.getParameter("phone");

        String eventType =
                request.getParameter("eventType");

        String message =
                request.getParameter("message");

        try {

            Class.forName(
            "com.mysql.cj.jdbc.Driver");

            Connection con =
            DriverManager.getConnection(
            "jdbc:mysql://localhost:3306/weddingplanner",
            "root",
            "root"
            );

            String query =
            "insert into contact_enquiry(name,email,phone,eventType,message) values(?,?,?,?,?)";

            PreparedStatement ps =
            con.prepareStatement(query);

            ps.setString(1, name);

            ps.setString(2, email);

            ps.setString(3, phone);

            ps.setString(4, eventType);

            ps.setString(5, message);

            ps.executeUpdate();

            con.close();

            response.sendRedirect(
            "ContactSuccess.jsp");

        }

        catch(Exception e) {

            e.printStackTrace();

            response.getWriter().println(
            "Database Error");

        }

    }

}