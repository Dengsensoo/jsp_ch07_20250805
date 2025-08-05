<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>로그인 처리</title>
</head>
<body>
	<%!
		String mid;
		String mpw;
	%>
	<%
		request.setCharacterEncoding("UTF-8");
		mid = request.getParameter("loginId"); // 위에 선언해놓은 mid에 파라미터 값을 가져와 넣겠다
		mpw = request.getParameter("loginPw");
		
		if(mid.equals("tiger") && mpw.equals("12345")) {
			session.setAttribute("sid", mid); // 세션에 아이디값 저장->로그인 성공
			Cookie cookie = new Cookie("cid", mid); // 쿠키 클래스는 기본 생성자가 없다. 인수를 넣어야 함. cookie 객체 2번째 인수로는 String만 가능
			response.addCookie(cookie); // 생성한 쿠키를 클라이언트에게 전송
			response.sendRedirect("welcome.jsp");
		} else {
			response.sendRedirect("login.jsp");
		}
	%>
</body>
</html>