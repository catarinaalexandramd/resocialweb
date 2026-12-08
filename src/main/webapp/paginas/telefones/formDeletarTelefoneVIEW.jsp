<%@ page import="util.HtmlUtil" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <title>Excluir Telefone</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>

<div id="conteudo">

    <h1>Excluir Telefone</h1>

    <p>Confirme os dados do registro que será excluído:</p>

    <form action="deletarTelefone.jsp" method="post">

        <div>
            <label>Código do telefone</label>
            <input type="text" name="id_telefone" value="<%= HtmlUtil.esc(request.getParameter("id_telefone")) %>" readonly>
        </div>

        <div>
            <label>Número (com DDD)</label>
            <input type="text" name="num_telefone" value="<%= HtmlUtil.esc(request.getParameter("num_telefone")) %>" readonly>
        </div>

        <div>
            <label>CPF do aluno</label>
            <input type="text" name="cpf_aluno" value="<%= HtmlUtil.esc(request.getParameter("cpf_aluno")) %>" readonly>
        </div>

        <div id="botoes">
            <button type="submit" class="remover">Deletar Telefone</button>
            <a id="cancelar" class="btn cinza" href="listarTelefone.jsp">Cancelar</a>
        </div>

    </form>

</div>

</body>
</html>
