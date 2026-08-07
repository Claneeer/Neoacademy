<%-- 
    Document   : alunoHome
    Created on : 11/05/2024, 12:02:48
    Author     : Victor
--%>

<%@page import="java.util.Base64"%>
<%@page import="model.Aluno"%>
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
        <title>Aluno | Comprar Cursos </title>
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
        *{
            padding: 0;
            margin:0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        .tudo{
            background-color: white;
            min-height: 60vh;
            padding: 50px;
        }
        .produtos-todos{
            max-width: 1300px;
            margin: 0 auto;
            justify-content: space-between;
        }
        .card{
            padding: 10px;
            width: 400px;
            margin-left: 15px;
            border:1px solid black;
            border-radius: 20px;
            background-color: aliceblue;
            margin-bottom: 20px;
        }
        .esp{
            margin-left:19px;	
        }
        .texto{
            text-align:justify;	
        }
        h3{
            margin-bottom: 10px;
            color: SlateBlue;
            font-size: 24px;
            border-left: 5px solid #f4c430;
            padding-left: 7px;
        }
        .card p{
            margin-bottom: 10px;
        }
        .bold{
            font-weight: bold;
        }
        .bot{
            padding:6px;
            background-color:#9370DB;
            border:none;  
            border-radius: 5px;
            color: white;
        }
        .bt{
            display: block;
            width: 100%;
            text-align: center;
            text-decoration: none;
            text-transform: uppercase;
            background-color: #9370DB;
            color: white;
            padding: 15px;
            border-radius: 5px;
        }
        .bt:hover{
            background-color: #8A2BE2;
            text-decoration: none;
            color:white;
        }
        .conteudo{
            min-height: 500px;
            margin: 15px 15px 15px;
            padding: 30px;
            background-color: #fff;
            border-radius: 10px;
            box-shadow: 0px 0px 20px rgba(0, 0, 0, 0.1);
        }
        .mini-card{
            background-color: #9370DB;
            width: 50px;
            height: 25px;
            border-radius: 50px;
        }
        @media screen and (min-width: 1920px) and (max-width: 1920px){
            .conteudo{
                min-height: 600px;
            }
            #subtitulo{
                margin-left: -140px;
            }
            #cart{
                right:600px;
                top: 40px;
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
                    <%
            Aluno a = (Aluno) session.getAttribute("alulogado");
            String NomeAluno = a.getNome();
            int idAluno = a.getIdAluno();
            Aluno listar = aDAO.getCarregaAlunoID(idAluno);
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
                            <li><a href="alunoPerfil.jsp">Perfil</a></li>
                            <li><a href="index.jsp">Sair</a></li>
                            </ul>
                    </div>                      
                </div>
            </div>
        </div>
    </header>
            <jsp:useBean class="model.CursoDAO" id="cDAO"/>
            <div class="conteudo">
                <section class="produtos-todos row">
                <c:forEach var="c" items="${cDAO.listaCurso}">
                    <div class="card col-md-4">
                        <h3>${c.nome}</h3>
                        <p style="min-height: 150px; max-height: 150px;" class="texto">
                            ${c.descricao}
                        </p>
                        <p><span class="bold">R$ ${c.valor}</span></p>
                        <a href="gerenciar_compra.do?idCurso=${c.idCurso}&idAluno=<%= idAluno %>&preco=${c.valor}" class="bt">Comprar</a>
                    </div>
                </c:forEach>
                </section>
            </div>
    <footer class="text-center py-4" style="margin-top: 140px;">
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
