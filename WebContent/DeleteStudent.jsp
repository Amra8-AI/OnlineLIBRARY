<!DOCTYPE html>
<html>
<head>
<style>
 .U
{
	border:4px solid lightblue;
	height:370px;
	width:400px;
	margin-left:370px;
	background-color:lightblue;
	border-color:orange;
	padding-left:67px;
	padding-top:78px;
	
}.M{Color:red;Font-Size:17px;}
.F
{
    border-radius:34px;
    border-color:blue;
    height:29px;
    width:310px;
}

</style>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
</head>
<body>
<CENter><h1 style="color:hotpink;Background-Color:White;">User Deletion Page</h1></CENter>
<form action="Delete.jsp" class="U">
Choose User Category<BR>
<select type="option" name="user" style="height:34px;width:316px;border-radius:34px;border-color:blue;">
<option class="F">Student</option>
<option class="F">Teacher</option></select>
<div Class="M">
<%
    
    String Student=(String)request.getAttribute("Valid");
    if(Student!=null)
    {
    out.print(Student);
    }
    %></div>
    
<label class="M">*</label>Enter Borrower Id <BR>
<input type="number" name="Id" class="F">

<div class="M">
<%
    
    String Error=(String)request.getAttribute("Error");
    if(Error!=null)
    {
    out.print(Error);
    }
    %></div>
    <div class="M">

  <BR> 
  
<Button style="height:34px;width:316px;border-radius:34px;border-color:blue;background-color:violet;">Delete</Button>
</form>
</body>
</html>