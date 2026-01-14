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
String user=request.getParameter("user");
if(Borr==null ||Borr.trim().isEmpty())
	{request.setAttribute("Error","Required Book Id field cannot kept empty");
	  RequestDispatcher R=request.getRequestDispatcher("DeleteStudent.jsp");
	  R.include(request, response);
	  	
		return;
	}
int BorrC=Integer.parseInt(request.getParameter("Id"));

Connection C=Serv.get();PreparedStatement U=C.prepareStatement("Select * from Student_Master");
ResultSet UV=U.executeQuery();
PreparedStatement D=C.prepareStatement("Select * from teacher_Master");
ResultSet tv=D.executeQuery();
int Q=0;
if(user.equals("Student"))
{while(UV.next())
{
	  if(UV.getInt(1)==BorrC)
	  {
		  Q=1;
	  }
}
if(Q==0)
{ 
	  request.setAttribute("Valid","Enter Valid Borrower Card Number Or You Choose Incorrect Category");
	  RequestDispatcher R=request.getRequestDispatcher("DeleteStudent.jsp");
	  R.include(request, response);
	  	
		return;
	  
	  
}
	PreparedStatement V=C.prepareStatement("Delete from Student_Book_tran where Student_Borrower_Card_No=?");
	V.setInt(1,BorrC);
	int I=V.executeUpdate();
	PreparedStatement M=C.prepareStatement("Delete from Student_Master where Student_Borrower_Card_No=?");
	M.setInt(1,BorrC);
	M.executeUpdate();
	RequestDispatcher R=request.getRequestDispatcher("Success.jsp");
	R.forward(request, response);
		





}
else if(user.equals("Teacher"))
{
	Q=0;
while(tv.next())
{
	  if(tv.getInt(1)==BorrC)
	  {
		  Q=1;
	  }
}
if(Q==0)
{ 
	  request.setAttribute("Valid","Enter Valid Borrower Card Number Or You Choose Incorrect Category");
	  RequestDispatcher R=request.getRequestDispatcher("DeleteStudent.jsp");
	  R.include(request, response);
	  	
		return;
}
	PreparedStatement V=C.prepareStatement("Delete from Student_Book_tran where teacher_Borrower_Card_Number=?");
	V.setInt(1,BorrC);
	int M=V.executeUpdate();
	PreparedStatement I=C.prepareStatement("Delete from teacher_Master where teacher_Borrower_Card_Number=?");
	I.setInt(1,BorrC);
	I.executeUpdate();


	RequestDispatcher R=request.getRequestDispatcher("Success.jsp");
	R.forward(request, response);

}


%>
</body>
</html>