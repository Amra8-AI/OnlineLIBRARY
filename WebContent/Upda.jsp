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
String I=request.getParameter("Id");
String user=request.getParameter("user");
if(I==null ||I.trim().isEmpty())
	{request.setAttribute("Error","Required Book Id field cannot kept empty");
	  RequestDispatcher R=request.getRequestDispatcher("UpdateStudent.jsp");
	  R.include(request, response);
	  	
		return;
	}
 int Id=Integer.parseInt(request.getParameter("Id"));
 
 Connection C=Serv.get();
 PreparedStatement U=C.prepareStatement("Select * from Student_Master");
 ResultSet UV=U.executeQuery();
 PreparedStatement D=C.prepareStatement("Select * from teacher_Master");
 ResultSet tv=D.executeQuery();
 
 
 
out.print("<Div Class='U'>");
out.print("<form action='Update.jsp' method='get'>");
int Status=0,Student=0;


if(user.equals("Student"))
{
	
	out.print("<CENter><h1 style='color:hotpink;'>Student Information</h1></CENter>");
	int Q=0;
	 while(UV.next())
	 {
		  if(UV.getInt(1)==Id)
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
		  
		  
	 }PreparedStatement H=C.prepareStatement("Select * from Student_Master where Student_Borrower_Card_No=?");
	 H.setInt(1,Id);
	 ResultSet F=H.executeQuery();
		 
		 while(F.next())
		 {
			 
	 		
			 out.println("<P>type of User</P>");
	     		out.print("<input type='text' Class='Font' value="+user+" name='user'></input>");
			         
			 			out.println("<P>Borrower Card Number</P>");
	 		     		out.print("<input type='text' Class='Font' value="+Id+" name='Id'></input>");
				 		out.println("<P>Name Of Student</P>");
		 		  		out.print("<input type='text' class='Font' name='name' value="+F.getString(2)+"></input>");
		 		  		out.println("<P>Class Of Student</P>");
		 		  		out.print("<input type='text' class='Font' value="+F.getString(3)+" name='C'></input>");
		 		  		out.println("<P>Email Of Student</P>");
		 		  		out.print("<input type='text' class='Font' value="+F.getString(5)+" name='E'></input>");
		 		  		out.println("<P>Address Of Student</P>");
		 		  		out.print("<input type='text' class='Font' value="+F.getString(7)+" name='A'></input>");
		 		  		out.println("<P>Mobile Number Of Student</P>");
		 		  		out.print("<input type='text' class='Font' value="+F.getString(8)+" name='M'></input>");
		 		  		
		 		
				 		
			
			 
			 
			
		 }
}
			 
else if(user.equals("Teacher"))
{out.print("<CENter><h1 style='color:hotpink;'>teacher Information</h1></CENter>");

	int Q=0;
while(tv.next())
{
	  if(tv.getInt(1)==Id)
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
PreparedStatement tD=C.prepareStatement("Select * from teacher_Master where teacher_Borrower_Card_Number=?");
tD.setInt(1,Id);
ResultSet V=tD.executeQuery();

		 
		 while(V.next())
		 { 
					out.println("<P>Category of User</P>");
 		     		out.print("<input type='text' class='Font' value="+user+" name='user'></input>");
				 	out.println("<P>Name Of Teacher</P>");
				  	out.print("<input type='text' class='Font' value="+V.getString(2)+" name='name' ></input>");
				  	out.println("<P>Borrower Card </P>");
				  	out.print("<input class='Font' value="+Id+" name='Id'></input>");
				  	out.println("<P>Email Of Teacher</P>");
				  	out.print("<input type='text' class='Font' value="+V.getString(3)+" name='E'></input>");
				  	out.println("<P> Mobile Number of Teacher</P>");
				  	out.print("<input class='Font'  value="+V.getLong(4)+" name='M'></input>");
				  	out.println("<P>Address Of Teacher</P>");
				  	out.print("<input type='text' class='Font' value="+V.getString(5)+" name='A'></input>");
				  	out.println("<P>Password of Teacher</P>");
				  	out.print("<input class='Font' name ='C' value="+V.getString(6)+"></input>");
				  	
				  	
		 }
}
		 
		  
 
	 

 
 out.print("<BR><BR>");
 out.print("<Button type='Submit' style='height:34px;width:316px;border-radius:34px;border-color:blue;background-color:violet;'>Update</Button>");
out.print("</form>");
 out.print("</Div>");
 
%>
</body>
</html>