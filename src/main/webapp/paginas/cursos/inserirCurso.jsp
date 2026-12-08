<%@ page import="dto.CursoDTO" %>
<%@ page import="dao.CursoDAO" %>
<%@ page contentType="text/html" pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Cursos</title>
    <link rel="stylesheet" href="style.css">

</head>

<body>

    <%
        try {
            CursoDTO objCursoDTO = new CursoDTO();

            objCursoDTO.setNome_curso(request.getParameter("nome"));

            objCursoDTO.setCarga_horaria(
                Integer.parseInt(request.getParameter("cargaHoraria"))
            );

            CursoDAO objCursoDAO = new CursoDAO();

            objCursoDAO.CadastrarCurso(objCursoDTO);

        } catch (Exception e) {

        }
    %>

</body>
</html>