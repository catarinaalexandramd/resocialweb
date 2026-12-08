<%@ page import="util.HtmlUtil" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <title>Excluir Aluno</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>

<div id="conteudo">

    <h1>Excluir Aluno</h1>

    <p>Confirme os dados do registro que será excluído:</p>

    <form action="deletarAluno.jsp" method="post">

        <div>
            <label>CPF (somente números)</label>
            <input type="text" name="cpf_aluno" value="<%= HtmlUtil.esc(request.getParameter("cpf_aluno")) %>" readonly>
        </div>

        <div>
            <label>Nome do aluno</label>
            <input type="text" name="nome" value="<%= HtmlUtil.esc(request.getParameter("nome")) %>" readonly>
        </div>

        <div>
            <label>Data de nascimento</label>
            <input type="text" name="data_nascimento" value="<%= HtmlUtil.esc(request.getParameter("data_nascimento")) %>" readonly>
        </div>

        <div id="botoes">
            <button type="submit" class="remover">Deletar Aluno</button>
            <a id="cancelar" class="btn cinza" href="listarAluno.jsp">Cancelar</a>
        </div>

    </form>

</div>

</body>
</html>

