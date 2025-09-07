<%@ page contentType="text/html; charset=UTF-8" %>
<jsp:include page="/WEB-INF/jspf/header.jspf"/>
<div class="container">
    <div class="panel">
        <h1>Bài 2 — Tạo tài khoản</h1>
        <p class="muted">Nhập thông tin bên dưới để tạo tài khoản mới.</p>

        <form class="form" method="post" action="${pageContext.request.contextPath}/account/register">
            <label>Username</label><input name="username" required/>
            <label>Full name</label><input name="fullName" required/>
            <label>Email</label><input type="email" name="email" required/>
            <label>Password</label><input type="password" name="password" required/>
            <button class="btn primary row" type="submit">Register</button>
        </form>
    </div>
</div>
