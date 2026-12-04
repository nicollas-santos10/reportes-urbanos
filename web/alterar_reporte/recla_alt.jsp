<%@page import="java.util.List"%>
<%@page import="model.Reclamacao"%>
<%@page import="modelDAO.ReclamacaoDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Reportes Urbanos - Alterar Reporte</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@6.0.0-alpha.2/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-MKn5NWVBEuQXJE7TSKSgPUmMiSCmVTfCsR+VSSeQpHnoyJQZZFn/kBn+Ht5jZDPQ" crossorigin="anonymous">
        <link href="../style.css" rel="stylesheet" type="text/css"/>
    </head>
    <body class="p-8">
        <main class="container w-75">
            <h2 class="headline fs-lg lh-sm mb-4">Alteração de Reporte</h2>
            <%
                request.setCharacterEncoding("UTF-8");
                String protocolo = request.getParameter("protocolo");

                Reclamacao rec = null;
                if (protocolo != null && !protocolo.trim().isEmpty()) {
                    ReclamacaoDAO recDAO = new ReclamacaoDAO();
                    List<Reclamacao> lista = recDAO.consultarProt(protocolo.trim());
                    if (lista != null && !lista.isEmpty()) {
                        rec = lista.get(0);
                    }
                }

                if (rec == null || rec.getId() == 0) {
            %>
                    <div class="alert alert-warning" role="alert">
                        <strong>Reclamação não encontrada para o protocolo informado!</strong>
                    </div>
                    <div class="d-flex gap-4 mt-4">
                        <a href="index.html" class="theme-primary btn-solid btn-styled text-decoration-none">Buscar Novamente</a>
                        <a href="../index.html" class="theme-danger btn-solid btn-styled text-decoration-none">Voltar ao Início</a>
                    </div>
            <%
                } else {
                    String[] categorias = {
                        "Iluminação Pública", "Buraco na Via", "Vandalismo",
                        "Lixo / Entulho", "Sinalização", "Alagamento / Drenagem", "Outros"
                    };
                    String[] bairros = {
                        "Água Vermelha", "Calmon Viana", "Centro", "Cidade Kemel",
                        "Jardim América", "Jardim Débora", "Jardim Estela", "Jardim Medina",
                        "Jardim Nova Poá", "Jardim Obelisco", "Jardim Perracini", "Jardim Santa Helena",
                        "Jardim São José", "Jardim Violeta", "Vila Açoreana", "Vila Amélia",
                        "Vila Arquimedes", "Vila Bandeirantes", "Vila Jaú", "Vila Júlia",
                        "Vila Pereta", "Vila Real", "Vila Ruth", "Vila Santa Maria", "Vila Varela"
                    };
                    String dataValor = (rec.getData() != null) ? rec.getData().toLocalDate().toString() : "";
            %>
                    <form method="post" action="recla_alt_salvar.jsp" class="d-flex flex-column gap-4">
                        <input type="hidden" name="id" value="<%= rec.getId() %>">

                        <div>
                            <label for="inputProtocolo" class="form-label">Protocolo</label>
                            <input class="form-control form-control-lg" type="text" id="inputProtocolo" name="protocolo" value="<%= rec.getProtocolo() %>" readonly>
                        </div>

                        <div>
                            <label for="selectCategoria" class="form-label">Categoria</label>
                            <select class="form-control form-control-lg" id="selectCategoria" name="categoria" required>
                                <option value="" disabled>Selecione uma categoria</option>
                                <% for (String cat : categorias) { %>
                                    <option value="<%= cat %>" <%= cat.equals(rec.getCategoria()) ? "selected" : "" %>><%= cat %></option>
                                <% } %>
                            </select>
                        </div>

                        <div>
                            <label for="inputDescricao" class="form-label">Descrição</label>
                            <textarea class="form-control" id="inputDescricao" name="descricao" required><%= rec.getDescricao() %></textarea>
                        </div>

                        <div>
                            <label for="inputLocal" class="form-label">Local</label>
                            <input class="form-control form-control-lg" type="text" id="inputLocal" name="local" value="<%= rec.getLocal() %>" required>
                        </div>

                        <div>
                            <label for="selectBairro" class="form-label">Bairro (Poá - SP)</label>
                            <select class="form-control form-control-lg" id="selectBairro" name="bairro" required>
                                <option value="" disabled>Selecione um bairro</option>
                                <% for (String b : bairros) { %>
                                    <option value="<%= b %>" <%= b.equals(rec.getBairro()) ? "selected" : "" %>><%= b %></option>
                                <% } %>
                            </select>
                        </div>

                        <div>
                            <label for="inputDataProblema" class="form-label">Data do problema</label>
                            <input class="form-control form-control-lg" type="date" id="inputDataProblema" name="dataProblema" value="<%= dataValor %>" required>
                        </div>

                        <div>
                            <label for="selectPrioridade" class="form-label">Prioridade</label>
                            <select class="form-control form-control-lg" id="selectPrioridade" name="prioridade" required>
                                <option value="n1" <%= "n1".equals(rec.getPrioridade()) ? "selected" : "" %>>Nível 1</option>
                                <option value="n2" <%= "n2".equals(rec.getPrioridade()) ? "selected" : "" %>>Nível 2</option>
                                <option value="n3" <%= "n3".equals(rec.getPrioridade()) ? "selected" : "" %>>Nível 3</option>
                            </select>
                        </div>

                        <div>
                            <label for="selectStatus" class="form-label">Status</label>
                            <select class="form-control form-control-lg" id="selectStatus" name="status" required>
                                <option value="ATIVO" <%= "ATIVO".equals(rec.getStatus()) ? "selected" : "" %>>Ativo</option>
                                <option value="INATIVO" <%= "INATIVO".equals(rec.getStatus()) ? "selected" : "" %>>Inativo</option>
                                <option value="PENDENTE" <%= "PENDENTE".equals(rec.getStatus()) ? "selected" : "" %>>Pendente</option>
                            </select>
                        </div>

                        <div>
                            <label for="inputSolicitante" class="form-label">CPF do Solicitante (apenas números)</label>
                            <input class="form-control form-control-lg" type="text" id="inputSolicitante" name="solicitante" maxlength="11" pattern="[0-9]{11}" value="<%= rec.getUsuario_cpf() %>" required>
                        </div>

                        <div class="d-flex gap-4 mt-2">
                            <button type="submit" class="theme-primary btn-solid btn-styled">Salvar Alterações</button>
                            <a href="index.html" class="theme-danger btn-solid btn-styled text-decoration-none">Cancelar</a>
                        </div>
                    </form>
            <%
                }
            %>
        </main>
        <script type="module" src="https://cdn.jsdelivr.net/npm/bootstrap@6.0.0-alpha.2/dist/js/bootstrap.bundle.min.js" integrity="sha384-+PW0IDVGGwmpaBQvcXY+W0BcpHpITFB3dSfSoGvDdHtLbrLpSbpGcvtQRM/BJpz+" crossorigin="anonymous"></script>
    </body>
</html>
