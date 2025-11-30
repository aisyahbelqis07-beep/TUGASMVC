<%-- 
    Document   : list
    Created on : Nov 30, 2025, 7:34:04 PM
    Author     : aisyah belqis
--%>

<%@ page import="java.util.List" %>
<%@ page import="models.Product" %>
<% String base = request.getContextPath(); %>
<%
List<Product> products = (List<Product>) request.getAttribute("products");
String message = (String) request.getAttribute("message");
String keyword = (String) request.getAttribute("keyword");
%>
<%@ page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="id">
<head>
<meta charset="UTF-8">
<title>Daftar Produk</title>
<style>
body { font-family: Arial, sans-serif; margin: 24px; }
table { border-collapse: collapse; width: 100%; }
th, td { border: 1px solid #ccc; padding: 8px; text-align: left; }
th { background: #f5f5f5; }
.toolbar { margin-bottom: 12px; }
.message { color: green; margin: 8px 0; }
a.button { display:inline-block; padding:6px 10px; background:#1976d2; color:#fff;
text-decoration:none; border-radius:4px; }
.danger { background:#c62828; }
</style>
</head>
<body>
<h2>Daftar Produk</h2>
<% if (message != null) { %>
<p class="message"><%= message %></p>
<% } %>
<div class="toolbar">
<form method="get" action="<%= base %>/product" style="display:inline-block;">
<input type="hidden" name="action" value="search"/>
<input type="text" name="keyword" value="<%= keyword != null ? keyword : "" %>"
placeholder="Cari nama/kategori..."/>
<button type="submit">Search</button>
</form>
&nbsp;&nbsp;
<a href="<%= base %>/product?action=add">Tambah Produk</a>
&nbsp;&nbsp;
<a href="<%= base %>/home">Kembali ke Home</a>
</div>
<table>
<tr>
<th>ID</th><th>Nama</th><th>Kategori</th><th>Harga</th><th>Stock</th><th>Deskripsi</th><th>Aksi</th>
</tr>
<% if (products != null) {
for (Product pr: products) { %>
<tr>
<td><%= pr.getId() %></td>
<td><%= pr.getName() %></td>
<td><%= pr.getCategory() %></td>
<td><%= pr.getPrice() %></td>
<td><%= pr.getStock() %></td>
<td><%= pr.getDescription() %></td>
<td>
<a href="<%= base %>/product?action=edit&id=<%= pr.getId() %>">Edit</a>
<form method="post" action="<%= base %>/product"
style="display:inline;" onsubmit="return confirm('Hapus produk ini?')">
<input type="hidden" name="action" value="delete"/>
<input type="hidden" name="id" value="<%= pr.getId() %>"/>
<button class="button danger" type="submit">Delete</button>
</form>
</td>
</tr>
<%}} %>
</table>
</body>
</html>
