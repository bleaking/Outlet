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
import org.json.simple.JSONObject;
import org.json.simple.JSONArray;
/**
 *
 * @author october
 */
public class checkMail implements Model {
    @Override
    
    public void businessLogic(HttpServletRequest req, HttpServletResponse res) throws ServletException,IOException{
        //res.getWriter().println("!!THROWED!!");
        try{
            
            MyDAO dao=new MyDAO();
            JSONObject obj=new JSONObject();
            //obj.put("college","Integral University");
            //obj.put("stream","Engineering");
            JSONArray list=new JSONArray();
            list.add("CSE");
            list.add("EE");
            list.add("EC");
            list.add("ME");
            obj.put("branches",list);
            String s=obj.toJSONString();
            
            String email=req.getParameter("email");
            String driver="com.mysql.cj.jdbc.Driver";
            Connection con=dao.toConnect(driver);
            
            String query="SELECT uid FROM outlet_login WHERE(email=?)";
            PreparedStatement ps=con.prepareStatement(query);
            ps.setString(1,email);
            
            //res.getWriter().println(email);
            ResultSet rs=dao.toFetch(ps);
            
            if(!rs.next()){
                res.getWriter().println("Email does not exit");
            }else{
                res.getWriter().println(s);
            }
            
        }catch(SQLException | ClassNotFoundException ce){
            ce.printStackTrace(res.getWriter());
        }
    }
}
