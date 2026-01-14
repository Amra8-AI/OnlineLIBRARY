<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<style>
 .U
{
	border:4px solid Orange;
	width:2010px;	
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

<%
String E=(request.getParameter("N"));
String User=(request.getParameter("user"));
if(E.trim().isEmpty()){request.setAttribute("V","Required Field Can't Kept Empty");
RequestDispatcher R=request.getRequestDispatcher("ViewPage.jsp");
R.include(request, response);
	
	return;}
else if(User.trim().isEmpty()){request.setAttribute("Valid","Required Field Can't Kept Empty");
RequestDispatcher R=request.getRequestDispatcher("ViewPage.jsp");
R.include(request, response);
	
	return;}


Connection C=Serv.get();
PreparedStatement I=C.prepareStatement("Select * from Student_master");
ResultSet v=I.executeQuery();
int U=Integer.parseInt(request.getParameter("N"));

PreparedStatement BP=C.prepareStatement("Select * from Student_Book_tran");

ResultSet BM=BP.executeQuery();
int Avai=0;
while(BM.next())
{
	if(BM.getInt(2)==U)
	{
		Avai=1;
	}
	else if(BM.getInt(3)==U)
	{Avai=1;}
}

if(Avai!=1)
{
	request.setAttribute("E","Invalid Borrow_Id Please Enter Valid Id Or User Don't Issue Any Book");
	  RequestDispatcher R=request.getRequestDispatcher("ViewPage.jsp");
	  R.include(request, response);
	  	
		return;
}




PreparedStatement P=C.prepareStatement("Select * from Student_Book_tran");

ResultSet M=P.executeQuery();

out.print("<div class='U'>");

if(User.equals("Student"))
{
	int y=0,N=0;
	while(M.next())
	{
		if(M.getInt(2)==U)
		{
		if(M.getDate(4)!=null)
		{
			y=y+1;
		}
		else if(M.getDate(5)!=null)
		{
			N=N+1;
		}
		}
	}
out.print("<P style='color:hotpink;Padding-left:59px;Font-Size:41px;text-Align:Center;'>STUDENT INFORMATION</P><BR>");

out.print("<table Border='4' CellSpacing='0px' ");
while(v.next())
{
	  if(v.getInt(1)==U)
	  {   
		  out.println("<tr><td><P><B>Name Of Student</B></P></td>");out.println("<td><P><B>Borrower Card Number Of Student</B></P></td>");
		  out.println("<td><P><B>Class Of Student</B></P></td>");
		  out.println("<td><P><B>Email Of Student</B></P></td>");
		  out.println("<td><P><B>Book Issued Status Of Student</B></P></td>");
		  out.println("<td><P><B>Password Of Student</B></P></td>");
		  out.println("<td><P><B>Address Of Student</B></P></td>");
		  out.println("<td><P><B>Mobile Number Of Student</B></P></td>");
		  out.println("<td><P><B>Number of Book Issued By Student</B></P></td>");
		  out.println("<td><P><B>Number of Book Returned By Student</B></P></td>");
		  
		  out.print("<td><P><B>Book Detail Issued.</B><P></td></tr>");
		  
		  
		  out.print("<tr Style='text-Align:Center;'><td><B>"+v.getString(2)+"</B></td>");
		  
		  out.print("<td><B >"+v.getString(1)+"</B></td>");
		  
		  out.print("<td><B>"+v.getString(3)+"</B></td>");
		  
		  out.print("<td><B >"+v.getString(5)+"</B></td>");
		  
		  out.print("<td><B >"+v.getString(4)+"</B></td>");
		  
		  out.print("<td><B >"+v.getString(6)+"</B></td>");
		  
		  out.print("<td><B >"+v.getString(7)+"</B></td>");
		  
		  out.print("<td><B >"+v.getString(8)+"</B></td>");
		  
		  out.print("<td><B >"+y+"</B></td>");
		  
		  out.print("<td><B>"+N+"</B></td</tr>");
	  
	  } 
}PreparedStatement Book=C.prepareStatement("Select * from Student_Book_tran");
ResultSet F=Book.executeQuery();
PreparedStatement A=C.prepareStatement("Select * from Book_Master where Book_Id=?");

	  while(F.next())
	  { 
		 
	      if(F.getInt(2)==U)
	      {
	    	  A.setInt(1,F.getInt(6));
	    	  ResultSet IdBo=A.executeQuery();
	    	  while(IdBo.next())
	    	  {
	    		  out.println("<td><B>Id<laBel Style='margin-left:51px;'>:</laBle>"+IdBo.getInt(1)+"</B>");
	    		  out.println("<B>Name<laBel Style='margin-left:19px;'>:</laBle>"+IdBo.getString(2)+"</B>");
	    		  out.println("<B>Author<laBel Style='margin-left:10px;'>:</laBle>"+IdBo.getString(3)+"</B></td>");
		    	  
	    	  }
	      }
		  
	  }
}
else if(User.equals("Teacher"))
{
	PreparedStatement BQ=C.prepareStatement("Select * from  Student_Book_tran");
	ResultSet UI=BQ.executeQuery();
	int y=0,N=0;
	while(UI.next())
	{
		if(UI.getInt(3)==U)
		{
		if(UI.getDate(4)!=null)
		{
			y=y+1;
		}
		else if(UI.getDate(5)!=null)
		{
			N=N+1;
		}
		}
	}
		  
	out.print("<P style='color:hotpink;Padding-left:59px;Font-Size:41px;text-Align:Center;'>TEACHER INFORMATION</P><BR>");

PreparedStatement O=C.prepareStatement("Select * from teacher_master");
ResultSet Q=O.executeQuery();

out.print("<table Border='4' CellSpacing='0px' ");
while(Q.next())
{
	  if(Q.getInt(1)==U)
	  {
		  out.println("<tr><td><P><B>Name Of Teacher</B></P></td>");out.println("<td><P><B>Borrower Card Number Of Teacher</B></P></td>");
		  out.println("<td><P><B>Email Of Teacher</B></P></td>");
		  out.println("<td><P><B>Mobile Number Of Teacher</B></P></td>");
		  out.println("<td><P><B>Address Of Teacher</B></P></td>");
		  out.println("<td><P><B>Password Of Teacher</B></P></td>");
		  out.println("<td><P><B>Book Issue Status Of Teacher</B></P></td>");
		  out.println("<td><P><B>Book Return Status Of Teacher</B></P></td>");
		  out.println("<td><P><B>Number of Book Issued By Teacher</B></P></td>");
		  out.println("<td><P><B>Number of Book Returned By Teacher</B></P></td>");
		  
		  out.print("<td><P><B>Book Detail Issued.</B><P></td></tr>");
		  
		  
		  out.print("<tr Style='text-Align:Center;'><td><B>"+Q.getString(2)+"</B></td>");
		  
		  out.print("<td><B >"+Q.getInt(1)+"</B></td>");
		  
		  out.print("<td><B>"+Q.getString(3)+"</B></td>");
		  
		  out.print("<td><B >"+Q.getInt(4)+"</B></td>");
		  
		  out.print("<td><B >"+Q.getString(5)+"</B></td>");
		  
		  out.print("<td><B >"+Q.getString(6)+"</B></td>");
		  
		  out.print("<td><B >"+Q.getString(7)+"</B></td>");
		  
		  out.print("<td><B >"+Q.getString(8)+"</B></td>");
		  
		  out.print("<td><B >"+y+"</B></td>");
		  
		  out.print("<td><B>"+N+"</B></td</tr>");
	  
	  
		
	  }
}PreparedStatement Book=C.prepareStatement("Select * from Student_Book_tran");
ResultSet F=Book.executeQuery();
PreparedStatement A=C.prepareStatement("Select * from Book_Master where Book_Id=?");
	  
	  while(F.next())
	  { 
		 
	      if(F.getInt(2)==U)
	      {
	    	  A.setInt(1,F.getInt(6));
	    	  ResultSet IdBo=A.executeQuery();
	    	  while(IdBo.next())
	    	  {
	    		  out.println("<tr><td><B>Id<laBel Style='margin-left:51px;'>:</laBle>"+IdBo.getInt(1)+"</B>");
	    		  out.println("<B>Name<laBel Style='margin-left:19px;'>:</laBle>"+IdBo.getString(2)+"</B>");
	    		  out.println("<B>Author<laBel Style='margin-left:10px;'>:</laBle>"+IdBo.getString(3)+"</B></td></tr>");
	    	  }
	      }

	      
	  }}out.print("</table>");	  


	      PreparedStatement R=C.prepareStatement("Select * from Student_Book_tran");
			ResultSet U1=R.executeQuery();
			
		
			 int Y=0;
			 while(U1.next())
			 {
				 Y=Y+1;
			 }
			 out.print("<H1 Style='Color:hotpink'>TOTAL NUMBER OF TRANSACTION IN LIBRARY:"+Y+"</H1>");out.print("</table>");	  

			
		  
out.print("</div>");



%>

</body>
</html>