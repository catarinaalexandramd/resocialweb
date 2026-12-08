<%@ page import="dto.AlunoDTO" %>
<%@ page import="dao.AlunoDAO" %>
<%@ page import="util.HtmlUtil" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
    request.setCharacterEncoding("UTF-8");
    String erro = null;

    try {
        AlunoDTO objAlunoDTO = new AlunoDTO();

        objAlunoDTO.setCpf_aluno(request.getParameter("cpf_aluno"));

        AlunoDAO objAlunoDAO = new AlunoDAO();

        objAlunoDAO.DeletarAluno(objAlunoDTO);

        response.sendRedirect("listarAluno.jsp");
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
    <title>Excluir Aluno</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>

<div id="conteudo">
    <h1>Não foi possível excluir o registro</h1>
    <p>Erro ao excluir aluno: <%= HtmlUtil.esc(erro) %></p>
    <a class="btn cinza" href="listarAluno.jsp">Voltar</a>
</div>

</body>
</html>
