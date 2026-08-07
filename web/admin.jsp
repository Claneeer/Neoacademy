<%-- 
    Document   : admin
    Created on : 10/04/2024, 17:40:15
    Author     : Victor
--%>

<%@page import="java.util.Base64"%>
<%@page import="model.Administrador"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <link rel="stylesheet" href="./static/bootstrap/css/bootstrap.min.css"/>
        <link rel="stylesheet" href="./static/bootstrap/bootstrap-theme.min.css"/>
        <link rel="stylesheet" href="datatables/jquery.dataTables.min.css"/>
        <title>Administrador | Home </title>
        <style>
            body{
                display: flex;
            }
            .b_lateral{
                margin-left: 5px;
                margin-top: 10px;
                left: 0px;
                width: 200px;
                height: 100%;
                display: grid;
                grid-template-rows: 100px auto;
            }
            .rounded-circle{
                display: grid;
                grid-template-rows: 10px auto;
            }          
            .linha2{
                background-color: #f8f9fa;
            }
            ul{
                list-style-type: none;
            }
            .container{
                margin-top: 10px;
                height: auto;
            }
            .painel{
                display: flex;
                align-items: center;
                justify-content: center;
                text-align: center;
                height: 100px;
                background-color: #9370DB;
                border-radius: 5px;
            }
            .conteudo{
                height: 400px;
                margin-top: 15px;
                display: flex; 
                align-items: center;
                justify-content: center;
                background-color: whitesmoke;
            }
            .bg-custom-color{
                background-color: #9370DB;
            }
            .bg-custom-color:hover{
                background-color: #8A2BE2;
            }
            img{
                width: 50px;
                height: 50px;
                border-radius: 50px;
            }
            .user-menu-container {
                position: relative;
                display: inline-block;
                margin-top: 80px;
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
        </style>

    </head>
    <body>
        <%
        // Verifica se o usuário passou pela primeira página
        if (session.getAttribute("alogado") == null) {
            // Se não, redireciona de volta para a primeira página
            response.sendRedirect("index.jsp");
        }else{
        %>
        <div class="b_lateral">
            <div class="circle rounded-circle">
                <div style='display: flex; align-items: center; justify-content: center;'>
                    <jsp:useBean class="model.AdministradorDAO" id="aDAO"/>
                    <%
            Administrador a = (Administrador) session.getAttribute("alogado");
            int idAdmin = a.getIdAdmin();
            Administrador listar = aDAO.getCarregaAdministradorID(idAdmin);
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
                            <li><a href="adminPerfil.jsp">Perfil</a></li>
                            <li><a href="gerenciar_login.do">Sair</a></li>
                            </ul>
                    </div>
                </div>
            </div>
            <div class="linha2">
                <a href="admin.jsp" class="btn btn-block btn-primary bg-custom-color">Página Inicial</a>
                <a href="adminListarAlunos.jsp" class="btn btn-block btn-primary bg-custom-color">Listar Alunos</a>
                <a href="adminListarProfessores.jsp" class="btn btn-block btn-primary bg-custom-color">Listar Professores</a>
                <a href="adminListarAdmin.jsp" class="btn btn-block btn-primary bg-custom-color">Listar Admins</a>
                <a href="adminListarCursos.jsp" class="btn btn-block btn-primary bg-custom-color">Listar Cursos</a>
                <a href="adminListarTurmas.jsp" class="btn btn-block btn-primary bg-custom-color">Listar Turmas</a>
                <a href="adminListarDisciplinas.jsp" class="btn btn-block btn-primary bg-custom-color">Listar Disciplinas</a>
                <a href="adminCadastraProfessor.jsp" class="btn btn-block btn-primary bg-custom-color">Cadastrar Professores</a>
                <a href="adminCadastraAdmin.jsp" class="btn btn-block btn-primary bg-custom-color">Cadastrar Admins</a>
                <a href="adminCadastraCurso.jsp" class="btn btn-block btn-primary bg-custom-color">Cadastrar Cursos</a>
                <a href="adminCadastraTurma.jsp" class="btn btn-block btn-primary bg-custom-color">Cadastrar Turmas</a>
                <a href="adminCadastraDisciplina.jsp" class="btn btn-block btn-primary bg-custom-color">Cadastrar Disciplinas</a>
            </div>
        </div>
        <div class="container">
            <div class="painel">
                <h1>Painel Administrativo</h1>
        </div>
        <div class="conteudo">
            <h3 style="text-align: center;">Bem-vindo de volta, <%= a.getNome() %>! O site está pronto para suas ações.</h3>
        </div>
    </body><%}%>
</html>
