<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<style>
 .U
{
	border:4px solid Orange;

	width:400px;
	margin-left:370px;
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

P{color:violet;font-size:23px;}

</style>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Insert title here</title>
</head>
<body>
<%@page import="java.sql.*"%>
<%@page import="Second.Serv" %>
<%

String E=(request.getParameter("N"));
if(E.trim().isEmpty()){request.setAttribute("V","Required Field Can't Kept Empty");
RequestDispatcher R=request.getRequestDispatcher("BookView.jsp");
R.include(request, response);
	
	return;}

Connection C=Serv.get();
PreparedStatement I=C.prepareStatement("Select * from Book_master");
ResultSet v=I.executeQuery();
int Avai=0;
int U=Integer.parseInt(request.getParameter("N"));

while(v.next())
{
	if(v.getInt(1)==U)
	{
		Avai=1;
	}
}



if(Avai!=1)
{
	request.setAttribute("E","Invalid Borrow_Id Please Enter Valid Id ");
	  RequestDispatcher R=request.getRequestDispatcher("ViewPage.jsp");
	  R.include(request, response);
	  	
		return;
}
PreparedStatement M=C.prepareStatement("Select * from Book_master");
ResultSet V=M.executeQuery();
out.print("<div class='U'>");
out.print("<P style='color:hotpink;Font-Size:29px;Padding-left:31px;'>Book Information</P><BR>");
while(V.next())
{
	  if(V.getInt(1)==U)
	  {
		  out.println("<P>Name Of Book</P>");
		  out.print("<H1 class='F'>"+V.getString(2)+"</H1>");
		  out.println("<P>Id of Book</P>");
		  out.print("<H1 class='F'>"+V.getString(1)+"</H1>");
		  out.println("<P>Author of Book</P>");
		  out.print("<H1 class='F'>"+V.getString(3)+"</H1>");
		  out.println("<P>Available Status of Book</P>");
		  out.print("<H1 class='F'>"+V.getString(4)+"</H1>");
		  }  
		  
}

out.print("</Div>");
%>

</body>
</html>