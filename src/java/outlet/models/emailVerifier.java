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
/**
 *
 * @author october
 */
public class emailVerifier implements Model {

    @Override
    public void businessLogic(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        try {
            String uid = req.getParameter("uid");
            String driver = "com.mysql.cj.jdbc.Driver";

            MyDAO dao = new MyDAO();
            dao.toConnect(driver);
            
            String query="UPDATE outlet_login SET status=1 WHERE uid="+uid;
            PreparedStatement pstm=dao.con.prepareStatement(query);
            
            dao.toStore(pstm);
            dao.toClose();
            req.getRequestDispatcher("signedup").forward(req,res);
        }catch(ClassNotFoundException | SQLException ep){
            ep.printStackTrace(res.getWriter());
        }
    }
}
