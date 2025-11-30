<%-- 
    Document   : home
    Created on : Nov 30, 2025, 7:33:14 PM
    Author     : aisyah belqis
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<% String base = request.getContextPath(); %>
<!DOCTYPE html>
<html lang="id">
<head>
<meta charset="UTF-8">
<title>Home - MVC Product App</title>
<style>
body {font-family: Arial, sans-serif; margin: 24px; }
a.button { display:inline-block; padding:8px 12px; background:#1976d2; color:#fff;
text-decoration:none; border-radius:4px; }
form { margin-top: 12px; }
</style>
</head>
<body>
<h2>Home</h2>
<p>Pilih menu:</p>
<ul>
<li><a href="<%= base %>/product?action=list">Lihat Daftar Produk</a></li>
<li><a href="<%= base %>/product?action=add">Tambah Produk </a></li>
</ul>
<h3>Quick Search</h3>
<form method="get" action="<%= base %>/product">
<input type="hidden" name="action" value="search"/>
<input type="text" name="keyword" placeholder="Cari nama/kategori..."/>
<button type="submit">Cari</button>
</form>
</body>
</html>