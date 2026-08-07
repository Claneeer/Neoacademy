<%-- 
    Document   : cadastraDisciplina
    Created on : 21/04/2024, 15:46:55
    Author     : Victor
--%>

<%@page import="model.Curso"%>
<%@page import="model.Professor"%>
<%@page import="java.util.ArrayList"%>
<%@page import="model.Administrador"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Cadastro | Disciplina</title>
    </head>
    <script>
        function limitarDigitos(input, maxDigitos) {
    // Remove qualquer não-dígito
    input.value = input.value.replace(/\D/g, '');

    // Limita o número de dígitos
    if (input.value.length > maxDigitos) {
        input.value = input.value.slice(0, maxDigitos);
    }
    }
    
    function impedirNumeros(event) {
        var key = event.keyCode || event.which;
        var char = String.fromCharCode(key);
        if (/^\d$/.test(char)) {
            event.preventDefault();
        }
    }
    </script>
    <style>
    body {
        background-color: #f8f9fa;
    }
    .container {
        max-width: 500px;
        margin: 50px auto;
        padding: 30px;
        background-color: #fff;
        border-radius: 10px;
        box-shadow: 0px 0px 20px rgba(0, 0, 0, 0.1);
    }
    .form-group {
        position: relative;
        margin-bottom: 25px;
    }
    .form-group label {
        font-weight: bold;
        color: #8A2BE2;
    }
    .form-group input {
        width: 100%;
        padding: 10px;
        border-radius: 5px;
        border: 1px solid #ced4da;
    }
    .form-group input:focus {
        border-color: #9370DB;
        outline: none;
    }
    .btn-primary {
        width: 100%;
        padding: 12px;
        border-radius: 5px;
        background-color: #9370DB;
        border: none;
        transition: background-color 0.3s;
        cursor: pointer;
    }
    .btn-primary:hover {
        background-color: #8A2BE2;
    }
    .botao{
        margin-top: 30px;
        display: flex;
        align-items: center;
        justify-content: center;
    }
    .botao a{
        font-size: 20px;
        text-decoration: none;
        color: #9370DB;
    }
    .botao a:hover{
        text-decoration: none;
        color: red;
    }
    .input-like {
        margin-top: 2px;
        width: 292px; 
        border: 1px solid #ccc;
        border-radius: 5px;
        padding: 5px;
        font-size: 16px;
        background-color: #fff;
        position: relative;
    }
    .input-like::after {
        content: "\25BC"; /* Adiciona uma seta para baixo */
        position: absolute;
        top: 50%;
        right: 10px;
        transform: translateY(-50%);
        pointer-events: none;
}
    .input-like:focus {
        outline: none; 
        border-color: #007bff;
        box-shadow: 0 0 5px rgba(0, 123, 255, 0.5); 
    }
    @media screen and (min-width: 1920px) and (max-width: 1920px){
        .input-like{
            width: 393px;
        }
    }
  </style>
    <body>
        <%
        // Verifica se o usuário passou pela primeira página
        if (session.getAttribute("alogado") == null) {
            // Se não, redireciona de volta para a primeira página
            response.sendRedirect("index.jsp");
        }else{
            Administrador a = (Administrador) session.getAttribute("alogado");
            int idAdministrador = a.getIdAdmin();
        %>
        <div class="container text-center" style="width: 20%; margin: 0 auto; margin-top: 100px;">
        <form action="geren_cad_disciplina.do" method="POST">
            <div class="form-group">
            <label for="nome">Nome da disciplina</label>
            <input type="text" class="form-control" name="nome" id="nome" required="" maxlength="100" autocomplete="off" onkeypress="return impedirNumeros(event)">
        </div>
            <div class="form-group">
            <label for="cargaHoraria">Carga Horária</label>
            <input type="number" class="form-control remove-space" name="cargaHoraria" id="cargaHoraria" required="" autocomplete="off" oninput="limitarDigitos(this, 4)">
        </div>
            <div class="form-group">
            <label for="idDisciplina"></label>
            <input type="hidden" class="form-control" name="idDisciplina" id="idDisciplina">
        </div>
            <div class="form-group">
            <label for="idProfessor">Professor</label>
            <select class="input-like" name="idProfessor">
                <jsp:useBean class="model.ProfessorDAO" id="pDAO"/>
            <% 
            ArrayList<Professor> listaProfessor = pDAO.getListaIdNomeProfessor();
            %>
            <option value=""> </option>
            <%
            for (Professor p: listaProfessor) {
            %>
            <option value="<%= p.getIdProfessor() %>"><%= p.getNome()%></option>
            <% 
            }
            %>
            </select>
        </div>
            <div class="form-group">
            <label for="idCurso">Curso</label>
            <select class="input-like" name="idCurso">
                <jsp:useBean class="model.CursoDAO" id="cDAO"/>
            <% 
            ArrayList<Curso> listaCurso = cDAO.getListaIdNomeCurso();
            %>
            <option value=""> </option>
            <%
            for (Curso c: listaCurso) {
            %>
            <option value="<%= c.getIdCurso() %>"><%= c.getNome() %></option>
            <% 
            }
            %>
            </select>
        </div>
            <div class="form-group">
            <label for="idAdmin"></label>
            <input type="hidden" class="form-control" id="idAdmin" name="idAdmin" value="<%= idAdministrador %>" required="">
        </div>
        <button type="submit" class="btn btn-primary btn-block">Cadastrar</button>
    </form>
            </div> 
          <div class="botao">
            <a href="admin.jsp">Página Inicial</a>
    </div> 
        <%}%>
    </body>
</html>

