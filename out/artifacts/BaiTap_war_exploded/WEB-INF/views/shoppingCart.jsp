<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html><head><meta charset="UTF-8"><title>Cart</title></head>
<body>
<h2>Your Cart (Bài 4)</h2>
<p><a href="${pageContext.request.contextPath}/products">Back to products</a> |
    <a href="${pageContext.request.contextPath}/">Trang chủ</a></p>
<c:set var="cart" value="${sessionScope.cart}"/>
<c:choose>
    <c:when test="${empty cart || empty cart.items}">
        <p>Cart is currently empty.</p>
    </c:when>
    <c:otherwise>
        <table border="1" cellpadding="4">
            <tr><th>#</th><th>Model</th><th>Qty</th><th>Unit Price</th><th>Total</th><th>Action</th></tr>
            <c:forEach items="${cart.items}" var="it" varStatus="st">
                <tr>
                    <td>${st.index+1}</td>
                    <td>${it.modelDescription}</td>
                    <td>
                        <form method="post" action="${pageContext.request.contextPath}/cart" style="display:inline">
                            <input type="hidden" name="action" value="update"/>
                            <input type="hidden" name="index" value="${st.index}"/>
                            <input type="number" name="qty" value="${it.quantity}" min="1"/>
                            <button type="submit">Update</button>
                        </form>
                    </td>
                    <td>${it.unitCost}</td>
                    <td>${it.totalCost}</td>
                    <td>
                        <form method="post" action="${pageContext.request.contextPath}/cart" style="display:inline">
                            <input type="hidden" name="action" value="delete"/>
                            <input type="hidden" name="index" value="${st.index}"/>
                            <button type="submit">Delete</button>
                        </form>
                    </td>
                </tr>
            </c:forEach>
            <tr><td colspan="4" style="text-align:right"><b>Subtotal:</b></td><td colspan="2"><b>${cart.orderTotal}</b></td></tr>
        </table>
    </c:otherwise>
</c:choose>
</body></html>
