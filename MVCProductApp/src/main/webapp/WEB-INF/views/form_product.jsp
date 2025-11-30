<%@ page import="models.Product" %>
<%@ page contentType="text/html" pageEncoding="UTF-8"%>

<%
    // TUGAS 2 & 3: Ambil objek Product dan pesan error
    Product p = (Product) request.getAttribute("product");
    String error = (String) request.getAttribute("error"); 
    
    // TUGAS 3 FIX: Penanganan NPE saat form Add pertama dipanggil
    if (p == null) {
        p = new models.Product();
    }
    
    boolean editing = (p.getId() > 0);
    String base = request.getContextPath();
%>

<!DOCTYPE html>
<html lang="id">
<head>
<meta charset="UTF-8">
<title><%= editing? "Edit": "Tambah" %> Produk</title>
<style>
body { font-family: Arial, sans-serif; margin: 24px; }
form { max-width: 520px; }
label { display:block; margin-top: 8px; }
input, textarea { width: 100%; padding: 6px; }
button { margin-top: 12px; padding: 8px 12px; }
.error-message { color:red; font-weight:bold; margin-bottom: 15px; } 
</style>
</head>
<body>

<h2><%= editing? "Edit": "Tambah" %> Produk</h2>

<% if (error != null) { %>
    <p class="error-message">Error: <%= error %></p> <%-- TUGAS 2: Menampilkan pesan error --%>
<% } %>

<form method="post" action="<%= base %>/product">
    <input type="hidden" name="action" value="<%= editing? "edit": "add" %>"/>
    <% if (editing) { %>
    <input type="hidden" name="id" value="<%= p.getId() %>"/> 
    <% } %>
    
    <label>Nama</label>
    <input type="text" name="name" value="<%= p.getName() != null ? p.getName() : "" %>" required/>
    
    <label>Kategori</label>
    <input type="text" name="category" value="<%= p.getCategory() != null ? p.getCategory() : "" %>" required/>
    
    <label>Harga</label>
    <%-- TUGAS 3 FIX: Perbaikan sintaks operator ternary dan penggunaan objek 'p' --%>
    <input type="number" step="0.01" name="price" value="<%= editing ? p.getPrice() : "" %>" required/> 
    
    <label>Stock</label>
    <%-- TUGAS 3 FIX: Perbaikan sintaks operator ternary dan penggunaan objek 'p' --%>
    <input type="number" name="stock" value="<%= editing ? p.getStock() : "" %>" required/>
    
    <label>Deskripsi</label>
    <textarea name="description"><%= p.getDescription() != null ? p.getDescription() : "" %></textarea>
    
    <button type="submit"><%= editing? "Simpan Perubahan": "Tambah" %></button>
</form>

<p>
<a href="<%= base %>/product?action=list">Kembali ke List</a> |
<a href="<%= base %>/home">Home</a>
</p>
</body>
</html>