<%@page import="com.oreilly.servlet.*,java.sql.*,java.lang.*,databaseconnection.*,databaseconnection1.*,databaseconnection2.*,databaseconnection3.*,java.text.SimpleDateFormat,java.util.*,java.io.*,javax.servlet.*, javax.servlet.http.*" %>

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
   <link rel="stylesheet" href="styles_2.css">
   <script src="http://code.jquery.com/jquery-latest.min.js" type="text/javascript"></script>
   <script src="script.js"></script>
    <link href="css/table.css" rel="stylesheet" type="text/css">
<link href="css/tabzoom.css" rel="stylesheet" type="text/css">
<style type="text/css">
.b:hover{
border-size:3px;
border-color:red;
}
.big:hover
{
color:red;

font-weight:bold;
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
</head>
<body>
<%
String name=(String)session.getAttribute("sname");
%>
<div id="upbg"></div>

<div id="outer"> 
  <div id="header"> 
   <div id="headercontent" style="top: 12px; height: 46px; left: 10px; width: 959px;">  
     <h2 align="center"><FONT><FONT><FONT><FONT size="4" color="orange"><img src="images/Cool276907228248920.png" width="1059"></FONT></FONT></FONT></FONT></h2>
    </div>
  </div>
  
  <div id="cssmenu"> 
    <!-- HINT: Set the class of any menu link below to "active" to make it appear active -->
    <ul >
      <li ><a href="cloud1_home.jsp">Cloud Proxy1 Home</a></li>
      <li class="active" ><a href="cloud1_all_files.jsp" >All Files</a></li>
      <li><a href="index.html">Logout</a></li>
    <li><BR><font color="red" size="4">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Welcome to&nbsp;&nbsp;</font><font color="#99FFFF" size="6" ><strong><%=name%></em></strong></font></li>

    </ul>
    <br />
     </div>
  <div id="menubottom"></div>
  <div id="content"> 
    <!-- Normal content: Stuff that's not going to be put in the left or right column. -->
    <p><img src="images/upload.png" height="50" width="50">&nbsp;&nbsp; <strong><em><font color="#990000" size="+1" face="Verdana, Arial, Helvetica, sans-serif" style="text-decoration:underline">Cloud1 
      All Files</font></em></strong> <br/>
      <br/>
    </p>
    <!-- Primary content: Stuff that goes in the primary content column (by default, the left column) -->
    <div id="primarycontainer"> 
      <!-- Primary content area start -->
      <div class="box">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
        &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
        &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
        &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
        &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
        <FONT face="Bernard MT Condensed"><em><FONT size="+1" color="#ff0000"><strong>All  
        Files</strong></FONT></em></FONT> <br>
        <br>
        <form>
          <table class="CSSTableGenerator" >
          
            <tr bgcolor="#E4E4F1"> 
              <td align="center"><font color="yellow"><strong>User ID</strong></font></td>
              <td align="center"> <font color="yellow"><strong>Name</strong></font></td>
              <td align="center"><font color="yellow"><strong>Date</strong></font></td>
              <td align="center"><font color="yellow"><strong>File ID</strong></font></td>
              <td align="center"> <font color="yellow"><strong>Shamir Secret Sharing Key 1</strong></font></td>
              <td align="center"> <font color="yellow"><strong>File Name</strong></font></td>
              <td align="center"> <font color="yellow"><strong>File Size</strong></font></td>
              <td align="center"> <font color="yellow"><strong>View</strong></font></td>
            </tr>
            <%
String uid=null,uname=null,date=null,fid=null,fname=null,fsize=null,sta=null;


try
{
    Class.forName("com.mysql.jdbc.Driver");	
		Connection	con = DriverManager.getConnection("jdbc:mysql://localhost:3306/cloudserver1","root","root");
	Statement st = con.createStatement();	

    String qry="select * from filestore";
		ResultSet rs =st.executeQuery(qry);
	while(rs.next())
	{
	fid=rs.getString("fid");
	uid=rs.getString("uid");
	
	uname=rs.getString("name");
	fname=rs.getString("fname");
	fsize=rs.getString("fsize");
	date=rs.getString("date");
	%>
            <tr bgcolor="#FFFFCC"> 
              <td align="center"> <strong><font color="#6300C6"> <%=uid%> </font></strong></td>
              <td align="center"><strong><font color="#6300C6"> <%=uname%> </font></strong></td>
              <td align="center"><strong><font color="#6300C6"> <%=date%> </font></strong></td>
              <td align="center"><strong><font color="#FF3300"> <%=fid%> </font></strong></td>
              
                <td align="center"> <strong><font color="brown"> <%=rs.getString("shamirshare1")%> 
                </font></strong> </td>
              <td align="center"><strong><font color="#6300C6"> <%=fname%> </font></strong> 
              </td>
              <td align="center"> <strong><font color="#6300C6"> <%=fsize%>&nbsp;&nbsp;<font color="#333333">KB</font> 
                </font></strong> </td>
              <td align="center"><a href="cloud1_update.jsp?<%=fid%>"><strong><img src="images/cooltext199754897556823.png" height="30"></strong></a></td>
            </tr>
            <%
	   }
	   }
	   catch(Exception e1)
	   {
	     out.println(e1.getMessage());
	   }
 %>
          </table>
        </form>
        <br>
        <br>
        <br>
        <br>
        <br>
        <br>
        <br>
        <br>
        <table>
          <tr> 
            <td></td>
            <td></td>
            <td></td>
            <td></td>
            <td></td>
            <td></td>
            <td></td>
            <td></td>
            <td></td>
            <td></td>
            <td></td>
            <td></td>
            <td></td>
            <td></td>
            <td></td>
            <td></td>
            <td></td>
            <td></td>
            <td></td>
            <td></td>
            <td></td>
            <td></td>
            <td></td>
            <td></td>
            <td></td>
            <td></td>
            <td></td>
            <td></td>
            <td></td>
            <td></td>
            <td></td>
            <td></td>
            <td></td>
            <td colspan="4" align="center"><font size="2"><b> 
              <%
                                                       String message=request.getParameter("message");
                                                       if(message!=null && message.equalsIgnoreCase("fail"))
                                                       {
                                                               out.println("<font color='red'><blink>You Con't Modify this File !</blink></font>");
                                                       }
                                               %>
              </b></font></td>
          </tr>
        </table>
      </div>
      <!-- Primary content area end -->
    </div>
    <!-- Secondary content: Stuff that goes in the secondary content column (by default, the narrower right column) -->
  </div>
  <div id="footer"> 
    <div class="left"><strong><font color="#990033" face="Geneva, Arial, Helvetica, sans-serif"><br /></font></strong></div>
    <!--  <div class="right">Design by <a href="http://www.nodethirtythree.com/">NodeThirtyThree 
      Design</a></div>-->
  </div>
</div>

</body>
</html>
