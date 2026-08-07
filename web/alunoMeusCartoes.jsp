<%-- 
    Document   : alunoMeusCartoes
    Created on : 25/05/2024, 07:01:14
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
        <title>Aluno | Meus Cartões </title>
        <script type="text/javascript">
        function confirmarAtivacao(idCartao,numero){
            if (confirm('Deseja realmente ativar o cartão de numero: ' + numero + '?')) {
                location.href='armazenar_conteudo.do?acao=ativar&idCartao='+idCartao;
            }
        }
        function confirmarDesativacao(idCartao,numero){
            if (confirm('Deseja realmente desativar o cartão de numero: ' + numero + '?')) {
                location.href='armazenar_conteudo.do?acao=desativar&idCartao='+idCartao;
            }
        }
        function confirmarExclusao(idCartao, numero){
            if(confirm('Deseja realmente excluir o cartão de numero: '+ numero +'?')){
                location.href='armazenar_conteudo.do?acao=deletar&idCartao='+idCartao;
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
        .conteudo {
            max-width: 1200px;
            min-height: 500px;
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
        #opcoes{
            display: flex;
            align-items: center;
            justify-content: center;
        }
        .botao{
            margin-top: 10px;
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
        #arquivo{
            border: none;
        }
        @media screen and (min-width: 1920px) and (max-width: 1920px){
            .conteudo{
                min-height: 660px;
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
                            <li><a href="gerenciar_login.do">Sair</a></li>
                            </ul>
                    </div>
                </div>
            </div>
        </div>
    </header>
    <div class="conteudo">
            <table class="table table-hover table-striped table-bordered display" id="listarCartao">
                
                <thead>                
                <tr>
<!--                    <th>ID</th>-->
                    <th>Numero</th>
                    <th>Vencimento</th>
                    <th>Titular</th>
                    <th>CVV</th>
                    <th>Status</th>
                    <th>Opções</th>
                </tr>
                </thead>
                <tfoot>                
                <tr>
<!--                    <th>ID</th>-->
                    <th>Numero</th>
                    <th>Vencimento</th>
                    <th>Titular</th>
                    <th>CVV</th>
                    <th>Status</th>
                    <th>Opções</th>
                </tr>
                </tfoot>
               <jsp:useBean class="model.CartaoDAO" id="cDAO"/>
                <tbody>
                <c:forEach var="c" items="${cDAO.getListaCartoes(alulogado.idAluno)}">    
                <tr>
<!--                    <td>${c.idCartao}</td>-->
                    <td>${c.numero}</td>
                    <td>${c.vencimento}</td>
                    <td>${c.titular}</td>
                    <td>${c.cvv}</td>
                    <td>
                        <c:if test="${c.status == 1}">
                            Ativo
                        </c:if>
                        <c:if test="${c.status == 0}">
                            Inativo
                        </c:if>
                    </td>
                    <td>
<!--                        <a class="btn btn-primary" href="alterar_cartao.do?acao=alterar&idCartao=${c.idCartao}">
                            <i class="glyphicon glyphicon-pencil"></i>
                        </a>-->
                            <button class="btn btn-danger" onclick="confirmarExclusao(${c.idCartao},'${c.numero}')">
                            <i class="glyphicon glyphicon-trash"></i>
                        </button>
                        <button class="btn btn-success" onclick="confirmarAtivacao(${c.idCartao},'${c.numero}')">
                            <i class="glyphicon glyphicon-ok"></i> 
                        </button>
                            <button class="btn btn-warning" onclick="confirmarDesativacao(${c.idCartao},'${c.numero}')">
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
                    $("#listarCartao").dataTable({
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

