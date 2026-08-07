<%-- 
    Document   : redefinirSenha
    Created on : 31/03/2024, 10:45:39
    Author     : Victor
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<!DOCTYPE html>
<html lang="pt-br">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="./static/recuperaSenha.css">
    <title>NeoAcademy | Recuperar Senha</title>
    <script>
        document.addEventListener('DOMContentLoaded', function() {
            // Seleciona o campo de entrada pelo ID
            var inputSenha = document.getElementById('senha');
            var senhaAlerta = document.getElementById('senhaAlerta');

            // Adiciona um evento de escuta para o evento de saída do campo de senha
            inputSenha.addEventListener('blur', function() {
                var senha = this.value;

                // Expressão regular para validar a senha
                var regex = /^(?=.*[!@#$%^&*(),.?":{}|<>])(?=.*[A-Z])(?=.*\d)[a-zA-Z\d!@#$%^&*(),.?":{}|<>]{8,}$/;

                // Verifica se a senha corresponde à expressão regular
                if (!regex.test(senha)) {
                    // Se a senha não corresponder aos critérios, exiba a mensagem de alerta
                    senhaAlerta.style.display = 'block';
                    this.value = ''; // Limpe o campo
                } else {
                    senhaAlerta.style.display = 'none';
                }
            });
        });
    </script>
</head>
<body>
    <%
        // Verifica se o usuário passou pela primeira página
        if (session.getAttribute("re_senha3") == null) {
            // Se não, redireciona de volta para a primeira página
            response.sendRedirect("index.jsp");
        }
        if(session != null){
            session.invalidate();
        }
    %>
    <div class="form">
    <div class="texto"><h1>Redefinir Senha</div>
    </h1><br><br>
        <form method="POST" action="redefinir_senha.do">
            <div class="texto">Escolha a nova senha</div>
            <div class="campo"><input type="hidden" name="email" value="${email}" required=""></div>
            <div class="campo"><input type="hidden" name="data_nasc" value="${data_nasc}" required=""></div>
            <div class="campo"><input type="hidden" name="cpf" value="${cpf}" required=""></div>
            <br><br>
            <div class="campo">
                <input type="password" class="form-control remove-space" name="nova_senha" id="senha" placeholder="Nova senha" required="" maxlength="20"><br>
            </div>
            <div id="senhaAlerta" style="display: none; color: red;">A senha deve conter no mínimo 8 dígitos, um número, um caractere especial e uma letra maiúscula.</div>
            <br>
            <div class="campo"><input type="password" name="confirmar_senha" placeholder="Confirmar senha" required=""></div>
            <br><br>  
            <div class="botao_enviar"><input type="submit" value="Redefinir"></div>
            <br><br>
        </form>
    <div class="botao_retornar"><a href="index.jsp">Página Inicial</a></div>
    </div>
</form>
</body>
</html>