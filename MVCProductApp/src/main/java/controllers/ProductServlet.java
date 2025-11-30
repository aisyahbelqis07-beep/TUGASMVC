package controllers;

import models.Product;
import models.ProductRepository;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

/**
 * ProductServlet bertindak sebagai Controller.
 */
@WebServlet("/product")
public class ProductServlet extends HttpServlet {
    private ProductRepository repo;

    @Override
    public void init() throws ServletException {
        repo = new ProductRepository();
    }

    // ============================
    // Helper Validasi
    // ============================
    private String validateProductInput(Product p) {
        if (p.getName() == null || p.getName().isEmpty()) {
            return "Nama produk wajib diisi.";
        }
        if (p.getCategory() == null || p.getCategory().isEmpty()) {
            return "Kategori wajib diisi.";
        }
        if (p.getPrice() < 0) { 
            return "Harga tidak boleh negatif atau format tidak valid.";
        }
        if (p.getStock() < 0) {
            return "Stock tidak boleh negatif atau format tidak valid.";
        }
        return null;
    }

    // Build object dari request
    private Product buildProductFromRequest(HttpServletRequest request) {
        int id = parseIntSafe(request.getParameter("id"), 0);
        String name = trimOrNull(request.getParameter("name"));
        String category = trimOrNull(request.getParameter("category"));
        double price = parseDoubleSafe(request.getParameter("price"), -1.0);
        int stock = parseIntSafe(request.getParameter("stock"), -1);
        String description = trimOrNull(request.getParameter("description"));

        return new Product(id, name, category, price, stock, description);
    }

    // Helper
    private int parseIntSafe(String s, int def) {
        try { return Integer.parseInt(s); } catch (Exception e) { return def; }
    }
    private double parseDoubleSafe(String s, double def) {
        try { return Double.parseDouble(s); } catch (Exception e) { return def; }
    }
    private String trimOrNull(String s) {
        return (s == null) ? null : s.trim();
    }
    
    // ============================
    // GET Handler
    // ============================
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");

        String action = request.getParameter("action");

        if (action == null || action.equals("list")) {
            List<Product> products = repo.findAll();
            request.setAttribute("products", products);
            request.getRequestDispatcher("/WEB-INF/views/list_product.jsp").forward(request, response);

        } else if (action.equals("search")) {
            String keyword = request.getParameter("keyword");
            List<Product> products = repo.search(keyword);
            request.setAttribute("products", products);
            request.setAttribute("keyword", keyword);
            request.getRequestDispatcher("/WEB-INF/views/list_product.jsp").forward(request, response);

        } else if (action.equals("add")) {
            request.getRequestDispatcher("/WEB-INF/views/form_product.jsp").forward(request, response);

        } else if (action.equals("edit")) {
            int id = parseIntSafe(request.getParameter("id"), -1);
            Product p = repo.findById(id);

            if (p == null) {
                response.sendError(HttpServletResponse.SC_NOT_FOUND, "Produk tidak ditemukan");
                return;
            }

            request.setAttribute("product", p);
            request.getRequestDispatcher("/WEB-INF/views/form_product.jsp").forward(request, response);

        } else {
            response.sendError(HttpServletResponse.SC_NOT_FOUND, "Aksi tidak dikenali");
        }
    }

    // ============================
    // POST Handler
    // ============================
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");

        String action = request.getParameter("action");

        if ("add".equals(action)) {

            Product p = buildProductFromRequest(request);
            String error = validateProductInput(p);

            if (error != null) {
                request.setAttribute("error", error);
                request.setAttribute("product", p);
                request.getRequestDispatcher("/WEB-INF/views/form_product.jsp").forward(request, response);
                return;
            }

            repo.add(p);
            request.setAttribute("message", "Produk berhasil ditambahkan");
            request.setAttribute("products", repo.findAll());
            request.getRequestDispatcher("/WEB-INF/views/list_product.jsp").forward(request, response);

        } else if ("edit".equals(action)) {

            int id = parseIntSafe(request.getParameter("id"), -1);
            Product p = buildProductFromRequest(request);
            p.setId(id);

            String error = validateProductInput(p);

            if (error != null) {
                request.setAttribute("error", error);
                request.setAttribute("product", p);
                request.getRequestDispatcher("/WEB-INF/views/form_product.jsp").forward(request, response);
                return;
            }

            boolean ok = repo.update(p);
            if (!ok) {
                response.sendError(HttpServletResponse.SC_NOT_FOUND, "Produk tidak ditemukan");
                return;
            }

            request.setAttribute("message", "Produk berhasil diubah");
            request.setAttribute("products", repo.findAll());
            request.getRequestDispatcher("/WEB-INF/views/list_product.jsp").forward(request, response);

        } else if ("delete".equals(action)) {

            int id = parseIntSafe(request.getParameter("id"), -1);
            boolean ok = repo.delete(id);

            request.setAttribute("message", ok ? "Produk berhasil dihapus" : "Produk tidak ditemukan");
            request.setAttribute("products", repo.findAll());
            request.getRequestDispatcher("/WEB-INF/views/list_product.jsp").forward(request, response);

        } else {
            response.sendError(HttpServletResponse.SC_METHOD_NOT_ALLOWED, "Aksi POST tidak dikenali");
        }
    }
}
