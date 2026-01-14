package First;
import Second.Serv;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

/**
 * Servlet implementation class Validate
 */
@WebServlet("/Validate")
public class Validate extends HttpServlet 

{
	static int U=0;
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		PrintWriter u=response.getWriter();
		String D=request.getParameter("Name");
		String P=request.getParameter("Password");
		HttpSession H=request.getSession();
		H.setAttribute("BorrowNumber",D);
		if(D.trim().isEmpty() && P.trim().isEmpty())
		{request.setAttribute("U","Both field cannot kept empty");
		  RequestDispatcher R=request.getRequestDispatcher("index.jsp");
		  R.include(request, response);
		  	
			return;
	
			
		}
	

		else if( P==null || P.trim().isEmpty())
			{request.setAttribute("E","Password field cannot kept empty");
			  RequestDispatcher R=request.getRequestDispatcher("index.jsp");
			  R.include(request, response);
			  	
				return;
			}
			
			else if(D==null ||D.trim().isEmpty())
			{request.setAttribute("Error","Borrower Card No field cannot kept empty");
			  RequestDispatcher R=request.getRequestDispatcher("index.jsp");
			  R.include(request, response);
			  	
				return;
			}
			
		
		int name=Integer.parseInt(request.getParameter("Name"));
		String Password=request.getParameter("Password");
        
	          
				
	         
	        
		
	         
	         try
	         {
	            
				
	            Connection Con=Serv.get();
				
			      PreparedStatement Y=Con.prepareStatement("Select * from Student_master");
			      ResultSet y=Y.executeQuery();
			      PreparedStatement N=Con.prepareStatement("Select * from teacher_master");
			      ResultSet v=N.executeQuery();
			      
			      
			      while(y.next())
			      {
			     if(y.getInt(1)==name && y.getString(6).equals(Password))
			    	  {
			    	 	 U=1;
			    	 	
			    	  }
			      }
			      while(v.next())
			      {
			     if(v.getInt(1)==1 && v.getString(6).equals("U"))
			    	  {
			    	                   
			    	                    U=1;
			    	                    
			    	  }
			      }
			      
			      
			      if(U==1)
			      {
			    	  RequestDispatcher V=request.getRequestDispatcher("Menu.jsp");
						V.forward(request, response);
					}else 
					{
						
						request.setAttribute("Invalid","Invalid Borrower Card No or Password");
						  RequestDispatcher R=request.getRequestDispatcher("index.jsp");
						  R.include(request, response);
						 	}
					
			      
			       
				
	            
											

						Con.close();

				        	}
	       
	           catch( Exception F) {
	        	
					
	         }
	       

		
		
		}


	
		}


