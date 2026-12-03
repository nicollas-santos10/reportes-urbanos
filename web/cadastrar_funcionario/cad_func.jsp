<%-- 
    Document   : ReportesUrbanos
    Created on : 1 de Dezembro. de 2026, 21:03:29
    Author     : Juan, Fernando, Murilo Victorino e Nicollas Santos
--%>

<%@page import="model.Funcionarios"%>
<%@page import="java.time.LocalDate"%>
<%@page import="java.sql.Timestamp"%>
<%@page import="modelDAO.FuncionariosDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Reportes Urbanos - Cadastro de Funcionário</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@6.0.0-alpha.2/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-MKn5NWVBEuQXJE7TSKSgPUmMiSCmVTfCsR+VSSeQpHnoyJQZZFn/kBn+Ht5jZDPQ" crossorigin="anonymous">
        <link href="../style.css" rel="stylesheet" type="text/css"/>
    </head>
    <body class="vh-100 w-100 d-flex flex-column justify-content-center p-8">
        <main class="container w-50 d-flex flex-column align-items-center">
            <div class="card w-100 p-4 shadow-sm">
                <h2 class="headline fs-lg lh-sm mb-4 text-center">Cadastro de Funcionário</h2>
                <%
                    request.setCharacterEncoding("UTF-8"); //Encoding "UTF-8"

                    String dataNascParam = request.getParameter("dataNascimento");
                    LocalDate dataNascimento = (dataNascParam != null && !dataNascParam.isBlank())
                            ? LocalDate.parse(dataNascParam)
                            : null;

                    String dataCadParam = request.getParameter("dataCadastro");
                    LocalDate dataCadastro = (dataCadParam != null && !dataCadParam.isBlank())
                            ? LocalDate.parse(dataCadParam)
                            : null;

                    String cpfParam = request.getParameter("cpf");
                    String cpf = (cpfParam != null) ? cpfParam.replaceAll("\\D", "") : "";

                    // Instância obj. / Entrada
                    Funcionarios func = new Funcionarios(
                            request.getParameter("nome"),
                            request.getParameter("email"),
                            request.getParameter("telefone"),
                            dataNascimento,
                            cpf,
                            dataCadastro,
                            request.getParameter("status"),
                            request.getParameter("cidade"),
                            request.getParameter("estado"),
                            Float.parseFloat(request.getParameter("salario")),
                            request.getParameter("cargo"));

                    //SALVAR - GRAVAR
                    FuncionariosDAO funcDAO = new FuncionariosDAO();
                    boolean cadastrado = funcDAO.cadastrar(func);
                %>

                <% if (cadastrado) { %>
                    <div class="alert alert-success text-center" role="alert">
                        <strong>Funcionário inserido com sucesso!</strong>
                    </div>
                <% } else { %>
                    <div class="alert alert-danger text-center" role="alert">
                        <strong>Funcionário NÃO cadastrado!</strong> Verifique os dados ou a conexão com o banco.
                    </div>
                <% } %>

                <div class="d-flex justify-content-center gap-4 mt-4">
                    <a href="index.html" class="theme-primary btn-solid btn-styled text-decoration-none">Novo Cadastro</a>
                    <a href="../index.html" class="theme-danger btn-solid btn-styled text-decoration-none">Voltar ao Início</a>
                </div>
            </div>
        </main>
        <script type="module" src="https://cdn.jsdelivr.net/npm/bootstrap@6.0.0-alpha.2/dist/js/bootstrap.bundle.min.js" integrity="sha384-+PW0IDVGGwmpaBQvcXY+W0BcpHpITFB3dSfSoGvDdHtLbrLpSbpGcvtQRM/BJpz+" crossorigin="anonymous"></script>
    </body>
</html>
