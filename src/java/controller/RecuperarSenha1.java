/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package controller;

import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import model.Usuario;
import model.UsuarioDAO;

/**
 *
 * @author Victor
 */
public class RecuperarSenha1 extends HttpServlet {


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
        HttpSession session = request.getSession(false);
        if (session != null) {
        session.invalidate();
        response.sendRedirect("index.jsp");
        } else {
        response.sendRedirect("index.jsp");
        }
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
        
        PrintWriter out = response.getWriter();
        String mensagem = "";
  
        String email = request.getParameter("email"); 
        
        Usuario u = new Usuario();
               
        try{
            if(email.equals("") || email.isEmpty()){
                mensagem = "Preencha o campo de email";
            }else{
                HttpSession session = request.getSession();
                session.setAttribute("re_senha1", true);
                u.setEmail(email);
                UsuarioDAO uDAO = new UsuarioDAO();
                if(uDAO.recuperarEmail(u)){
                    RequestDispatcher disp = getServletContext().getRequestDispatcher("/recuperaSenha2.jsp");
                    request.setAttribute("email", email);
                    disp.forward(request, response);
                }else{
                    mensagem = "Email não presente";
                } 
            }
        }catch(Exception e){
            out.println(e);
            mensagem = "Erro de execução";
        }
        out.println("<script type='text/javascript'>");
        out.println("alert('" + mensagem + "');");
        out.println("location.href='index.jsp';");
        out.println("</script>");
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

