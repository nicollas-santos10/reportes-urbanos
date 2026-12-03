<%@page import="java.util.ArrayList"%>
<%@page import="java.util.List"%>
<%@page import="model.Reclamacao"%>
<%@page import="modelDAO.ReclamacaoDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Resultado da Consulta de Reportes</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@6.0.0-alpha.2/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-MKn5NWVBEuQXJE7TSKSgPUmMiSCmVTfCsR+VSSeQpHnoyJQZZFn/kBn+Ht5jZDPQ" crossorigin="anonymous">
    </head>
    <body class="p-4">
        <h2>Resultado da Consulta</h2>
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
                    Reclamacao rec = recDAO.consultarCat(categoria.trim());
                    if (rec != null && rec.getId() != 0) {
                        resultados.add(rec);
                    }
                }
            } else if ("bairro".equals(acao)) {
                String bairro = request.getParameter("consultaBairro");
                if (bairro == null || bairro.trim().isEmpty()) {
                    mensagemErro = "Informe um bairro para consultar.";
                } else {
                    Reclamacao rec = recDAO.consultarBairro(bairro.trim());
                    if (rec != null && rec.getId() != 0) {
                        resultados.add(rec);
                    }
                }
            } else if ("cpf".equals(acao)) {
                String cpf = request.getParameter("consultaUsuario");
                if (cpf == null || cpf.trim().isEmpty()) {
                    mensagemErro = "Informe um CPF para consultar.";
                } else {
                    Reclamacao rec = recDAO.consultarCpf(cpf.trim());
                    if (rec != null && rec.getId() != 0) {
                        resultados.add(rec);
                    }
                }
            } else if ("protocolo".equals(acao)) {
                String protocolo = request.getParameter("consultaProtocolo");
                if (protocolo == null || protocolo.trim().isEmpty()) {
                    mensagemErro = "Informe um protocolo para consultar.";
                } else {
                    Reclamacao rec = recDAO.consultarProt(protocolo.trim());
                    if (rec != null && rec.getId() != 0) {
                        resultados.add(rec);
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
                <p><b><%= mensagemErro %></b></p>
        <%
            } else if (resultados.isEmpty()) {
        %>
                <p><b>Nenhuma reclamação encontrada.</b></p>
        <%
            } else {
        %>
                <table class="table table-bordered">
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Protocolo</th>
                            <th>Categoria</th>
                            <th>Descrição</th>
                            <th>Local</th>
                            <th>Bairro</th>
                            <th>Data</th>
                            <th>Prioridade</th>
                            <th>Status</th>
                            <th>CPF Usuário</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                            for (int i = 0; i < resultados.size(); i++) {
                                Reclamacao rec = resultados.get(i);
                        %>
                        <tr>
                            <td><%= rec.getId() %></td>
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
        <%
            }
        %>
    </body>
</html>