<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<jsp:include page="/WEB-INF/jspf/header.jspf"/>
<div class="container">
    <div class="panel">
        <h1>Bài 2 — Danh sách tài khoản</h1>
        <table class="table">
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
        <div class="row">
            <a class="btn primary" href="${pageContext.request.contextPath}/account/register">New account</a>
        </div>
    </div>
</div>
