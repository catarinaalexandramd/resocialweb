<%@ page import="dto.AlunoDTO" %>
<%@ page import="dao.AlunoDAO" %>
<%@ page import="java.time.LocalDate" %>
<%@ page import="util.HtmlUtil" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
    request.setCharacterEncoding("UTF-8");
    String erro = null;

    try {
        AlunoDTO objAlunoDTO = new AlunoDTO();

        objAlunoDTO.setCpf_aluno(request.getParameter("cpf_aluno"));
        objAlunoDTO.setNome(request.getParameter("nome"));
        String data_nascimento_txt = request.getParameter("data_nascimento");
        if (data_nascimento_txt != null && !data_nascimento_txt.isEmpty()) {
            objAlunoDTO.setData_nascimento(LocalDate.parse(data_nascimento_txt));
        }

        AlunoDAO objAlunoDAO = new AlunoDAO();

                objAlunoDAO.AtualizarAluno(objAlunoDTO, request.getParameter("cpf_antigo"));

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
    <title>Alterar Aluno</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>

<div id="conteudo">
    <h1>Não foi possível alterar o registro</h1>
    <p>Erro ao alterar aluno: <%= HtmlUtil.esc(erro) %></p>
    <a class="btn cinza" href="listarAluno.jsp">Voltar</a>
</div>

</body>
</html>
