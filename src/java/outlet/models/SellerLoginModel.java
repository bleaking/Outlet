/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package outlet.models;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.SQLException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

/**
 *
 * @author october
 */
public class SellerLoginModel implements Model {

    @Override
    public void businessLogic(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        try {
            String email = req.getParameter("emailin");
            String pass = req.getParameter("passin");
            String driver = "com.mysql.cj.jdbc.Driver";

            MyDAO dao = new MyDAO();
            Connection con = dao.toConnect(driver);

            res.getWriter().println(email + pass);
            String query = "SELECT seller_email,seller_password FROM seller_table WHERE (seller_email=?)";
            PreparedStatement pstm = con.prepareStatement(query);
            pstm.setString(1, email);
            ResultSet rs = dao.toFetch(pstm);

            if (rs.next()) {
                String ps = rs.getString("seller_password");
                res.getWriter().println(ps);
                res.getWriter().println(ps.equals(pass));
                if (ps.equals(pass)) {
                    HttpSession session = req.getSession(true);
                    req.getRequestDispatcher("admin").forward(req, res);
                } else {
                    req.getRequestDispatcher("sellerlogin").forward(req, res);
                }
            } else {
                req.getRequestDispatcher("sellerlogin").forward(req, res);
            }
        } catch (SQLException | ClassNotFoundException rs) {
            rs.printStackTrace(res.getWriter());
        }
    }
}
