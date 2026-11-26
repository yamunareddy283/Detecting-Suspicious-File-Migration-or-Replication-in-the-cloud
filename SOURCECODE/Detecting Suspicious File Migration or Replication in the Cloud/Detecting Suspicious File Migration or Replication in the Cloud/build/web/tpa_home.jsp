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
<meta charset='utf-8'>
    <link href="css/table.css" rel="stylesheet" type="text/css">
<link href="css/tabzoom.css" rel="stylesheet" type="text/css">
   <meta http-equiv="X-UA-Compatible" content="IE=edge">
   <meta name="viewport" content="width=device-width, initial-scale=1">
   <link rel="stylesheet" href="styles_2.css">
   <script src="http://code.jquery.com/jquery-latest.min.js" type="text/javascript"></script>
   <script src="script.js"></script>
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
                                                       String message=request.getParameter("message");
                                                       if(message!=null && message.equalsIgnoreCase("success"))
                                                       {%>
                                                               <script>alert('File is Already Existed!')</script>
                                                      <% }
                                                        String message1=request.getParameter("messag");
                                                       if(message1!=null && message1.equalsIgnoreCase("success"))
                                                        {%>
                                                               <script>alert('shamir secret sharing keys are Generated Successfully!!\nFile is uploaded to Cloud Proxy for Re-Encryption!')</script>
                                                      <% }
                                               %>
<%
String name=(String)session.getAttribute("tname");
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
    <ul>
      <li class="active" ><a href="#" >Tpa Home</a></li>
      <li><a href="tpa_all_files.jsp" >All Files</a></li>
      <li><a href="tpa_alert.jsp" >File Alert</a></li>
      <li><a href="tpa_all_alerts.jsp" >All File Alert</a></li>
      <li><a href="index.html">Logout</a></li>
        <li><BR><font color="red" size="4">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Welcome to</font><font color="#99FFFF" size="6" ><strong><%=name%></em></strong></font></li>

     
    </ul>
    <br />
  </div>
  <div id="menubottom"></div>
  <div id="content"> 
    <!-- Normal content: Stuff that's not going to be put in the left or right column. -->
    <p><img src="images/home.jpg" height="20" width="20">&nbsp;&nbsp; <strong><em><font color="#990000" size="+1" face="Verdana, Arial, Helvetica, sans-serif" style="text-decoration:underline">TPA 
      Home</font></em></strong> <br/>
      <br/>
    </p>
    <!-- Primary content: Stuff that goes in the primary content column (by default, the left column) -->
    <div id="primarycontainer"> 
      <!-- Primary content area start -->
      <div class="box">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
        &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
        &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
        &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
        &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; <FONT face="Berlin Sans FB Demi" size="+1" color="#ff0000"><strong>Recently Data Owner Uploaded
        Files</strong></FONT> <br>
        <br>
        <form>
          <table class="CSSTableGenerator">
               
           
            <tr bgcolor="#E4E4F1"> 
              <td align="center"><font color="#110022"><strong>User ID</strong></font></td>
              <td align="center"> <font color="#110022"><strong>Name</strong></font></td>
              <td align="center"><font color="#110022"><strong>Date</strong></font></td>
              <td align="center"><font color="#110022"><strong>File ID</strong></font></td>
              <td align="center"> <font color="#110022"><strong>File Name</strong></font></td>
              <td align="center"> <font color="#110022"><strong>File Size</strong></font></td>
              <td align="center"><font color="#110022"><strong>Status</strong></font></td>
              <td align="center"> <font color="#110022"><strong>Verification</strong></font></td>
            </tr>
            <%
String uid=null,uname=null,date=null,fid=null,fname=null,fsize=null,sta=null;

try
{
	
			Class.forName("com.mysql.jdbc.Driver");	
	Connection		con = DriverManager.getConnection("jdbc:mysql://localhost:3306/multi-cloud","root","root");
	Statement st = con.createStatement();	
	String a="not_verified";
    String qry="select * from tpafile where status = '"+a+"'";
		ResultSet rs =st.executeQuery(qry);
	while(rs.next())
	{
	fid=rs.getString("fileid");
	uid=rs.getString("uid");
	
	uname=rs.getString("name");
	fname=rs.getString("fname");
	fsize=rs.getString("fsize");
		date=rs.getString("date");
	sta=rs.getString("status");
	 
%>
            <tr bgcolor="#FFFFCC"> 
              <td align="center"> <strong><font color="#6300C6"> <%=uid%> </font></strong></td>
              <td align="center"><strong><font color="#6300C6"> <%=uname%> </font></strong></td>
              <td align="center"><strong><font color="#6300C6"> <%=date%> </font></strong></td>
              <td align="center"><strong><font color="#FF3300"> <%=fid%> </font></strong></td>
              <td align="center"><strong><font color="#6300C6"> <%=fname%> </font></strong> 
              </td>
              <td align="center"> <strong><font color="#6300C6"> <%=fsize%>&nbsp;&nbsp;<font color="#333333">KB</font> 
                </font></strong> </td>
              <td align="center"><strong><font color="#6300C6"> <%=sta%> </font></strong> 
              </td>
              <td align="center"><a href="tpa_verify.jsp?<%=fid%>" class="big"><img src="images/cooltext199754897556823.png"></a></td>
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
