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
<CENter><h1 style="color:hotpink;Background-Color:White;">Book Detail Page </h1></CENter>
<form action="Book.jsp" class="U">
Enter Book Id<BR>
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

<Button style="height:34px;width:316px;border-radius:34px;border-color:blue;background-color:violet;">View Detail</Button>
</form>
</body>
</html>