<!DOCTYPE html>
<html>
<head>
<style>
@media(max-width:600px)
{
    .U
{
	border:4px solid lightblue;
	height:370px;
	width:400px;
	margin-left:0px;
	background-color:lightblue;
	border-color:orange;
	padding-left:67px;
	padding-top:78px;
	margin-top:0px;
	}
.f
{
     border-radius:34px;
    border-color:blue;
    height:29px;
    width:310px;
}
.V
{
   
   margin-left:430px;
}
body
{
	background-image:url("library.jpg");
}

}
@media(min-width:600px)
{
    .U
{
	border:4px solid lightblue;
	height:370px;
	width:470px;
	margin-left:310px;
	background-color:lightblue;
	border-color:orange;
	padding-left:134px;
	padding-top:78px;
	margin-top:0px;
	
}
.F
{
    border-radius:34px;
    border-color:blue;
    height:29px;
    width:310px;
}
.Error{
Color:red;
Font-Size:14px;
}
.M
{
	animation-name:Y;
	
}
@keyframes Y
{
0%
{opacity:0px;
margin-top:0px;
}
100%
{opacity:1px;
margin-top:104px;
}
}
body
{
	background-image:url("library.jpg");
}
.V
{ 
    margin-top:47px;text-transform:underline;
    width:143px;
    text-align:center;
    color:hotpink;
   
    border-bottom:4px solid hotpink;
    }
    div{display:inline-Block;
        }
    
}
</style>
<meta charset="ISO-8859-1">
<title>Sangola Mahavidyalaya Sangola library login</title>
</head>
<body>
<Center><H1><U style="color:hotpink;Background-Color:White;">Welcome to Sangola Mahavidyalaya Sangola Library</U></H1></Center>
<CENTER style="color:hotPink;Background-Color:White;Height:35px;Width:404px;Display:Flex;Align-Items:Center;Justify-Content:Center;margin-left:405px;"><h1>Library Login Page</h1></CENTER><BR>

<form action="Validate" class="U Y">

 Enter Borrower Card Number <BR><input type="number" name="Name" class="F">
  <BR><div class="Error">
    <%
    
    String Error=(String)request.getAttribute("Error");
    if(Error!=null)
    {
    out.print(Error);
    }
    %></div>
  <BR>
 Enter Password<BR><input type="Password" name="Password" class="F">
  <BR>
  <div class="Error">
    <%
    
    String E=(String)request.getAttribute("E");
    if(E!=null)
    {
    out.print(E);
    }
    %></div>
  <BR><BR>
  <Button style="height:34px;width:316px;border-radius:34px;border-color:blue;">Login</Button>
  <BR>
  <div class="Error">
    <%
    
    String U=(String)request.getAttribute("U");
    if(U!=null)
    {
    out.print(U);
    }
    %></div><BR>
  
  <B>Don't have an Account?Please Register/Sign up</B><BR><B style="color:Blue;padding-left:107px;">Below</B><BR>
   <div class="Error">
    <%
    
    String Invalid=(String)request.getAttribute("Invalid");
    if(Invalid!=null)
    {
    out.print(Invalid);
    }
    %></div><BR>
  <div>
 
    
    <BR>
  <U class="V"><a href="teacher.jsp">Teacher Register Form</a></U>
<U class="V"><a href="form.jsp">Student Register Form</a></U>
</div>
  

</form>

</body>
</html>