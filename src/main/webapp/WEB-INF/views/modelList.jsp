<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<jsp:include page="/WEB-INF/jspf/header.jspf"/>

<style>
    /* Chỉ áp dụng cho trang Bài 4 để giống ảnh mẫu */
    .catalog { max-width:1100px; margin:0 auto; }
    .prod-grid {
        display:grid; grid-template-columns:repeat(3, 1fr); gap:26px;
    }
    .prod {
         border:2px solid #c7ced8; border-radius:8px;
        padding:16px; text-align:center;
    }
    .prod img { width:150px; height:180px; object-fit:cover; margin:8px auto 10px; display:block;
        border:1px solid #b9c2ce;  }
    .prod h4 { margin:4px 0 8px; font-weight:700; }
    .price { margin:6px 0 10px; }
    .qty { width:60px; padding:6px 8px; border:1px solid #aac; border-radius:6px; background:#f7f7f7;  }
    .btn-classic {
        margin-top:8px; padding:6px 12px; border:1px solid #9aa3ad; border-radius:6px;
        background:#e6e9ee;  cursor:pointer;
    }
    .btn-classic:hover { filter:brightness(.96); }
    .view-cart { margin-bottom:14px; display:inline-block; }
    @media (max-width:900px){ .prod-grid{grid-template-columns:repeat(2,1fr);} }
    @media (max-width:600px){ .prod-grid{grid-template-columns:1fr;} }
</style>

<div class="container">
    <div class="panel">
        <a class="view-cart" href="${pageContext.request.contextPath}/cart">View Cart</a>
        <div class="catalog">
            <div class="prod-grid">
                <c:forEach items="${products}" var="p">
                    <div class="prod">
                        <h4>${p.model}</h4>
                        <img src="${pageContext.request.contextPath}/${p.imgURL}" alt="${p.model}"/>
                        <div class="price">Price: ${p.price}</div>
                        <form method="post" action="${pageContext.request.contextPath}/cart">
                            <input type="hidden" name="action" value="add"/>
                            <input type="hidden" name="id" value="${p.id}"/>
                            <input type="hidden" name="model" value="${p.model}"/>
                            <input type="hidden" name="price" value="${p.price}"/>
                            <input class="qty" type="number" name="qty" value="1" min="1"/>
                            <div><button class="btn-classic" type="submit">Add To Cart</button></div>
                        </form>
                    </div>
                </c:forEach>
            </div>
        </div>
    </div>
</div>
