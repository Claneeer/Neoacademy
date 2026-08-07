/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package controller;

import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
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
@WebServlet(name = "RedefinirSenha", urlPatterns = {"/redefinir_senha.do"})
public class RedefinirSenha extends HttpServlet {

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
        
        String email = request.getParameter("email");
        String data_nasc = request.getParameter("data_nasc");
        String cpf = request.getParameter("cpf");
        String nova_senha = request.getParameter("nova_senha");
        String confirmar_senha = request.getParameter("confirmar_senha");
        
        String mensagem = "";
        
        Usuario u = new Usuario();
        
        try{
            if(nova_senha.equals("") || nova_senha.isEmpty() || confirmar_senha.equals("") || confirmar_senha.isEmpty()){
                mensagem = "Preencha os campos de senhas";
            }else if(!nova_senha.equals(confirmar_senha)){
                mensagem = "As senhas são diferentes";
            }          
            else{
                u.setEmail(email);
                u.setData_nasc(data_nasc);
                u.setCpf(cpf);
                UsuarioDAO uDAO = new UsuarioDAO();
                String senhaCripto = uDAO.hashSenhaMD5(nova_senha);
                u.setSenha(senhaCripto);
                if(uDAO.recuperarSenha(u)){
                    mensagem = "Senha atualizada com sucesso";
                }else{
                    mensagem = "Erro ao atualizar senha";
                }
            }
        }catch(Exception e){
            mensagem = "Erro de execução";
            out.println(e);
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
