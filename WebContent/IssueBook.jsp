<!DOCTYPE html>
<html>
<head>
<style>
 .U
{
	border:4px solid lightblue;
	height:400px;
	width:400px;
	margin-left:370px;
	background-color:lightblue;
	border-color:orange;
	padding-left:67px;
	padding-top:78px;
	
}.M{Color:red;Font-Size:16px;}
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
<CENter><h1 style="color:hotpink;Background-Color:White;">User Book Issue</h1></CENter>
<form action="File.jsp" class="U">
Choose User Category<BR>
<select type="option" name="user" style="height:34px;width:316px;border-radius:34px;border-color:blue;">
<option class="F">Student</option>
<option class="F">Teacher</option></select><BR>
<label class="M">*</label>Enter Borrower Card Number:<BR>
<input type="number" name="B" class="F">
<div class="M">
<%
    
    String C=(String)request.getAttribute("E");
    if(C!=null)
    {
    out.print(C);
    }
    %></div>
  
  <div class="M">
<%
    
    String Valid=(String)request.getAttribute("Valid");
    if(Valid!=null)
    {
    out.print(Valid);
    }
    %></div>
  <label class="M">*</label>Enter Book Id<BR>
<Select type="Option" name="Id" style="height:34px;width:316px;border-radius:34px;border-color:blue;">
<option style="height:34px;width:316px;border-radius:34px;border-color:blue;">1</option>
<option style="height:34px;width:316px;border-radius:34px;border-color:blue;">2</option>
</Select>
<div class="M">
<%
    
    String Error=(String)request.getAttribute("Error");
    if(Error!=null)
    {
    out.print(Error);
    }
    %></div>
  
 

  <BR>
 
 <Button type='Submit' style="height:34px;width:316px;border-radius:34px;border-color:blue;background-color:violet;">Issue a Book</Button>
</form>
</body>
</html>