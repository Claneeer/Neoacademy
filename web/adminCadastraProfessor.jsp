<%-- 
    Document   : cadastrarProfessores
    Created on : 14/04/2024, 17:10:35
    Author     : Victor
--%>

<%@page import="model.Administrador"%>
<%@page import="java.util.ArrayList"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="pt-br">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="./static/bootstrap/css/bootstrap.min.css"/>
    <link rel="stylesheet" href="./static/bootstrap/bootstrap-theme.min.css"/>
    <title>Cadastro | Professor</title>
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
    
    //impede espaços
    document.addEventListener('DOMContentLoaded', function() {
            // Seleciona todos os campos com a classe 'remove-space'
            var inputCampos = document.querySelectorAll('.remove-space');

            // Itera sobre cada campo selecionado e adiciona o evento de escuta
            inputCampos.forEach(function(inputCampo) {
                inputCampo.addEventListener('input', function() {
                    // Remove espaços em branco do valor do campo de entrada
                    this.value = this.value.replace(/\s/g, '');
                });
            });
        });
    //fim do código
    
    //impedir caracteres para usuario
    document.addEventListener('DOMContentLoaded', function() {
            // Seleciona o campo de entrada pelo ID
            var inputUsuario = document.getElementById('usuario');

            // Adiciona um evento de escuta para o evento de entrada de teclado
            inputUsuario.addEventListener('input', function() {
                // Remove caracteres especiais do valor do campo de entrada
                this.value = this.value.replace(/[^\w\s]/gi, '');
            });
        });
    //fim do código
    
    //requisitos minimos para senha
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
    //fim do código

    // Obtém o elemento de entrada de texto
    var input = document.getElementById('texto');

    // Adiciona um listener de evento de teclado para chamar a função impedirNumeros
    input.addEventListener('keypress', impedirNumeros);
    
    function limpa_formulário_cep() {
            //Limpa valores do formulário de cep.
            document.getElementById('rua').value=("");
            document.getElementById('bairro').value=("");
            document.getElementById('cidade').value=("");
            document.getElementById('uf').value=("");
    }

    function meu_callback(conteudo) {
        if (!("erro" in conteudo)) {
            //Atualiza os campos com os valores.
            document.getElementById('rua').value=(conteudo.logradouro);
            document.getElementById('bairro').value=(conteudo.bairro);
            document.getElementById('cidade').value=(conteudo.localidade);
            document.getElementById('uf').value=(conteudo.uf);
        } //end if.
        else {
            //CEP não Encontrado.
            limpa_formulário_cep();
            alert("CEP não encontrado.");
        }
    }
        
    function pesquisacep(valor) {

        //Nova variável "cep" somente com dígitos.
        var cep = valor.replace(/\D/g, '');

        //Verifica se campo cep possui valor informado.
        if (cep != "") {

            //Expressão regular para validar o CEP.
            var validacep = /^[0-9]{8}$/;

            //Valida o formato do CEP.
            if(validacep.test(cep)) {

                //Preenche os campos com "..." enquanto consulta webservice.
                document.getElementById('rua').value="...";
                document.getElementById('bairro').value="...";
                document.getElementById('cidade').value="...";
                document.getElementById('uf').value="...";

                //Cria um elemento javascript.
                var script = document.createElement('script');

                //Sincroniza com o callback.
                script.src = 'https://viacep.com.br/ws/'+ cep + '/json/?callback=meu_callback';

                //Insere script no documento e carrega o conteúdo.
                document.body.appendChild(script);

            } //end if.
            else {
                //cep é inválido.
                limpa_formulário_cep();
                alert("Formato de CEP inválido.");
            }
        } //end if.
        else {
            //cep sem valor, limpa formulário.
            limpa_formulário_cep();
        }
    };
    </script>
    <style>
        body {
        background-color: #f8f9fa;
    }
    h1{
        font-family: Arial Black;
        text-align: center;
        justify-content: center;
        align-items: center;
        margin-top: 50px;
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
    
    .gender-options {
        display: flex;
        align-items: center;
        justify-content: center;
        gap: 3px;
        margin-top: -20px;
        margin-bottom: 17px;
    }
    .botao{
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
    input[type="radio"] {
        transform: scale(0.5);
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
    <div class="container text-center">
  <div class="row">
    <div class="col-md-6">
        <form action="geren_cad_professor.do" method="POST">
            <div class="form-group">
            <label for="nome">Nome</label>
            <input type="text" class="form-control" name="nome" id="nome" placeholder="Informe o Nome" required="" autocomplete="off" maxlength="100" onkeypress="return impedirNumeros(event)">
        </div>
            <div class="form-group">
            <label for="email">Email</label>
            <input type="email" class="form-control remove-space" name="email" id="email" placeholder="Informe o Email" required="" autocomplete="off" maxlength="50">
        </div>
            <div class="form-group">
            <label for="cpf">CPF</label>
            <input type="number" class="form-control" id="cpf" name="cpf" placeholder="Informe o CPF" required="" autocomplete="off" oninput="limitarDigitos(this, 11)">
        </div>
            <div class="form-group">
            <label for="telefone">Telefone</label>
            <input type="number" class="form-control" id="telefone" name="telefone" placeholder="Informe o Telefone" required="" autocomplete="off" oninput="limitarDigitos(this, 11)">
        </div>
            <div class="form-group">
            <label for="data_nasc">Data de Nascimento</label>
            <input type="date" class="form-control remove-space" name="data_nasc" id="data_nasc" required="" autocomplete="off">
        </div>
        <div class="form-group"><label for="genero">Gênero</label></div>
            <div class="gender-options">
            <input type="radio" class="form-control" id="masculino" name="genero" value="M">
            <label for="masculino" style="margin-top: 8px;">Masculino</label>
            <input type="radio" class="form-control" id="feminino" name="genero" value="F">
            <label for="feminino" style="margin-top: 8px;">Feminino</label>
        </div>
        <div class="form-group">
            <label for="salario">Remuneração</label>
            <input type="number" class="form-control" name="salario" id="salario"  placeholder="" autocomplete="off" oninput="limitarDigitos(this, 5)">
        </div>
        <div class="form-group">
            <label for="cep">CEP</label>
            <input type="number" class="form-control" name="cep" id="cep" placeholder="Informe o CEP" required="" oninput="limitarDigitos(this, 8)" onblur="pesquisacep(this.value)">
        </div>
        <div class="form-group">
            <label for="idProfessor"></label>
            <input type="hidden" class="form-control" name="idProfessor" id="idProfessor" placeholder="">
        </div>
    </div>
    <div class="col-md-6">

        <div class="form-group">
            <label for="rua">Logradouro</label>
            <input type="text" class="form-control" name="logradouro" id="rua" placeholder="Informe o Logradouro" required="" autocomplete="off" maxlength="100">
        </div>
        <div class="form-group">
            <label for="bairro">Bairro</label>
            <input type="text" class="form-control" name="bairro" id="bairro" placeholder="Informe o Bairro" required="" autocomplete="off" maxlength="50">
        </div>
        <div class="form-group">
            <label for="cidade">Cidade</label>
            <input type="text" class="form-control" name="cidade" id="cidade" placeholder="Informe a Cidade" required="" autocomplete="off" maxlength="50">
        </div>
        <div class="form-group">
            <label for="uf">UF</label>
            <input type="text" class="form-control remove-space" name="uf" id="uf" placeholder="Informe a Unidade Federativa" required="" autocomplete="off" maxlength="2" onkeypress="return impedirNumeros(event)">
        </div>
        <div class="form-group">
            <label for="numero">Número</label>
            <input type="number" class="form-control" name="numero" id="numero" placeholder="Informe o Número" required="" autocomplete="off" oninput="limitarDigitos(this, 4)">
        </div>
            <div class="form-group">
            <label for="usuario">Usuário</label>
            <input type="text" class="form-control remove-space" name="usuario" id="usuario" placeholder="Escolha um nome de Usuário" required="" autocomplete="off" maxlength="30">
        </div>
            <div class="form-group">
            <label for="senha">Senha</label>
            <input type="password" class="form-control remove-space" name="senha" id="senha" placeholder="Escolha uma Senha" required="" maxlength="20">
            <div id="senhaAlerta" style="display: none; color: red;">A senha deve conter no mínimo 8 dígitos, um caractere especial e uma letra maiúscula.</div>
        </div>
            <div class="form-group">
            <label for="confirmarsenha">Confirmar Senha</label>
            <input type="password" class="form-control remove-space" name="confirmarsenha" id="confirmarsenha" placeholder="Confirme a senha" required="" maxlength="20">
        </div>
        <div class="form-group">
            <label for="idAdmin"></label>
            <input type="hidden" value="<%= idAdministrador %>" class="form-control" name="idAdmin" id="idAdmin">
        </div>
    </div>
  </div>  
        <button type="submit" class="btn btn-primary btn-block">Cadastrar</button>
    </form>
</div>
          <div class="botao">
            <a href="admin.jsp">Página Inicial</a>
    </div>
        <%}%>
</body>
</html>
