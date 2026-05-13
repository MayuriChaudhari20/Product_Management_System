import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class LoginDAO {
    private String jdbcURL = "jdbc:mysql://localhost:3306/product";
    private String jdbcUsername = "root";
    private String jdbcPassword = "";
    private Connection jdbcConnection;

    public LoginDAO() {
        try {
            // Load the JDBC driver
            Class.forName("com.mysql.jdbc.Driver");
        } catch (ClassNotFoundException e) {
            e.printStackTrace();
        }
    }

    // Method to establish connection
    protected void connect() throws Exception {
        if (jdbcConnection == null || jdbcConnection.isClosed()) {
            jdbcConnection = DriverManager.getConnection(jdbcURL, jdbcUsername, jdbcPassword);
        }
    }

    // Method to disconnect
    protected void disconnect() throws Exception {
        if (jdbcConnection != null && !jdbcConnection.isClosed()) {
            jdbcConnection.close();
        }
    }

    // Method to validate login credentials
    public boolean validate(Login login) {
        String sql = "SELECT * FROM Users WHERE Username = ? AND Password = ?";
        boolean isValid = false;

        try {
            connect();
            PreparedStatement statement = jdbcConnection.prepareStatement(sql);
            statement.setString(1, login.getUsername());
            statement.setString(2, login.getPassword());

            ResultSet resultSet = statement.executeQuery();
            isValid = resultSet.next();

            resultSet.close();
            statement.close();
            disconnect();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return isValid;
    }
}
