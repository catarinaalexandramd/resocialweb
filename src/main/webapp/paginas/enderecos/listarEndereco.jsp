<%@ page import="dto.EnderecoDTO" %>
<%@ page import="dao.EnderecoDAO" %>
<%@ page import="util.HtmlUtil" %>
<%@ page import="java.util.ArrayList" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <title>Endereços</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>

<a href="formEnderecoVIEW.html">Novo cadastro</a> |
<a href="../../index.jsp">Menu</a>
<hr>

<%
    try {
        EnderecoDAO objEnderecoDAO = new EnderecoDAO();
        ArrayList<EnderecoDTO> lista = objEnderecoDAO.PesquisarEndereco();

        for (int num = 0; num < lista.size(); num++) {
            EnderecoDTO item = lista.get(num);

            String parametros = "?id_endereco=" + item.getId_endereco() + "&amp;logradouro=" + HtmlUtil.url(item.getLogradouro()) + "&amp;bairro=" + HtmlUtil.url(item.getBairro()) + "&amp;complemento=" + HtmlUtil.url(item.getComplemento()) + "&amp;numero=" + HtmlUtil.url(item.getNumero()) + "&amp;cep=" + HtmlUtil.url(item.getCep()) + "&amp;cidade=" + HtmlUtil.url(item.getCidade()) + "&amp;estado=" + HtmlUtil.url(item.getEstado()) + "&amp;cpf_aluno=" + HtmlUtil.url(item.getCpf_aluno());

            out.print("Código: " + item.getId_endereco() + "<br>");
            out.print("Logradouro: " + HtmlUtil.esc(item.getLogradouro()) + "<br>");
            out.print("Bairro: " + HtmlUtil.esc(item.getBairro()) + "<br>");
            out.print("Complemento: " + HtmlUtil.esc(item.getComplemento()) + "<br>");
            out.print("Número: " + HtmlUtil.esc(item.getNumero()) + "<br>");
            out.print("CEP: " + HtmlUtil.esc(item.getCep()) + "<br>");
            out.print("Cidade: " + HtmlUtil.esc(item.getCidade()) + "<br>");
            out.print("Estado: " + HtmlUtil.esc(item.getEstado()) + "<br>");
            out.print("CPF do aluno: " + HtmlUtil.esc(item.getCpf_aluno()) + "<br>");
            out.print("<br>");

            out.print("<a href='formAlterarEnderecoVIEW.jsp" + parametros + "'> Editar </a>");
            out.print("<a href='formDeletarEnderecoVIEW.jsp" + parametros + "'> Excluir </a>");

            out.print("<hr>");
        }
    } catch (Exception e) {
        e.printStackTrace();
        out.print("Erro ao listar: " + HtmlUtil.esc(e.getMessage()));
    }
%>

</body>
</html>
