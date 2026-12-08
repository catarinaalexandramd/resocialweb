<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <title>Alterar Curso</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>

<div id="conteudo">

    <h1>Alterar Curso</h1>

    <form action="alterarCurso.jsp" method="post">

        <input type="hidden" name="id"
               value="<%= request.getParameter("id") %>">

        <div id="curso">
            <label>Informe o novo nome do curso</label>
            <input type="text" name="nome"
                   value="<%= request.getParameter("nome") %>">
        </div>

        <div id="inputCargaHoraria">
            <label>Informe a nova carga horária do curso</label>
            <input type="text" name="cargaHoraria"
                   value="<%= request.getParameter("cargaHoraria") %>">
        </div>

        <button type="submit">Confirmar alterações</button>

    </form>

</div>

</body>
</html>