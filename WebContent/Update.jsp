<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Insert title here</title>
</head>
<body>
<%@page import="java.sql.*"%>
<%@page import="Second.Serv" %>
<% 
String Borr=request.getParameter("Id");
String name=request.getParameter("name");
String Cl=request.getParameter("C");
String E=request.getParameter("E");
String M=request.getParameter("M");
String A=request.getParameter("A");
String User=request.getParameter("user");
if((Borr==null ||Borr.trim().isEmpty()) || (M==null ||M.trim().isEmpty()))
	{request.setAttribute("Error","Required Book Id field cannot kept empty");
	  RequestDispatcher R=request.getRequestDispatcher("Upda.jsp");
	  R.include(request, response);
	  	
		return;
	}
int U=Integer.parseInt(request.getParameter("Id"));
long UI=Long.parseLong(request.getParameter("M"));
Connection C=Serv.get();
PreparedStatement VU=C.prepareStatement("Select * from Student_Master");
ResultSet UV=VU.executeQuery();
PreparedStatement D=C.prepareStatement("Select * from teacher_Master");
ResultSet tv=D.executeQuery();
int Q=0;
if(User.equals("Student"))
{
	while(UV.next())
	{
		  if(UV.getInt(1)==U)
		  {
			  Q=1;
		  }
	}
	if(Q==0)
	{ 
		  request.setAttribute("Valid","Enter Valid Borrower Card Number Or You Choose Incorrect Category");
		  RequestDispatcher R=request.getRequestDispatcher("UpdateStudent.jsp");
		  R.include(request, response);
		  	
			return;
		  
		  
	}
	PreparedStatement I=C.prepareStatement("Update Student_Master Set Student_Name=?,Class_Name=?,Email=?,MobileNo=?,Address=? where Student_Borrower_Card_No=?");
I.setString(1,name);
I.setString(2,Cl);
I.setString(3,E);
I.setLong(4,UI);
I.setString(5,A);
I.setInt(6,U);
I.executeUpdate();
	
}
else if(User.equals("Teacher"))
{Q=0;
while(tv.next())
{
	  if(tv.getInt(1)==U)
	  {
		  Q=1;
	  }
}
if(Q==0)
{ 
	  request.setAttribute("Valid","Enter Valid Borrower Card Number Or You Choose Incorrect Category");
	  RequestDispatcher R=request.getRequestDispatcher("UpdateStudent.jsp");
	  R.include(request, response);
	  	
		return;
}
	PreparedStatement I=C.prepareStatement("Update teacher_Master Set teacher_Name=?,Email=?,MobileNo=?,Address=? where teacher_Borrower_Card_Number=?");
	I.setString(1,name);
	I.setString(2,E);
	I.setLong(3,UI);
	I.setString(4,A);
	I.setInt(5,U);
	I.executeUpdate();
	
	RequestDispatcher R=request.getRequestDispatcher("SuccessU.jsp");
	R.forward(request, response);
	
}


	
%>
</body>
</html>