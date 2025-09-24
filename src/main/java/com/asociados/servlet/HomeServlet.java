package com.asociados.servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;

@WebServlet(name = "HomeServlet", urlPatterns = {"/"})
public class HomeServlet extends HttpServlet {
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        response.setContentType("text/html;charset=UTF-8");
        
        try (PrintWriter out = response.getWriter()) {
            out.println("<!DOCTYPE html>");
            out.println("<html>");
            out.println("<head>");
            out.println("<title>Aplicación para Asociados</title>");
            out.println("<meta charset='UTF-8'>");
            out.println("<meta name='viewport' content='width=device-width, initial-scale=1.0'>");
            out.println("<style>");
            out.println("body { font-family: Arial, sans-serif; margin: 0; padding: 20px; background-color: #f5f5f5; }");
            out.println(".container { max-width: 800px; margin: 0 auto; background: white; padding: 30px; border-radius: 10px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); }");
            out.println("h1 { color: #2c3e50; text-align: center; margin-bottom: 30px; }");
            out.println(".info-card { background: #ecf0f1; padding: 20px; border-radius: 8px; margin: 20px 0; }");
            out.println(".status { color: #27ae60; font-weight: bold; }");
            out.println(".tech-info { background: #3498db; color: white; padding: 15px; border-radius: 8px; margin: 20px 0; }");
            out.println("ul { list-style-type: none; padding: 0; }");
            out.println("li { padding: 8px 0; border-bottom: 1px solid #bdc3c7; }");
            out.println("li:last-child { border-bottom: none; }");
            out.println(".footer { text-align: center; margin-top: 30px; color: #7f8c8d; }");
            out.println("</style>");
            out.println("</head>");
            out.println("<body>");
            out.println("<div class='container'>");
            out.println("<h1>🏢 Aplicación para Asociados</h1>");
            
            out.println("<div class='info-card'>");
            out.println("<h2>Estado del Sistema</h2>");
            out.println("<p class='status'>✅ Aplicación funcionando correctamente</p>");
            out.println("<p><strong>Fecha y hora:</strong> " + 
                       LocalDateTime.now().format(DateTimeFormatter.ofPattern("dd/MM/yyyy HH:mm:ss")) + "</p>");
            out.println("</div>");
            
            out.println("<div class='tech-info'>");
            out.println("<h3>Información Técnica</h3>");
            out.println("<ul>");
            out.println("<li><strong>Java Version:</strong> " + System.getProperty("java.version") + "</li>");
            out.println("<li><strong>Java Vendor:</strong> " + System.getProperty("java.vendor") + "</li>");
            out.println("<li><strong>OS:</strong> " + System.getProperty("os.name") + " " + System.getProperty("os.version") + "</li>");
            out.println("<li><strong>Servlet Container:</strong> " + getServletContext().getServerInfo() + "</li>");
            out.println("</ul>");
            out.println("</div>");
            
            out.println("<div class='info-card'>");
            out.println("<h3>Funcionalidades Disponibles</h3>");
            out.println("<ul>");
            out.println("<li>🏠 Página principal (actual)</li>");
            out.println("<li>👥 <a href='/asociados'>Gestión de Asociados</a></li>");
            out.println("<li>📊 <a href='/reportes'>Reportes</a></li>");
            out.println("<li>⚙️ <a href='/configuracion'>Configuración</a></li>");
            out.println("</ul>");
            out.println("</div>");
            
            out.println("<div class='footer'>");
            out.println("<p>Aplicación desplegada con Docker + Tomcat 10 + JDK 12.0.2</p>");
            out.println("<p>Preparado para escalamiento en Coolify</p>");
            out.println("</div>");
            
            out.println("</div>");
            out.println("</body>");
            out.println("</html>");
        }
    }
}
