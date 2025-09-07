<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html><head><meta charset="UTF-8"><title>Products</title></head>
<body>
<h2>Product List (Bài 4)</h2>
<p><a href="${pageContext.request.contextPath}/cart">View Cart</a> |
    <a href="${pageContext.request.contextPath}/">Trang chủ</a></p>
<hr/>
<c:forEach items="${products}" var="p">
    <div style="border:1px solid #ccc; padding:8px; margin:6px; display:inline-block;">
        <img src="${pageContext.request.contextPath}/${p.imgURL}" alt="" width="120"/><br/>
        <b>${p.model}</b><br/>${p.description}<br/>Price: ${p.price}<br/>
        <form method="post" action="${pageContext.request.contextPath}/cart">
            <input type="hidden" name="action" value="add"/>
            <input type="hidden" name="id" value="${p.id}"/>
            <input type="hidden" name="model" value="${p.model}"/>
            <input type="hidden" name="price" value="${p.price}"/>
            Qty: <input type="number" name="qty" value="1" min="1"/>
            <button type="submit">Add To Cart</button>
        </form>
    </div>
</c:forEach>
</body></html>
