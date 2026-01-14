<!DOCTYPE html>
<html>
<head>
<style>
  .U
{
	border:4px solid lightblue;

	width:400px;
	margin-left:380px;
	background-color:lightblue;
	border-color:orange;
	padding-left:67px;
	padding-top:78px;
	
}.M{color:red;font-size:14px;}
.F
{
    border-radius:34px;
    border-color:blue;
    height:29px;
    width:310px;
     transition: all 0.2s ease-in-out;
}
.F:active{ border-radius:34px;

    height:29px;
    width:310px;
    transform:translateY(1px);
    box-shadow:0px 0px 30px 4px rgba(0,123,255,0.13) inset;}
.F:focus{
outline:none;


box-shadow:0px 10px 21px rgba(0,123,255,0.7);
border-color:violet;}
.Error{
Color:red;
Font-Size:14px;
}
.V
{ 
    margin-top:47px;text-transform:underline;
    width:143px;
    text-align:center;
    color:hotpink;
    background-color:lightgreen;
    border-bottom:4px solid hotpink;
    }
    
   
    </style>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
</head>
<body>
<CENTER style="color:Violet;"><h1>Student Registration Page</h1></CENTER><BR><BR>
<form action="New" class="U">
<label class="M">*</label>Enter Your Name<BR></label>   <input type="text" name="Name" class="F" placeholder="xyz"><BR><BR><div class="M">
<%
    
    String Error=(String)request.getAttribute("E");
    if(Error!=null)
    {
    out.print(Error);
    }
    %></div>
  <BR>
 
<label class="M">*</label>Enter Your Email <BR> <input type="email" name="email" class="F" placeholder="xyz@gmail.com">
<BR><BR>
<div class="M">
<%
    
    String E=(String)request.getAttribute("Error");
    if(Error!=null)
    {
    out.print(E);
    }
    %></div>
  <BR>
 
<label class="M">*</label>Enter Your MobileNo.<input type="number" name="Number" class="F" placeholder="+91xxxxxxxxxx">
<BR><BR><div class="M">
<%
    
    String M=(String)request.getAttribute("M");
    if(M!=null)
    {
    out.print(M);
    }
    %></div>
  <BR>
 
<label class="M">*</label>Enter Your Class<BR><input type="text" name="C" class="F">
<BR><BR><div class="M">
<%
    
    String Class=(String)request.getAttribute("Class");
    if(Class!=null)
    {
    out.print(Class);
    }
    %></div>
  <BR>
 

<label class="M">*</label>Enter Your Password<BR><input type="text" name="Password" class="F" placeholder="AlphaNumeric limit 8">
<BR><BR><div class="M">
<%
    
    String Password=(String)request.getAttribute("Password");
    if(Password!=null)
    {
    out.print(Password);
    }
    %></div>
  <BR>
 

Enter Your Address <BR><textarea cols="43px" rows="4px" name="A" style="height:83px;width:316px;border-radius:34px;border-color:blue;"></textarea>

<BR><BR><div class="M">
<%
    
    String Address=(String)request.getAttribute("Address");
    if(Address!=null)
    {
    out.print(Address);
    }
    %></div>
  <BR>
 
<input type="submit" style="height:34px;width:316px;border-radius:34px;border-color:blue;">
<BR><div class="M"><%
    
    String U=(String)request.getAttribute("U");
    if(U!=null)
    {
    out.print(U);
    }
    %></div>
  <BR>
 
</form>



</body>
</html>