<%@ page  import="java.sql.*" import="databaseconnection.*,databaseconnection1.*,databaseconnection2.*,databaseconnection3.*"%>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Strict//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-strict.dtd">
<!--

	zenlike1.0 by nodethirtythree design
	http://www.nodethirtythree.com

-->
<html>
<head>
<meta http-equiv="content-type" content="text/html; charset=iso-8859-1" />
<title>Multi Cloud</title>
<meta charset='utf-8'>
   <meta http-equiv="X-UA-Compatible" content="IE=edge">
   <meta name="viewport" content="width=device-width, initial-scale=1">
   <link rel="stylesheet" href="styles_1.css">
   <script src="http://code.jquery.com/jquery-latest.min.js" type="text/javascript"></script>
   <script src="script.js"></script>
   <link href="css/table.css" rel="stylesheet" type="text/css">
<link href="css/tabzoom.css" rel="stylesheet" type="text/css">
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
.big:hover
{
color:red;

font-weight:bold;
font-size:16px;
}

</style>
<meta name="keywords" content="" />
<meta name="description" content="" />
<link rel="stylesheet" type="text/css" href="default.css" />
</head>
<body>
    <%
                                                       String message=request.getParameter("message");
                                                       if(message!=null && message.equalsIgnoreCase("success"))
                                                       {%>
                                                             <script>alert('User Request is Accepted !')</script>
                                                      <% }
                                               %>
<%
String name=(String)session.getAttribute("name");
%>
<div id="upbg"></div>

<div id="outer"> 
  <div id="header"> 
 <div id="headercontent" style="top: 12px; height: 46px; left: 10px; width: 959px;"> 
       <h2 ><FONT><FONT><FONT><FONT size="4" color="orange"><img src="images/Cool276907228248920.png" width="1022"></FONT></FONT></FONT></FONT></h2> </div>
  
  </div>

  <div id='cssmenu' >
<ul>
    <li ><a href="user_home.jsp" >User Home</a></li>
      <li><a href="file_upload.jsp" >File Upload</a></li>
    
       <li class="active"><a href="file_request2.jsp" >User Requests</a></li>
       <li><a href="file_alert.jsp" >File Alerts</a></li>
       <li><a href="index.html" >Logout</a></li>
       <li><BR><font color="red" size="4">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Welcome to</font><font color="#99FFFF" size="6" ><strong>&nbsp;&nbsp;<%=name%></em></strong></font></li>

       </ul>
    </div>
  <div id="menubottom"></div>
  <div id="content"> 
    <!-- Normal content: Stuff that's not going to be put in the left or right column. -->
     <br/>
      <br/>
    </p>
    <!-- Primary content: Stuff that goes in the primary content column (by default, the left column) -->
    <div id="primarycontainer"> 
      <!-- Primary content area start -->
      <div class="box"> 
        <form>
             
        <br><br>
    <p>&nbsp;&nbsp; <strong><em><font color="#003333" size="+1" face="Verdana, Arial, Helvetica, sans-serif">User File Access Requests</font></font></em></strong> <br/>
      <br/>
    </p>
 
     <form>
          <table class="CSSTableGenerator" >
           
           <tr bgcolor="#ff9900"> 
              <td align="center"><font color="#110022"><strong>FileID</strong></font></td>
              <td align="center"><font color="#110022"><strong>UserID</strong></font></td>
              <td align="center"> <font color="#110022"><strong>Access Rights</strong></font></td>
              <td align="center"><font color="#110022"><strong>File Request Date</strong></font></td>
              <td align="center"><font color="#110022"><strong>Click on Email to Share Keys</strong></font></td>
             
              
            </tr>
           <%
String uid=null,uname=null,date=null,fid=null,fname=null,fsize=null,sta=null,roleid=null;

try
{
	
			Class.forName("com.mysql.jdbc.Driver");
	Connection cona = DriverManager.getConnection("jdbc:mysql://localhost:3306/multi-cloud","root","root");
	Statement staa = cona.createStatement();	
	String cspprivatekey=null;String ar=null;
    String qrya="select * from userrequests where status='no'";
		ResultSet rsa =staa.executeQuery(qrya);
	while(rsa.next())
	{
    
             cspprivatekey=rsa.getString("fid");ar=rsa.getString("ar");roleid=rsa.getString("rid");
    
    
    
			
        
	 %>
             <tr bgcolor="blue"> 
<td align="center"> <strong><font color="blue"> <%=cspprivatekey%> </font></strong></td>
              <td align="center"> <strong><font  color="blue"> <%=rsa.getString("uid")%> </font></strong></td>
              <td align="center"><strong><font  color="blue"> <%=ar%> </font></strong></td>
              <td align="center"><strong><font color="blue"> <%=rsa.getString("datee")%> </font></strong></td>
              <td align="center"><strong><a href="file_send.jsp?<%=roleid%> "><img src="images/email-257x300-1-257x300.png" height="40" width="100"></a></strong></td>
              
              
              <%}%>
              
              
            </tr>
            <%
	   
	   }
	   catch(Exception e1)
	   {
	     out.println(e1.getMessage());
	   }
 %>
          </table>
        </form>
      </div>
      <!-- Primary content area end -->
    </div>
    <!-- Secondary content: Stuff that goes in the secondary content column (by default, the narrower right column) -->
  </div>
  <div id="footer"> <strong><font color="#990033" face="Geneva, Arial, Helvetica, sans-serif"><br /></font></strong></div>
  <!--  <div class="right">Design by <a href="http://www.nodethirtythree.com/">NodeThirtyThree 
      Design</a></div>-->
</div>

</body>
</html>
