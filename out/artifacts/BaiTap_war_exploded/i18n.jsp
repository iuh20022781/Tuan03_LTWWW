<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.fmt"  prefix="fmt" %>

<!-- Lấy locale từ tham số ?lang=.. hoặc session -->
<fmt:setLocale value="${param.lang != null ? param.lang : sessionScope.lang}" scope="session"/>
<fmt:setBundle basename="resource" scope="session"/>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>I18N Demo</title>
</head>
<body>
<h2>Bài 3: I18N (đa ngôn ngữ)</h2>

<!-- Menu chọn ngôn ngữ -->
<form method="get">
    <label><fmt:message key="languageMessage"/></label>
    <select name="lang" onchange="this.form.submit()">
        <option value="en" ${sessionScope['jakarta.servlet.jsp.jstl.fmt.locale.session']=='en'?'selected':''}>English</option>
        <option value="fr" ${sessionScope['jakarta.servlet.jsp.jstl.fmt.locale.session']=='fr'?'selected':''}>Français</option>
        <option value="vi" ${sessionScope['jakarta.servlet.jsp.jstl.fmt.locale.session']=='vi'?'selected':''}>Tiếng Việt</option>
        <option value="ja" ${sessionScope['jakarta.servlet.jsp.jstl.fmt.locale.session']=='ja'?'selected':''}>日本語</option>
        <option value="ko" ${sessionScope['jakarta.servlet.jsp.jstl.fmt.locale.session']=='ko'?'selected':''}>한국어</option>
        <option value="zh_CN" ${sessionScope['jakarta.servlet.jsp.jstl.fmt.locale.session']=='zh_CN'?'selected':''}>简体中文</option>
        <option value="zh_TW" ${sessionScope['jakarta.servlet.jsp.jstl.fmt.locale.session']=='zh_TW'?'selected':''}>繁體中文</option>
    </select>
</form>

<!-- Form đăng nhập demo -->
<form>
    <div><label><fmt:message key="username"/></label> <input></div>
    <div><label><fmt:message key="password"/></label> <input type="password"></div>
    <button type="button"><fmt:message key="login"/></button>
</form>

<p><a href="${pageContext.request.contextPath}/">Trang chủ</a></p>
</body>
</html>
