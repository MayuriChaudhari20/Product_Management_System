import java.io.IOException;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public class LoginServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private LoginDAO loginDAO;

    public void init() {
        loginDAO = new LoginDAO();
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Create a Login POJO and set its properties using the request parameters
        Login login = new Login();
        login.setUsername(request.getParameter("username"));
        login.setPassword(request.getParameter("password"));

        // Validate the login credentials
        boolean isValidUser = loginDAO.validate(login);

        if (isValidUser) {
            // If credentials are valid, redirect to home.jsp
            RequestDispatcher dispatcher = request.getRequestDispatcher("loginsuccess.jsp");
            dispatcher.forward(request, response);
        } else {
            // If credentials are invalid, redirect back to login.jsp
            RequestDispatcher dispatcher = request.getRequestDispatcher("login.jsp");
            dispatcher.forward(request, response);
        }
    }
}
