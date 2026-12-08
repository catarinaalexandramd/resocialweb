<%@ page import="util.HtmlUtil" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <title>Alterar Telefone</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>

<div id="conteudo">

    <h1>Alterar Telefone</h1>

    <form action="alterarTelefone.jsp" method="post">

        <div>
            <label>Código do telefone</label>
            <input type="number" name="id_telefone" value="<%= HtmlUtil.esc(request.getParameter("id_telefone")) %>" readonly>
        </div>

        <div>
            <label>Número (com DDD)</label>
            <input type="text" name="num_telefone" value="<%= HtmlUtil.esc(request.getParameter("num_telefone")) %>" maxlength="15" required>
        </div>

        <div>
            <label>CPF do aluno</label>
            <input type="text" name="cpf_aluno" value="<%= HtmlUtil.esc(request.getParameter("cpf_aluno")) %>" maxlength="11" pattern="[0-9]{11}" inputmode="numeric" required>
        </div>

        <div id="botoes">
            <button type="submit">Confirmar alterações</button>
            <a id="cancelar" class="btn cinza" href="listarTelefone.jsp">Cancelar</a>
        </div>

    </form>

</div>

</body>
</html>