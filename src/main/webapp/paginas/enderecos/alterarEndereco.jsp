<%@ page import="dto.EnderecoDTO" %>
<%@ page import="dao.EnderecoDAO" %>
<%@ page import="util.HtmlUtil" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
    request.setCharacterEncoding("UTF-8");
    String erro = null;

    try {
        EnderecoDTO objEnderecoDTO = new EnderecoDTO();

        objEnderecoDTO.setId_endereco(Integer.parseInt(request.getParameter("id_endereco")));
        objEnderecoDTO.setLogradouro(request.getParameter("logradouro"));
        objEnderecoDTO.setBairro(request.getParameter("bairro"));
        objEnderecoDTO.setComplemento(request.getParameter("complemento"));
        objEnderecoDTO.setNumero(request.getParameter("numero"));
        objEnderecoDTO.setCep(request.getParameter("cep"));
        objEnderecoDTO.setCidade(request.getParameter("cidade"));
        objEnderecoDTO.setEstado(request.getParameter("estado"));
        objEnderecoDTO.setCpf_aluno(request.getParameter("cpf_aluno"));

        EnderecoDAO objEnderecoDAO = new EnderecoDAO();

        objEnderecoDAO.AtualizarEndereco(objEnderecoDTO);

        response.sendRedirect("listarEndereco.jsp");
        return;

    } catch (Exception e) {
        e.printStackTrace();
        erro = (e.getMessage() != null) ? e.getMessage() : e.toString();
    }
%>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <title>Alterar Endereço</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>

<div id="conteudo">
    <h1>Não foi possível alterar o registro</h1>
    <p>Erro ao alterar endereço: <%= HtmlUtil.esc(erro) %></p>
    <a class="btn cinza" href="listarEndereco.jsp">Voltar</a>
</div>

</body>
</html>
