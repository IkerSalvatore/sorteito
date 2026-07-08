<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Sorteo</title>
</head>
<body>

<h1>Sorteo</h1>

<form action="SorteoServlet" method="post">
    <button type="submit">Jugar</button>
</form>

<%
    String mensaje = (String) request.getAttribute("mensaje");
    Integer numero = (Integer) request.getAttribute("numero");

    if(mensaje != null){
%>

<h2><%= mensaje %></h2>

<%
    if(numero != null){
%>

<p>Número obtenido: <%= numero %></p>

<%
        }
    }
%>

</body>
</html>