<%@page import="model.Reclamacao"%>
<%@page import="modelDAO.ReclamacaoDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Consulta de Reclamações - Bairro</title>
    </head>
    <body>
        <h2>Controle de Reclamações - Consultar por Bairro</h2>
        <%
            request.setCharacterEncoding("UTF-8");
            String bairro = request.getParameter("bairro");

            if (bairro == null || bairro.trim().isEmpty()) {
                out.println("<br> <b>Informe um bairro válido!</b>");
            } else {
                ReclamacaoDAO recDAO = new ReclamacaoDAO();
                Reclamacao rec = recDAO.consultarBairro(bairro);

                if (rec == null || rec.getId() == 0) {
                    out.println("<br> <b>Reclamação não encontrada para o bairro informado!</b>");
                } else {
                    out.println("<br> Reclamação Localizada!");
                    out.println("<br><br> <b>ID.............:</b> " + rec.getId());
                    out.println("<br> <b>Protocolo......:</b> " + rec.getProtocolo());
                    out.println("<br> <b>Categoria......:</b> " + rec.getCategoria());
                    out.println("<br> <b>Descrição......:</b> " + rec.getDescricao());
                    out.println("<br> <b>Local..........:</b> " + rec.getLocal());
                    out.println("<br> <b>Bairro.........:</b> " + rec.getBairro());
                    out.println("<br> <b>Data...........:</b> " + rec.getData());
                    out.println("<br> <b>Prioridade.....:</b> " + rec.getPrioridade());
                    out.println("<br> <b>Status.........:</b> " + rec.getStatus());
                    out.println("<br> <b>CPF Usuário....:</b> " + rec.getUsuario_cpf());
                }
            }
        %>
    </body>
</html>