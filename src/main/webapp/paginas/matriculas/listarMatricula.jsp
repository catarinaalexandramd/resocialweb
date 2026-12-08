<%@ page import="dto.MatriculaDTO" %>
<%@ page import="dao.MatriculaDAO" %>
<%@ page import="util.HtmlUtil" %>
<%@ page import="java.util.ArrayList" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <title>Matrículas</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>

<div id="conteudo">

    <h1>Matrículas</h1>

    <p>
        <a class="btn" href="formMatriculaVIEW.html">Novo cadastro</a>
        <a class="btn cinza" href="../../index.jsp">Menu</a>
    </p>

<%
    try {
        MatriculaDAO objMatriculaDAO = new MatriculaDAO();
        ArrayList<MatriculaDTO> lista = objMatriculaDAO.PesquisarMatricula();

        if (lista.isEmpty()) {
            out.print("<p>Nenhum registro cadastrado.</p>");
        }

        for (int num = 0; num < lista.size(); num++) {
            MatriculaDTO item = lista.get(num);

            String parametros = "?cod_matricula=" + item.getCod_matricula() + "&amp;situacao=" + HtmlUtil.url(item.getSituacao()) + "&amp;ira=" + item.getIra() + "&amp;data_ingresso=" + HtmlUtil.url(item.getData_ingresso()) + "&amp;data_conclusao=" + HtmlUtil.url(item.getData_conclusao()) + "&amp;cpf_aluno=" + HtmlUtil.url(item.getCpf_aluno()) + "&amp;cod_curso=" + item.getCod_curso();

            out.print("<div class='registro'>");

            out.print("Código: " + item.getCod_matricula() + "<br>");
            out.print("Situação: " + HtmlUtil.esc(item.getSituacao()) + "<br>");
            out.print("IRA: " + item.getIra() + "<br>");
            out.print("Data de ingresso: " + (item.getData_ingresso() == null ? "" : item.getData_ingresso().toString().replace('T', ' ')) + "<br>");
            out.print("Data de conclusão: " + (item.getData_conclusao() == null ? "" : item.getData_conclusao().toString().replace('T', ' ')) + "<br>");
            out.print("CPF do aluno: " + HtmlUtil.esc(item.getCpf_aluno()) + "<br>");
            out.print("Código do curso: " + item.getCod_curso() + "<br>");

            out.print("<br>");

            out.print("<a class='btn' href='formAlterarMatriculaVIEW.jsp" + parametros + "'>Editar</a> ");
            out.print("<a class='btn excluir' href='formDeletarMatriculaVIEW.jsp" + parametros + "'>Excluir</a>");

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
