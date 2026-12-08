<%@ page import="util.HtmlUtil" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <title>Excluir Matrícula</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>

<div id="conteudo">

    <h1>Excluir Matrícula</h1>

    <p>Confirme os dados do registro que será excluído:</p>

    <form action="deletarMatricula.jsp" method="post">

        <div>
            <label>Código da matrícula</label>
            <input type="text" name="cod_matricula" value="<%= HtmlUtil.esc(request.getParameter("cod_matricula")) %>" readonly>
        </div>

        <div>
            <label>Situação</label>
            <input type="text" name="situacao" value="<%= HtmlUtil.esc(request.getParameter("situacao")) %>" readonly>
        </div>

        <div>
            <label>IRA</label>
            <input type="text" name="ira" value="<%= HtmlUtil.esc(request.getParameter("ira")) %>" readonly>
        </div>

        <div>
            <label>Data de ingresso</label>
            <input type="text" name="data_ingresso" value="<%= HtmlUtil.esc(request.getParameter("data_ingresso")) %>" readonly>
        </div>

        <div>
            <label>Data de conclusão</label>
            <input type="text" name="data_conclusao" value="<%= HtmlUtil.esc(request.getParameter("data_conclusao")) %>" readonly>
        </div>

        <div>
            <label>CPF do aluno</label>
            <input type="text" name="cpf_aluno" value="<%= HtmlUtil.esc(request.getParameter("cpf_aluno")) %>" readonly>
        </div>

        <div>
            <label>Código do curso</label>
            <input type="text" name="cod_curso" value="<%= HtmlUtil.esc(request.getParameter("cod_curso")) %>" readonly>
        </div>

        <div id="botoes">
            <button type="submit" class="remover">Deletar Matrícula</button>
            <a id="cancelar" class="btn cinza" href="listarMatricula.jsp">Cancelar</a>
        </div>

    </form>

</div>

</body>
</html>