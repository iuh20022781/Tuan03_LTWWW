<%@ page contentType="text/html; charset=UTF-8" %>
<link rel="stylesheet" href="${pageContext.request.contextPath}/assets/style.css"/>
<div class="container">
  <div class="header">
    <div class="brand">Jakarta EE – Lab</div>
  </div>

  <div class="panel">
    <h1 style="margin-bottom:16px">Chọn bài thực hành</h1>
    <div class="grid">
      <a class="card" href="${pageContext.request.contextPath}/bai1.jsp" style="text-decoration:none;color:inherit">
        <h4>Bài 1 — Form đăng ký</h4>
        <div class="muted">JSP + Servlet + Bean</div>
      </a>
      <a class="card" href="${pageContext.request.contextPath}/account/register" style="text-decoration:none;color:inherit">
        <h4>Bài 2 — MVC tài khoản</h4>
        <div class="muted">Controller + Views</div>
      </a>
      <a class="card" href="${pageContext.request.contextPath}/i18n.jsp" style="text-decoration:none;color:inherit">
        <h4>Bài 3 — I18N</h4>
        <div class="muted">JSTL fmt + bundles</div>
      </a>
      <a class="card" href="${pageContext.request.contextPath}/products" style="text-decoration:none;color:inherit">
        <h4>Bài 4 — Giỏ hàng</h4>
        <div class="muted">HttpSession + Cart</div>
      </a>
    </div>
  </div>
</div>
