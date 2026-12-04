<%@page import="model.Reclamacao"%>
<%@page import="modelDAO.ReclamacaoDAO"%>
<%@page import="java.util.List"%>
<%@page import="java.util.ArrayList"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Consulta Geral - Reclamações</title>

        <link href="https://fonts.googleapis.com/css2?family=Roboto" rel="stylesheet">
        <link href="../styles/tabela.css" rel="stylesheet" type="text/css"/>
    </head>
    <body>
        <h2>Controle de Reclamações - Consulta Geral</h2>
        <%
            request.setCharacterEncoding("UTF-8");

            List<Reclamacao> lista = new ArrayList<>();
            ReclamacaoDAO recDAO = new ReclamacaoDAO();
            lista = recDAO.consultarGeral();
        %>
        <table>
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
            <%
                if (lista != null) {
                    for (int i = 0; i < lista.size(); i++) {
                        Reclamacao rec = lista.get(i);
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
                }
            %>
        </table>
    </body>
</html>