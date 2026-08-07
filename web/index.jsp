<%-- 
    Document   : index
    Created on : 25/03/2024, 18:40:07
    Author     : Victor
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="pt-br">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="./static/bootstrap/css/bootstrap.min.css"/>
    <link rel="stylesheet" href="./static/bootstrap/bootstrap-theme.min.css"/>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Roboto:ital,wght@0,
        100;0,300;0,400;0,500;0,700;0,900;1,100;1,300;1,400;1,500;1,700;1,900&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Material+
              Symbols+Outlined:opsz,wght,FILL,GRAD@20..48,100..700,0..1,-50..200" />
    <title>NeoAcademy</title>
    <style>
    body, html {
        height: 100%;
        margin: 0;
        justify-content: center;
        align-items: center;
        background-color: #f8f9fa;
    }
    .container {
        display: flex;
        justify-content: center;
    }
    .card {
        margin-top: 100px;
        margin-left: 100px;
        margin-right: 100px;
        margin-bottom: 100px;
        max-width: 400px;
        flex: 1;
    }
    #resumo{
        background-color: #9370DB;
        border-radius: 5px;
    }
    #texto{
        border-radius: 5px;
        background-color: #fff;
    }
    #login{
        background-color: #fff;
        border-radius: 5px;
    }
    .bg-custom-color{
        border-radius: 5px;
        background-color: #9370DB;
    }
    .bg-custom-color:hover{
        background-color: #8A2BE2;
    }
    #esqSenha{
        margin-left: 200px;
        padding: 1px;
        color: #9370DB;
    }
    #matricula{
        margin-left: 5px;
        color: #9370DB;
    }
    #matricula:hover, #esqSenha:hover{
        color: red;
    }
    p{
        margin-left: 10px;
    }
    .logotipo{
            font-family: "Roboto", sans-serif;
            font-weight: 900;
            font-style: italic;
            display: flex;
            font-size: 30px;
            margin-top: 70px;
            margin-bottom: 20px;
            margin-left: 150px;
            color: #9370DB;
            width: 225px;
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
    #links{
        margin-top: 85px;
  
    }
    .custom-margin{
        margin-right: 20px;
        color: #9370DB;
    }
    .custom-margin:hover{
        color: red;
        text-decoration: none;
    }
    .linkroda{
        color: #9370DB;
    }
    .linkroda:hover{
        text-decoration: none;
        color: red;
    }
    #copy{
        margin-top: 85px;
        margin-left: -50px;
    }
    @media screen and (min-width: 1920px) and (max-width: 1920px){
        body{
            overflow: hidden;
        }
        .container{
            margin-top: 150px;
        }
        .container-fluid{
            margin-top: 200px;
        }
        #subtitulo{
            margin-left: -140px;
        }
    }
    </style>
</head>
<body>
<div class="container mt-5">
  <!-- Caixa de Texto -->
  <div class="card">
    <div class="card-header text-white" id="resumo">
      <h3 class="text-center"> Bem-vindo à NeoAcademy!</h3>
    </div>
    <div class="card-body" id="texto">
       <p><b>Quem somos</b><p>Uma empresa de educação a distância, moldando os melhores profissionais para o 
       mercado de trabalho.<p>
       <b>Objetivos</b><p>Facilitar uma jornada educacional acessível e de alta qualidade, capacitando os alunos a 
       alcançarem 
       seus objetivos pessoais e profissionais em seu próprio ritmo e localização.</p>
    </div>
  </div>
  <!-- Caixa de Login -->
  <div class="card">
    <div class="card-header text-white" id="login">
      <h3 class="text-center">Login</h3>
    </div>
    <div class="card-body">
        <form action="gerenciar_login.do" method="POST">
        <div class="form-group">
          <label for="usuario">Nome de Usuário</label>
          <input type="text" class="form-control" name="usuario" id="usuario" autocomplete="off" placeholder="Digite seu nome de usuário">
        </div>
        <div class="form-group">
            <label for="senha">Senha</label><a id="esqSenha" href="recuperaSenha1.jsp">Esqueceu a senha?</a>
          <input type="password" class="form-control" name="senha" id="senha" placeholder="Digite sua senha">
        </div>
          <button type="submit" class="btn bg-custom-color btn-block">Entrar</button>
          Ainda não possui uma conta?<a id="matricula" href="cadastraAluno.jsp">Matricule-se já!</a>
      </form>
    </div>
  </div>
</div>
<footer class="container-fluid">
  <div class="row">
    <div class="col-md-4 text-center">
      <a href="index.jsp" style="text-decoration: none;" class="logotipo">NeoAcademy<br><div id="subtitulo">Cursos Online</div></a>
    </div>
      <div class="col-md-3 text-center" id="copy">
      <p style="color: #9370DB;">&copy; 2024 NeoAcademy. Todos os direitos reservados.</p>
    </div>
    <div class="col-md-5 text-center" id="links">
        <nav class="nav">
        <a class="nav-link custom-margin" href="https://www.facebook.com/neoacademy" target="_blank">Facebook</a> |
        <a class="nav-link custom-margin" href="https://www.instagram.com/neoacademy" target="_blank">Instagram</a> |
        <a class="nav-link custom-margin" href="https://www.twitter.com/neoacademy" target="_blank">Twitter</a> |
        <a class="nav-link custom-margin" href="https://www.linkedin.com/company/neoacademy" target="_blank">LinkedIn</a> |
        <a class="nav-link custom-margin" href="https://chat.whatsapp.com/GPenBCjGkPwLkqWifdnyJE" target="_blank">Whatsapp</a> |
        <a class="linkroda" href="#">Termos de Uso</a> |
        <a class="linkroda" href="#">Política de Privacidade</a> |
        <g style="color: #9370DB;">Contato:</g> <b>suporte@neoAcademy.com<b>
        </nav>
    </div>
  </div>
</footer>
</div>
</body>
</html>