<%-- 
    Document   : alteraTurma
    Created on : 22/04/2024, 10:14:38
    Author     : 315273
--%>

<%@page import="model.Administrador"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Alterar | Turma</title>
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
  </style>
    <body>
        <%
        // Verifica se o usuário passou pela primeira página
        if (session.getAttribute("alogado") == null) {
            // Se não, redireciona de volta para a primeira página
            response.sendRedirect("index.jsp");
        }else{
        %>
        <div class="container text-center" style="width: 20%; margin: 0 auto; margin-top: 100px;">
        <form action="alterar_turma.do" method="POST">
            <div class="form-group">
            <label for="nome">Nome da Turma</label>
            <input type="text" class="form-control" value="${id.nome}" name="nome" id="nome" required="" maxlength="3" autocomplete="off">
        </div>
            <div class="form-group">
            <label for="idTurma"></label>
            <input type="hidden" class="form-control" value="${id.idTurma}" name="idTurma" id="nome" required="" autocomplete="off" >
        </div>
            <div class="form-group">
            <label for="numeroVagas">Número de Vagas</label>
            <input type="number" class="form-control remove-space" value="${id.numeroVagas}" name="numeroVagas" id="numeroVagas" required="" autocomplete="off" oninput="limitarDigitos(this, 4)">
        </div>
        <button type="submit" class="btn btn-primary btn-block">Atualizar</button>
    </form>
            </div> 
          <div class="botao">
            <a href="admin.jsp">Página Inicial</a>
    </div>
        <%}%>
    </body>
</html>
