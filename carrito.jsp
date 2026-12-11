<%@ page contentType="text/html;charset=UTF-8" language="java" import="java.util.*,ecopaso.*" %>
<%
  request.setCharacterEncoding("UTF-8");
  Map<Integer,Integer> car = (Map<Integer,Integer>) session.getAttribute("carrito");
  if (car == null) { car = new LinkedHashMap<Integer,Integer>(); session.setAttribute("carrito", car); }
  String msg = null, err = null;

  String add = request.getParameter("add");
  String del = request.getParameter("del");
  try {
    if (add != null) {
      int id = Integer.parseInt(add);
      Producto p = ProductoDAO.buscar(id);
      int actual = car.containsKey(id) ? car.get(id) : 0;
      if (p != null && p.getStock() > actual) { car.put(id, actual + 1); }
      else { session.setAttribute("flash", "No hay más stock disponible de ese producto."); }
      response.sendRedirect("carrito.jsp"); return;
    }
    if (del != null) { car.remove(Integer.parseInt(del)); response.sendRedirect("carrito.jsp"); return; }
    if (request.getParameter("vaciar") != null) { car.clear(); response.sendRedirect("carrito.jsp"); return; }
    if (request.getParameter("pagar") != null && !car.isEmpty()) {
      int pid = ProductoDAO.comprar(car);
      car.clear();
      msg = "¡Compra realizada! Pedido #" + pid + ". El inventario se actualizó.";
    }
  } catch (Exception e) { err = e.getMessage(); }
  if (session.getAttribute("flash") != null) { err = (String) session.getAttribute("flash"); session.removeAttribute("flash"); }
  double total = 0; int nCar = 0; for (int q : car.values()) nCar += q;
%>
<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>EcoPaso - Carrito de compra</title>
<link rel="stylesheet" href="css/estilos.css">
</head>
<body>
<div class="page">
  <header class="top"><h1>🌿 EcoPaso</h1><nav><a href="index.jsp">Inicio</a><a href="carrito.jsp">🛒 Carrito (<%=nCar%>)</a></nav></header>
  <div></div>
  <main>
    <h3>🛒 Tu carrito de compra</h3>
    <p><strong>Productos en el carrito: <%=nCar%></strong> (<%=car.size()%> diferentes)</p>
    <% if (msg != null) { %><p class="ok"><%=msg%></p><% } %>
    <% if (err != null) { %><p class="aviso"><%=err%></p><% } %>
    <% if (car.isEmpty()) { %>
      <p>Tu carrito está vacío.</p>
      <a class="btn-cta" href="index.jsp">Seguir comprando</a>
    <% } else { %>
    <table class="carrito">
      <tr><th></th><th>Producto</th><th>Precio</th><th>Cantidad</th><th>Subtotal</th><th></th></tr>
      <% for (Map.Entry<Integer,Integer> e : car.entrySet()) {
           Producto p = ProductoDAO.buscar(e.getKey()); if (p == null) continue;
           double sub = p.getPrecio() * e.getValue(); total += sub; %>
      <tr>
        <td><img src="img/<%=p.getId()%>.jpg" alt="<%=p.getNombre()%>"></td>
        <td><strong><%=p.getNombre()%></strong><br><span class="badge <%=p.getEstado()%>"><%=p.getEtiqueta()%></span></td>
        <td>$<%= String.format("%.2f", p.getPrecio()) %></td>
        <td><%=e.getValue()%></td>
        <td>$<%= String.format("%.2f", sub) %></td>
        <td><a href="carrito.jsp?del=<%=p.getId()%>">Quitar</a></td>
      </tr>
      <% } %>
    </table>
    <p class="total">Total: $<%= String.format("%.2f", total) %> MXN</p>
    <div class="acciones">
      <a class="btn-sec" href="index.jsp">Seguir comprando</a>
      <a class="btn-sec" href="carrito.jsp?vaciar=1">Vaciar carrito</a>
      <a class="btn-cta" href="carrito.jsp?pagar=1">Confirmar compra</a>
    </div>
    <% } %>
  </main>
  <footer>© 2026 EcoPaso - Calzado deportivo sostenible</footer>
</div>
</body>
</html>