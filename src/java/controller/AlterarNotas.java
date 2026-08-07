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
import model.Aluno;
import model.Disciplina;
import model.DisciplinaDAO;
import model.NotasCursoDAO;
import model.NotasDisc;
import model.NotasDiscDAO;
import model.Professor;

/**
 *
 * @author Victor
 */
@WebServlet(name = "AlterarNotas", urlPatterns = {"/alterar_notas.do"})
public class AlterarNotas extends HttpServlet {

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
        String idNotas = request.getParameter("idNotas");
        
        NotasDisc n = new NotasDisc();
        
        try{
            NotasDiscDAO nDAO = new NotasDiscDAO();
            if(acao.equals("alterar")){
                n = nDAO.getCarregaNotasID(Integer.parseInt(idNotas));
                if(n.getIdNotas()>0){
                RequestDispatcher disp = getServletContext().getRequestDispatcher("/profAlteraNota.jsp");
                request.setAttribute("id", n);
                disp.forward(request, response);
            }else{
                mensagem = "Perfil não encontrado";
            }   
            }
//            if(acao.equals("deletar")){
//                n.setIdNotas(Integer.parseInt(idNotas));
//                if(nDAO.Deletar(n)){
//                    mensagem = "Deletado com sucesso";
//                }else{
//                    mensagem = "Erro ao excluir";
//                }
//            }
        }catch(Exception e){
            out.print(e);
            mensagem = "Erro ao executar";
           
        }
        out.println("<script type='text/javascript'>");
        out.println("alert('"+mensagem+"');");
        out.println("location.href='prof.jsp';");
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
        
            String snota = request.getParameter("nota");
            String idNotas = request.getParameter("idNotas");
            String sidAluno = request.getParameter("idAluno");
            String sidDisciplina = request.getParameter("idDisciplina");
            String sidProfessor = request.getParameter("idProfessor");
            
            PrintWriter out = response.getWriter();
            String mensagem = "";
            
            NotasDisc n = new NotasDisc();
            
            try{
                if(!idNotas.isEmpty()){
                    n.setIdNotas(Integer.parseInt(idNotas));
                }
                if(snota.equals("") || snota.isEmpty() || 
                        sidAluno.equals("") || sidAluno.isEmpty() ||
                        sidDisciplina.equals("") || sidDisciplina.isEmpty() ||
                        sidProfessor.equals("") || sidProfessor.isEmpty()){
                    mensagem = "Preencha todos os campos";
                }else{
                    DisciplinaDAO discDAO = new DisciplinaDAO();
                    int didDisciplina = Integer.parseInt(sidDisciplina);
                    int didCurso = discDAO.getFkCursoDisciplina(didDisciplina);
                    int contaDisciplina = discDAO.contaDisciplina(didCurso);
                    double nota = Double.parseDouble(snota);
                    if(nota > 10){
                        nota = 10;
                    }
                    double mediaNota = nota / contaDisciplina;
                    int idAluno = Integer.parseInt(sidAluno);
                    int idDisciplina = Integer.parseInt(sidDisciplina);
                    int idProfessor = Integer.parseInt(sidProfessor);                   
                    n.setNota(mediaNota);
                    Aluno a = new Aluno();
                    a.setIdAluno(idAluno);
                    n.setAluno(a);
                    Disciplina d = new Disciplina();
                    d.setIdDisciplina(idDisciplina);
                    n.setDisciplina(d);
                    Professor p = new Professor();
                    p.setIdProfessor(idProfessor);
                    n.setProfessor(p);
                    
                    NotasDiscDAO nDAO = new NotasDiscDAO();
                    if(nDAO.alterarNotas(n)){
                        DisciplinaDAO dDAO = new DisciplinaDAO();
                        int idCurso = dDAO.getFkCursoDisciplina(idDisciplina);
                        NotasCursoDAO ncDAO = new NotasCursoDAO();
                        ncDAO.gravarNotaFinal(idAluno, idCurso);
                        mensagem = "Nota atualizada com sucesso";
                    }else{
                        mensagem = "Erro ao atualizar a nota";
                    }
                }
            }catch(Exception ex){
                out.print(ex);
                mensagem = "Erro ao executar";
            }
            out.println("<script type='text/javascript'>");
            out.println("alert('"+mensagem+"');");
            out.println("location.href='prof.jsp';");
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
