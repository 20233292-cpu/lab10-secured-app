<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<html>
<head><title>Dashboard</title></head>
<body>
<h2>Trang quản trị / Dashboard</h2>
<p>Xin chào, <b>${currentUser.fullName}</b> (${currentUser.role})</p>

<ul>
    <c:if test="${currentUser.role == 'ADMIN'}">
        <li><a href="${pageContext.request.contextPath}/admin/dashboard.jsp">Quản lý hệ thống (Admin)</a></li>
    </c:if>
    <c:if test="${currentUser.role == 'ADMIN' || currentUser.role == 'STAFF'}">
        <li><a href="${pageContext.request.contextPath}/staff/dashboard.jsp">Nghiệp vụ (Staff/Admin)</a></li>
    </c:if>
    <li><a href="${pageContext.request.contextPath}/user/profile">Hồ sơ cá nhân</a></li>
</ul>

<form action="${pageContext.request.contextPath}/auth" method="get">
    <input type="hidden" name="action" value="logout">
    <button type="submit">Đăng xuất</button>
</form>
</body>
</html>