<%-- guardar.jsp (ID manual) --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*, java.sql.SQLIntegrityConstraintViolationException" %>
<jsp:include page="conexion.jsp" />

<%
    Connection con = (Connection) session.getAttribute("conexion");
    if (con == null) { out.println("Error: conexión no disponible."); return; }

    request.setCharacterEncoding("UTF-8");

    // Debes tener inputs con estos name en tu formulario:
    // ID, Paciente, Fecha (yyyy-MM-dd), Hora (HH:mm), Motivo, Estatus
    String idStr    = request.getParameter("ID");
    String paciente = request.getParameter("Paciente");
    String fechaStr = request.getParameter("Fecha");
    String hora     = request.getParameter("Hora");
    String motivo   = request.getParameter("Motivo");
    String estatus  = request.getParameter("Estatus");

    if (idStr==null || paciente==null || fechaStr==null || hora==null || motivo==null || estatus==null ||
        idStr.isEmpty() || paciente.isEmpty() || fechaStr.isEmpty() || hora.isEmpty() || motivo.isEmpty() || estatus.isEmpty()) {
        out.println("<div style='color:#b00'>Faltan datos obligatorios.</div>");
        return;
    }

    int id = 0;
    try {
        id = Integer.parseInt(idStr);
    } catch (NumberFormatException nfe) {
        out.println("<div style='color:#b00'>El ID debe ser numérico.</div>");
        return;
    }

    PreparedStatement ps = null;
    try {
        // Como tu ID NO es auto_increment, lo incluimos en el INSERT
        String sql = "INSERT INTO pacientes (ID, Paciente, Fecha, Hora, Motivo, Estatus) VALUES (?,?,?,?,?,?)";
        ps = con.prepareStatement(sql);

        ps.setInt(1, id);
        ps.setString(2, paciente);
        ps.setDate(3, java.sql.Date.valueOf(fechaStr)); // yyyy-MM-dd
        ps.setString(4, hora);                          // si tu columna es TIME, usa: ps.setTime(4, java.sql.Time.valueOf(hora + ":00"));
        ps.setString(5, motivo);
        ps.setString(6, estatus);

        ps.executeUpdate();
%>
        <div class="container mt-5">
            <h3>Cita guardada con éxito.</h3>
            <a href="index.jsp" class="btn btn-secondary mt-3">Volver</a>
            <a href="consultar.jsp" class="btn btn-primary mt-3">Ver Citas</a>
        </div>
<%
    } catch (SQLIntegrityConstraintViolationException dup) {
        out.println("<div style='color:#b00'>No se pudo guardar: el ID <b>"+id+"</b> ya existe (llave primaria duplicada).</div>");
    } catch (Exception e) {
        out.println("<div style='color:#b00'>Error al guardar: " + e.getMessage() + "</div>");
    } finally {
        try { if (ps != null) ps.close(); } catch(Exception ig){}
        try { con.close(); } catch(Exception ig){}
        session.removeAttribute("conexion");
    }
%>
