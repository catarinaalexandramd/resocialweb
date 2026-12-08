<%@ page import="dto.MatriculaDTO" %>
<%@ page import="dao.MatriculaDAO" %>
<%@ page import="util.HtmlUtil" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
    request.setCharacterEncoding("UTF-8");
    String erro = null;

    try {
        MatriculaDTO objMatriculaDTO = new MatriculaDTO();

        objMatriculaDTO.setCod_matricula(Integer.parseInt(request.getParameter("cod_matricula")));

        MatriculaDAO objMatriculaDAO = new MatriculaDAO();

        objMatriculaDAO.DeletarMatricula(objMatriculaDTO);

        response.sendRedirect("listarMatricula.jsp");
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
    <title>Excluir Matrícula</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>

<div id="conteudo">
    <h1>Não foi possível excluir o registro</h1>
    <p>Erro ao excluir matrícula: <%= HtmlUtil.esc(erro) %></p>
    <a class="btn cinza" href="listarMatricula.jsp">Voltar</a>
</div>

</body>
</html>