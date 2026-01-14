<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<style type="text/css">
.U
{
	border:4px solid Orange;
	Width:1440px;	
	margin-left:140px;
	background-color:lightblue;
	border-color:orange;
	padding-left:67px;
	padding-top:78px;
	
}
.F
{
    border-radius:34px;text-align:Center;
    border-color:blue;Background-color:Blue;
    height:29px;Border:4px solid Blue;
    width:310px;
    
    color:White;font-size:23px;
}

.R
{
    border-radius:34px;
    border-color:blue;Background-color:Blue;
    height:29px;Border:4px solid Blue;
    width:310px;
    
    color:White;font-size:23px;
}

td{vertical-Align:top;}
body
{


}P{color:Brown;font-size:23px;}

</style>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Insert title here</title>
</head>
<body>
<%@page import="java.sql.*"%>
<%@page import="Second.Serv" %>
<%out.print("<Div Class='U'>");
     Connection C=Serv.get();
     PreparedStatement V=C.prepareStatement("Select * from Student_Master");
     ResultSet M=V.executeQuery();
     out.print("<P style='color:hotpink;Padding-left:59px;Font-Size:41px;text-Align:Center;'>STUDENT INFORMATION</P><BR>");

     
     out.print("<table Border='4' CellSpacing='0px' ");
     out.println("<tr><td><P><B>Name Of Student</B></P></td>");out.println("<td><P><B>Borrower Card Number Of Student</B></P></td>");
	  out.println("<td><P><B>Class Of Student</B></P></td>");
	  out.println("<td><P><B>Email Of Student</B></P></td>");
	  out.println("<td><P><B>Book Issued Status Of Student</B></P></td>");
	  out.println("<td><P><B>Password Of Student</B></P></td>");
	  out.println("<td><P><B>Address Of Student</B></P></td>");
	  out.println("<td><P><B>Mobile Number Of Student</B></P></td></tr>");
	  int U=0;
     while(M.next())
     {U=U+1;
     		  
     		 out.print("<tr Style='text-Align:Center;'><td><B>"+M.getString(2)+"</B></td>");
   		  
   		  out.print("<td><B >"+M.getString(1)+"</B></td>");
   		  
   		  out.print("<td><B>"+M.getString(3)+"</B></td>");
   		  
   		  out.print("<td><B >"+M.getString(5)+"</B></td>");
   		  
   		  out.print("<td><B >"+M.getString(4)+"</B></td>");
   		  
   		  out.print("<td><B >"+M.getString(6)+"</B></td>");
   		  
   		  out.print("<td><B >"+M.getString(7)+"</B></td>");
   		  
   		  out.print("<td><B >"+M.getString(8)+"</B></td></tr>");
     }out.print("</table>");
     out.print("<P style='color:hotpink;Padding-left:59px;Font-Size:31px;text-Align:Center;'>TOTAL NUMBER OF STUDENTS<lable Style='Padding-left:14px;'>:</label>"+ U+"</P><BR>");
     PreparedStatement I=C.prepareStatement("Select * from Student_Master");
     ResultSet F=I.executeQuery();
     out.print("<P style='color:hotpink;Padding-left:59px;Font-Size:41px;text-Align:Center;'>TEACHER INFORMATION</P><BR>");
     out.print("<table Border='4' CellSpacing='0px' ");
     out.println("<tr><td><P><B>Name Of Teacher</B></P></td>");out.println("<td><P><B>Borrower Card Number Of Teacher</B></P></td>");
	 
	  out.println("<td><P><B>Email Of Teacher</B></P></td>");
	  out.println("<td><P><B>Book Issued Status Of Teacher</B></P></td>");
	  out.println("<td><P><B>Password Of Teacher</B></P></td>");
	  out.println("<td><P><B>Address Of Teacher</B></P></td>");
	  out.println("<td><P><B>Mobile Number Of Teacher</B></P></td></tr>");
     U=0;
     while(F.next())
     {U=U+1;
     		  
     		 out.print("<tr Style='text-Align:Center;'><td><B>"+F.getString(2)+"</B></td>");
   		  
   		  out.print("<td><B >"+F.getString(1)+"</B></td>");
   		  
   		  out.print("<td><B>"+F.getString(3)+"</B></td>");
   		  
   		  out.print("<td><B >"+F.getString(7)+"</B></td>");
   		  
   		  out.print("<td><B >"+F.getString(6)+"</B></td>");
   		  
   		  out.print("<td><B >"+F.getString(5)+"</B></td>");
   		  
   		  out.print("<td><B >"+F.getString(4)+"</B></td></tr>");
   		  
   		  
     }out.print("</table>");out.print("<P style='color:hotpink;Padding-left:59px;Font-Size:31px;text-Align:Center;'>TOTAL NUMBER OF TEACHERS<lable Style='Padding-left:14px;'>:</label>"+ U+"</P><BR>");
     
out.print("</Div>");
%>
</body>
</html>