<%@ page import="util.HtmlUtil" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <title>Alterar Aluno</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>

<div id="conteudo">

    <h1>Alterar Aluno</h1>

    <form action="alterarAluno.jsp" method="post">
            <input type="hidden" name="cpf_antigo"
                   value="<%= HtmlUtil.esc(request.getParameter("cpf_aluno")) %>">

        <div>
            <label>CPF (somente números)</label>
            <input type="text" name="cpf_aluno" value="<%= HtmlUtil.esc(request.getParameter("cpf_aluno")) %>" maxlength="11" pattern="[0-9]{11}" inputmode="numeric" required>
        </div>

        <div>
            <label>Nome do aluno</label>
            <input type="text" name="nome" value="<%= HtmlUtil.esc(request.getParameter("nome")) %>" maxlength="100" required>
        </div>

        <div>
            <label>Data de nascimento</label>
            <input type="date" name="data_nascimento" value="<%= HtmlUtil.esc(request.getParameter("data_nascimento")) %>">
        </div>

        <div id="botoes">
            <button type="submit">Confirmar alterações</button>
            <a id="cancelar" class="btn cinza" href="listarAluno.jsp">Cancelar</a>
        </div>

    </form>

</div>

</body>
</html>
