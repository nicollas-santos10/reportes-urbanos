<%-- 
    Document   : ReportesUrbanos
    Created on : 28 de Novembro. de 2026, 14:00:29
    Author     : Juan, Fernando, Murilo Victorino e Nicollas Santos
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
        <title>Cadastro de Reclamação</title>
    </head>
    <body>
        <div class="container">
            <h2>Cadastro de Reclamação</h2>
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

                if (reclamacaoDAO.cadastrar(reclamacao)) {
                    out.println("<br> <b>Reclamação cadastrada com sucesso! Protocolo: " + protocolo + "</b>");
                } else {
                    out.println("<br> <b>Reclamação NÃO cadastrada!</b>");
                }
            %>
        </div>
    </body>
</html>
