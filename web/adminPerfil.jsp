<%-- 
    Document   : adminPerfil
    Created on : 19/05/2024, 21:14:20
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
        <title>Administrador | Perfil </title>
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
                height: 550px;
                display: flex; 
                align-items: center;
                justify-content: center;
                background-color: whitesmoke;
                max-width: auto;
                margin: 20px auto;
                padding: 30px;
                background-color: #fff;
                border-radius: 10px;
                box-shadow: 0px 0px 20px rgba(0, 0, 0, 0.1);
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
            .gender-options {
                display: flex;
                align-items: center;
                justify-content: center;
                margin-top: 20px;
                margin-left: 30px;
                gap: 15px;
            }
            #att{
                width: 100%;
                padding: 12px;
                border-radius: 5px;
                background-color: #9370DB;
                border: none;
                transition: background-color 0.3s;
                cursor: pointer;
            }
            #att:hover{
                background-color: #8A2BE2;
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
        %>
        <div class="b_lateral">
            <div class="circle rounded-circle">
                <div style='display: flex; align-items: center; justify-content: center;'>
                    <jsp:useBean class="model.AdministradorDAO" id="aDAO"/>
                    <%
            Administrador a = (Administrador) session.getAttribute("alogado");
            int idAdmin = a.getIdAdmin();
            Administrador listar = aDAO.getCarregaAdministradorID(idAdmin);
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
        <div class="conteudo">
            <div class="container mt-5" id="conteudo">
            <form method="POST" action="alterar_administrador.do" enctype="multipart/form-data">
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
                            <label for="masculino" style="margin-top: 8px;">Masculino</label><input style="width: 20px;" type="radio" class="form-control" name="genero" value="M">                        
                        <label for="feminino" style="margin-top: 8px;">Feminino</label><input style="width: 20px;" type="radio" class="form-control" name="genero" value="F">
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
                        <input type="hidden" name="idAdmin" value="<%= listar.getIdAdmin() %>">
                        <input type="hidden" value="<%= listar.getCpf() %>" name="cpf">
                        <input type="hidden" name="salario" value="<%= listar.getSalario()%>">
                        <input type="hidden" name="pagina" value="adminPerfil.jsp">
            </div>
                    <div class="row justify-content-center mt-5 text-center">
                <div class="col-md-2" style="margin-left: 450px; margin-top: 20px;">
                    <button type="submit" class="btn btn-primary w-100" id="att">Atualizar</button>
                </div>
            </div>
        </form>
    </div>
        </div>
    </body><%}%>
</html>
