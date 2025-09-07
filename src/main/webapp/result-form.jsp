<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<jsp:include page="/WEB-INF/jspf/header.jspf"/>
<div class="container">
    <div class="panel">
        <h1>Registration Result</h1>
        <table class="table">
            <tr><th>Full name</th><td>${student.firstName} ${student.lastName}</td></tr>
            <tr><th>Email</th><td>${student.email}</td></tr>
            <tr><th>Gender</th><td>${student.gender}</td></tr>
            <tr><th>Birthday</th><td>${student.birthday}</td></tr>
            <tr><th>Address</th><td>${student.address}, ${student.city}, ${student.state}, ${student.country}</td></tr>
            <tr>
                <th>Hobbies</th>
                <td>
                    <c:forEach items="${student.hobbies}" var="h">
                        <span class="badge" style="margin-right:6px">${h}</span>
                    </c:forEach>
                </td>
            </tr>
            <tr><th>Qualification</th><td>${student.qualification}</td></tr>
        </table>
        <div class="row"><a class="btn" href="<c:url value='/'/>">Back</a></div>
    </div>
</div>
