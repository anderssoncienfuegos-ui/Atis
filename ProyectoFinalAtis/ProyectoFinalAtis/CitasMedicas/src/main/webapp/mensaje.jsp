<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Resultado</title>
</head>
<body>
    <h2><%= request.getAttribute("mensaje") %></h2>
    <a href="index.jsp">Volver al inicio</a>
</body>
</html>

