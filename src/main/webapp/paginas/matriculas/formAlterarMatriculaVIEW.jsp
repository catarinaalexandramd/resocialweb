<%@ page import="util.HtmlUtil" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <title>Alterar Matrícula</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>

<div id="conteudo">

    <h1>Alterar Matrícula</h1>

    <form action="alterarMatricula.jsp" method="post">

        <div>
            <label>Código da matrícula</label>
            <input type="number" name="cod_matricula" value="<%= HtmlUtil.esc(request.getParameter("cod_matricula")) %>" readonly required>
        </div>

        <div>
            <label>Situação</label>
            <input type="text" name="situacao" value="<%= HtmlUtil.esc(request.getParameter("situacao")) %>" maxlength="50" required>
        </div>

        <div>
            <label>IRA</label>
            <input type="number" name="ira" value="<%= HtmlUtil.esc(request.getParameter("ira")) %>" required>
        </div>

        <div>
            <label>Data de ingresso</label>
            <input type="datetime-local" name="data_ingresso" value="<%= HtmlUtil.esc(request.getParameter("data_ingresso")) %>" required>
        </div>

        <div>
            <label>Data de conclusão</label>
            <input type="datetime-local" name="data_conclusao" value="<%= HtmlUtil.esc(request.getParameter("data_conclusao")) %>">
        </div>

        <div>
            <label>CPF do aluno</label>
            <input type="text" name="cpf_aluno" value="<%= HtmlUtil.esc(request.getParameter("cpf_aluno")) %>" maxlength="11" pattern="[0-9]{11}" inputmode="numeric" required>
        </div>

        <div>
            <label>Código do curso</label>
            <input type="number" name="cod_curso" value="<%= HtmlUtil.esc(request.getParameter("cod_curso")) %>" required>
        </div>

        <div id="botoes">
            <button type="submit">Confirmar alterações</button>
            <a id="cancelar" class="btn cinza" href="listarMatricula.jsp">Cancelar</a>
        </div>

    </form>

</div>

</body>
</html>