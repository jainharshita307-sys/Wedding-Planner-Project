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

@WebServlet("/DeleteEnquiryServlet")

public class DeleteEnquiryServlet
extends HttpServlet {

    protected void doGet(

    HttpServletRequest request,

    HttpServletResponse response)

    throws ServletException, IOException {

        int id =
        Integer.parseInt(
        request.getParameter("id"));

        try {

            Class.forName(
            "com.mysql.cj.jdbc.Driver");

            Connection con =
            DriverManager.getConnection(

            "jdbc:mysql://localhost:3306/weddingplanner",

            "root",

            "root"

            );

            PreparedStatement ps =
            con.prepareStatement(

            "delete from contact_enquiry where id=?"

            );

            ps.setInt(1,id);

            ps.executeUpdate();

            con.close();

            response.sendRedirect(
            "AdminDashboard.jsp");

        }

        catch(Exception e){

            e.printStackTrace();

        }

    }

}