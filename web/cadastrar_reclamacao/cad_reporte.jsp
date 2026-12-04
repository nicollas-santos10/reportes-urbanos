<%-- 
    Document   : ReportesUrbanos
    Created on : 28 de Novembro. de 2026, 14:00:29
    Author     : Juan Fernando, Murilo Victorino e Nicollas Santos
--%>

<%@page import="model.Reclamacao"%>
<%@page import="modelDAO.ReclamacaoDAO"%>
<%@page import="java.time.LocalDate"%>
<%@page import="java.time.LocalDateTime"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Reportes Urbanos - Cadastro de Reclamação</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@6.0.0-alpha.2/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-MKn5NWVBEuQXJE7TSKSgPUmMiSCmVTfCsR+VSSeQpHnoyJQZZFn/kBn+Ht5jZDPQ" crossorigin="anonymous">
        <link href="../style.css" rel="stylesheet" type="text/css"/>
    </head>
    <body class="vh-100 w-100 d-flex flex-column justify-content-center p-8">
        <main class="container w-50 d-flex flex-column align-items-center">
            <div class="card w-100 p-4 shadow-sm">
                <h2 class="headline fs-lg lh-sm mb-4 text-center">Cadastro de Reclamação</h2>
                <%
                    request.setCharacterEncoding("UTF-8");

                    String protocolo = "REP-" + System.currentTimeMillis();

                    String dataParam = request.getParameter("dataProblema");
                    LocalDateTime dataProblema = (dataParam != null && !dataParam.isBlank())
                            ? LocalDate.parse(dataParam).atStartOfDay()
                            : LocalDateTime.now();

                    String cpfParam = request.getParameter("solicitante");
                    String usuarioCpf = (cpfParam != null) ? cpfParam.replaceAll("\\D", "") : "";

                    Reclamacao reclamacao = new Reclamacao(
                            protocolo,
                            request.getParameter("categoria"),
                            request.getParameter("descricao"),
                            request.getParameter("local"),
                            request.getParameter("bairro"),
                            dataProblema,
                            request.getParameter("prioridade"),
                            request.getParameter("status"),
                            usuarioCpf
                    );

                    ReclamacaoDAO reclamacaoDAO = new ReclamacaoDAO();
                    boolean cadastrado = reclamacaoDAO.cadastrar(reclamacao);
                %>

                <% if (cadastrado) { %>
                    <div class="alert alert-success text-center" role="alert">
                        <strong>Reclamação cadastrada com sucesso!</strong><br>
                        Protocolo: <strong><%= protocolo %></strong>
                    </div>
                <% } else { %>
                    <div class="alert alert-danger text-center" role="alert">
                        <strong>Reclamação NÃO cadastrada!</strong> Verifique se o CPF do solicitante já está cadastrado ou a conexão com o banco.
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
