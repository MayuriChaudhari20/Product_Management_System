import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

public class UpdateProductDataController extends HttpServlet {

   
	
	private static final long serialVersionUID = 1L;
	private UpdateProductDataDAO updateProductDataDAO;

    @Override
    public void init() {
        updateProductDataDAO = new UpdateProductDataDAO();
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Create a new UpdateProductData object
        UpdateProductData product = new UpdateProductData();

        // Set values using getter and setter methods
        product.setProductId(Integer.parseInt(request.getParameter("productId")));
        product.setProductName(request.getParameter("productName"));
        product.setDescription(request.getParameter("description"));
        product.setCategory(request.getParameter("category"));
        product.setPrice(Double.parseDouble(request.getParameter("price")));
        product.setStockLevel(Integer.parseInt(request.getParameter("stockLevel")));

        // Call the DAO method to update the product
        boolean isUpdated = updateProductDataDAO.updateProduct(product);

        // Dispatch based on update success
        String nextPage;
        if (isUpdated) {
            nextPage = "updatesuccess.jsp";
        } else {
            nextPage = "updateproductdata.jsp";
        }

        RequestDispatcher dispatcher = request.getRequestDispatcher(nextPage);
        dispatcher.forward(request, response);
    }
}
