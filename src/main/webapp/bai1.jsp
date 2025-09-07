<%@ page contentType="text/html; charset=UTF-8" %>
<link rel="stylesheet" href="${pageContext.request.contextPath}/assets/style.css"/>
<div class="container">
    <div class="header">
        <div class="brand">Bài 1 — Form đăng ký</div>
        <nav class="nav">
            <a href="${pageContext.request.contextPath}/">Trang chủ</a>
            <a href="${pageContext.request.contextPath}/account/register">Bài 2</a>
            <a href="${pageContext.request.contextPath}/i18n.jsp">Bài 3</a>
            <a href="${pageContext.request.contextPath}/products">Bài 4</a>
        </nav>
    </div>

    <div class="panel">
        <form class="form" action="${pageContext.request.contextPath}/registration-form" method="get">
            <label>First name:</label><input name="firstName" required/>
            <label>Last name:</label><input name="lastName" required/>
            <label>Email:</label><input type="email" name="email" required/>

            <label>Birthday:</label>
            <div class="row">
                <span class="badge">Day</span><input style="width:90px" type="number" name="day" min="1" max="31" required/>
                <span class="badge">Month</span><input style="width:90px" type="number" name="month" min="1" max="12" required/>
                <span class="badge">Year</span><input style="width:110px" type="number" name="year" min="1900" max="2100" required/>
            </div>

            <label>Gender:</label>
            <div class="row">
                <label class="row"><input type="radio" name="gender" value="Male" checked/> Male</label>
                <label class="row"><input type="radio" name="gender" value="Female"/> Female</label>
            </div>

            <label>Address:</label><input name="address" class="full"/>
            <label>Country:</label><input name="country"/>
            <label>State:</label><input name="state"/>
            <label>City:</label><input name="city" class="full"/>

            <label>Hobbies:</label>
            <div class="row">
                <label class="row"><input type="checkbox" name="hobbies" value="Reading"/> Reading</label>
                <label class="row"><input type="checkbox" name="hobbies" value="Music"/> Music</label>
                <label class="row"><input type="checkbox" name="hobbies" value="Sports"/> Sports</label>
            </div>

            <label>Qualification:</label><input name="qualification"/>
            <button class="btn primary row">Submit</button>
        </form>
    </div>
</div>
