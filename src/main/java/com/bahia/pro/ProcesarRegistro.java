package com.bahia.pro;

import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet(name = "ProcesarRegistro", urlPatterns = {"/ProcesarRegistro"})
public class ProcesarRegistro extends HttpServlet {

    // METODO GET: Se ejecuta si alguien entra al link directamente
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Redirigimos al formulario porque no hay datos que procesar
        response.sendRedirect("index.jsp");
    }

    // METODO POST: Se ejecuta cuando envías el formulario
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        // Recogemos los datos del formulario
        String cliente = request.getParameter("cliente");
        String servicio = request.getParameter("servicio");
        String fecha = request.getParameter("fecha");

        response.setContentType("text/html;charset=UTF-8");
        try (PrintWriter out = response.getWriter()) {
            out.println("<!DOCTYPE html>");
            out.println("<html>");
            out.println("<head><title>Registro Exitoso</title></head>");
            out.println("<body style='text-align:center; font-family:sans-serif; background-color:#eef2f7; padding-top:100px;'>");
            out.println("<div style='background:white; display:inline-block; padding:40px; border-radius:20px; box-shadow: 0 10px 25px rgba(0,0,0,0.1);'>");
            out.println("<h1 style='color:#0d6efd;'>¡REGISTRO EXITOSO!</h1>");
            out.println("<p>Gracias <strong>" + cliente + "</strong>, hemos agendado tu servicio.</p>");
            out.println("<p>Servicio: " + servicio + " | Fecha: " + fecha + "</p>");
            out.println("<br><a href='index.jsp' style='text-decoration:none; color:#0d6efd; font-weight:bold;'>← Volver al inicio</a>");
            out.println("</div>");
            out.println("</body>");
            out.println("</html>");
        }
    }
}