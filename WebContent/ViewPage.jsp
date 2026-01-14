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
	
}
.Valid{Color:red;Font-Size:16px;}

.Font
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
<CENter><h1 style="color:hotpink;Background-Color:White;">library User Detail Page </h1></CENter>
<form action="View.jsp" class="U">
Choose User Category<BR>
<select type="option" name="user" style="height:34px;width:316px;border-radius:34px;border-color:blue;">
<option class="F">Student</option>
<option class="F">Teacher</option></select><BR>
<div class="M">
<%
    
    String C=(String)request.getAttribute("Valid");
    if(C!=null)
    {
    out.print(C);
    }
    %></div>


Enter Borrower Id<BR>
<input type="number" name="N" class="Font"><BR>
<div class="Valid">
<%
    
    String Valid=(String)request.getAttribute("E");
    if(Valid!=null)
    {
    out.print(Valid);
    }
    %></div>
    <div class="Valid">
<%
    
    String E=(String)request.getAttribute("V");
    if(E!=null)
    {
    out.print(E);
    }
    %></div>
  
<BR>

<Button type='Submit' style="height:34px;width:316px;border-radius:34px;border-color:blue;background-color:violet;">View Detail</Button>
</form>
</body>
</html>