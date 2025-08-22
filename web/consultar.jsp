<%-- consultar.jsp --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*" %>

<jsp:include page="conexion.jsp" />

<%
    Connection con = (Connection) session.getAttribute("conexion");
    if (con == null) {
        out.println("<div class='alert alert-danger'>Error: conexión no disponible.</div>");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Consulta de Citas</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="container mt-4">

    <h2 class="mb-3">Agenda de Citas</h2>

    <table class="table table-bordered table-striped">
        <thead class="table-light">
            <tr>
                <th>ID</th>
                <th>Paciente</th>
                <th>Fecha</th>
                <th>Hora</th>
                <th>Motivo</th>
                <th>Estatus</th>
            </tr>
        </thead>
        <tbody>
            <%
                // Usa la tabla que tengas realmente en MySQL:
                // String sql = "SELECT ID, Paciente, Fecha, Hora, Motivo, Estatus FROM citas ORDER BY Fecha DESC, Hora ASC";
                String sql = "SELECT ID, Paciente, Fecha, Hora, Motivo, Estatus FROM pacientes ORDER BY Fecha DESC, Hora ASC";

                Statement st = null;
                ResultSet rs = null;
                boolean hayDatos = false;

                try {
                    st = con.createStatement();
                    rs = st.executeQuery(sql);

                    while (rs.next()) {
                        hayDatos = true;
            %>
                        <tr>
                            <td><%= rs.getInt("ID") %></td>
                            <td><%= rs.getString("Paciente") %></td>
                            <td><%= rs.getDate("Fecha") %></td>   <%-- o getString("Fecha") --%>
                            <td><%= rs.getString("Hora") %></td>
                            <td><%= rs.getString("Motivo") %></td>
                            <td><%= rs.getString("Estatus") %></td>
                        </tr>
            <%
                    }
                    if (!hayDatos) {
            %>
                        <tr><td colspan="6" class="text-center text-muted">Sin registros</td></tr>
            <%
                    }
                } catch (Exception e) {
                    out.println("<tr><td colspan='6' class='text-danger'>Error: " + e.getMessage() + "</td></tr>");
                } finally {
                    try { if (rs != null) rs.close(); } catch (Exception ignore) {}
                    try { if (st != null) st.close(); } catch (Exception ignore) {}
                    try { con.close(); } catch (Exception ignore) {}
                    session.removeAttribute("conexion");
                }
            %>
        </tbody>
    </table>

    <a href="index.jsp" class="btn btn-secondary">Volver</a>
</body>
</html>
