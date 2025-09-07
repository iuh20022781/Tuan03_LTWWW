<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<jsp:include page="/WEB-INF/jspf/header.jspf"/>

<style>
    .cart-table { width:100%; border-collapse:collapse; }
    .cart-table th, .cart-table td { border:1px solid #c7ced8; padding:10px; }
    .cart-actions .btn-classic { padding:6px 12px; border:1px solid #9aa3ad; background:#e6e9ee; border-radius:6px; }
</style>

<div class="container">
    <div class="panel">
        <a href="${pageContext.request.contextPath}/products">← View Products</a>
        <c:set var="cart" value="${sessionScope.cart}"/>
        <c:choose>
            <c:when test="${empty cart || empty cart.items}">
                <p class="muted">Cart is empty.</p>
            </c:when>
            <c:otherwise>
                <table class="cart-table">
                    <tr><th>#</th><th>Model</th><th>Qty</th><th>Unit Price</th><th>Total</th><th>Action</th></tr>
                    <c:forEach items="${cart.items}" var="it" varStatus="st">
                        <tr>
                            <td>${st.index+1}</td>
                            <td>${it.modelDescription}</td>
                            <td>
                                <form method="post" action="${pageContext.request.contextPath}/cart" class="cart-actions">
                                    <input type="hidden" name="action" value="update"/>
                                    <input type="hidden" name="index" value="${st.index}"/>
                                    <input class="qty" type="number" name="qty" value="${it.quantity}" min="1"/>
                                    <button class="btn-classic" type="submit">Update</button>
                                </form>
                            </td>
                            <td>${it.unitCost}</td>
                            <td><b>${it.totalCost}</b></td>
                            <td>
                                <form method="post" action="${pageContext.request.contextPath}/cart" class="cart-actions">
                                    <input type="hidden" name="action" value="delete"/>
                                    <input type="hidden" name="index" value="${st.index}"/>
                                    <button class="btn-classic" type="submit">Delete</button>
                                </form>
                            </td>
                        </tr>
                    </c:forEach>
                    <tr>
                        <td colspan="4" style="text-align:right"><b>Subtotal:</b></td>
                        <td colspan="2"><b>${cart.orderTotal}</b></td>
                    </tr>
                </table>
            </c:otherwise>
        </c:choose>
    </div>
</div>
