<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Registrar Cita</title>
</head>
<body>
    <h2>Registrar Nueva Cita</h2>
    <form action="CitaServlet" method="post">
        <input type="hidden" name="action" value="agregar"/>
        <label>Nombre del Paciente:</label><br>
        <input type="text" name="nombre" required/><br><br>

        <label>Fecha de la Cita:</label><br>
        <input type="date" name="fecha" required/><br><br>

        <label>Hora:</label><br>
        <input type="time" name="hora" required/><br><br>

        <label>Motivo:</label><br>
        <textarea name="motivo" rows="4" cols="30"></textarea><br><br>

        <input type="submit" value="Registrar Cita"/>
    </form>

    <br>
    <a href="index.jsp">Volver al inicio</a>
</body>
</html>
