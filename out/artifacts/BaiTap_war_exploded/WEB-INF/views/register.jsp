<%@ page contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html><html><head><meta charset="UTF-8"><title>Register</title></head>
<body>
<h2>Create Account (Bài 2)</h2>
<form method="post" action="${pageContext.request.contextPath}/account/register">
    Username: <input name="username" required><br/>
    Full name: <input name="fullName" required><br/>
    Email: <input type="email" name="email" required><br/>
    Password: <input type="password" name="password" required><br/>
    <button type="submit">Register</button>
</form>
<p><a href="${pageContext.request.contextPath}/account/list">View list</a></p>
<p><a href="${pageContext.request.contextPath}/">Trang chủ</a></p>
</body></html>
