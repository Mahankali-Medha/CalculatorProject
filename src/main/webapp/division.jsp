<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"  errorPage="error.jsp"%>
 
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
		<%
			String num1=request.getParameter("num1");
			String num2=request.getParameter("num2");
			if (num1 == null && num2==null) {
		%>
				   <%@ include file="sum.jsp" %>
		<%
		}else{
			int a=Integer.parseInt(num1);
			int b=Integer.parseInt(num2);
			if(b==0){
				out.println("<h1>Division by zero is not allowed</h1>");
			}
			else{
				int king=a/b;
			out.println("<h1>Division of given number is :- "+king+"</h1>");
			}
		}
		%>	
	
</body>
</html>