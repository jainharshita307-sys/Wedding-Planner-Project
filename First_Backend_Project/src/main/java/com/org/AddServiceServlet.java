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

@WebServlet("/AddServiceServlet")

public class AddServiceServlet
extends HttpServlet {

protected void doPost(

HttpServletRequest request,

HttpServletResponse response)

throws ServletException, IOException {

String serviceName =
request.getParameter("serviceName");

String price =
request.getParameter("price");

String image =
request.getParameter("image");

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

"insert into services(service_name,price,image) values(?,?,?)"

);

ps.setString(1, serviceName);

ps.setDouble(2,
Double.parseDouble(price));

ps.setString(3, image);

ps.executeUpdate();

con.close();

response.sendRedirect(
"AdminDashboard.jsp");

}

catch(Exception e){

e.printStackTrace();

response.getWriter().println(e);

}

}

}