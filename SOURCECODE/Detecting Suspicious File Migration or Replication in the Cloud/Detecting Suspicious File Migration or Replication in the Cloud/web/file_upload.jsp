<%@ page  import="java.sql.*" import="databaseconnection.*"%>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Strict//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-strict.dtd">
<!--

	zenlike1.0 by nodethirtythree design
	http://www.nodethirtythree.com

-->
<html>
<head>
<meta http-equiv="content-type" content="text/html; charset=iso-8859-1" />
<title>Multi Cloud</title>
<script type="text/javascript">

function valid()
{
var a=document.s.fn.value;
if(a=="")
{
alert("Enter File Name");
document.s.fn.focus();
return false;
}
var b=document.s.file.value;
if(b=="")
{
alert("Browse a File");
document.s.file.focus();
return false;
}
if(document.s.server.selectedIndex==0)
{
alert("Select a Cloud Server");
document.s.server.focus();
return false;
}



}

</script>

<style type="text/css">
.b:hover{
border-size:3px;
border-color:red;
}
.b1
{
background-color: #color;
border-bottom:solid;
border-left: #FFEEEE;
border-right:solid;
border-top: #EEEEEE;
color: brown;
font-family: Verdana, Arial

}
</style>
<meta name="keywords" content="" />
<meta name="description" content="" />
<link rel="stylesheet" type="text/css" href="default.css" />
<meta charset='utf-8'>
   <meta http-equiv="X-UA-Compatible" content="IE=edge">
   <meta name="viewport" content="width=device-width, initial-scale=1">
   <link rel="stylesheet" href="styles_1.css">
   <script src="http://code.jquery.com/jquery-latest.min.js" type="text/javascript"></script>
   <script src="script.js"></script>
</head>
<body>
      <%
                                                       String message=request.getParameter("message");
                                                       if(message!=null && message.equalsIgnoreCase("success"))
                                                       {%>
                                                               <script>alert('File Successfully Uploaded !')</script>
                                                      <% }
                                                       String message1=request.getParameter("msg");
                                                       if(message1!=null && message1.equalsIgnoreCase("success"))
                                                         {%>
                                                               <script>alert('File is Already Existed !')</script>
                                                      <% }
                                               %>
<%
String name=(String)session.getAttribute("name");
%>
<div id="upbg"></div>

<div id="outer"> 
  <div id="header"> 
    <div id="headercontent" style="top: 12px; height: 46px; left: 10px; width: 959px;">   
     <h2 align="center"><FONT><FONT><FONT><FONT size="4" color="orange"><img src="images/Cool276907228248920.png" width="1059"></FONT></FONT></FONT></FONT></h2>
    </div>
  </div>
  
  <div id='cssmenu' >
<ul>
   <li ><a href="user_home.jsp" >User Home</a></li>
      <li class="active"><a href="file_upload.jsp" >File Upload</a></li>
     
       <li><a href="file_request2.jsp" >User Requests</a></li>
       <li><a href="file_alert.jsp" >File Alerts</a></li>
       <li><a href="index.html" >Logout</a></li>
       <li><BR><font color="red" size="4">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Welcome to</font><font color="#99FFFF" size="6" ><strong>&nbsp;&nbsp;<%=name%></em></strong></font></li>
</ul>
    <br />
   </div>
  <div id="menubottom"></div>
  <div id="content"> 
    <!-- Normal content: Stuff that's not going to be put in the left or right column. -->
    <p><img src="images/upload.png" width="40" height="40">&nbsp;&nbsp; <strong><em><font color="#990000" size="+1" face="Verdana, Arial, Helvetica, sans-serif" style="text-decoration:underline">File 
      Upload</font></em></strong> <br/>
      <br/>
    </p>
    <!-- Primary content: Stuff that goes in the primary content column (by default, the left column) -->
    <div id="primarycontainer"> 
      <div id="primarycontent"> 
        <!-- Primary content area start -->
        <div class="box"> 
          <form name="s" action="file_upload1.jsp" method="get" onsubmit="return valid()">
            <table align="center" cellpadding="20" cellspacing="20" width="500">
             
              <tr> 
                <td><font face="Footlight MT Light" size="+1"><strong>&nbsp;&nbsp;User 
                  Name</strong></font></td>
                <td>&nbsp;&nbsp;&nbsp;&nbsp; <em><strong><font color="#336633" size="+1"><%=name%></font></strong></em></td>
              </tr>
              <tr> 
                <td><font face="Footlight MT Light" size="+1"><strong>&nbsp;&nbsp;File 
                  Name</strong></font></td>
                <td>&nbsp;&nbsp;&nbsp;&nbsp; <input type="text" name="fn" class="b"></td>
              </tr>
              <tr> 
                <td><font face="Footlight MT Light" size="+1"><strong>&nbsp;&nbsp;Upload 
                  File</strong></font></td>
                <td>&nbsp;&nbsp;&nbsp;&nbsp; <input type="file" name="file" class="b"></td>
              </tr>
              <tr> 
                <td><font face="Footlight MT Light" size="+1"><strong>&nbsp;&nbsp;File 
                  Key</strong></font></td>
                <td>&nbsp;&nbsp;&nbsp;&nbsp; <input type="text" name="fkey" class="b" value="<%=(int)(Math.random()*10000)%>"></td>
              </tr>
              <tr> 
                <td></td>
                <td><input type="submit" name="s" value="submit" class="b1" > 
                  &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
                  <input type="reset" name="r" value="clear" class="b1"></td>
              </tr>
            </table>
          </form>
        </div>
        <!-- Primary content area end -->
      </div>
    </div>
    <!-- Secondary content: Stuff that goes in the secondary content column (by default, the narrower right column) -->
    <div id="secondarycontent"> 
      <!-- Secondary content area start -->
      <!-- HINT: Set any div's class to "box" to encapsulate it in (you guessed it) a box -->
      <div class="post"><img src="images/up-down2.jpeg"> </div>
      <!-- Secondary content area end -->
    </div>
  </div>
  <div id="footer"> 
    <div class="left"><strong><font color="#990033" face="Geneva, Arial, Helvetica, sans-serif"><br /></font></strong></div>
    <!--  <div class="right">Design by <a href="http://www.nodethirtythree.com/">NodeThirtyThree 
      Design</a></div>-->
  </div>
</div>

</body>
</html>
