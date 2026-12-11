<%@ page contentType="text/html;charset=UTF-8" language="java" import="java.util.*,ecopaso.*" %>
<%
  String cat = request.getParameter("cat");
  List<Producto> todos = new ArrayList<Producto>(); List<String> cats = new ArrayList<String>(); String error = null;
  try { todos = ProductoDAO.listar(); cats = ProductoDAO.categorias(); } catch (Exception e) { error = e.getMessage(); }
  java.util.Map<Integer,Integer> car = (java.util.Map<Integer,Integer>) session.getAttribute("carrito");
  int nCar = 0; if (car != null) for (int q : car.values()) nCar += q;
%>
<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>EcoPaso - Calzado Deportivo Sostenible</title>
<link rel="stylesheet" href="css/estilos.css">
</head>
<body>
<div class="page">
  <header class="top">
    <h1>🌿 EcoPaso</h1>
    <nav><a href="index.jsp">Inicio</a><a href="index.jsp?cat=Running">Running</a><a href="carrito.jsp">🛒 Carrito (<%=nCar%>)</a><a href="diagramas.html">Diagramas</a></nav>
  </header>
  <div>
    <section class="hero">
      <div>
        <h2>Camina ligero, cuida el planeta</h2>
        <p>Nuestro producto estrella: <b>EcoRun Olivo</b>, hecho con materiales reciclados.</p>
        <a class="btn-cta" href="#productos">Ver productos</a>
      </div>
    </section>
    <nav class="cats">
      <a href="index.jsp">Todos</a>
      <% for (String c : cats) { %><a href="index.jsp?cat=<%=c%>"><%=c%></a><% } %>
    </nav>
    <main id="productos">
      <% if (error != null) { %><p class="aviso">No se pudo conectar a la base de datos: <%=error%></p><% } %>
      <h3>Productos destacados<%= cat != null ? " - " + cat : "" %></h3>
      <div class="grid">
      <% for (Producto p : todos) {
           if (cat != null && !cat.equals(p.getCategoria())) continue; %>
        <article class="card">
          <div class="foto <%=p.getColor()%>"><img src="img/<%=p.getId()%>.jpg" alt="<%=p.getNombre()%>"></div>
          <div class="body">
            <span class="cat"><%=p.getCategoria()%></span>
            <strong><%=p.getNombre()%></strong>
            <span><%=p.getDescripcion()%></span>
            <span class="precio">$<%= String.format("%.2f", p.getPrecio()) %> MXN</span>
            <span class="badge <%=p.getEstado()%>"><%=p.getEtiqueta()%></span>
            <% if (p.getStock() > 0) { %>
              <a class="btn-cta" href="carrito.jsp?add=<%=p.getId()%>">Comprar ahora</a>
            <% } else { %>
              <button class="btn-cta" disabled>No disponible</button>
            <% } %>
          </div>
        </article>
      <% } %>
      </div>
    </main>
  </div>
  <footer>© 2026 EcoPaso - Calzado deportivo sostenible</footer>
</div>
</body>
</html>
