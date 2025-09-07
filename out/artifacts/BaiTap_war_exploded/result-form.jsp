<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head><meta charset="UTF-8"><title>Result</title></head>
<body>
<jsp:useBean id="student" type="iuh.fit.se.model.Student" scope="request"/>
<h2>Registration Result</h2>
<ul>
    <li>Name: ${student.firstName} ${student.lastName}</li>
    <li>Email: ${student.email}</li>
    <li>Gender: ${student.gender}</li>
    <li>Birthday: ${student.birthday}</li>
    <li>Address: ${student.address}, ${student.city}, ${student.state}, ${student.country}</li>
    <li>Hobbies:
        <c:forEach items="${student.hobbies}" var="h">
            <c:out value="${h}"/>
        </c:forEach>
    </li>
    <li>Qualification: ${student.qualification}</li>
</ul>
<a href="<c:url value='/'/>">Back</a>
</body>
</html>
