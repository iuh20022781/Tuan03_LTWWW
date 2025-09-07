<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.fmt"  prefix="fmt" %>
<fmt:setLocale value="${param.lang != null ? param.lang : sessionScope.lang}" scope="session"/>
<fmt:setBundle basename="resource" scope="session"/>

<link rel="stylesheet" href="${pageContext.request.contextPath}/assets/style.css"/>
<div class="container">
    <div class="header">
        <div class="brand">Bài 3 — I18N</div>
        <nav class="nav">
            <a href="${pageContext.request.contextPath}/">Trang chủ</a>
            <a href="${pageContext.request.contextPath}/bai1.jsp">Bài 1</a>
            <a href="${pageContext.request.contextPath}/account/register">Bài 2</a>
            <a href="${pageContext.request.contextPath}/products">Bài 4</a>
        </nav>
    </div>

    <div class="panel">
        <form class="row" method="get">
            <span class="muted"><fmt:message key="languageMessage"/></span>
            <select name="lang" onchange="this.form.submit()">
                <option value="en" ${sessionScope['jakarta.servlet.jsp.jstl.fmt.locale.session']=='en'?'selected':''}>English</option>
                <option value="vi" ${sessionScope['jakarta.servlet.jsp.jstl.fmt.locale.session']=='vi'?'selected':''}>Tiếng Việt</option>
                <option value="fr" ${sessionScope['jakarta.servlet.jsp.jstl.fmt.locale.session']=='fr'?'selected':''}>Français</option>
                <option value="ja" ${sessionScope['jakarta.servlet.jsp.jstl.fmt.locale.session']=='ja'?'selected':''}>日本語</option>
                <option value="ko" ${sessionScope['jakarta.servlet.jsp.jstl.fmt.locale.session']=='ko'?'selected':''}>한국어</option>
                <option value="zh_CN" ${sessionScope['jakarta.servlet.jsp.jstl.fmt.locale.session']=='zh_CN'?'selected':''}>简体中文</option>
                <option value="zh_TW" ${sessionScope['jakarta.servlet.jsp.jstl.fmt.locale.session']=='zh_TW'?'selected':''}>繁體中文</option>
            </select>
        </form>

        <div class="panel" style="margin-top:16px">
            <form class="form" action="${pageContext.request.contextPath}/login" method="post">
                <label><fmt:message key="username"/></label><input name="username" required>
                <label><fmt:message key="password"/></label><input type="password" name="password" required>
                <button type="submit" class="btn primary row"><fmt:message key="login"/></button>
            </form>
        </div>
    </div>
</div>
