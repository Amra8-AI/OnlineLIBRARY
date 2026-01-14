package First;
import Second.Serv;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.Cookie;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import Second.Serv;

/**
 * Servlet implementation class ViewStudentlist
 */
@WebServlet("/ViewStudentlist")
public class ViewStudentlist extends HttpServlet {
		protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		response.setContentType("text/html");
		PrintWriter P=response.getWriter();
		
		P.print("<Html>");
		P.print("<BODY style='background-image:url(\"library.jpg\");'>");
		P.println("<form style='border:4px solid lightblue;width:400px;margin-left:370px;background-color:lightBlue;border-color:orange;padding-left:67px;padding-top:78px'>");
		try
		{
		
			Connection C=Serv.get();
			PreparedStatement U=C.prepareStatement("Select * from Student_Master");
			ResultSet R=U.executeQuery();
			P.println("<H1 style='color:hotpink;'>Student list who are library user</H1>");
			P.println("<H1 style='color:Blue;font-size:17px;'>BorrowNo &nbsp;&nbsp;&nbsp;&nbsp;Name</H1><Br>");
			
			int Y=0;
			while(R.next())
			{ Y=Y+1;  
				P.println("<H4 style='color:white;font-size:17px;'>"+R.getInt(1)+"  &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp;       "+R.getString(2)+"</H1>");
			
			
			}P.print("<H5 style='color:hotpink;Font-Size:29px;'>TOTAL STUDENTS WHO  USER OF LIBRARY:"+Y+"</H5>");
			P.println("<H1 style='color:hotpink;'>teacher list who are library user</H1>");
			
		
				PreparedStatement I=C.prepareStatement("Select * from teacher_Master");
				ResultSet N=I.executeQuery();
				P.println("<H1 style='color:Blue;font-size:17px;'>BorrowNo &nbsp;&nbsp;&nbsp;Name</H1><Br>");Y=0;
				while(N.next())
				{
					Y=Y+1;
					P.println("<H4 style='color:white;font-size:17px;'>"+N.getInt(1)+"   &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp;     "+N.getString(2)+"</H1>");
				}P.print("<H5 style='color:hotpink;Font-Size:29px;'>TOTAL TEACHER WHO  USER OF LIBRARY:"+Y+"</H5>");
				
				
			
			
		}catch(Exception E) {}
		
		P.println("</BODY>");
		P.println("</Html>");
		
		}
	
}
