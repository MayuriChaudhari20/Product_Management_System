
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

public class DeleteProductDataServlet extends HttpServlet {
    
	private static final long serialVersionUID = 1L;
	private DeleteProductDataDAO deleteProductDataDAO;

    public void init() {
        deleteProductDataDAO = new DeleteProductDataDAO();
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int productId =Integer.parseInt(request.getParameter("productId"));
        
        DeleteProductData product = new DeleteProductData();
        product.setProductId(productId);

        boolean isDeleted = deleteProductDataDAO.deleteProduct(product);

        RequestDispatcher dispatcher;
        if (isDeleted) {
            dispatcher = request.getRequestDispatcher("deletesuccess.jsp");
        } else {
            dispatcher = request.getRequestDispatcher("deleteproductdata.jsp");
        }
        dispatcher.forward(request, response);
    }
    protected void doGet(HttpServletRequest request,
    		HttpServletResponse response)
    		throws ServletException, IOException {

    	doPost(request, response);
    }
}
