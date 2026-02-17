package midterm.aa.controller;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import midterm.aa.model.EmploymentApplication;

@WebServlet("/RegisterServlet")
public class RegisterServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Fetch values (controller requirement)
        String fullName = request.getParameter("fullName");
        String contactNumber = request.getParameter("contactNumber");
        String email = request.getParameter("email");
        String dateAvailable = request.getParameter("dateAvailable");
        String salary = request.getParameter("salary");

        EmploymentApplication app = new EmploymentApplication(fullName, contactNumber, email, dateAvailable, salary);

        request.setAttribute("app", app);
        request.getRequestDispatcher("/confirmation.jsp").forward(request, response);
    }
}
