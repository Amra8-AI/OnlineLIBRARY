package First;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.CallableStatement;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Types;
import java.time.LocalDate;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import Second.Serv;

/**
 * Servlet implementation class ReturnBook
 */
@WebServlet("/ReturnBook")
public class ReturnBook extends HttpServlet {
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		java.util.Date date=new java.util.Date();
		java.sql.Date D=new java.sql.Date(date.getTime());
		LocalDate today=LocalDate.now();
		 response.setContentType("text/html");
		 PrintWriter P=response.getWriter();
		 String user=request.getParameter("user");
		 int BookId=Integer.parseInt(request.getParameter("Id"));
		 int BorrowNo=Integer.parseInt(request.getParameter("Borr"));
		int Imark=0,A=0,Borrow=0;
		 try{Connection C=Serv.get();
		 
		 PreparedStatement V=C.prepareStatement("Select * from Book_master");
		  ResultSet u=V.executeQuery();
		 
		  
		  
		  
		 if(user.equals("Student"))
		 {
			 PreparedStatement Stud=C.prepareStatement("Select * from Student_master");
			  ResultSet U=Stud.executeQuery();
				  while(u.next())
				  {  while(U.next())
				  {
					  if(BookId==u.getInt(1) && U.getInt(1)==BorrowNo)
					  {
						  if(u.getString(4).equals("N"))
						  {
							  A=1;
							  
							  
						  }
					  }
				  }
				  }
				 
			 
			  if(A==1)
			  {
			  
				  PreparedStatement N=C.prepareStatement("Update Student_master set Book_Issued_Status=? where Student_Borrower_Card_No=? ");
				  N.setString(1, "No");
				  
				  N.setInt(2, BorrowNo);
				  	N.executeUpdate();	
				  
				  
				  
				 
				  CallableStatement F=C.prepareCall("{call insertReturn(?,?)}");
				  F.setInt(1,BorrowNo);
				  F.setInt(2, BookId);

				  F.execute();
				  
				  PreparedStatement Bk=C.prepareStatement("Update Book_Master Set Available_Status=? Where Book_Id=?");
					
				  Bk.setString(1, "Y");
				  Bk.setInt(2, BookId);
				  Bk.executeUpdate();
				 
				   
				  RequestDispatcher R=request.getRequestDispatcher("ReturnSuccess.jsp");
					 R.forward(request, response);
				  
				  
		 		}
				
			  
			  else
			  {
				  request.setAttribute("M","Please Choose Valid Category");
				  RequestDispatcher R=request.getRequestDispatcher("ReturnBook.jsp");
				  R.include(request, response);
				  
			  }}
		 
		 else if(user.equals("Teacher"))
		 {PreparedStatement M=C.prepareStatement("Select * from teacher_master");
		  ResultSet v=M.executeQuery();
		  
	
			  
			   
				  
				  
				  while(u.next())
				  {
					  while(v.next())
					  {
					  if(BookId==u.getInt(1) && v.getInt(1)==BorrowNo)
					  {
						  if(u.getString(4).equals("N"))
						  {
							  A=1;P.print(A);
						  }
					  }
				  }}
				  
				
			  
			  if(A==1)
			  {
			  P.print(A);
				  PreparedStatement N=C.prepareStatement("Update teacher_master set Book_Issue_Status=? where teacher_Borrower_Card_Number=? ");
				  N.setString(1, "No");
				  N.setInt(2, BorrowNo);
				  N.executeUpdate();
				  CallableStatement I=C.prepareCall("{call insertReturnteacher(?,?)}");
				  I.setInt(1,BorrowNo);
				  I.setInt(2, BookId);
				I.execute();
				PreparedStatement Bi=C.prepareStatement("Update Book_Master Set Available_Status=? Where Book_Id=?");
				
				  Bi.setString(1, "Y");
				  Bi.setInt(2, BookId);
				  Bi.executeUpdate();
				 
			
				
				  
				 RequestDispatcher R=request.getRequestDispatcher("/ReturnSuccess.jsp");
				  R.forward(request, response);
				  
				  
				
			  }
			  else
			  {
				  request.setAttribute("M","Please Choose Valid Category");
				  RequestDispatcher R=request.getRequestDispatcher("ReturnBook.jsp");
				  R.include(request, response);
				    
				  
			  }
	    }
		  
		
		 }catch(Exception U) {}
		 
		 
	}

}
