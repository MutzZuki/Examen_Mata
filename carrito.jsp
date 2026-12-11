<%@ page contentType="text/html;charset=UTF-8" language="java" import="java.util.*,ecopaso.*" %>
<%!
  static String esc(String s){ return s==null?"":s.replace("&","&amp;").replace("<","&lt;").replace(">","&gt;").replace("\"","&quot;"); }
%>
<%
  request.setCharacterEncoding("UTF-8");
  Map<Integer,Integer> car = (Map<Integer,Integer>) session.getAttribute("carrito");
  if (car == null) { car = new LinkedHashMap<Integer,Integer>(); session.setAttribute("carrito", car); }
  String err = null;
  boolean confirmada = false; int pedido = 0; double totalPagado = 0;
  String vNombre = "", vDir = "", vTel = "";
  List<String> resumen = new ArrayList<String>();
  boolean checkout = request.getParameter("checkout") != null;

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
    if ("POST".equals(request.getMethod()) && request.getParameter("pagar") != null && !car.isEmpty()) {
      vNombre = request.getParameter("nombre").trim();
      String calle = request.getParameter("calle").trim();
      String colonia = request.getParameter("colonia").trim();
      String ciudad = request.getParameter("ciudad").trim();
      String cp = request.getParameter("cp").trim();
      vTel = request.getParameter("telefono").trim();
      vDir = calle + ", Col. " + colonia + ", " + ciudad + ", C.P. " + cp;
      checkout = true;
      if (vNombre.isEmpty() || calle.isEmpty() || colonia.isEmpty() || ciudad.isEmpty() || cp.isEmpty() || vTel.isEmpty()) {
        err = "Completa todos los datos de envío.";
      } else {
        for (Map.Entry<Integer,Integer> e : car.entrySet()) {
          Producto p = ProductoDAO.buscar(e.getKey());
          if (p != null) { double sub = p.getPrecio()*e.getValue(); totalPagado += sub; resumen.add(e.getValue() + " x " + p.getNombre() + " - $" + String.format("%.2f", sub)); }
        }
        pedido = PedidoDAO.confirmar(car, vNombre, vDir, vTel);
        car.clear();
        confirmada = true; checkout = false;
      }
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
  <header class="top"><h1><a class="logo" href="index.jsp">🌿 EcoPaso</a></h1><nav><a href="index.jsp">Inicio</a><a href="carrito.jsp">🛒 Carrito (<%=nCar%>)</a></nav></header>
  <div></div>
  <main>
    <% if (confirmada) { %>
      <div class="confirmada">
        <h2>✅ ¡Compra confirmada!</h2>
        <p>Gracias por tu compra, <strong><%=esc(vNombre)%></strong>. Tu pedido <strong>#<%=pedido%></strong> fue registrado.</p>
        <ul><% for (String r : resumen) { %><li><%=esc(r)%></li><% } %></ul>
        <p><strong>Total: $<%= String.format("%.2f", totalPagado) %> MXN</strong></p>
        <p>📍 <strong>Enviaremos tu pedido a:</strong><br><%=esc(vDir)%><br>📞 <%=esc(vTel)%></p>
        <a class="btn-cta" href="index.jsp">Seguir comprando</a>
      </div>
    <% } else { %>
    <h3>🛒 Tu carrito de compra</h3>
    <p><strong>Productos en el carrito: <%=nCar%></strong> (<%=car.size()%> diferentes)</p>
    <% if (err != null) { %><p class="aviso"><%=esc(err)%></p><% } %>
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
    <% if (!checkout) { %>
    <div class="acciones">
      <a class="btn-sec" href="index.jsp">Seguir comprando</a>
      <a class="btn-sec" href="carrito.jsp?vaciar=1">Vaciar carrito</a>
      <a class="btn-cta" href="carrito.jsp?checkout=1">Confirmar compra</a>
    </div>
    <% } else { %>
    <form class="envio" method="post" action="carrito.jsp">
      <h3>📍 Dirección de envío</h3>
      <label>Nombre completo<input name="nombre" value="<%=esc(vNombre)%>" required></label>
      <label>Calle y número<input name="calle" required></label>
      <label>Colonia<input name="colonia" required></label>
      <label>Ciudad / Estado<input name="ciudad" required></label>
      <label>Código postal<input name="cp" pattern="[0-9]{5}" title="5 dígitos" required></label>
      <label>Teléfono<input name="telefono" value="<%=esc(vTel)%>" required></label>
      <input type="hidden" name="pagar" value="1">
      <div class="acciones">
        <a class="btn-sec" href="carrito.jsp">Volver</a>
        <button class="btn-cta" type="submit">Confirmar compra</button>
      </div>
    </form>
    <% } %>
    <% } %>
    <% } %>
  </main>
  <footer>© 2026 EcoPaso - Calzado deportivo sostenible</footer>
</div>
</body>
</html>