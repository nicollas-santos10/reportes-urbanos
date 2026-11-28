<%-- 
    Document   : prod_cad
    Created on : 2 de set. de 2026, 21:03:29
    Author     : alunocmc
--%>

<%@page import="model.Produtos"%>
<%@page import="model.DAO.ProdutosDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Web App DELL</title>
        
        <link href="https://fonts.googleapis.com/css2?family=Roboto" rel="stylesheet">
        <link href="../styles/geral.css" rel="stylesheet" type="text/css"/>         
        
    </head>
    <body>
        <div class="container">
            <h2>Controle de Produtos (CRTL)</h2>
            <%
                request.setCharacterEncoding("UTF-8"); //Encoding "UTF-8"

                // Instância obj. / Entrada
                Produtos prod = new Produtos(
                        0, 
                        request.getParameter("prod"), 
                        Float.parseFloat( request.getParameter("vr") ), 
                        Integer.parseInt( request.getParameter("qtd")) );      

                //SALVAR - GRAVAR
                ProdutosDAO prodDAO = new ProdutosDAO();

                if (prodDAO.cadastrar(prod) == true){
                    out.println("<br> <b>Produto inserido com sucesso!!!</b> ");
                }else{
                    out.println("<br> <b>Produto NÃO cadastrado!</b> ");
                }

                // Saída / Processamento
                out.println("<br> <b>Identificador.....:</b> " + prod.getCod());
                out.println("<br> <b>Nome do Produto...:</b> " + prod.getNome());
                out.println("<br> <b>Valor do Produto..:</b> " + prod.getValor());
                out.println("<br> <b>Quantidade........:</b> " + prod.getQtd());
                out.println("<br><br> <b>Valor Total.......:</b> " + (prod.getValor() * prod.getQtd()) );           
            %>
        </div>
    </body>
</html>
