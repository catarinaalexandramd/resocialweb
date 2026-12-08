<%@ page import="dto.CursoDTO" %>
<%@ page import="dao.CursoDAO" %>
<%@ page contentType="text/html" pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Alterar Curso</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>

<%
    try {
        CursoDTO objCursoDTO = new CursoDTO();

        objCursoDTO.setCod_curso(
            Integer.parseInt(request.getParameter("id"))
        );

        objCursoDTO.setNome_curso(
            request.getParameter("nome")
        );

        objCursoDTO.setCarga_horaria(
            Integer.parseInt(request.getParameter("cargaHoraria"))
        );

        CursoDAO objCursoDAO = new CursoDAO();

        objCursoDAO.AtualizarCurso(objCursoDTO);

        response.sendRedirect("listarCurso.jsp");

    } catch (Exception e) {
        out.println("Erro ao alterar curso: " + e.getMessage());
    }
%>

</body>
</html>