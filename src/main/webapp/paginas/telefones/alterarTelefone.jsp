<%@ page import="dto.TelefoneDTO" %>
<%@ page import="dao.TelefoneDAO" %>
<%@ page import="util.HtmlUtil" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
    request.setCharacterEncoding("UTF-8");
    String erro = null;

    try {
        TelefoneDTO objTelefoneDTO = new TelefoneDTO();

        objTelefoneDTO.setId_telefone(Integer.parseInt(request.getParameter("id_telefone")));
        objTelefoneDTO.setNum_telefone(request.getParameter("num_telefone"));
        objTelefoneDTO.setCpf_aluno(request.getParameter("cpf_aluno"));

        TelefoneDAO objTelefoneDAO = new TelefoneDAO();

        objTelefoneDAO.AtualizarTelefone(objTelefoneDTO);

        response.sendRedirect("listarTelefone.jsp");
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
    <title>Alterar Telefone</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>

<div id="conteudo">
    <h1>Não foi possível alterar o registro</h1>
    <p>Erro ao alterar telefone: <%= HtmlUtil.esc(erro) %></p>
    <a class="btn cinza" href="listarTelefone.jsp">Voltar</a>
</div>

</body>
</html>