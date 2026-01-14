<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<style>
 .U
{
	border:4px solid lightblue;
	
	width:400px;
	margin-left:370px;
	background-color:lightblue;
	border-color:orange;
	padding-left:67px;
	padding-top:78px;
	
}.M{Color:red;Font-Size:17px;}
.Font
{
    border-Color:Blue;
    border-Radius:34px;
    height:29px;
    width:310px;
    
}

</style>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Insert title here</title>
</head>
<body>

 <%@page import="java.sql.*"%>
<%@page import="Second.Serv" %>
<% 
String IdCard=request.getParameter("Id");
String I=request.getParameter("B");
String user=request.getParameter("user");
if(IdCard==null ||IdCard.trim().isEmpty())
	{request.setAttribute("Error","Required Book Id field cannot kept empty");
	  RequestDispatcher R=request.getRequestDispatcher("IssueBook.jsp");
	  R.include(request, response);
	  	
		return;
	}
if(I==null ||I.trim().isEmpty())
{request.setAttribute("E","Required Borrower field cannot kept empty");
  RequestDispatcher R=request.getRequestDispatcher("IssueBook.jsp");
  R.include(request, response);
  	
	return;
}
 int BookId=Integer.parseInt(request.getParameter("Id"));
 int Borr=Integer.parseInt(request.getParameter("B"));
 
 Connection C=Serv.get();
 
 
 
 PreparedStatement Book=C.prepareStatement("Select * from Book_Master where Book_Id=?");
 Book.setInt(1,BookId);
 ResultSet O=Book.executeQuery();

 out.print("<CENter><h1 style='color:hotpink;Background-Color:White;'>User Book Information</h1></CENter>");
out.print("<Div Class='U'>");
out.print("<form action='IssueBook' method='get'>");


		 
		 
		 while(O.next())
		 {
			 
	 		
			 
			            
			 			out.println("<P>Book Id</P>");
	 		     		out.print("<input type='text' Class='Font' value="+BookId+" name='Id'></input>");
				 		out.println("<P>Name Of Book</P>");
		 		  		out.print("<input type='text' Class='Font' value="+O.getString(2)+" name='name'></input>");
		 		  		out.println("<P>Author of Book</P>");
		 		  		out.print("<input type='text' class='Font' name='Author' value="+O.getString(3)+"></input>");
		 		  		out.println("<P>Availability of Book</P>");
		 		  		out.print("<input type='text' class='Font' name='A' value="+O.getString(4)+"></input>");
		 		  		out.println("<P>Borrower Id</P>");
		 		  		out.print("<input type='text' class='Font' name='B' value="+Borr+"></input>");
		 		  	
		 		  		
		 		  		
		 		  		
				
		 }
		 		  		
	 
 
 out.print("<BR>");
 out.print("<P>type Of User</P>");
 out.print("<input type='text' name='user' Class='Font' Value="+user+" ></input>");
 out.print("<BR><BR>");
 out.print("<Button type='Submit' style='height:34px;width:316px;border-radius:34px;border-color:blue;background-color:violet;'>Issue a Book</Button>");
out.print("</form>");
 out.print("</Div>");
 
%>
</body>
</html>