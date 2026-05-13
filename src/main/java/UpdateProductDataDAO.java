import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;

public class UpdateProductDataDAO {

    // Database connection parameters
    private final String jdbcURL = "jdbc:mysql://localhost:3306/product";
    private final String jdbcUsername = "root";
    private final String jdbcPassword = "";

    // Method to update product data
    public boolean updateProduct(UpdateProductData product) {
        boolean rowUpdated = false;
        String sql = "UPDATE products SET ProductName = ?, Description = ?, Category = ?, Price = ?, StockLevel = ? WHERE ProductID = ?";

        try {
            // Load the JDBC driver
            Class.forName("com.mysql.jdbc.Driver");

            // Establish the connection
            Connection connection = DriverManager.getConnection(jdbcURL, jdbcUsername, jdbcPassword);

            // Prepare the SQL statement
            PreparedStatement statement = connection.prepareStatement(sql);
            statement.setString(1, product.getProductName());
            statement.setString(2, product.getDescription());
            statement.setString(3, product.getCategory());
            statement.setDouble(4, product.getPrice());
            statement.setInt(5, product.getStockLevel());
            statement.setInt(6, product.getProductId());

            // Execute the update
            rowUpdated = statement.executeUpdate() > 0;

            // Close the connection
            connection.close();
        } catch (SQLException | ClassNotFoundException e) {
            e.printStackTrace();
        }

        return rowUpdated;
    }
}
