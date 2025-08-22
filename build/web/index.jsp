<%-- 
    Document   : index
    Created on : 7/08/2025, 11:30:39 AM
    Author     : aaron
--%>

<%@ page contentType="text/html;charset=UTF-8" %>
<html>
<head>
    <title>Citas </title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="container mt-5">
    <h2 class="mb-4">Agenda de citas médicas</h2>
   <form action="guardar.jsp" method="post" class="row g-3">

  <div class="col-md-6">
    <label>ID</label>
    <input type="number" name="ID" class="form-control" required>
  </div>

  <div class="col-md-6">
    <label>Paciente</label>
    <input type="text" name="Paciente" class="form-control" required>
  </div>

  <div class="col-md-6">
    <label>Fecha</label>
    <input type="date" name="Fecha" class="form-control" required>
  </div>

  <div class="col-md-6">
    <label>Hora</label>
    <input type="time" name="Hora" class="form-control" required> <!-- antes era text -->
  </div>

  <div class="col-md-6">
    <label>Motivo</label>
    <input type="text" name="Motivo" class="form-control" required>
  </div>

  <div class="col-md-6">
    <label>Estatus del paciente</label>
    <select name="Estatus" class="form-control" required>
      <option value="Pendiente">Pendiente</option>
      <option value="Atendido">Atendido</option>
      <option value="Cancelado">Cancelado</option>
    </select>
  </div>

  <div class="col-12">
    <button type="submit" class="btn btn-success">Registrar Cita</button>
    <a href="consultar.jsp" class="btn btn-primary">Ver Citas</a>
  </div>
</form>

</body>
</html>
