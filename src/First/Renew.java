package First;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.CallableStatement;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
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
@WebServlet("/Renew")
public class Renew extends HttpServlet {
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		java.util.Date date=new java.util.Date();
		java.sql.Date D=new java.sql.Date(date.getTime());
		LocalDate today=LocalDate.now();
		 response.setContentType("text/html");
		 PrintWriter P=response.getWriter();
		 String user=request.getParameter("user");
		int BorrowNo=Integer.parseInt(request.getParameter("Borr"));
		 int BookId=Integer.parseInt(request.getParameter("Id"));
		 int Imark=0,A=0,Borrow=0;
		 try{Connection C=Serv.get();
		 P.print(BookId);
		 PreparedStatement V=C.prepareStatement("Select * from Book_master");
		  ResultSet u=V.executeQuery();
		  
		 if(user.equals("Student"))
		 {
			   
				  
			 
				  
			  
				  PreparedStatement N=C.prepareStatement("Update Student_master set Renew_Status=? where Student_Borrower_Card_No=? ");
				  N.setString(1, "Yes");
				  
				  N.setInt(2, BorrowNo);
				  	N.executeUpdate();
				  	PreparedStatement Book=C.prepareStatement("Update Student_master set Book_Issued_Status=? where Student_Borrower_Card_No=? ");
					  Book.setString(1, "No");
					  
					  Book.setInt(2, BorrowNo);
					  	Book.executeUpdate();	
					  	 CallableStatement F=C.prepareCall("{call RenewStudent(?,?)}");
						  F.setInt(1,BorrowNo);
						  F.setInt(2, BookId);

						  F.execute();
				   RequestDispatcher R=request.getRequestDispatcher("/RenewSuccess.jsp");
					 R.forward(request, response);
					
					  
					 
				  
				
			 
	    }
		 else if(user.equals("Teacher"))
		 {
				  
				  
			  
			 
			  
				  PreparedStatement N=C.prepareStatement("Update teacher_master set Renew_Status=? where teacher_Borrower_Card_Number=? ");
				  N.setString(1, "Yes");
				  N.setInt(2, BorrowNo);
				  N.executeUpdate();
				  PreparedStatement Book=C.prepareStatement("Update teacher_master set Book_Issue_Status=? where teacher_Borrower_Card_Number=? ");
				  Book.setString(1, "No");
				  
				  Book.setInt(2, BorrowNo);
				  	Book.executeUpdate();	
				  CallableStatement F=C.prepareCall("{call Renewteacher(?,?)}");
				  F.setInt(1,BorrowNo);
				  F.setInt(2, BookId);

				  F.execute();
				 RequestDispatcher R=request.getRequestDispatcher("/RenewSuccess.jsp");
				  R.forward(request, response);
				  
				  
				
			  
		  }
		
		 }catch(Exception U) {}
		 
		 
	}

}
