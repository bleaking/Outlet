/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package outlet.models;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

/**
 *
 * @author zed
 */
public class RegisterModel implements Model {
    
    @Override
    public void businessLogic(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        try {
            String email=req.getParameter("emailup");
            String pass=req.getParameter("passup");
            String fname=req.getParameter("fname");
            String lname=req.getParameter("lname");
            //System.out.println(email+", "+pass);
            //res.getWriter().println(email+", "+pass);
            String gender=req.getParameter("gender");
            //res.getWriter().println(email+"\n"+pass+"\n"+fname+"\n"+lname+"\n"+gender);
            String driver="com.mysql.cj.jdbc.Driver";   
            
            MyDAO dao=new MyDAO();
            Connection con=dao.toConnect(driver);
            res.getWriter().println(fname);
            String query ="CALL storing('"+fname+"' '"+lname+"','"+email+"','"+pass+"', '"+gender+"','0','0')";
            PreparedStatement pstm=con.prepareStatement(query);
            res.getWriter().println(fname);
            dao.toStore(pstm);

            dao.toClose();
            
            req.getRequestDispatcher("*").forward(req, res);
            
        } catch (ClassNotFoundException | SQLException e) {
            System.out.println(e.getMessage());
        }
    }
}