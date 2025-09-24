package com.asociados.servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.ArrayList;
import java.util.List;

@WebServlet(name = "AsociadosServlet", urlPatterns = {"/asociados"})
public class AsociadosServlet extends HttpServlet {
    
    // Simulamos una lista de asociados
    private List<Asociado> asociados;
    
    @Override
    public void init() throws ServletException {
        super.init();
        // Inicializamos con datos de ejemplo
        asociados = new ArrayList<>();
        asociados.add(new Asociado(1, "Juan Pérez", "juan.perez@email.com", "Activo"));
        asociados.add(new Asociado(2, "María García", "maria.garcia@email.com", "Activo"));
        asociados.add(new Asociado(3, "Carlos López", "carlos.lopez@email.com", "Inactivo"));
        asociados.add(new Asociado(4, "Ana Martínez", "ana.martinez@email.com", "Activo"));
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        response.setContentType("text/html;charset=UTF-8");
        
        try (PrintWriter out = response.getWriter()) {
            out.println("<!DOCTYPE html>");
            out.println("<html>");
            out.println("<head>");
            out.println("<title>Gestión de Asociados</title>");
            out.println("<meta charset='UTF-8'>");
            out.println("<meta name='viewport' content='width=device-width, initial-scale=1.0'>");
            out.println("<style>");
            out.println("body { font-family: Arial, sans-serif; margin: 0; padding: 20px; background-color: #f5f5f5; }");
            out.println(".container { max-width: 1000px; margin: 0 auto; background: white; padding: 30px; border-radius: 10px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); }");
            out.println("h1 { color: #2c3e50; text-align: center; margin-bottom: 30px; }");
            out.println("table { width: 100%; border-collapse: collapse; margin: 20px 0; }");
            out.println("th, td { padding: 12px; text-align: left; border-bottom: 1px solid #ddd; }");
            out.println("th { background-color: #3498db; color: white; }");
            out.println("tr:hover { background-color: #f5f5f5; }");
            out.println(".status-activo { color: #27ae60; font-weight: bold; }");
            out.println(".status-inactivo { color: #e74c3c; font-weight: bold; }");
            out.println(".nav-link { display: inline-block; margin: 10px; padding: 10px 20px; background: #3498db; color: white; text-decoration: none; border-radius: 5px; }");
            out.println(".nav-link:hover { background: #2980b9; }");
            out.println("</style>");
            out.println("</head>");
            out.println("<body>");
            out.println("<div class='container'>");
            
            out.println("<a href='/' class='nav-link'>← Volver al Inicio</a>");
            
            out.println("<h1>👥 Gestión de Asociados</h1>");
            
            out.println("<table>");
            out.println("<thead>");
            out.println("<tr>");
            out.println("<th>ID</th>");
            out.println("<th>Nombre</th>");
            out.println("<th>Email</th>");
            out.println("<th>Estado</th>");
            out.println("</tr>");
            out.println("</thead>");
            out.println("<tbody>");
            
            for (Asociado asociado : asociados) {
                out.println("<tr>");
                out.println("<td>" + asociado.getId() + "</td>");
                out.println("<td>" + asociado.getNombre() + "</td>");
                out.println("<td>" + asociado.getEmail() + "</td>");
                out.println("<td class='status-" + asociado.getEstado().toLowerCase() + "'>" + 
                           asociado.getEstado() + "</td>");
                out.println("</tr>");
            }
            
            out.println("</tbody>");
            out.println("</table>");
            
            out.println("<p><strong>Total de asociados:</strong> " + asociados.size() + "</p>");
            
            out.println("</div>");
            out.println("</body>");
            out.println("</html>");
        }
    }
    
    // Clase interna para representar un Asociado
    public static class Asociado {
        private int id;
        private String nombre;
        private String email;
        private String estado;
        
        public Asociado(int id, String nombre, String email, String estado) {
            this.id = id;
            this.nombre = nombre;
            this.email = email;
            this.estado = estado;
        }
        
        // Getters
        public int getId() { return id; }
        public String getNombre() { return nombre; }
        public String getEmail() { return email; }
        public String getEstado() { return estado; }
    }
}
