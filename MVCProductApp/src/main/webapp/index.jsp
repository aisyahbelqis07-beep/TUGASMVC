<%-- 
    Document   : index
    Created on : Nov 30, 2025, 7:31:51 PM
    Author     : aisyah belqis
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%-- index.jsp: mengarahkan ke Home melalui redirect sederhana --%>
<%
    response.sendRedirect(request.getContextPath() + "/home");
%>