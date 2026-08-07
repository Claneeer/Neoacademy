<%-- 
    Document   : formprof
    Created on : 24/04/2024, 19:08:49
    Author     : Victor
--%>

<%@page import="java.util.Base64"%>
<%@page import="java.util.ArrayList"%>
<%@page import="model.Disciplina"%>
<%@page import="model.Disciplina"%>
<%@page import="model.Professor"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <link rel="stylesheet" href="./static/bootstrap/css/bootstrap.min.css"/>
        <link rel="stylesheet" href="./static/bootstrap/bootstrap-theme.min.css"/>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <link rel="preconnect" href="https://fonts.googleapis.com">
        <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
        <link href="https://fonts.googleapis.com/css2?family=Roboto:ital,wght@0,
        100;0,300;0,400;0,500;0,700;0,900;1,100;1,300;1,400;1,500;1,700;1,900&display=swap" rel="stylesheet">
        <link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Material+
              Symbols+Outlined:opsz,wght,FILL,GRAD@20..48,100..700,0..1,-50..200" />
        <title>Criar | Avaliação</title>
        <script>
           function impedirNumeros(event) {
        var key = event.keyCode || event.which;
        var char = String.fromCharCode(key);
        if (/^\d$/.test(char)) {
            event.preventDefault();
        }
    }
        </script>
        <style> 
        .header { 
            max-height: 100px;
            margin: 15px 15px 15px;
            border-radius: 10px;
        }
        .bg-custom-color{
            background-color: #fff;
            border-radius: 10px;
            box-shadow: 0px 0px 20px rgba(0, 0, 0, 0.1);
        }
        .text-center{
            display: flex;
            align-items: center;
            justify-content: center;
            flex-wrap: wrap;
            max-height: 100px;
        }
        .alert-link{
            color: #9370DB;
            margin-left: -20px;
            margin-top: 5px;
        }
        .alert-link:hover{
            color: indigo;
        }
        .logotipo{
            font-family: "Roboto", sans-serif;
            font-weight: 900;
            font-style: italic;
            display: flex;
            font-size: 30px;
            margin-top: 20px;
            margin-bottom: 20px;
            color: #9370DB;
            width: 225px;
            margin-left: -35px;
        }
        #subtitulo{
            margin-top: 30px;
            margin-left: -170px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 15px;
        }
        .logotipo:hover{
            color: #9370DB;
        }
        .bg-info{
            display: flex;
            align-items: center;
            justify-content: center;
            height: 500px;
        }
        #form2{
            margin-left: 200px;
            margin-top: -78px;
        }
        .btn-primary{
            margin-top: 10px;
            margin-bottom: 10px;
        }
        .user-menu-container {
            position: relative;
            display: inline-block;
            margin-left: 300px;
            margin-top: 5px;
        }
        .user-avatar {
            width: 50px;
            height: 50px;
            border-radius: 50%;
            cursor: pointer;
        }   
        .menu-options {
            display: none;
            position: absolute;
            background-color: #fff;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
            list-style: none;
            padding: 10px;
            margin: 0;
            top: calc(100% + -50px); /* Adicionando um espaçamento entre a imagem e o menu */
            right: -120px;
            margin-right: 65px;
        }   
        .menu-options li {
            margin-bottom: 5px;
        }
        .menu-options li:last-child {
            margin-bottom: 0;
        }
        .menu-options a {
            text-decoration: none;
            color: #333;
        }
        .menu-toggle{
            position: absolute;
            left: -9999px;
        }
        .menu-toggle:checked + label + .menu-options {
            display: block;
        }
        .areaperfil{
            display: flex; 
            align-items: center; 
            justify-content: center; 
            margin-top: 15px; 
            width: 100px;
        }
        .bg-info{
            background-color: #fff;
            border-radius: 10px;
            box-shadow: 0px 0px 20px rgba(0, 0, 0, 0.1);
            height: 725px;
        }
        .input-like {
            margin-top: 2px;
            width: 303px;
            height: 28px;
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
        #bsubmit{
            border: none;
            background-color: #9370DB;
        }
        #bsubmit:hover{
            border: none;
            background-color: indigo;
        }
        @media screen and (min-width: 1920px) and (max-width: 1920px){
            .bg-info{
                min-height: 725px;
            }
            #subtitulo{
                margin-left: -140px;
            }
        }
        </style>
    </head>
    <body>
        <%
        // Verifica se o usuário passou pela primeira página
        if (session.getAttribute("plogado") == null) {
            // Se não, redireciona de volta para a primeira página
            response.sendRedirect("index.jsp");
        }else{
        %>
        <header class="header bg-custom-color">
        <div class="container">
            <div class="row align-items-center">
                <div class="col-md-3">
                    <a href="prof.jsp" style="text-decoration: none;" class="logotipo">NeoAcademy<br><div id="subtitulo">Cursos Online</div></a>
                </div>
                <div class="col-md-6 text-center">
                    <a href="prof.jsp" class="btn alert-link">
                        <img src="./imagens/logohome.svg">
                        Página Inicial
                    </a>
                    <a href="profCriarAvaliacao.jsp" class="btn alert-link">
                        <img src="./imagens/logoquiz.svg">
                        Criar Avaliação
                    </a>
                    <a href="profListarAvaliacao.jsp" class="btn alert-link">
                        <img src="./imagens/logoupdate.svg">
                        Gerenciar Avaliação                    
                    </a>
                    <a href="profCriarMaterial.jsp" class="btn alert-link">
                        <img src="./imagens/logocontent.svg">
                        Criar Conteúdo
                    </a>
                    <a href="profListarMaterial.jsp" class="btn alert-link">
                        <img src="./imagens/logoupdate.svg">
                        Gerenciar Conteúdo
                    </a>
                    <a href="profListarNotas.jsp" class="btn alert-link">
                        <img src="./imagens/logonota.svg">
                        Gerenciar Notas
                    </a>
                </div>
                <div class="col-md-3 areaperfil">
                    <jsp:useBean class="model.ProfessorDAO" id="pDAO"/>
                    <%
            Professor p = (Professor) session.getAttribute("plogado");
            int idProfessor = p.getIdProfessor();
            Professor listar = pDAO.getCarregaProfessorID(idProfessor);
            String imagemBase64 = "";
            if (listar.getImagem() != null) {
             // Codifica os bytes da imagem em Base64
            imagemBase64 = new String(Base64.getEncoder().encode(listar.getImagem()));
            }
        %>
                    <div class="user-menu-container">
                        <input type="checkbox" id="menu-toggle" class="menu-toggle">
                        <label for="menu-toggle">
                        <%
                            if(imagemBase64.isEmpty()) {
                        %>
                        <img src="./imagens/logindefaultimg.png" class="user-avatar"><%}else{%>
                        <img src="data:image/jpeg;base64,<%= imagemBase64 %>" class="user-avatar"><%}%>
                        </label>
                        <ul class="menu-options">
                            <li><a href="profPerfil.jsp">Perfil</a></li>
                            <li><a href="gerenciar_login.do">Sair</a></li>
                            </ul>
                    </div>
                </div>
            </div>
        </div>
    </header>
        <div class="container bg-info mt-5">
           
                <form id="form1" action="criar_form_ae.do" method="POST">
                <input type="hidden" name="idAvaliacao"><br>
                <textarea rows="2" cols="40" name="questao" placeholder="Questionário de multiplas escolhas" required="" maxlength="200"></textarea><br>
                <textarea rows="2" cols="40" name="alterA" placeholder="Alternativa A" required="" maxlength="100"></textarea><br>
                <textarea rows="2" cols="40" name="alterB" placeholder="Alternativa B" required="" maxlength="100"></textarea><br>
                <textarea rows="2" cols="40" name="alterC" placeholder="Alternativa C" required="" maxlength="100"></textarea><br>
                <textarea rows="2" cols="40" name="alterD" placeholder="Alternativa D" required="" maxlength="100"></textarea><br>
                <textarea rows="2" cols="40" name="alterE" placeholder="Alternativa E" required="" maxlength="100"></textarea><br>
                <select class="input-like" name="alterCerta" required=""><option>Selecione a resposta correta</option><option value="a">Alternativa A</option><option value="b">Alternativa B</option><option value="c">Alternativa C</option><option value="d">Alternativa D</option><option value="e">Alternativa E</option></select><br>
                <input class="input-like" type="number" name="valor" step="any" placeholder="Valor da questão" required=""><br>
                <input type="hidden" name="idProfessor" value="<%= ((Professor) session.getAttribute("plogado")).getIdProfessor() %>">
                <jsp:useBean class="model.DisciplinaDAO" id="dDAO"/>
                <select class="input-like" name="idDisciplina">
                    <%                                  
                    ArrayList<Disciplina> listaDisciplina = dDAO.getListaIdNomeDisciplina(idProfessor);
                    %>
                    <option value="">Informe a Disciplina</option>
                    <%
                    for (Disciplina d: listaDisciplina) {
                    %>
                    <option value="<%= d.getIdDisciplina() %>"><%= d.getNome() %></option>
                    <% 
                    }
                    %>
                </select>
                <input class="btn btn-block btn-primary" id="bsubmit" type="submit" value="Enviar">
                </form>
                <form id="form2" action="criar_form_vf.do" method="POST">
                <input type="hidden" name="idAvaliacao"><br>
                <textarea rows="5" cols="40" name="questao" placeholder="Questionário de verdadeiro ou falso" required="" maxlength="200"></textarea><br>
                <input class="input-like" type="text" name="v" value="" placeholder="Verdadeiro" required="" maxlength="10" onkeypress="return impedirNumeros(event)"><br>
                <input class="input-like" type="text" name="f" value="" placeholder="Falso" required="" maxlength="5" onkeypress="return impedirNumeros(event)"><br>
                <select class="input-like" name="alterCerta" required=""><option>Selecione a resposta correta</option><option value="v">Verdadeiro</option><option value="f">Falso</option></select><br>
                <input class="input-like" type="number" name="valor" step="any" placeholder="Valor da questão"><br>
                <input type="hidden" name="idProfessor" value="<%= ((Professor) session.getAttribute("plogado")).getIdProfessor() %>">
                <select class="input-like" name="idDisciplina">
                    <option value="">Informe a Disciplina</option>
                    <%
                    for (Disciplina d: listaDisciplina) {
                    %>
                    <option value="<%= d.getIdDisciplina() %>"><%= d.getNome() %></option>
                    <% 
                    }
                %>
                </select><%}%>
                <input class="btn btn-block btn-primary" id="bsubmit" type="submit" value="Enviar">
                </form>
        </div>
    <footer class="text-center py-4" style="margin-top: 20px;">
        <div class="container">
            <p style="color: #9370DB;">&copy; 2024 NeoAcademy. Todos os direitos reservados.</p>
            <p style="color: #9370DB;">
            Siga-nos nas redes sociais:
            <a style="color: #9370DB;" href="https://www.facebook.com/neoacademy" target="_blank">Facebook</a> |
            <a style="color: #9370DB;" href="https://www.twitter.com/neoacademy" target="_blank">Twitter</a> |
            <a style="color: #9370DB;" href="https://www.instagram.com/neoacademy" target="_blank">Instagram</a> |
            <a style="color: #9370DB;" href="https://www.linkedin.com/company/neoacademy" target="_blank">LinkedIn</a>
            </p>
            <p>
            <a style="color: #9370DB;" href="#">Termos de Uso</a> |
            <a style="color: #9370DB;" href="#">Política de Privacidade</a> |
            <g style="color: #9370DB;">Contato:</g> <b>suporte@neoAcademy.com<b>
            </p>
        </div>
    </footer>
    </body>
</html>
