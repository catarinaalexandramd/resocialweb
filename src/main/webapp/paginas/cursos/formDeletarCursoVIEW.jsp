<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<html>
<head>
    <meta charset="UTF-8">
    <title>Excluir Curso</title>
    <link rel="stylesheet" href="style.css">
</head>

<body>

<form action="deletarCurso.jsp" method="post">

    <div id="curso">
        <label>Código do curso</label>
        <input type="text" name="id"
        value="<%= request.getParameter("id") %>" readonly>
    </div>

    <div id="curso">
        <label>Nome do curso</label>
        <input type="text" name="nome"
        value="<%= request.getParameter("nome") %>" readonly>
    </div>

    <div id="inputCargaHoraria">
        <label>Carga horária do curso</label>
        <input type="text" name="cargahoraria"
        value="<%= request.getParameter("cargahoraria") %>" readonly>
    </div>

    <div id="botoes">
        <button type="submit">Deletar Curso</button>

        <a id="cancelar" href="listarCurso.jsp">Cancelar</a>
    </div>

</form>

</body>
</html>