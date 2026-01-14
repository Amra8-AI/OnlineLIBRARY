package First;
import Second.Serv;

import java.io.IOException;
import java.io.PrintWriter;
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

@WebServlet("/NewRegister2")
public class NewRegister2 extends HttpServlet
{     
		protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException,IOException
		{
			
		PrintWriter u=response.getWriter();
	    response.setContentType("text/html");  
		String name=request.getParameter("Name");
		String email=request.getParameter("email");
		String U=request.getParameter("Number");
		        String Password=request.getParameter("Password");
		        String Addre=request.getParameter("A");
		    
		        if(name.trim().isEmpty() && email.trim().isEmpty()&& U.trim().isEmpty() &&Password.trim().isEmpty()&& Addre.trim().isEmpty())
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
					{request.setAttribute("Error"," Required email field cannot kept empty");
					  RequestDispatcher R=request.getRequestDispatcher("form.jsp");
					  R.include(request, response);
					  	
						return;
					}
					else if(U==null ||U.trim().isEmpty())
					{request.setAttribute("M"," Required Mobile Number field cannot kept empty");
					  RequestDispatcher R=request.getRequestDispatcher("form.jsp");
					  R.include(request, response);
					  	
						return;
					}
					else if(Password==null ||Password.trim().isEmpty())
					{request.setAttribute("Password","Required Password field cannot kept empty");
					  RequestDispatcher R=request.getRequestDispatcher("form.jsp");
					  R.include(request, response);
					  	
						return;
					}long N=Long.parseLong(request.getParameter("Number"));
					 

		        
       try
         {
          
			 Connection C=Serv.get();
        	 CallableStatement Y=C.prepareCall("{call insertValuteacher(?,?,?,?,?,?)}"); 
			
                   
			       Y.setString(1, name);
			     
					Y.setString(2, email);
					Y.setLong(3, N);
					
					Y.setString(4, Addre);
				
					Y.setString(5, Password);
					
					Y.setString(6, "No");
				
					u.print("<html");
					u.print("<BODY>");
					u.print("<Script>");
					u.print("alert('You have Successfully Registered with library')");
					u.print("</Script>");
					u.print("<BODY>");
					u.print("</Html>");
					RequestDispatcher M=request.getRequestDispatcher("index.jsp");
					M.include(request, response);
					Y.execute();	

				
				
				   
			

			        	}
       
           catch(Exception D) {}
u.close();}
	
}

		
		
		

	

