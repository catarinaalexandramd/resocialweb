<%@ page import="dto.MatriculaDTO" %>
<%@ page import="dao.MatriculaDAO" %>
<%@ page import="java.time.LocalDateTime" %>
<%@ page import="util.HtmlUtil" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
    request.setCharacterEncoding("UTF-8");
    String erro = null;

    try {
        MatriculaDTO objMatriculaDTO = new MatriculaDTO();

        objMatriculaDTO.setCod_matricula(Integer.parseInt(request.getParameter("cod_matricula")));
        objMatriculaDTO.setSituacao(request.getParameter("situacao"));
        objMatriculaDTO.setIra(Integer.parseInt(request.getParameter("ira")));
        String data_ingresso_txt = request.getParameter("data_ingresso");
        if (data_ingresso_txt != null && !data_ingresso_txt.isEmpty()) {
            objMatriculaDTO.setData_ingresso(LocalDateTime.parse(data_ingresso_txt));
        }
        String data_conclusao_txt = request.getParameter("data_conclusao");
        if (data_conclusao_txt != null && !data_conclusao_txt.isEmpty()) {
            objMatriculaDTO.setData_conclusao(LocalDateTime.parse(data_conclusao_txt));
        }
        objMatriculaDTO.setCpf_aluno(request.getParameter("cpf_aluno"));
        objMatriculaDTO.setCod_curso(Integer.parseInt(request.getParameter("cod_curso")));

        MatriculaDAO objMatriculaDAO = new MatriculaDAO();

        objMatriculaDAO.CadastrarMatricula(objMatriculaDTO);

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
    <title>Cadastrar Matrícula</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>

<div id="conteudo">
    <h1>Não foi possível cadastrar o registro</h1>
    <p>Erro ao cadastrar matrícula: <%= HtmlUtil.esc(erro) %></p>
    <a class="btn cinza" href="formMatriculaVIEW.html">Voltar</a>
</div>

</body>
</html>