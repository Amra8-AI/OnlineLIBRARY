package First;
import Second.Serv;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.*;

import javax.servlet.DispatcherType;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 * Servlet implementation class fillform
 */

@WebServlet("/New")
public class New extends HttpServlet
{   
		protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException,IOException
		{
			response.setContentType("text/html");
			PrintWriter u=response.getWriter();
		
		       String name=request.getParameter("Name");
		       String email=request.getParameter("email");
		       String U=request.getParameter("Number");
			 
		       String ClassName=request.getParameter("C");
			 
		       String Password=request.getParameter("Password");
		       String Addre=request.getParameter("A");
		       if(name.trim().isEmpty() && email.trim().isEmpty()&& U.trim().isEmpty() && ClassName.trim().isEmpty()&&Password.trim().isEmpty()&& Addre.trim().isEmpty())
				{request.setAttribute("U","All fieldS cannot kept empty");
				  RequestDispatcher R=request.getRequestDispatcher("form.jsp");
				  R.include(request, response);
				  	
					return;
			
					
				}
			

				else if( name==null || name.trim().isEmpty())
					{request.setAttribute("E","Required Name field cannot kept empty");
					  RequestDispatcher R=request.getRequestDispatcher("form.jsp");
					  R.include(request, response);
					  	
						return;
					}
					
					else if(email==null ||email.trim().isEmpty())
					{request.setAttribute("Error","Required email field cannot kept empty");
					  RequestDispatcher R=request.getRequestDispatcher("form.jsp");
					  R.include(request, response);
					  	
						return;
					}
					else if(ClassName==null ||ClassName.trim().isEmpty())
					{request.setAttribute("Class","Required ClassName field cannot kept empty");
					  RequestDispatcher R=request.getRequestDispatcher("form.jsp");
					  R.include(request, response);
					  	
						return;
					}
					else if(U==null ||U.trim().isEmpty())
					{request.setAttribute("M","Required Mobile Number field cannot kept empty");
					  RequestDispatcher R=request.getRequestDispatcher("form.jsp");
					  R.include(request, response);
					  	
						return;
					}
					else if(Password==null ||Password.trim().isEmpty())
					{request.setAttribute("Password","Required Password field cannot kept empty");
					  RequestDispatcher R=request.getRequestDispatcher("form.jsp");
					  R.include(request, response);
					  	
						return;
					}
					else if(Addre==null ||Addre.trim().isEmpty())
					{request.setAttribute("Address","Address field cannot kept empty");
					  RequestDispatcher R=request.getRequestDispatcher("form.jsp");
					  R.include(request, response);
					  	
						return;
					}
					
					
					
					

		       long N=Long.parseLong(request.getParameter("Number"));
				 
	        	 try 
	        	 {
	                 	
	        			Connection C=Serv.get();
	        			CallableStatement Y=C.prepareCall("{call insertValu(?,?,?,?,?,?,?)}");
	        			Y.setString(1, name);
				     
						Y.setString(2, ClassName);
						
						
						Y.setString(3, "No");
						Y.setString(4, email);
						Y.setString(5, Password);
						Y.setString(6, Addre);
						Y.setLong(7, N);
						
						u.print("<html");
						u.print("<BODY>");
						u.print("<Script>");
						u.print("alert('You Successfully Registered with library')");
						u.print("</Script>");
						u.print("<BODY>");
						u.print("</Html>");
						
				
						RequestDispatcher M=request.getRequestDispatcher("index.jsp");
						M.include(request, response);
						Y.execute();
					
						
						
						u.close();

				   }
	       
	           catch(Exception D) {} 
	        	 u.close();
					
		}
}

		
		
		

	

