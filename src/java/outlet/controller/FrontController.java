/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package outlet.controller;

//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

import java.util.Properties;

import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.FileInputStream;
import outlet.models.*;
import java.lang.reflect.InvocationTargetException;

/**
 *
 * @author zed
 */
public class FrontController extends HttpServlet {

    /**
     * Processes requests for both HTTP <code>GET</code> and <code>POST</code>
     * methods.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        try (PrintWriter out = response.getWriter()) {
            /* TODO output your page here. You may use following sample code. */
            String path=request.getPathInfo().trim().substring(1);
            //out.println("pathValue");
            Properties props=new Properties();
            props.load(new FileInputStream("/home/october/NetBeansProjects/outlet/src/java/outlet/controller/info.properties"));
            String pathValue;
            if(path.equals("*")){
                path="index";
            }
            pathValue=props.getProperty(path);
            //out.println(pathValue);
           // out.println(pathValue);
            //out.println("pathValue");
            int len=pathValue.length();
            if(pathValue.substring(len-3).equals("jsp")) {
                request.getRequestDispatcher(pathValue).forward(request, response);
            } else {
                try {
                    Model mod=(Model) Class.forName(pathValue).newInstance();
                    //out.println(pathValue);
                    //Class<?> clazz = Class.forName(pathValue);
                    //Model mod = (Model) clazz.getDeclaredConstructor().newInstance();
                    //Model mod=(Model)Class.forName(pathValue).getDeclaredConstructor().newInstance();
                    //out.println("**");
                    mod.businessLogic(request,response);
                } catch(ClassNotFoundException | IllegalAccessException | InstantiationException e) {
                    //out.println("He;;p");
                    e.printStackTrace(out);
                    out.println("<h3>"+e.getMessage()+"</h3>");
                }
            }
        }
    }

    // <editor-fold defaultstate="collapsed" desc="HttpServlet methods. Click on the + sign on the left to edit the code.">
    /**
     * Handles the HTTP <code>GET</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Handles the HTTP <code>POST</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Returns a short description of the servlet.
     *
     * @return a String containing servlet description
     */
    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
