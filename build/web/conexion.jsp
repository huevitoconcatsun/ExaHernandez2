<%-- 
    Document   : conexion
    Created on : 7/08/2025, 11:33:33 AM
    Author     : aaron
--%>

<%@ page import="java.sql.*" %>
<%
    Connection con = null;
    try {
        Class.forName("com.mysql.jdbc.Driver");
        con = DriverManager.getConnection("jdbc:mysql://localhost:3306/ventas_apellido", "root", "");
        // Guardamos la conexión como atributo para que otras páginas puedan usarla
        session.setAttribute("conexion", con);
    } catch(Exception e) {
        out.println("Error de conexión: " + e.getMessage());
    }
%>

