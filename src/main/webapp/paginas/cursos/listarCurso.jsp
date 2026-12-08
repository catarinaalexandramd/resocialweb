<%@ page import="dto.CursoDTO" %>
<%@ page import="dao.CursoDAO" %>
<%@ page import="java.util.ArrayList" %>

<%@ page contentType="text/html" pageEncoding="UTF-8" %>

<!DOCTYPE html>  <html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Cursos</title>
    <link rel="stylesheet" href="style.css">
</head>  <body>  <%
try {
CursoDAO objCursoDAO = new CursoDAO();
ArrayList<CursoDTO> lista = objCursoDAO.PesquisarCurso();

for (int num = 0; num < lista.size(); num++) {
           out.print("Código: " + lista.get(num).getCod_curso() + "<br>");
           out.print("Nome: " + lista.get(num).getNome_curso() + "<br>");
           out.print("Carga Horária: " + lista.get(num).getCarga_horaria() + "<br>");
           out.print("<br>");

           out.print("<a href=formAlterarCursoVIEW.jsp?id="
                   + lista.get(num).getCod_curso()
                   + "&nome=" + lista.get(num).getNome_curso()
                   + "&cargaHoraria=" + lista.get(num).getCarga_horaria()
                   + "> Editar </a>");

           out.print("<a href=formDeletarCursoVIEW.jsp?id="
                                  + lista.get(num).getCod_curso()
                                  + "&nome=" + lista.get(num).getNome_curso()
                                  + "&cargaHoraria=" + lista.get(num).getCarga_horaria()
                                  + "> Excluir </a>");

           out.print("<hr>");
       }
   } catch (Exception e) {

   }

%>

</body>
</html>