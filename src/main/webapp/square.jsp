<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" errorPage="error.jsp"%>
    <%@ include file="nav.jsp" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>

	<%/* 
		int sum=(int)session.getAttribute("sum");
		int square=sum*sum;
		int sq=Integer.parseInt(request.getParameter("num1"));
		int square=sq*sq;
		out.println("<h1>Square of the given sum is : "+square+"</h1>");	
		session.setAttribute("square",square);*/
	%>
	
		
	<%
	String num = request.getParameter("num1");
	
	if (num == null) {
	%>
	    <%@ include file="singleinput.jsp" %>
	<%
	}
	%>
	
	<%
	
		if (num != null && !num.isEmpty()) {
		    int sq = Integer.parseInt(num);
		    int square = sq * sq;
		
		    out.println("<h1>Square of the given number is : " + square + "</h1>");
		
		    session.setAttribute("square", square);
		}
	%>
	
	
	<br>
	<!-- <h1>Click below button for division</h1> -->
	<form action="division.jsp">
		
	
	</form>
	
</body>
</html>