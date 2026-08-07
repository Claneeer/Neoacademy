<%-- 
    Document   : alunoAvaliacao
    Created on : 12/05/2024, 11:52:02
    Author     : Victor
--%>

<%@page import="java.util.Base64"%>
<%@page import="model.Aluno"%>
<%@page import="model.Aluno"%>
<%@page import="model.Avaliacao"%>
<%@page import="java.util.ArrayList"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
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
        <title>Aluno | Avaliação </title>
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
        #conteudo {
            max-width: 1300px;
            min-height: 500px;
            margin: 25px auto;
            padding: 30px;
            background-color: #fff;
            border-radius: 10px;
            box-shadow: 0px 0px 20px rgba(0, 0, 0, 0.1);
        }
        .btn-primary{
            background-color: #9370DB;
            border-radius: 15px;
            border: none;
        }
        .btn-primary:hover{
            background-color: #8A2BE2;
        }

        .formvf{
            margin-left: 30px;
        }
        #radinho{
            gap: 9px;            
        }
        .valor{
            width: 50px; 
            background-color: transparent; 
            border: none; 
            margin-left: 40px;
            position: absolute;
            margin-top: -30px;
        }
        .tvalor{
            position: absolute;
            margin-top: -30px;
        }
        @media screen and (min-width: 1920px) and (max-width: 1920px){
            #conteudo{
                min-height: 720px;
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
        if (session.getAttribute("alulogado") == null) {
            // Se não, redireciona de volta para a primeira página
            response.sendRedirect("index.jsp");
        }else{
        %>
        <header class="header bg-custom-color">
        <div class="container">
            <div class="row align-items-center">
                <div class="col-md-3">
                    <a href="aluno.jsp" style="text-decoration: none;" class="logotipo">NeoAcademy<br><div id="subtitulo">Cursos Online</div></a>
                </div>
                <div class="col-md-6 text-center">
                    <a href="aluno.jsp" class="btn alert-link">
                        <img src="./imagens/logohome.svg">
                        Página Inicial
                    </a>
                    <a href="alunoComprarCursos.jsp" class="btn alert-link">
                        <img src="./imagens/logocompra.svg">
                        Comprar Cursos
                    </a>
                    <a href="alunoMeusCursos.jsp" class="btn alert-link">
                        <img src="./imagens/logoescola.svg">
                        Meus Cursos                    
                    </a>
                    <a href="alunoListarNotas.jsp" class="btn alert-link">
                        <img src="./imagens/logocontent.svg">
                        Minhas Notas
                    </a>
                    <a href="alunoTransacoes.jsp" class="btn alert-link">
                        <img src="./imagens/logopagamentos.svg">
                        Histórico de Pagamentos 
                    </a>
                    <a href="alunoMeusCartoes.jsp" class="btn alert-link">
                        <img src="./imagens/logocartao.svg">
                        Meus Cartões 
                    </a>
                </div>
                <div class="col-md-3 areaperfil">
                    <jsp:useBean class="model.AlunoDAO" id="aDAO"/>
                    <jsp:useBean class="model.AvaliacaoDAO" id="avDAO"/>
                    <%
            Aluno a = (Aluno) session.getAttribute("alulogado");
            int idAluno = a.getIdAluno();
            Aluno listar = aDAO.getCarregaAlunoID(idAluno);
            String imagemBase64 = "";
            if (listar.getImagem() != null) {
             // Codifica os bytes da imagem em Base64
            imagemBase64 = new String(Base64.getEncoder().encode(listar.getImagem()));
            }
            String sidCurso = request.getParameter("idCurso");
            String sidProfessor = request.getParameter("idProfessor");
            String sidDisciplina = request.getParameter("idDisciplina");
            if(sidCurso != null && sidProfessor != null && sidDisciplina != null){
                int idCurso = Integer.parseInt(sidCurso);
                int idProfessor = Integer.parseInt(sidProfessor);
                int idDisciplina = Integer.parseInt(sidDisciplina);
                ArrayList<Avaliacao> avaliacao = avDAO.getListaAvaliacao(idProfessor, idDisciplina);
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
                            <li><a href="alunoPerfil.jsp">Perfil</a></li>
                            <li><a href="gerenciar_login.do">Sair</a></li>
                            </ul>
                    </div>
                </div>
            </div>
        </div>
    </header>
        <div class="container" id="conteudo">
        <form action="checar_resposta.do" method="POST">
        <c:forEach var="av" items="<%= avaliacao %>">
            <h5 style="text-align: center; margin-left: 100px;">${av.questao}</h5>
                <c:choose>
                    <c:when test="${empty av.alterC and empty av.alterD and empty av.alterE}">
                    <div class="formvf">
                    <label class="tvalor">Valor</label><input class="valor" type="number" name="resp_${av.idAvaliacao}" value="${av.valor}" disabled=""><br>
                    <input type="radio" name="resp_${av.idAvaliacao}" required="" value="v"><j style="margin-left: 5px;">Verdadeiro</j><br>
                    <input type="radio" name="resp_${av.idAvaliacao}" required="" value="f"><j style="margin-left: 5px;">Falso</j><br>
                    <input type="hidden" value="resp_${av.alterCerta}">
                    </div>
                </c:when>
                <c:otherwise>
                    <div class="formvf">
                    <label class="tvalor">Valor</label><input class="valor" type="number" name="resp_${av.idAvaliacao}" value="${av.valor}" disabled=""><br>
                    <input type="radio" name="resp_${av.idAvaliacao}" required="" value="a"><j style="margin-left: 5px;">${av.alterA}</j><br>
                    <input type="radio" name="resp_${av.idAvaliacao}" required="" value="b"><j style="margin-left: 5px;">${av.alterB}</j><br>
                    <input type="radio" name="resp_${av.idAvaliacao}" required="" value="c"><j style="margin-left: 5px;">${av.alterC}</j><br>
                    <input type="radio" name="resp_${av.idAvaliacao}" required="" value="d"><j style="margin-left: 5px;">${av.alterD}</j><br>
                    <input type="radio" name="resp_${av.idAvaliacao}" required="" value="e"><j style="margin-left: 5px;">${av.alterE}</j><br>
                    <input type="hidden" value="resp_${av.alterCerta}">
                    </div>
                </c:otherwise>
                </c:choose>
                        <hr>
        </c:forEach>
                        <input type="hidden" value="${alulogado.idAluno}" name="idAluno">
                        <input type="hidden" value="<%= idProfessor %>" name="idProfessor">
                        <input type="hidden" value="<%= idDisciplina %>" name="idDisciplina">
                        <input type="hidden" value="<%= idCurso %>" name="idCurso"><%}else{response.sendRedirect("alunoMeusCursos.jsp");}%>
                        <center><input class="btn btn-success" type="submit" value="Enviar"></center>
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
             <%}%>           
    </body>
</html>
