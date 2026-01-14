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
String user=request.getParameter("user");
if(IdCard==null ||IdCard.trim().isEmpty())
	{request.setAttribute("Error","Required Book Id field cannot kept empty");
	  RequestDispatcher R=request.getRequestDispatcher("Renew.jsp");
	  R.include(request, response);
	  	
		return;
	}
 int BookId=Integer.parseInt(request.getParameter("Id"));
 
 Connection C=Serv.get();
 PreparedStatement I=C.prepareStatement("Select * from Student_Master");
 ResultSet F=I.executeQuery();
 PreparedStatement D=C.prepareStatement("Select * from teacher_Master");
 ResultSet V=D.executeQuery();
 PreparedStatement P=C.prepareStatement("Select * from Student_Book_tran");
 ResultSet MU=P.executeQuery();
 
 PreparedStatement Book=C.prepareStatement("Select * from Book_Master");
 ResultSet O=Book.executeQuery();
 out.print(BookId);
 out.print("<CENter><h1 style='color:hotpink;Background-Color:White;'>User Book Renew</h1></CENter>");
out.print("<Div Class='U'>");
out.print("<form action='Renew' method='get'>");
int Status=0,Student=0;
String Stud="";
while(MU.next())
{  String DatS=MU.getString(4);
	if(DatS!=null)
	{
		Stud=MU.getString(4);
		
	}
}
PreparedStatement BStu=C.prepareStatement("Select * from Student_Book_tran");
ResultSet M=BStu.executeQuery();

 while(M.next()){
	 
	 if(M.getInt(6)==BookId)
   
	 {
		 
		 
		 while(F.next())
		 {
			 String Str1=F.getString(4);
			 String Str4=F.getString(9);
			 if("Yes".equals(Str1))
			 {
				
					 
				   while(O.next())
				   { if(O.getString(4).equals("N") && O.getInt(1)==BookId)
				     {
	 		
			 
			            Status=1;
			 			out.println("<P>Book Id</P>");
	 		     		out.print("<input type='text' Class='Font' value="+BookId+" name='Id'></input>");
				 		out.println("<P>Name Of Student</P>");
		 		  		out.print("<input type='text' Class='Font' value="+F.getString(2)+"></input>");
		 		  		out.println("<P>Borrower Card</P>");
		 		  		out.print("<input type='text' class='Font' name='Borr' value="+F.getString(1)+"></input>");
		 		  		out.println("<P>Class Of Student</P>");
		 		  		out.print("<input type='text' class='Font' value="+F.getString(3)+"></input>");
		 		  		out.println("<P>Issued Date of Book");
		 		  		out.print("<input type='text' class='Font' value="+Stud+"></input>");
				 		  
		 		  		if(user.equals("Student")){Student=1;}
				 		
				 		break;
				     }}
			 		
			 
			 }
			
			
			 
			 
		 }
		 while(V.next())
		 { String Str1=V.getString(7);
		 String Str4=V.getString(8);
		 if(("Yes".equals(Str1)) || ("Yes".equals(Str4)))
	 {while(O.next())
	   { if(O.getString(4).equals("N") && O.getInt(1)==BookId)
	     {

			  		Status=1;
					out.println("<P>Book Id</P>");
 		     		out.print("<input type='text' class='Font' value="+BookId+" name='Id'></input>");
				 	out.println("<P>Name Of Teacher</P>");
				  	out.print("<input type='text' class='Font' value="+V.getString(2)+"></input>");
				  	out.println("<P>Borrower Card </P>");
				  	out.print("<input class='Font' name ='Borr' value="+V.getString(1)+"></input>");
				  	out.println("<P>Issued Date of Book");
	 		  		out.print("<input type='text' class='Font' value="+Stud+"></input>");
			 		  
				  	if(user.equals("Teacher")){Student=1;}
				 
				 break;
			 }}
	 }
			 
		 }
	
		 
		 
	 }
 }	 
 
	 
 if(Status!=1)
 {request.setAttribute("Valid","Entered Book Id Does not Issued By Anyone");
 RequestDispatcher R=request.getRequestDispatcher("Renew.jsp");
 R.include(request, response);
 	
	return;
	 
}
 if(Student!=1)
 {request.setAttribute("Student","Please Choose Valid Category If you are not able to Return");
 RequestDispatcher R=request.getRequestDispatcher("Renew.jsp");
 R.include(request, response);
 	
	return;
	 
}
 out.print("<BR>");
 out.print("<P>type Of User</P>");
 out.print("<input type='text' name='user' Class='Font' Value="+user+" ></input>");
 out.print("<BR><BR>");
 out.print("<Button type='Submit' style='height:34px;width:316px;border-radius:34px;border-color:blue;background-color:violet;'>Renew a Book</Button>");
out.print("</form>");
 out.print("</Div>");
 
%>
</body>
</html>