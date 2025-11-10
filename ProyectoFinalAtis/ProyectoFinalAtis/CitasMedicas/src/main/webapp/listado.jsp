<%@page import="java.util.List"%>
<%@page import="com.citasmedicas.model.Cita"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Listado de Citas</title>
</head>
<body>
    <h2>Listado de Citas Médicas</h2>

    <%
        List<Cita> lista = (List<Cita>) request.getAttribute("listaCitas");
        if (lista != null && !lista.isEmpty()) {
    %>
        <table border="1" cellpadding="5">
            <tr>
                <th>ID</th>
                <th>Paciente</th>
                <th>Fecha</th>
                <th>Hora</th>
                <th>Motivo</th>
            </tr>
            <%
                for (Cita c : lista) {
            %>
            <tr>
                <td><%= c.getId() %></td>
                <td><%= c.getIdPaciente() %></td>
                <td><%= c.getIdMedico() %></td>
                <td><%= c.getFecha() %></td>
                <td><%= c.getHora() %></td>

            </tr>
            <% } %>
        </table>
    <%
        } else {
    %>
        <p>No hay citas registradas.</p>
    <%
        }
    %>

    <br>
    <a href="index.jsp">Volver al inicio</a>
</body>
</html>
