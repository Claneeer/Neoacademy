<%-- 
    Document   : recuperaSenha3
    Created on : 30/03/2024, 10:00:39
    Author     : Victor
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <link rel="stylesheet" href="./static/recuperaSenha.css">
        <title>NeoAcademy | Recuperar Senha</title>
        <script>
            function limitarDigitos(input, maxDigitos) {
    // Remove qualquer não-dígito
    input.value = input.value.replace(/\D/g, '');

    // Limita o número de dígitos
    if (input.value.length > maxDigitos) {
        input.value = input.value.slice(0, maxDigitos);
    }
    }
        </script>
    </head>
    <body>
        <%
        // Verifica se o usuário passou pela primeira página
        if (session.getAttribute("re_senha2") == null) {
            // Se não, redireciona de volta para a primeira página
            response.sendRedirect("index.jsp");
        }
        if(session != null){
            session.invalidate();
        }
    %>
        <div class="form">
    <div class="texto"><h1>Recuperação de Senha Parte 3</div>
    </h1><br><br>
        <form method="POST" action="recuperar_senha3.do">
            <div class="texto">Informe os 3 últimos digitos do CPF</div>
            <br><br>
            <input type="hidden" name="email" value="${email}">
            <input type="hidden" name="data_nasc" value="${data_nasc}">
            <div class="campo"><input type="text" name="cpf" placeholder="CPF" required="" maxlength="3" oninput="limitarDigitos(this, 3)"></div>
            <br><br> 
            <div class="botao_enviar"><input type="submit" value="Prosseguir"></div>
            <br><br>
        </form>
    <div class="botao_retornar"><a href="index.jsp">Página Inicial</a></div>
    </div>
    </body>
</html>
