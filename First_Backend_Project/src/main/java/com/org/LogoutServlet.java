package com.org;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/LogoutServlet")
public class LogoutServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        // Get Existing Session
        HttpSession session = request.getSession(false);

        // Destroy Session
        if(session != null){

            session.invalidate();
        }

        // Redirect to Login Page
        response.sendRedirect("Login.jsp?logout=success");
    }
}