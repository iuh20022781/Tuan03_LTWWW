<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html><html><head><meta charset="UTF-8"><title>Users</title></head>
<body>
<h2>Users (Bài 2)</h2>
<table border="1" cellpadding="4">
    <tr><th>#</th><th>Username</th><th>Full name</th><th>Email</th></tr>
    <c:forEach items="${users}" var="u" varStatus="st">
        <tr>
            <td>${st.index+1}</td>
            <td>${u.username}</td>
            <td>${u.fullName}</td>
            <td>${u.email}</td>
        </tr>
    </c:forEach>
</table>
<p><a href="${pageContext.request.contextPath}/account/register">New account</a></p>
<p><a href="${pageContext.request.contextPath}/">Trang chủ</a></p>
</body></html>
