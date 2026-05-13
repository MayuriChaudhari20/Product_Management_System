package com.yourpackage.dao;

import com.yourpackage.model.ShowProductData;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ShowProductDataDAO {

    private static final String URL = "jdbc:mysql://localhost:3306/product";
    private static final String USER = "root";
    private static final String PASSWORD = "";

    public List<ShowProductData> getAllProducts() {
        List<ShowProductData> productList = new ArrayList<>();

        try {
            Class.forName("com.mysql.jdbc.Driver"); // Load MySQL driver
            Connection con = DriverManager.getConnection(URL, USER, PASSWORD);
            Statement stmt = con.createStatement();
            String sql = "SELECT * FROM products";
            ResultSet rs = stmt.executeQuery(sql);

            while (rs.next()) {
                ShowProductData product = new ShowProductData();
                product.setProductID(rs.getString("ProductID"));
                product.setProductName(rs.getString("ProductName"));
                product.setDescription(rs.getString("Description"));
                product.setCategory(rs.getString("Category"));
                product.setPrice(rs.getDouble("Price"));
                product.setStockLevel(rs.getInt("StockLevel"));
                productList.add(product);
            }
            con.close();
        } catch (Exception e) {
            e.printStackTrace();
        }

        return productList;
    }
}
