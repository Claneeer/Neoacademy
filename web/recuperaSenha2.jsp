<%-- 
    Document   : recuperaSenha2
    Created on : 30/03/2024, 06:34:22
    Author     : Victor
--%>

<%@page import="model.Usuario"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="pt-br">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="./static/recuperaSenha.css">
    <title>NeoAcademy | Recuperar Senha</title>
</head>
<body>
    <%
        // Verifica se o usuário passou pela primeira página
        if (session.getAttribute("re_senha1") == null) {
            // Se não, redireciona de volta para a primeira página
            response.sendRedirect("index.jsp");
        }
        if(session != null){
            session.invalidate();
        }
    %>
    <div class="form">
    <div class="texto"><h1>Recuperação de Senha Parte 2</div>
    </h1><br><br>
        <form method="POST" action="recuperar_senha2.do">
            <div class="texto">Informe a Data de Nascimento</div>
            <br><br>
            <div class="campo"><input type="hidden" name="email" value="${email}" required="" ></div>
            <div class="campo"><input type="date" name="data_nasc" value="" required="" ></div>
            <br><br> 
            <div class="botao_enviar"><input type="submit" value="Prosseguir"></div>
            <br><br>
        </form>
    <div class="botao_retornar"><a href="index.jsp">Página Inicial</a></div>
    </div>
</body>
</html>
