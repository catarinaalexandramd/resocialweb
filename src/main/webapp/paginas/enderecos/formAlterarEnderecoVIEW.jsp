<%@ page import="util.HtmlUtil" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <title>Alterar Endereço</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>

<div id="conteudo">

    <h1>Alterar Endereço</h1>

    <form action="alterarEndereco.jsp" method="post">

        <div>
            <label>Código do endereço</label>
            <input type="number" name="id_endereco" value="<%= HtmlUtil.esc(request.getParameter("id_endereco")) %>" readonly>
        </div>

        <div>
            <label>Logradouro (rua, avenida...)</label>
            <input type="text" name="logradouro" value="<%= HtmlUtil.esc(request.getParameter("logradouro")) %>" maxlength="100" required>
        </div>

        <div>
            <label>Bairro</label>
            <input type="text" name="bairro" value="<%= HtmlUtil.esc(request.getParameter("bairro")) %>" maxlength="60">
        </div>

        <div>
            <label>Complemento</label>
            <input type="text" name="complemento" value="<%= HtmlUtil.esc(request.getParameter("complemento")) %>" maxlength="100">
        </div>

        <div>
            <label>Número</label>
            <input type="text" name="numero" value="<%= HtmlUtil.esc(request.getParameter("numero")) %>" maxlength="10">
        </div>

        <div>
            <label>CEP (somente números)</label>
            <input type="text" name="cep" value="<%= HtmlUtil.esc(request.getParameter("cep")) %>" maxlength="8" pattern="[0-9]{8}" inputmode="numeric">
        </div>

        <div>
            <label>Cidade</label>
            <input type="text" name="cidade" value="<%= HtmlUtil.esc(request.getParameter("cidade")) %>" maxlength="60" required>
        </div>

        <div>
            <label>Estado (UF)</label>
            <input type="text" name="estado" value="<%= HtmlUtil.esc(request.getParameter("estado")) %>" maxlength="2" required>
        </div>

        <div>
            <label>CPF do aluno</label>
            <input type="text" name="cpf_aluno" value="<%= HtmlUtil.esc(request.getParameter("cpf_aluno")) %>" maxlength="11" pattern="[0-9]{11}" inputmode="numeric" required>
        </div>

        <div id="botoes">
            <button type="submit">Confirmar alterações</button>
            <a id="cancelar" class="btn cinza" href="listarEndereco.jsp">Cancelar</a>
        </div>

    </form>

</div>

</body>
</html>