import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

public class DeleteProductDataDAO {
	private String jdbcURL = "jdbc:mysql://localhost:3306/product";
	private String jdbcUsername = "root";
	private String jdbcPassword = "";

	private static final String DELETE_PRODUCT_SQL = "DELETE FROM products WHERE productId = ?";

	public DeleteProductDataDAO() {
	}

	protected Connection getConnection() {
		Connection connection = null;
		try {
			Class.forName("com.mysql.jdbc.Driver");
			connection = DriverManager.getConnection(jdbcURL, jdbcUsername, jdbcPassword);
		} catch (Exception e) {
			e.printStackTrace();
		}
		return connection;
	}

	public boolean deleteProduct(DeleteProductData product) {
		boolean rowDeleted = false;
		try (Connection connection = getConnection();
				PreparedStatement statement = connection.prepareStatement(DELETE_PRODUCT_SQL);) {
			statement.setInt(1, product.getProductId());
			rowDeleted = statement.executeUpdate() > 0;
		} catch (Exception e) {
			e.printStackTrace();
		}
		return rowDeleted;
	}
}
