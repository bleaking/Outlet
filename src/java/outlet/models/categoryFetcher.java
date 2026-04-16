/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package outlet.models;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.PreparedStatement;
import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.SQLException;
import org.json.simple.JSONArray;
import org.json.simple.JSONObject;

/**
 *
 * @author october
 */
public class categoryFetcher implements Model {

    @Override
    public void businessLogic(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
//        String p_name = req.getParameter("product_name");
//        String c_price = req.getParameter("costprice");
//        String s_price = req.getParameter("sellingprice");
//        String p_brand = req.getParameter("product_brand");
//        String quant = req.getParameter("quantity");
//        String yow = req.getParameter("year_of_warranty");
//        String p_dicrp = req.getParameter("product_description");
//        String l = req.getParameter("length");
//        String b = req.getParameter("breath");
//        String w = req.getParameter("width");
//        String wght = req.getParameter("weigth");
        try {
            MyDAO dao = new MyDAO();
            String driver = "com.mysql.cj.jdbc.Driver";
            Connection con=dao.toConnect(driver);
            
            String query="SELECT product_cat_name FROM category_table";
            PreparedStatement ps=con.prepareStatement(query);
            
            ResultSet rs=dao.toFetch(ps);
            
            
            JSONObject j=new JSONObject();
            JSONArray arr=new JSONArray();
            
                    
            while(rs.next()){
                arr.add(rs.getString("product_cat_name"));
            }
            
            j.put("categories", arr);
            
            String s=j.toJSONString();
            
            res.getWriter().println(s);
            
        } catch( ClassNotFoundException | SQLException err){
            err.getStackTrace();
        }
    }
}
