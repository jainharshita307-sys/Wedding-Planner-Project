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

@WebServlet("/RegisterServlet")
public class RegisterServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String name=request.getParameter("name");
        String email=request.getParameter("email");
        String password=request.getParameter("password");

        try {

            Class.forName("com.mysql.cj.jdbc.Driver");

            Connection con=DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/weddingplanner",
                    "root",
                    "root");

            String query=
                    "INSERT INTO users(name,email,password) VALUES(?,?,?)";

            PreparedStatement ps=
                    con.prepareStatement(query);

            ps.setString(1, name);
            ps.setString(2, email);
            ps.setString(3, password);

            int i=ps.executeUpdate();

            if(i>0){

            	response.sendRedirect("Login.jsp?register=success");

            }else{

                response.sendRedirect("Register.jsp");
            }

            con.close();

        } catch (Exception e) {

            e.printStackTrace();

            response.getWriter().println(e);
        }
    }
}
