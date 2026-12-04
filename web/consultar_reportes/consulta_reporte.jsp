<%-- 
    Document   : ReportesUrbanos
    Created on : 03 de Novembro. de 2026, 01:15:00
    Author     : Juan Fernando, Murilo Victorino e Nicollas Santos
--%>

<%@page import="java.util.ArrayList"%>
<%@page import="java.util.List"%>
<%@page import="model.Reclamacao"%>
<%@page import="modelDAO.ReclamacaoDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Reportes Urbanos - Resultado da Consulta de Reportes</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@6.0.0-alpha.2/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-MKn5NWVBEuQXJE7TSKSgPUmMiSCmVTfCsR+VSSeQpHnoyJQZZFn/kBn+Ht5jZDPQ" crossorigin="anonymous">
        <link href="../style.css" rel="stylesheet" type="text/css"/>
    </head>
    <body class="p-8">
        <div class="container">
            <h2 class="headline fs-lg lh-sm mb-4">Resultado da Consulta</h2>
        <%
            request.setCharacterEncoding("UTF-8");
            String acao = request.getParameter("acao");
            ReclamacaoDAO recDAO = new ReclamacaoDAO();
            List<Reclamacao> resultados = new ArrayList<>();
            String mensagemErro = null;

            if (acao == null || acao.trim().isEmpty()) {
                mensagemErro = "Nenhuma opção de consulta foi selecionada.";
            } else if ("categoria".equals(acao)) {
                String categoria = request.getParameter("consultaCategoria");
                if (categoria == null || categoria.trim().isEmpty()) {
                    mensagemErro = "Informe uma categoria para consultar.";
                } else {
                    List<Reclamacao> lista = recDAO.consultarCat(categoria.trim());
                    if (lista != null) {
                        resultados.addAll(lista);
                    }
                }
            } else if ("bairro".equals(acao)) {
                String bairro = request.getParameter("consultaBairro");
                if (bairro == null || bairro.trim().isEmpty()) {
                    mensagemErro = "Informe um bairro para consultar.";
                } else {
                    List<Reclamacao> lista = recDAO.consultarBairro(bairro.trim());
                    if (lista != null) {
                        resultados.addAll(lista);
                    }
                }
            } else if ("cpf".equals(acao)) {
                String cpf = request.getParameter("consultaUsuario");
                if (cpf == null || cpf.trim().isEmpty()) {
                    mensagemErro = "Informe um CPF para consultar.";
                } else {
                    List<Reclamacao> lista = recDAO.consultarCpf(cpf.trim());
                    if (lista != null) {
                        resultados.addAll(lista);
                    }
                }
            } else if ("protocolo".equals(acao)) {
                String protocolo = request.getParameter("consultaProtocolo");
                if (protocolo == null || protocolo.trim().isEmpty()) {
                    mensagemErro = "Informe um protocolo para consultar.";
                } else {
                    List<Reclamacao> lista = recDAO.consultarProt(protocolo.trim());
                    if (lista != null) {
                        resultados.addAll(lista);
                    }
                }
            } else if ("geral".equals(acao)) {
                List<Reclamacao> listaGeral = recDAO.consultarGeral();
                if (listaGeral != null) {
                    resultados.addAll(listaGeral);
                }
            }

            if (mensagemErro != null) {
        %>
                <div class="alert alert-warning" role="alert">
                    <strong><%= mensagemErro %></strong>
                </div>
        <%
            } else if (resultados.isEmpty()) {
        %>
                <div class="alert alert-info" role="alert">
                    <strong>Nenhuma reclamação encontrada.</strong>
                </div>
        <%
            } else {
        %>
                <div class="table-responsive">
                    <table class="table table-striped table-hover table-bordered align-middle">
                        <thead class="table-dark">
                            <tr>
                                <th scope="col">ID</th>
                                <th scope="col">Protocolo</th>
                                <th scope="col">Categoria</th>
                                <th scope="col">Descrição</th>
                                <th scope="col">Local</th>
                                <th scope="col">Bairro</th>
                                <th scope="col">Data</th>
                                <th scope="col">Prioridade</th>
                                <th scope="col">Status</th>
                                <th scope="col">CPF Usuário</th>
                            </tr>
                        </thead>
                        <tbody>
                            <%
                                for (int i = 0; i < resultados.size(); i++) {
                                    Reclamacao rec = resultados.get(i);
                            %>
                            <tr>
                                <th scope="row"><%= rec.getId() %></th>
                                <td><%= rec.getProtocolo() %></td>
                                <td><%= rec.getCategoria() %></td>
                                <td><%= rec.getDescricao() %></td>
                                <td><%= rec.getLocal() %></td>
                                <td><%= rec.getBairro() %></td>
                                <td><%= rec.getData() %></td>
                                <td><%= rec.getPrioridade() %></td>
                                <td><%= rec.getStatus() %></td>
                                <td><%= rec.getUsuario_cpf() %></td>
                            </tr>
                            <%
                                }
                            %>
                        </tbody>
                    </table>
                </div>
        <%
            }
        %>
            <div class="d-flex gap-4 mt-4">
                <a href="index.html" class="theme-primary btn-solid btn-styled text-decoration-none">Nova Consulta</a>
                <a href="../index.html" class="theme-danger btn-solid btn-styled text-decoration-none">Voltar ao Início</a>
            </div>
        </div>
        <script type="module" src="https://cdn.jsdelivr.net/npm/bootstrap@6.0.0-alpha.2/dist/js/bootstrap.bundle.min.js" integrity="sha384-+PW0IDVGGwmpaBQvcXY+W0BcpHpITFB3dSfSoGvDdHtLbrLpSbpGcvtQRM/BJpz+" crossorigin="anonymous"></script>
    </body>
</html>