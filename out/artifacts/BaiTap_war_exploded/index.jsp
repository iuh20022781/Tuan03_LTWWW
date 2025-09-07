<%@ page contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head><meta charset="UTF-8"><title>Registration</title></head>
<body>
<h2>Course Registration</h2>
<nav>
  <a href="${pageContext.request.contextPath}/account/register">Bài 2</a> |
  <a href="${pageContext.request.contextPath}/i18n.jsp">Bài 3</a> |
  <a href="${pageContext.request.contextPath}/products">Bài 4</a>
</nav>
<hr/>
<form action="${pageContext.request.contextPath}/registration-form" method="get">
  First name: <input name="firstName" required><br/>
  Last name: <input name="lastName" required><br/>
  Email: <input type="email" name="email" required><br/>
  Birthday:
  Day <input type="number" name="day" min="1" max="31" required/>
  Month <input type="number" name="month" min="1" max="12" required/>
  Year <input type="number" name="year" min="1900" max="2100" required/><br/>
  Gender:
  <label><input type="radio" name="gender" value="Male" checked>Male</label>
  <label><input type="radio" name="gender" value="Female">Female</label><br/>
  Address: <input name="address" size="40"><br/>
  Country: <input name="country"> State: <input name="state"> City: <input name="city"><br/>
  Hobbies:
  <label><input type="checkbox" name="hobbies" value="Reading">Reading</label>
  <label><input type="checkbox" name="hobbies" value="Music">Music</label>
  <label><input type="checkbox" name="hobbies" value="Sports">Sports</label><br/>
  Qualification: <input name="qualification"><br/>
  <button type="submit">Submit</button>
</form>
</body>
</html>
