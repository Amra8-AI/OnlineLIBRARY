package First;
import Second.Serv;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.CallableStatement;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.time.LocalDate;
/**
 * Servlet implementation class IssueBook
 */
@WebServlet("/IssueBook")
public class IssueBook extends HttpServlet {
	

		protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
			java.util.Date date=new java.util.Date();
			java.sql.Date D=new java.sql.Date(date.getTime());
			LocalDate today=LocalDate.now();
			 response.setContentType("text/html");
			 PrintWriter P=response.getWriter();
			 String user=request.getParameter("user");
			 String Borr=request.getParameter("B");
			 String IdCard=request.getParameter("Id");
			 
			 if( Borr==null || Borr.trim().isEmpty())
				{request.setAttribute("E","Required Borrow Card Number field cannot kept empty");
				  RequestDispatcher R=request.getRequestDispatcher("IssueBook.jsp");
				  R.include(request, response);
				  	
					return;
				}
				
				else if(IdCard==null ||IdCard.trim().isEmpty())
				{request.setAttribute("Error","Required Book Id field cannot kept empty");
				  RequestDispatcher R=request.getRequestDispatcher("IssueBook.jsp");
				  R.include(request, response);
				  	
					return;
				}
			 
			 int BorrowNo=Integer.parseInt(request.getParameter("B"));
			 int BookId=Integer.parseInt(request.getParameter("Id"));
			 
			
			 
			 int Imark=0,A=0,Borrow=0;
			 try{Connection C=Serv.get();
			 
			 PreparedStatement V=C.prepareStatement("Select * from Book_master where Book_Id=?");
			 V.setInt(1, BookId);
			  ResultSet u=V.executeQuery();
			  while(u.next()) {if(u.getString(4).equals("Y")) {Imark=1;}}
			  
			  if(Imark==0)
			  { 
				  request.setAttribute("Error","Entered Book is not Available");
				  RequestDispatcher R=request.getRequestDispatcher("IssueBook.jsp");
				  R.include(request, response);
				  	
					return;
				  
				  
			  }
			
			 if(user.equals("Student"))
			 {
				   
					  
				 PreparedStatement I=C.prepareStatement("Select * from Student_master");
				  ResultSet v=I.executeQuery();
				  while(v.next())
				  {
					  if(v.getInt(1)==BorrowNo)
					  {
						  Borrow=1;
					  }
				  }
				  if(Borrow==0)
				  { 
					  request.setAttribute("Valid","Enter Valid Borrower Card Number Or You Choose Incorrect Category");
					  RequestDispatcher R=request.getRequestDispatcher("IssueBook.jsp");
					  R.include(request, response);
					  	
						return;
					  
					  
				  }
				 
				  PreparedStatement B=C.prepareStatement("Update Book_Master Set Available_Status=? Where Book_Id=?");
					  
				  
					  PreparedStatement N=C.prepareStatement("Update Student_master set Book_Issued_Status=? where Student_Borrower_Card_No=? ");
					  N.setString(1, "Yes");
					  
					  N.setInt(2, BorrowNo);
					  	N.executeUpdate();				 
					  
					  
					 
					  CallableStatement F=C.prepareCall("{call insertBorrow(?,?)}");
					  F.setInt(1,BorrowNo);
					  F.setInt(2,BookId);

					  F.execute();
					 
					  PreparedStatement Bk=C.prepareStatement("Update Book_Master Set Available_Status=? Where Book_Id=?");
						
					  Bk.setString(1, "N");
					  Bk.setInt(2, BookId);
					  Bk.executeUpdate();
					  
					  
						
					  RequestDispatcher R=request.getRequestDispatcher("IssueSuccess.jsp");
						 R.forward(request, response);
						 
					  
					
				 
			 }
			 else if(user.equals("Teacher"))
			 {
			PreparedStatement M=C.prepareStatement("Select * from teacher_master");
			  ResultSet v=M.executeQuery();
			  while(v.next())
			  {
				  if(v.getInt(1)==BorrowNo)
				  {
					  Borrow=1;
				  }
			  }if(Borrow==0)
			  { 
				  request.setAttribute("Valid","Enter Valid Borrower Card Number");
				  RequestDispatcher R=request.getRequestDispatcher("IssueBook.jsp");
				  R.include(request, response);
				  	
					return;
				  
				  
			  }
			  PreparedStatement UV=C.prepareStatement("Select * from Book_master where Book_Id=?");
				 UV.setInt(1, BookId);
				  ResultSet U=UV.executeQuery();
			
				   
					  
					  
					  while(U.next())
					  {
						  
							  if(U.getString(4).equals("Y"))
							  {
								  A=1;
							  }
						  
					  }
					  
					
				  P.print(A);
				  if(A==0)
				  {
					  request.setAttribute("M","Recommended Book is not Available");
					  RequestDispatcher R=request.getRequestDispatcher("IssueBook.jsp");
					  R.include(request, response);
					  	
						return;
					  
					  
				  }
				  
					  PreparedStatement N=C.prepareStatement("Update teacher_master set Book_Issue_Status=? where teacher_Borrower_Card_Number=? ");
					  N.setString(1, "Yes");
					  N.setInt(2, BorrowNo);
					  N.executeUpdate();
					  CallableStatement I=C.prepareCall("{call insertBorrowteacher(?,?)}");
					  I.setInt(1,BorrowNo);
					  I.setInt(2, BookId);
					I.execute();
					PreparedStatement Bi=C.prepareStatement("Update Book_Master Set Available_Status=? Where Book_Id=?");
					
					  Bi.setString(1, "N");
					  Bi.setInt(2, BookId);
					  Bi.executeUpdate();
					  
					 RequestDispatcher R=request.getRequestDispatcher("IssueSuccess.jsp");
					  R.forward(request, response);
					  
					  
					
				  
				 
		    }
			
			 }catch(Exception U) {}
			 
			 
		
				 
			 }
			 
		}

	

