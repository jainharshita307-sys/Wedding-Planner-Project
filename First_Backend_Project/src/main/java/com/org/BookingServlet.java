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



@WebServlet("/BookingServlet")
public class BookingServlet extends HttpServlet {

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		String name = request.getParameter("name");
		String phone = request.getParameter("phone");
		String email = request.getParameter("email");
		String serviceName = request.getParameter("serviceName");
		String totalPrice = request.getParameter("totalPrice");
		String eventType = request.getParameter("eventType");
		String bookingDate = request.getParameter("bookingDate");
		String paymentMethod = request.getParameter("paymentMethod");
		String location = request.getParameter("location");
		String requirements = request.getParameter("requirements");

		try {

			Class.forName("com.mysql.cj.jdbc.Driver");

			Connection con = DriverManager.getConnection(
					"jdbc:mysql://localhost:3306/weddingplanner",
					"root",
					"root");

			PreparedStatement ps = con.prepareStatement(
					"insert into bookings(customer_name,phone,email,service_name,total_price,event_type,booking_date,payment_method,event_location,requirements) values(?,?,?,?,?,?,?,?,?,?)");

			ps.setString(1, name);
			ps.setString(2, phone);
			ps.setString(3, email);
			ps.setString(4, serviceName);
			ps.setDouble(5, Double.parseDouble(totalPrice));
			ps.setString(6, eventType);
			ps.setString(7, bookingDate);
			ps.setString(8, paymentMethod);
			ps.setString(9, location);
			ps.setString(10, requirements);

			ps.executeUpdate();

			response.sendRedirect("Success.jsp");

		} catch (Exception e) {
			e.printStackTrace();
		}

	}

}