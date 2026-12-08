<%@ page import="util.HtmlUtil" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <title>Excluir Endereço</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>

<div id="conteudo">

    <h1>Excluir Endereço</h1>

    <p>Confirme os dados do registro que será excluído:</p>

    <form action="deletarEndereco.jsp" method="post">

        <div>
            <label>Código do endereço</label>
            <input type="text" name="id_endereco" value="<%= HtmlUtil.esc(request.getParameter("id_endereco")) %>" readonly>
        </div>

        <div>
            <label>Logradouro (rua, avenida...)</label>
            <input type="text" name="logradouro" value="<%= HtmlUtil.esc(request.getParameter("logradouro")) %>" readonly>
        </div>

        <div>
            <label>Bairro</label>
            <input type="text" name="bairro" value="<%= HtmlUtil.esc(request.getParameter("bairro")) %>" readonly>
        </div>

        <div>
            <label>Complemento</label>
            <input type="text" name="complemento" value="<%= HtmlUtil.esc(request.getParameter("complemento")) %>" readonly>
        </div>

        <div>
            <label>Número</label>
            <input type="text" name="numero" value="<%= HtmlUtil.esc(request.getParameter("numero")) %>" readonly>
        </div>

        <div>
            <label>CEP (somente números)</label>
            <input type="text" name="cep" value="<%= HtmlUtil.esc(request.getParameter("cep")) %>" readonly>
        </div>

        <div>
            <label>Cidade</label>
            <input type="text" name="cidade" value="<%= HtmlUtil.esc(request.getParameter("cidade")) %>" readonly>
        </div>

        <div>
            <label>Estado (UF)</label>
            <input type="text" name="estado" value="<%= HtmlUtil.esc(request.getParameter("estado")) %>" readonly>
        </div>

        <div>
            <label>CPF do aluno</label>
            <input type="text" name="cpf_aluno" value="<%= HtmlUtil.esc(request.getParameter("cpf_aluno")) %>" readonly>
        </div>

        <div id="botoes">
            <button type="submit" class="remover">Deletar Endereço</button>
            <a id="cancelar" class="btn cinza" href="listarEndereco.jsp">Cancelar</a>
        </div>

    </form>

</div>

</body>
</html>