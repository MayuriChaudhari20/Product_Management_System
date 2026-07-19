import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

public class ProductDAO {
    private String jdbcURL = "jdbc:mysql://localhost:3306/product";
    private String jdbcUsername = "root";
    private String jdbcPassword = "";
    private Connection jdbcConnection;

    public ProductDAO() {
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

    // Method to insert a new product
    public boolean insertProduct(Product product) {
        String sql = "INSERT INTO products\r\n"
        		+ //"(ProductName, Description, Category, Price, StockLevel, username)\r\n"
        		"(ProductName, Description, Category, Price, StockLevel)\r\n"
        		+ "VALUES (?, ?, ?, ?, ?)";
        boolean rowInserted = false;

        try {
            connect();
            PreparedStatement statement = jdbcConnection.prepareStatement(sql);
            statement.setString(1, product.getProductName());
            statement.setString(2, product.getDescription());
            statement.setString(3, product.getCategory());
            statement.setDouble(4, product.getPrice());
            statement.setInt(5, product.getStockLevel());

            rowInserted = statement.executeUpdate() > 0;

            statement.close();
            disconnect();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return rowInserted;
    }
}
