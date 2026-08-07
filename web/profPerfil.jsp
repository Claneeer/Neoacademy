<%-- 
    Document   : profPerfil
    Created on : 19/05/2024, 20:19:19
    Author     : Victor
--%>

<%@page import="java.util.Base64"%>
<%@page import="model.Professor"%>
<%@page import="model.Professor"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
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
        <title>Professor | Perfil </title>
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
        .bg-info{
            display: flex;
            align-items: center;
            justify-content: center;
            height: 500px;
        }
        #form2{
            margin-left: 200px;
            margin-top: -78px;
        }
        .btn-primary{
            margin-top: 10px;
            margin-bottom: 10px;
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
        .bg-info{
            background: linear-gradient(to right, #f8f9fa, #9370DB, #f8f9fa);
        }
        .links{
            margin-left: -50px;
        }
        #conteudo {
            max-width: auto;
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
            width: 340px; 
            border: 1px solid #ccc;
            border-radius: 5px;
            padding: 5px;
            font-size: 16px;
            background-color: #fff;
            position: relative;
        }
        @media screen and (max-width: 1280px){
        .input-like{
            width: 257px;
            }
        }
        .gender-options {
            display: flex;
            align-items: center;
            justify-content: center;
            margin-top: 20px;
            margin-left: 30px;
        }
        input[type="radio"] {
            transform: scale(0.5);
        }
        @media screen and (min-width: 1920px) and (max-width: 1920px){
            #cont{
                margin-top: 120px;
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
        if (session.getAttribute("plogado") == null) {
            // Se não, redireciona de volta para a primeira página
            response.sendRedirect("index.jsp");
        }else{
        %>
        <header class="header bg-custom-color">
        <div class="container">
            <div class="row align-items-center">
                <div class="col-md-3">
                    <a href="prof.jsp" style="text-decoration: none;" class="logotipo">NeoAcademy<br><div id="subtitulo">Cursos Online</div></a>
                </div>
                <div class="col-md-6 text-center">
                    <a href="prof.jsp" class="btn alert-link">
                        <img src="./imagens/logohome.svg">
                        Página Inicial
                    </a>
                    <a href="profCriarAvaliacao.jsp" class="btn alert-link">
                        <img src="./imagens/logoquiz.svg">
                        Criar Avaliação
                    </a>
                    <a href="profListarAvaliacao.jsp" class="btn alert-link">
                        <img src="./imagens/logoupdate.svg">
                        Gerenciar Avaliação                    
                    </a>
                    <a href="profCriarMaterial.jsp" class="btn alert-link">
                        <img src="./imagens/logocontent.svg">
                        Criar Conteúdo
                    </a>
                    <a href="profListarMaterial.jsp" class="btn alert-link">
                        <img src="./imagens/logoupdate.svg">
                        Gerenciar Conteúdo
                    </a>
                    <a href="profListarNotas.jsp" class="btn alert-link">
                        <img src="./imagens/logonota.svg">
                        Gerenciar Notas
                    </a>
                </div>
                <div class="col-md-3 areaperfil">
                    <jsp:useBean class="model.ProfessorDAO" id="pDAO"/>
                    <%
            Professor p = (Professor) session.getAttribute("plogado");
            int idProfessor = p.getIdProfessor();
            Professor listar = pDAO.getCarregaProfessorID(idProfessor);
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
                            <li><a href="profPerfil.jsp">Perfil</a></li>
                            <li><a href="gerenciar_login.do">Sair</a></li>
                            </ul>
                    </div>
                </div>
            </div>
        </div>
    </header>
           <div class="container mt-5" id="conteudo">
            <form method="POST" action="alterar_professor.do" enctype="multipart/form-data">
            <div class="row justify-content-center">
                <div class="col-md-4">
                    <div class="form-group">
                        <label for="nome">Nome</label>
                        <input type="text" class="form-control" value="<%= listar.getNome() %>" name="nome" required="" maxlength="100" onkeypress="return impedirNumeros(event)">
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="form-group">
                        <label for="email">Email</label>
                        <input type="email" class="form-control remove-space" value="<%= listar.getEmail() %>" name="email" required="" maxlength="50">
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="form-group">
                        <label for="telefone">Telefone</label>
                        <input type="number" class="form-control" value="<%= listar.getTelefone() %>" name="telefone" required="" oninput="limitarDigitos(this, 11)">
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="form-group">
                        <label for="datanasc">Data de Nascimento</label>
                        <input type="date" class="form-control remove-space" value="<%= listar.getData_nasc()%>" name="data_nasc" required="">
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="form-group">
                        <div class="gender-options">
                        <label for="masculino" style="margin-top: 8px;">Masculino</label><input type="radio" class="form-control" name="genero" value="M">                        
                        <label for="feminino" style="margin-top: 8px;">Feminino</label><input type="radio" class="form-control" name="genero" value="F">
                        </div>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="form-group">
                        <label for="cep">CEP</label>
                        <input type="number" class="form-control" id="cep" name="cep" value="<%= listar.getCep()%>" required="" autocomplete="off" oninput="limitarDigitos(this, 8)" onblur="pesquisacep(this.value)">
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="form-group">
                        <label for="logradouro">Logradouro</label>
                        <input type="text" class="form-control" id="rua" name="logradouro" value="<%= listar.getLogradouro() %>" required="" autocomplete="off" maxlength="100">
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="form-group">
                        <label for="bairro">Bairro</label>
                        <input type="text" class="form-control" id="bairro" name="bairro" value="<%= listar.getBairro() %>" required="" autocomplete="off" maxlength="50">
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="form-group">
                        <label for="cidade">Cidade</label>
                        <input type="text" class="form-control" id="cidade" name="cidade" value="<%= listar.getCidade() %>" required="" autocomplete="off" maxlength="50">
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="form-group">
                        <label for="uf">UF</label>
                        <input type="text" class="form-control remove-space" id="uf" value="<%= listar.getUf() %>" name="uf" required="" autocomplete="off" maxlength="2" onkeypress="return impedirNumeros(event)">
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="form-group">
                        <label for="numero">Número</label>
                        <input type="number" class="form-control" name="numero" value="<%= listar.getNumero() %>" required="" autocomplete="off" oninput="limitarDigitos(this, 4)">
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="form-group">
                        <label for="usuario">Usuário</label>
                        <input type="text" class="form-control remove-space" name="usuario" value="<%= listar.getUsuario() %>" required="" autocomplete="off" maxlength="30">
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="form-group">
                        <label for="senha">Senha</label>
                        <input type="password" class="form-control remove-space" id="senha" name="senha" value="<%= listar.getSenha() %>" required="" autocomplete="off" maxlength="20">
                    </div>
                    <div id="senhaAlerta" style="display: none; color: red;">A senha deve conter no mínimo 8 dígitos, um caractere especial e uma letra maiúscula.</div>
                </div>
                <div class="col-md-4">
                    <div class="form-group">
                        <label for="confirmarsenha">Confirmar Senha</label>
                        <input type="password" class="form-control remove-space" name="confirmarsenha" value="<%= listar.getSenha() %>" required="" autocomplete="off" maxlength="20">
                    </div>
                </div>
                    <div class="col-md-4">
                    <div style="font-weight: bold; color: #8A2BE2;">
                        <label for="foto">Foto de Perfil</label>
                        <input type="file" name="foto">
                    </div>
                </div>
                        <input type="hidden" name="idProfessor" value="<%= listar.getIdProfessor() %>">
                        <input type="hidden" name="salario" value="<%= listar.getSalario()%>">
            </div>
                    <div class="row justify-content-center mt-5 text-center">
                <div class="col-md-2">
                    <button type="submit" class="btn btn-primary w-100">Atualizar</button>
                </div>
            </div>  
                        <input type="hidden" name="pagina" value="profPerfil.jsp">
                        <input type="hidden" value="<%= listar.getCpf() %>" name="cpf">
        </form>
        </div><%}%>
    <footer class="text-center py-4" style="margin-top: 20px;">
        <div class="container" id="cont">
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
    </body>
</html>
