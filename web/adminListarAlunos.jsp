<%-- 
    Document   : listarAlunos
    Created on : 14/04/2024, 15:47:25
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
        <title>Listar | Alunos</title>
    <script type="text/javascript">
        function confirmarExclusao(idAluno,nome){
            if(confirm('Deseja realmente excluir '+nome+'?')){
                location.href='alterar_aluno.do?acao=deletar&idAluno='+idAluno;
            }
        }
        function confirmarAtivacao(idAluno,nome){
            if (confirm('Deseja realmente ativar o Aluno ' + nome + '?')) {
                location.href='alterar_aluno.do?acao=ativar&idAluno='+idAluno;
            }
        }
        function confirmarDesativacao(idAluno,nome){
            if (confirm('Deseja realmente desativar o Aluno ' + nome + '?')) {
                location.href='alterar_aluno.do?acao=desativar&idAluno='+idAluno;
            }
        }
    </script>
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
                margin-top: 15px;
                background-color: whitesmoke;
            }
            #opcoes{
                display: flex;
                align-items: center;
                justify-content: center;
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
            Administrador a = (Administrador) session.getAttribute("alogado");
            int idAdministrador = a.getIdAdmin();
        %>
        <div class="b_lateral">
            <div class="circle rounded-circle">
                <div style='display: flex; align-items: center; justify-content: center;'>
                    <jsp:useBean class="model.AdministradorDAO" id="admDAO"/>
                    <%
            int idAdmin = a.getIdAdmin();
            Administrador listar = admDAO.getCarregaAdministradorID(idAdmin);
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
            <div class="titulo">
                <h4 style="text-align: center;">Lista de Alunos</h4>
        </div>
        <div class="conteudo">
            <table class="table table-hover table-striped table-bordered display" id="listarAluno">
                
                <thead>                
                <tr>
                    <th>ID</th>
                    <th>Nome</th>
                    <th>Email</th>
                    <th>Telefone</th>
                    <th>Usuario</th>
                    <th>Status</th>
                    <th>Opções</th>

                </tr>
                </thead>
                <tfoot>                
                <tr>
                    <th>ID</th>
                    <th>Nome</th>
                    <th>Email</th>
                    <th>Telefone</th>
                    <th>Usuario</th>
                    <th>Status</th>
                    <th>Opções</th>
                </tr>
                </tfoot>
                
                <jsp:useBean class="model.AlunoDAO" id="aDAO"/>
                <tbody>
                    <c:forEach var="a" items="${aDAO.listaAluno}">
                    
                    
                <tr>
                    <td>${a.idAluno}</td>
                    <td>${a.nome}</td>
                    <td>${a.email}</td>
                    <td>${a.telefone}</td>
                    <td>${a.usuario}</td>
                    <td>
                        <c:if test="${a.status == 1}">
                            Ativo
                        </c:if>
                        <c:if test="${a.status == 0}">
                            Inativo
                        </c:if>
                    </td>
                    <td id="opcoes">
                        <a class="btn btn-primary" href="alterar_aluno.do?acao=alterar&idAluno=${a.idAluno}">
                            <i class="glyphicon glyphicon-pencil"></i>
                        </a>
                            <button class="btn btn-danger" onclick="confirmarExclusao(${a.idAluno},'${a.nome}')">
                            <i class="glyphicon glyphicon-trash"></i>
                        </button>
                        <button class="btn btn-success" onclick="confirmarAtivacao(${a.idAluno},'${a.nome}')">
                            <i class="glyphicon glyphicon-ok"></i> 
                        </button>
                            <button class="btn btn-warning" onclick="confirmarDesativacao(${a.idAluno},'${a.nome}')">
                            <i class="glyphicon glyphicon-remove"></i> 
                        </button>
                    </td>
                </tr>
                </c:forEach>
                </tbody>
            </table>
               
                <script type="text/javascript" src="datatables/jquery.js"></script>
                <script type="text/javascript" src="datatables/jquery.dataTables.min.js"></script>            
                <script type="text/javascript">
                $(document).ready(function(){
                    $("#listarAluno").dataTable({
                        "bJQueryUI": true,
                        "oLanguage":{
                            "sProcessing":"Processando...",
                            "sLengthMenu": "Mostar_MENU_registros",
                            "sZeroRecords": "Não foram encontrados resultados",
                            "sInfo": "Mostrar de _START_ até _END_ de _TOTAL_ registros",
                            "sInfoEmptyt": "Mostrando de 0 até 0 de 0 registros",
                            "sInfoFiltered": "",
                            "sInforPostFix":"",
                            "sSearch": "Pesquisar",
                            "aUrl":"",
                            "oPaginate":{
                                "sFirst": "Primeiro",
                                "sPrevious": "Anterior",
                                "sNext": "Próximo",
                                "sLast": "Último"
                                }
                            }
                        })
                    })
                </script>
            </div>            
        </div><%}%>
    </body>
</html>
