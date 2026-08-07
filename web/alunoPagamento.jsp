<%-- 
    Document   : pagamento
    Created on : 24/04/2024, 15:20:08
    Author     : 347019
--%>

<%@page import="java.util.ArrayList"%>
<%@page import="model.Cartao"%>
<%@page import="model.Aluno"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        
        <!--<link rel="icon" type="image/x-icon" href="./imagens/logo1.png">-->
         <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="./static/bootstrap/css/bootstrap.min.css"/>
    <link rel="stylesheet" href="./static/bootstrap/bootstrap-theme.min.css"/>
        <title>Aluno | Pagamento </title>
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
// Função para validar o número do cartão usando o algoritmo de Luhn
function checar(numero) {
    // Remove espaços em branco e hífens do número do cartão
    numero = numero.replace(/\s/g, '').replace(/-/g, '');

    // Converte o número do cartão para um array de dígitos
    var digits = numero.split('').map(Number);

    // Inverte os dígitos para facilitar a manipulação
    digits.reverse();

    // Soma os dígitos de acordo com o algoritmo de Luhn
    var sum = 0;
    for (var i = 0; i < digits.length; i++) {
        var digit = digits[i];
        if (i % 2 === 1) {
            digit *= 2;
            if (digit > 9) {
                digit -= 9;
            }
        }
        sum += digit;
    }

    // O número do cartão é válido se a soma dos dígitos for um múltiplo de 10
    return sum % 10 === 0;
}

// Função para validar o formulário antes de enviar
function validarFormulario() {
    var numero = document.getElementById("numero").value;
    if (!checar(numero)) {
        alert("Número do cartão inválido.");
        return false; // Impede o envio do formulário se o número do cartão for inválido
    }
    return true; // Permite o envio do formulário se o número do cartão for válido
}



      
        </script>
        
      <style>
                 
          
    body {
        background-color: #f8f9fa;
       padding: 30px;
    }
    h1{
        font-family: Arial Black;
        text-align: center;
        justify-content: center;
        align-items: center;
        margin-top: 10px;
        color: #8A2BE2;
        letter-spacing: 5px;
    }
    .container {
        max-width: 500px;
        margin: 50px auto;
        padding: 30px;
        background-color: #fff;
        border-radius: 10px;
        box-shadow: 0px 0px 20px rgba(0, 0, 0, 0.1);
    }

    
    h2{
        text-align: center;
    }
    
    h2 a{
        text-decoration: none;
        color:#8A2BE2;
    }
    h2 a:hover{
        text-decoration: none;
        color:red;
    }
    label{
        font-size: 18px;
        
    }
    
    span{
        font-weight: bold;
        font-size: 15px;
    }
    .form-group {
        position: relative;
        margin-bottom: 30px;
        text-align: center;
        
    }
    .form-group label {
        font-weight: bold;
        color: #9370DB;
       
    }
    .form-group input {
        margin-top:10px;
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
    .input-like {
            margin-top: 2px;
            width: 303px;
            height: 28px;
            border: 1px solid #ccc;
            border-radius: 5px;
            padding: 5px;
            font-size: 16px;
            background-color: #fff;
            position: relative;
        }
        .input-like::after {
            content: "\25BC"; /* Adiciona uma seta para baixo */
            position: absolute;
            top: 50%;
            right: 10px;
            transform: translateY(-50%);
            pointer-events: none;
}
        .input-like:focus {
            outline: none; 
            border-color: #007bff;
            box-shadow: 0 0 5px rgba(0, 123, 255, 0.5); 
        }
        @media screen and (max-width: 1280px){
        body{
            overflow:hidden ;
            font-size: 16px;
        }
        .col-md-6 {
            width: 102%;
        }
        }
        @media screen and (min-width: 992px){
       .col-md-6{
           width:100%;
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
        <h1>Pagamento</h1>
        <div class="container text-center">
            <form action="geren_link_avaliacao.do?idCurso=${idCurso}&idAluno=${idAluno}&preco=${preco}" method="POST">
            <select class="input-like" name="idCartao" onchange="this.form.submit()">
                <jsp:useBean class="model.CartaoDAO" id="cDAO"/>
                <%
                    Aluno a = (Aluno) session.getAttribute("alulogado");
                    int idAluno = a.getIdAluno();
                    ArrayList<Cartao> listaCartao = cDAO.getListaCartao(idAluno);
                %>
                    <option>Selecione um cartão</option>
                <%
                    for (Cartao c : listaCartao) {
                %>
                    <option value="<%= c.getIdCartao() %>" <%= (request.getParameter("idCartao") != null && request.getParameter("idCartao").equals(String.valueOf(c.getIdCartao())) ? "selected" : "") %>><%= c.getNumero() %></option>
                <% 
                    }
                    Cartao c = (Cartao) request.getAttribute("cartao");
                %> 
            </select>
        </form>
        <form action="gerenciar_compra.do" method="POST" onsubmit="return validarFormulario()"> 
              <div class="row">
          <div class="col-md-6">
                <div class="form-group">
            <label for="preco"></label>
            <input type="hidden" class="form-control" name="preco" id="idCartao" value="${preco}" required="">
        </div> 
            <div class="form-group">
            <label>Número do Cartão</label>
            <input type="text" name="numero" id="numero" required="" value="<%= (c != null) ? c.getNumero() : "" %>" placeholder="Informe o número do cartão" placeholder="Informe o número do cartão" oninput="limitarDigitos(this, 16)"> 
            </div>
          <div class="form-group">
              <label>Nome do Titular</label>
            <input type="text" name="titular" id="titular" required="" value="<%= (c != null) ? c.getTitular() : "" %>" placeholder="Informe o número do cartão" placeholder="Informe o nome do titular" onkeypress="return impedirNumeros(event)" maxlength="100" > 
             </div>
            <div class="form-group">
             <label>Data de Validade</label>
            <input type="date" name="vencimento" id="vencimento" value="<%= (c != null) ? c.getVencimento() : "" %>" required=""> 
            </div>
            <div class="form-group">
                <label>Código de Segurança (CVV/CVC)</label>
            <input type="number" name="cvv" id="cvv" placeholder="Informe o códidigo de segurança" value="<%= (c != null) ? c.getCvv(): "" %>" required="" oninput="limitarDigitos(this, 3)" > 
            </div>  
        <div class="form-group">
            <label for="idCartao"></label>
            <input type="hidden" class="form-control" value="<%= (c != null) ? c.getIdCartao() : "" %>" name="idCartao" id="idCartao">
        </div>
        <div class="form-group">
            <label for="idAluno"></label>
            <input type="hidden" class="form-control" name="idAluno" id="idAluno" value="${idAluno}" required="">
        </div>
        <button type="submit" class="btn btn-primary">Confirmar</button>
        <div class="form-group">
            <label for="idCurso"></label>
            <input type="hidden" class="form-control" name="idCurso" id="idAluno" value="${idCurso}" required="">
        </div>
    </form>
</div>
</div> 
</div>              
        </form>
        <h2 style="margin-top:-31px;"><a href="alunoComprarCursos.jsp">Voltar</a></h2>
        <%}%>
    </body>
</html>
