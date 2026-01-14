<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<style type="text/css">
.U
{
	border:4px solid Orange;
	Width:760px;	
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
     PreparedStatement V=C.prepareStatement("Select * from Book_Master");
     ResultSet M=V.executeQuery();
     out.print("<P style='color:hotpink;Padding-left:59px;Font-Size:41px;'>BOOK INFORMATION</P><BR>");

     
     out.print("<table Border='4' CellSpacing='0px'  ");
     out.println("<tr><td><P><B>ID Of Book</B></P></td>");
     out.println("<td><P><B>Name Of Book</B></P></td>");
	  out.println("<td><P><B>Author Name of Book</B></P></td>");
	  out.println("<td><P><B>Available Status Of Book</B></P></td>");
	  
	  int U=0;
     while(M.next())
     {U=U+1;
     		  
     		 out.print("<tr Style='text-Align:Center;'><td><B>"+M.getString(1)+"</B></td>");
   		  
   		  out.print("<td><B >"+M.getString(2)+"</B></td>");
   		  
   		  out.print("<td><B>"+M.getString(3)+"</B></td>");
   		  
   		  out.print("<td><B >"+M.getString(4)+"</B></td></tr>");
   		  
   		  
     }out.print("</table>");
     out.print("<P style='color:hotpink;Padding-left:59px;Font-Size:31px;'>TOTAL NUMBER OF BOOKS<lable Style='Padding-left:14px;'>:</label>"+ U+"</P><BR>");
out.print("<DIV>");%>
</body>
</html>