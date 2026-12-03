<%-- 
    Document   : prod_exc
    Created on : 01 de Dezembro de 2026, 21:03:29
    Author     : Juan, Fernando, Murilo Victorino e Nicollas Santos
--%>

<%@page import="model.Reclamacao"%>
<%@page import="modelDAO.ReclamacaoDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@6.0.0-alpha.2/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-MKn5NWVBEuQXJE7TSKSgPUmMiSCmVTfCsR+VSSeQpHnoyJQZZFn/kBn+Ht5jZDPQ" crossorigin="anonymous">
        <link rel="stylesheet" href="../style.css"/>
        <title>Reportes Urbanos - Exclusão de Reporte</title>
    </head>
    <body class="vh-100 w-100 d-flex flex-column justify-content-center p-8">
        <main class="container w-50 d-flex flex-column align-items-center">
            <div class="card w-100 p-4 shadow-sm">
                <h2 class="headline fs-lg lh-sm mb-4 text-center">Exclusão de Reporte</h2>
                <%
                    request.setCharacterEncoding("UTF-8"); //Encoding "UTF-8"
                    // Entrada
                    String protocolo = request.getParameter("protocolo");

                    //Apagar por Protocolo
                    ReclamacaoDAO reclaDAO = new ReclamacaoDAO();
                    boolean excluido = (protocolo != null && !protocolo.trim().isEmpty())
                            && reclaDAO.excluir(protocolo.trim());
                %>

                <% if (excluido) { %>
                    <div class="alert alert-success text-center" role="alert">
                        <strong>Reporte excluído com sucesso!</strong>
                    </div>
                <% } else { %>
                    <div class="alert alert-danger text-center" role="alert">
                        <strong>Reporte NÃO excluído!</strong> Verifique o protocolo informado ou a conexão com o banco.
                    </div>
                <% } %>

                <div class="d-flex justify-content-center gap-4 mt-4">
                    <a href="index.html" class="theme-primary btn-solid btn-styled text-decoration-none">Nova Exclusão</a>
                    <a href="../index.html" class="theme-danger btn-solid btn-styled text-decoration-none">Voltar ao Início</a>
                </div>
            </div>
        </main>
        <script type="module" src="https://cdn.jsdelivr.net/npm/bootstrap@6.0.0-alpha.2/dist/js/bootstrap.bundle.min.js" integrity="sha384-+PW0IDVGGwmpaBQvcXY+W0BcpHpITFB3dSfSoGvDdHtLbrLpSbpGcvtQRM/BJpz+" crossorigin="anonymous"></script>
    </body>
</html>
