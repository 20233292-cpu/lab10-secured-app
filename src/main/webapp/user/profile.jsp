<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head><title>Hồ sơ cá nhân</title></head>
<body>
<h1>Hồ sơ người dùng: ${currentUser.fullName}</h1>
<p>Email: ${currentUser.email}</p>
<p>Vai trò: ${currentUser.role}</p>
<a href="${pageContext.request.contextPath}/dashboard.jsp">Quay lại Dashboard</a>
</body>
</html>