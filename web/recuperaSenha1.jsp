<%-- 
    Document   : recuperaSenha
    Created on : 29/03/2024, 19:22:28
    Author     : Victor
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <link rel="stylesheet" href="./static/recuperaSenha.css">
        <title>NeoAcademy | Recuperar Senha</title>
    </head>
    <body>
        <div class="form">
    <div class="texto"><h1>Recuperação de Senha Parte 1</div>
    </h1><br><br>
        <form method="POST" action="recuperar_senha1.do">
            <div class="texto">Informe seu Email</div>
            <br><br>
            <div class="campo"><input type="email" name="email" placeholder="Email" required=""></div>
            <br><br> 
            <div class="botao_enviar"><input type="submit" value="Enviar"></div>
            <br><br>
        </form>
    <div class="botao_retornar"><a href="index.jsp">Página Inicial</a></div>
    </div>
    </body>
</html>
