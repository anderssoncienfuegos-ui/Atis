package com.citasmedicas.controller;

import com.citasmedicas.dao.CitaDAO;
import com.citasmedicas.model.Cita;
import java.io.IOException;
import javax.servlet.*;
import javax.servlet.http.*;

public class CitaServlet extends HttpServlet {

    CitaDAO dao = new CitaDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setAttribute("listaCitas", dao.listar());
        RequestDispatcher rd = request.getRequestDispatcher("citas.jsp");
        rd.forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        Cita c = new Cita();
        c.setIdPaciente(Integer.parseInt(request.getParameter("idPaciente")));
        c.setIdMedico(Integer.parseInt(request.getParameter("idMedico")));
        c.setFecha(request.getParameter("fecha"));
        c.setHora(request.getParameter("hora"));

        dao.registrar(c);
        response.sendRedirect("CitaServlet");
    }
}
