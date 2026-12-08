<%@ page import="dto.AlunoDTO" %>
<%@ page import="dao.AlunoDAO" %>
<%@ page import="util.HtmlUtil" %>
<%@ page import="java.util.ArrayList" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <title>Alunos</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>

<div id="conteudo">

    <h1>Alunos</h1>

    <p>
        <a class="btn" href="formAlunoVIEW.html">Novo cadastro</a>
        <a class="btn cinza" href="../../index.jsp">Menu</a>
    </p>

<%
    try {
        AlunoDAO objAlunoDAO = new AlunoDAO();
        ArrayList<AlunoDTO> lista = objAlunoDAO.PesquisarAluno();

        if (lista.isEmpty()) {
            out.print("<p>Nenhum registro cadastrado.</p>");
        }

        for (int num = 0; num < lista.size(); num++) {
            AlunoDTO item = lista.get(num);

            String parametros = "?cpf_aluno=" + HtmlUtil.url(item.getCpf_aluno()) + "&amp;nome=" + HtmlUtil.url(item.getNome()) + "&amp;data_nascimento=" + HtmlUtil.url(item.getData_nascimento());

            out.print("<div class='registro'>");

            out.print("CPF: " + HtmlUtil.esc(item.getCpf_aluno()) + "<br>");
            out.print("Nome: " + HtmlUtil.esc(item.getNome()) + "<br>");
            out.print("Data de nascimento: " + (item.getData_nascimento() == null ? "" : item.getData_nascimento().toString().replace('T', ' ')) + "<br>");

            out.print("<br>");

            out.print("<a class='btn' href='formAlterarAlunoVIEW.jsp" + parametros + "'>Editar</a> ");
            out.print("<a class='btn excluir' href='formDeletarAlunoVIEW.jsp" + parametros + "'>Excluir</a>");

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
