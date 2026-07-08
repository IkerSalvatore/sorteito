<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Resultado</title>
</head>
<body>

<%
  String resultado = (String) request.getAttribute("resultado");
  Integer numero = (Integer) request.getAttribute("numero");
%>

<h1><%= resultado %></h1>

<p>El número fue: <%= numero %></p>

<a href="index.jsp">Volver a jugar</a>

</body>
</html>