<%-- 
    Document   : prod_exc
    Created on : 01 de Dezembro de 2026, 21:03:29
    Author     : Murilo Victorino
--%>

<%@page import="model.Reclamacao"%>
<%@page import="modelDAO.ReclamacaoDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@6.0.0-alpha.2/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-MKn5NWVBEuQXJE7TSKSgPUmMiSCmVTfCsR+VSSeQpHnoyJQZZFn/kBn+Ht5jZDPQ" crossorigin="anonymous">
        <link rel="stylesheet" href="../style.css"/>
        <title>Reportes Urbanos</title>
    </head>
    <body>
        <main>
        <h2 class="text-black text-center mb-8">Exclusão de Reporte</h2>
        <%
            request.setCharacterEncoding("UTF-8"); //Encoding "UTF-8"
            // Entrada
            int id = Integer.parseInt( request.getParameter("id") );

            //Apagar Id
            ReclamacaoDAO reclaDAO = new ReclamacaoDAO();

            // Instância obj.   
            if (reclaDAO.excluir(id)==true){
                out.println("<br> <b>Reporte excluído com sucesso!!!</b> ");
            }else{
                out.println("<br> <b>Reporte Não excluído.</b> ");
            }            
        %>
        </main>
        <script type="module" src="https://cdn.jsdelivr.net/npm/bootstrap@6.0.0-alpha.2/dist/js/bootstrap.bundle.min.js" integrity="sha384-+PW0IDVGGwmpaBQvcXY+W0BcpHpITFB3dSfSoGvDdHtLbrLpSbpGcvtQRM/BJpz+" crossorigin="anonymous"></script>
    </body>
</html>
