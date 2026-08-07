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
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import model.Curso;
import model.CursoDAO;

/**
 *
 * @author Victor
 */
@WebServlet(name = "AlterarCurso", urlPatterns = {"/alterar_curso.do"})
public class AlterarCurso extends HttpServlet {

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
       
        PrintWriter out = response.getWriter();
        String mensagem = "";
        
        String acao = request.getParameter("acao");
        String idCurso = request.getParameter("idCurso");
        
        Curso c = new Curso();
        
        try{
            CursoDAO cDAO = new CursoDAO();
            if(acao.equals("alterar")){
                c = cDAO.getCarregaCursoID(Integer.parseInt(idCurso));
                if(c.getIdCurso() > 0){
                RequestDispatcher disp = getServletContext().getRequestDispatcher("/adminAlteraCurso.jsp");
                request.setAttribute("id", c);
                disp.forward(request, response);
            }else{
                mensagem = "Perfil não encontrado";
            }   
            }
            if(acao.equals("deletar")){
                c.setIdCurso(Integer.parseInt(idCurso));
                if(cDAO.Deletar(c)){
                    mensagem = "Deletado com sucesso";
                }else{
                    mensagem = "Erro ao excluir";
                }
            }
        }catch(Exception e){
            out.print(e);
            mensagem = "Erro ao executar";
        }
        out.println("<script type='text/javascript'>");
        out.println("alert('"+mensagem+"');");
        out.println("location.href='admin.jsp';");
        out.println("</script>");        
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
        
        String nome = request.getParameter("nome");
        String descricao= request.getParameter("descricao");
        String scargaHoraria = request.getParameter("cargaHoraria");
        String svalor = request.getParameter("valor");
        String idCurso = request.getParameter("idCurso");
        
        String mensagem = "";
        
        Curso c = new Curso();
        
        try{
            if(!idCurso.isEmpty()){
                c.setIdCurso(Integer.parseInt(idCurso));
            }
            if(nome.equals("") || nome.isEmpty() ||
               scargaHoraria.equals("") || scargaHoraria.isEmpty() ||
               svalor.equals("") || svalor.isEmpty() || descricao.equals("") ||
               descricao.isEmpty()){
                mensagem = "Preencha todos os campos";
            }else{
            int cargaHoraria = Integer.parseInt(scargaHoraria);
            double valor = Double.parseDouble(svalor);
            c.setNome(nome);
            c.setDescricao(descricao);
            c.setCargaHoraria(cargaHoraria);
            c.setValor(valor);
            CursoDAO cDAO = new CursoDAO();
            if(cDAO.alterarCurso(c)){
                mensagem = "Atualizado com sucesso";
            }else{
                mensagem = "Erro ao atualizar no banco de dados";
            }
            }
        }catch(Exception e){
            out.print(e);
            mensagem = "Erro ao executar";
        }
        out.println("<script type='text/javascript'>");
        out.println("alert('"+mensagem+"');");
        out.println("location.href='admin.jsp';");
        out.println("</script>");   
    }
}
