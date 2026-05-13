package com.yourpackage.controller;

import com.yourpackage.dao.ShowProductDataDAO;
import com.yourpackage.model.ShowProductData;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

public class ShowProductDataController extends HttpServlet {
   
	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        ShowProductDataDAO dao = new ShowProductDataDAO();
        List<ShowProductData> productList = dao.getAllProducts();

        request.setAttribute("productList", productList);
        RequestDispatcher dispatcher = request.getRequestDispatcher("showproduct.jsp");
        dispatcher.forward(request, response);
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        doPost(request, response);
    }
}
