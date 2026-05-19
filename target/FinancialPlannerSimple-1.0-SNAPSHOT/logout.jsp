<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    // Mengakhiri sesi
    session.invalidate();
    // Redirect ke halaman login
    response.sendRedirect(request.getContextPath() + "/loginForm.jsp?logout=true");
%>
