<%@ page import="dto.CursoDTO" %>
<%@ page import="dao.CursoDAO" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Deletar Curso</title>
    <link rel="stylesheet" href="style.css">
</head>

<body>

<%
    try {

        CursoDTO objCursoDTO = new CursoDTO();

        objCursoDTO.setCod_curso(
            Integer.parseInt(request.getParameter("id"))
        );

        CursoDAO objCursoDAO = new CursoDAO();

        objCursoDAO.DeletarCurso(objCursoDTO);

        response.sendRedirect("listarCurso.jsp");

    } catch (Exception e) {

        e.printStackTrace();

        out.println("Erro ao excluir curso: " + e.getMessage());

    }
%>

</body>
</html>