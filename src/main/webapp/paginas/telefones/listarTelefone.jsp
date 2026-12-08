<%@ page import="dto.TelefoneDTO" %>
<%@ page import="dao.TelefoneDAO" %>
<%@ page import="util.HtmlUtil" %>
<%@ page import="java.util.ArrayList" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <title>Telefones</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>

<div id="conteudo">

    <h1>Telefones</h1>

    <p>
        <a class="btn" href="formTelefoneVIEW.html">Novo cadastro</a>
        <a class="btn cinza" href="../../index.jsp">Menu</a>
    </p>

<%
    try {
        TelefoneDAO objTelefoneDAO = new TelefoneDAO();
        ArrayList<TelefoneDTO> lista = objTelefoneDAO.PesquisarTelefone();

        if (lista.isEmpty()) {
            out.print("<p>Nenhum registro cadastrado.</p>");
        }

        for (int num = 0; num < lista.size(); num++) {
            TelefoneDTO item = lista.get(num);

            String parametros = "?id_telefone=" + item.getId_telefone() + "&amp;num_telefone=" + HtmlUtil.url(item.getNum_telefone()) + "&amp;cpf_aluno=" + HtmlUtil.url(item.getCpf_aluno());

            out.print("<div class='registro'>");

            out.print("Código: " + item.getId_telefone() + "<br>");
            out.print("Número: " + HtmlUtil.esc(item.getNum_telefone()) + "<br>");
            out.print("CPF do aluno: " + HtmlUtil.esc(item.getCpf_aluno()) + "<br>");

            out.print("<br>");

            out.print("<a class='btn' href='formAlterarTelefoneVIEW.jsp" + parametros + "'>Editar</a> ");
            out.print("<a class='btn excluir' href='formDeletarTelefoneVIEW.jsp" + parametros + "'>Excluir</a>");

            out.print("</div>");
        }
    } catch (Exception e) {
        e.printStackTrace();
        out.print("<p>Erro ao listar: " + HtmlUtil.esc(e.getMessage()) + "</p>");
    }
%>

</div>

</body>
</html>