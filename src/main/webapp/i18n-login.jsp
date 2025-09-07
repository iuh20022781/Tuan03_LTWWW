<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib uri="jakarta.tags.fmt"  prefix="fmt" %>
<link rel="stylesheet" href="${pageContext.request.contextPath}/assets/style.css"/>
<div class="container">
    <div class="header"><div class="brand">Bài 3 — I18N</div></div>
    <div class="panel">
        <h2>
            <!-- Bạn có thể thêm key mới, ví dụ: loginSuccess=Xin chào {0}! -->
            <fmt:message key="login"/> OK —
            <span class="badge">${requestScope.username}</span>
        </h2>
        <p style="margin-top:10px"><a class="btn" href="${pageContext.request.contextPath}/i18n.jsp">← Back</a></p>
    </div>
</div>
