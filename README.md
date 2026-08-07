<div align="center">

# 🎓 NeoAcademy

**Plataforma de Ensino a Distância (EAD)**

[![Java](https://img.shields.io/badge/Java-8-ED8B00?style=for-the-badge&logo=openjdk&logoColor=white)](https://www.java.com/)
[![JSP](https://img.shields.io/badge/JSP-Servlets-5382A1?style=for-the-badge&logo=java&logoColor=white)](https://jakarta.ee/)
[![MySQL](https://img.shields.io/badge/MySQL-5.7+-4479A1?style=for-the-badge&logo=mysql&logoColor=white)](https://www.mysql.com/)
[![Bootstrap](https://img.shields.io/badge/Bootstrap-4-7952B3?style=for-the-badge&logo=bootstrap&logoColor=white)](https://getbootstrap.com/)
[![GlassFish](https://img.shields.io/badge/GlassFish-Server-F58220?style=for-the-badge&logo=eclipse&logoColor=white)](https://glassfish.org/)
[![License](https://img.shields.io/badge/Licença-MIT-9370DB?style=for-the-badge)](LICENSE)

> *Facilitando uma jornada educacional acessível e de alta qualidade, capacitando alunos a alcançar seus objetivos profissionais.*

</div>

---

## 📋 Índice

- [Sobre o Projeto](#-sobre-o-projeto)
- [Funcionalidades](#-funcionalidades)
- [Arquitetura](#-arquitetura)
- [Tecnologias](#-tecnologias)
- [Estrutura do Projeto](#-estrutura-do-projeto)
- [Pré-requisitos](#-pré-requisitos)
- [Instalação e Configuração](#-instalação-e-configuração)
- [Banco de Dados](#-banco-de-dados)
- [Perfis de Usuário](#-perfis-de-usuário)
- [Contribuição](#-contribuição)
- [Autores](#-autores)

---

## 📖 Sobre o Projeto

A **NeoAcademy** é uma plataforma web completa de educação a distância, desenvolvida como projeto acadêmico em Java EE. A aplicação gerencia todo o ciclo educacional — do cadastro de alunos à emissão de notas — com painéis dedicados para três perfis distintos: **Administrador**, **Professor** e **Aluno**.

### ✨ Destaques

| Característica | Descrição |
|---|---|
| 🔐 Autenticação | Sistema de login por perfil com recuperação de senha via e-mail |
| 💳 Pagamentos | Módulo de compra de cursos com gestão de cartões |
| 📊 Avaliações | Criação de quizzes (Verdadeiro/Falso e Associação de Elementos) |
| 📁 Materiais | Upload e download de conteúdo didático por disciplina |
| 👤 Perfis Ricos | Páginas de perfil completas com foto e dados pessoais |

---

## 🚀 Funcionalidades

<details>
<summary><strong>👨‍💼 Painel do Administrador</strong></summary>

- ✅ Cadastrar, listar, editar e excluir **Administradores**
- ✅ Cadastrar, listar, editar e excluir **Professores**
- ✅ Listar e editar **Alunos**
- ✅ Gerenciar **Cursos**, **Disciplinas** e **Turmas**
- ✅ Visualizar e editar próprio perfil
</details>

<details>
<summary><strong>👨‍🏫 Painel do Professor</strong></summary>

- ✅ Criar e gerenciar **Avaliações** (Verdadeiro/Falso e Associação de Elementos)
- ✅ Upload e gestão de **Materiais Didáticos**
- ✅ Lançar e alterar **Notas** dos alunos por disciplina
- ✅ Visualizar e editar próprio perfil com foto
</details>

<details>
<summary><strong>👨‍🎓 Painel do Aluno</strong></summary>

- ✅ **Comprar Cursos** com integração de cartão de crédito
- ✅ Visualizar **Minhas Disciplinas** e acessar **Materiais**
- ✅ Realizar **Avaliações** online com correção automática
- ✅ Consultar **Notas** e histórico de **Transações**
- ✅ Gerenciar **Cartões de Pagamento**
- ✅ Visualizar e editar próprio perfil com foto
</details>

<details>
<summary><strong>🔑 Autenticação Geral</strong></summary>

- ✅ Login unificado com redirecionamento por perfil
- ✅ Recuperação de senha em 3 etapas (e-mail → código → redefinição)
- ✅ Cadastro de novos alunos com formulário completo
</details>

---

## 🏗️ Arquitetura

O projeto segue o padrão **MVC (Model-View-Controller)** clássico do Java EE:

```
┌──────────────────────────────────────────────┐
│           CAMADA DE VISÃO (View)             │
│         JSP + Bootstrap + CSS                │
│   (web/*.jsp, web/static/, web/imagens/)     │
└────────────────────┬─────────────────────────┘
                     │ HTTP Request/Response
┌────────────────────▼─────────────────────────┐
│        CAMADA DE CONTROLE (Controller)       │
│            Java Servlets (.do)               │
│         (src/java/controller/*.java)         │
└────────────────────┬─────────────────────────┘
                     │ Java Objects
┌────────────────────▼─────────────────────────┐
│           CAMADA DE MODELO (Model)           │
│         Entidades + DAOs + MySQL             │
│           (src/java/model/*.java)            │
│         jdbc:mysql://localhost:3306          │
└──────────────────────────────────────────────┘
```

> **Padrão DAO** (Data Access Object) é utilizado para toda comunicação com o banco de dados, isolando a lógica de persistência do restante da aplicação.

---

## 🛠️ Tecnologias

| Camada | Tecnologia | Versão |
|--------|-----------|--------|
| **Backend** | Java EE / Jakarta EE | Java 8 |
| **Web** | JSP (JavaServer Pages) | 2.3 |
| **Servlets** | Java Servlets | 3.1 |
| **Frontend** | Bootstrap | 4.x |
| **Banco de Dados** | MySQL | 5.7+ |
| **Driver JDBC** | MySQL Connector/J | — |
| **Servidor de Aplicação** | GlassFish | 4.x / 5.x |
| **Build** | Apache Ant + NetBeans | — |
| **Tipografia** | Google Fonts (Roboto) | — |

---

## 📁 Estrutura do Projeto

```
NeoAcademy/
│
├── 📄 build.xml                    # Script de build Apache Ant
│
├── 📂 nbproject/                   # Configurações do NetBeans IDE
│   ├── build-impl.xml
│   ├── project.properties          # Dependências e configurações de build
│   └── project.xml
│
├── 📂 src/
│   └── 📂 java/
│       ├── 📂 controller/          # Servlets (lógica de controle)
│       │   ├── GerenciarLogin.java
│       │   ├── GerenciarCompra.java
│       │   ├── GerenCadAluno.java
│       │   ├── GerenCadProfessor.java
│       │   ├── AlterarAluno.java
│       │   ├── AlterarProfessor.java
│       │   ├── CriarFormAE.java    # Avaliação: Associação de Elementos
│       │   ├── CriarFormVF.java    # Avaliação: Verdadeiro ou Falso
│       │   ├── ChecarResposta.java
│       │   ├── RecuperarSenha1/2/3.java
│       │   └── ... (26 servlets no total)
│       │
│       └── 📂 model/               # Entidades e DAOs
│           ├── DatabaseDAO.java    # Conexão com MySQL
│           ├── Usuario.java / UsuarioDAO.java
│           ├── Aluno.java / AlunoDAO.java
│           ├── Professor.java / ProfessorDAO.java
│           ├── Administrador.java / AdministradorDAO.java
│           ├── Curso.java / CursoDAO.java
│           ├── Disciplina.java / DisciplinaDAO.java
│           ├── Turma.java / TurmaDAO.java
│           ├── Avaliacao.java / AvaliacaoDAO.java
│           ├── Material.java / MaterialDAO.java
│           ├── Cartao.java / CartaoDAO.java
│           ├── Transacao.java / TransacaoDAO.java
│           ├── NotasDisc.java / NotasDiscDAO.java
│           └── ... (29 classes no total)
│
├── 📂 test/                        # Testes unitários
│
└── 📂 web/                         # Recursos web (frontend)
    ├── 📂 WEB-INF/
    │   └── web.xml                 # Configuração dos Servlets
    │
    ├── 📂 static/                  # Assets estáticos
    │   ├── 📂 bootstrap/           # Bootstrap CSS/JS
    │   ├── index.css
    │   ├── menu.css
    │   ├── home.css
    │   ├── cad_usuario.css
    │   └── recuperaSenha.css
    │
    ├── 📂 imagens/                 # Logotipos e ícones SVG
    │   ├── logo1.png
    │   └── ... (26 arquivos)
    │
    ├── 📂 datatables/              # Plugin de tabelas interativas
    │
    ├── index.jsp                   # 🏠 Página de login/inicial
    ├── cadastraAluno.jsp           # Cadastro de novos alunos
    │
    ├── admin.jsp                   # 👨‍💼 Dashboard do administrador
    ├── adminListarAlunos.jsp
    ├── adminListarProfessores.jsp
    ├── adminListarCursos.jsp
    ├── adminListarDisciplinas.jsp
    ├── adminListarTurmas.jsp
    ├── adminCadastra*.jsp          # Formulários de cadastro
    ├── adminAltera*.jsp            # Formulários de edição
    ├── adminPerfil.jsp
    │
    ├── prof.jsp                    # 👨‍🏫 Dashboard do professor
    ├── profListarAvaliacao.jsp
    ├── profListarMaterial.jsp
    ├── profListarNotas.jsp
    ├── profCriar*.jsp              # Criação de conteúdo
    ├── profAltera*.jsp             # Edição de conteúdo
    ├── profPerfil.jsp
    │
    ├── aluno.jsp                   # 👨‍🎓 Dashboard do aluno
    ├── alunoMeusCursos.jsp
    ├── alunoComprarCursos.jsp
    ├── alunoDisciplinas.jsp
    ├── alunoMaterial.jsp
    ├── alunoAvaliacao.jsp
    ├── alunoListarNotas.jsp
    ├── alunoMeusCartoes.jsp
    ├── alunoTransacoes.jsp
    ├── alunoPagamento.jsp
    ├── alunoPerfil.jsp
    │
    └── recuperaSenha1/2/3.jsp     # Fluxo de recuperação de senha
```

---

## ✅ Pré-requisitos

Antes de começar, certifique-se de ter instalado:

- ☕ **JDK 8** ou superior → [Download](https://www.oracle.com/java/technologies/downloads/)
- 🐟 **GlassFish Server 4.x ou 5.x** → [Download](https://glassfish.org/download)
- 🐬 **MySQL Server 5.7+** → [Download](https://dev.mysql.com/downloads/mysql/)
- 🛠️ **Apache NetBeans IDE** (recomendado) → [Download](https://netbeans.apache.org/)
- 🔌 **MySQL Connector/J** (JDBC Driver) → [Download](https://dev.mysql.com/downloads/connector/j/)

---

## ⚙️ Instalação e Configuração

### 1. Clone o repositório

```bash
git clone https://github.com/seu-usuario/NeoAcademy.git
cd NeoAcademy
```

### 2. Configure o Banco de Dados

Crie o banco de dados MySQL e importe o schema (veja a seção [Banco de Dados](#-banco-de-dados)).

```sql
CREATE DATABASE neoacademy CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
```

### 3. Configure a Conexão com o Banco

Edite o arquivo [`src/java/model/DatabaseDAO.java`](src/java/model/DatabaseDAO.java):

```java
public final String URL  = "jdbc:mysql://localhost:3306/neoacademy";
public final String USER = "seu_usuario";   // ← altere aqui
public final String SENHA = "sua_senha";    // ← altere aqui
```

### 4. Abra no NetBeans

1. Abra o **NetBeans IDE**
2. Vá em `File → Open Project` e selecione a pasta `NeoAcademy`
3. Certifique-se de que o **GlassFish Server** está configurado em `Tools → Servers`
4. Adicione o **MySQL Connector/J** em `Libraries`

### 5. Execute o projeto

```
Clique com o botão direito no projeto → Run (F6)
```

O projeto estará disponível em: **`http://localhost:8080/NeoAcademy/`**

---

## 🗄️ Banco de Dados

O projeto usa **MySQL** com o banco de dados `neoacademy`. Abaixo está o modelo de entidades:

### Principais Entidades

| Entidade | Descrição |
|----------|-----------|
| `usuario` | Base para todos os usuários (CPF, email, foto, etc.) |
| `aluno` | Herda de usuário — estudantes da plataforma |
| `professor` | Herda de usuário — instrutores |
| `administrador` | Herda de usuário — gestores do sistema |
| `curso` | Cursos disponíveis para compra |
| `disciplina` | Disciplinas vinculadas a cursos |
| `turma` | Turmas que agrupam alunos e professores |
| `avaliacao` | Provas e quizzes por disciplina |
| `material` | Arquivos didáticos (PDFs, vídeos, etc.) |
| `cartao` | Cartões de crédito dos alunos |
| `transacao` | Histórico de compras e pagamentos |
| `matricula` | Vínculo aluno-turma |
| `notasdisc` | Notas por disciplina |
| `notascurso` | Médias finais por curso |

> 💡 **Dica:** Verifique se o schema SQL está disponível na pasta `setup/` do projeto ou solicite ao responsável.

---

## 👥 Perfis de Usuário

### 🔴 Administrador
Acesso total ao sistema. Gerencia usuários, cursos, disciplinas e turmas.

### 🟡 Professor
Acesso ao painel pedagógico. Cria avaliações, envia materiais e lança notas.

### 🟢 Aluno
Acessa cursos, conteúdos, realiza avaliações e gerencia pagamentos.

---

## 🤝 Contribuição

Contribuições são sempre bem-vindas! Para contribuir:

1. 🍴 Faça um **fork** do projeto
2. 🌿 Crie uma branch para sua feature: `git checkout -b feature/MinhaFeature`
3. 💾 Commit suas mudanças: `git commit -m 'feat: adiciona MinhaFeature'`
4. 📤 Push para a branch: `git push origin feature/MinhaFeature`
5. 🔃 Abra um **Pull Request**

### Padrão de commits (recomendado)

```
feat:     nova funcionalidade
fix:      correção de bug
docs:     atualização de documentação
style:    formatação de código
refactor: refatoração sem mudança de funcionalidade
test:     adição ou correção de testes
```

---

## 📄 Licença

Este projeto está licenciado sob a **Licença MIT** — veja o arquivo [LICENSE](LICENSE) para mais detalhes.

---

## 👨‍💻 Autores

Desenvolvido com 💜 como projeto acadêmico.

<div align="center">

---

*© 2024 NeoAcademy — Todos os direitos reservados.*

**[⬆ Voltar ao topo](#-neoAcademy)**

</div>
