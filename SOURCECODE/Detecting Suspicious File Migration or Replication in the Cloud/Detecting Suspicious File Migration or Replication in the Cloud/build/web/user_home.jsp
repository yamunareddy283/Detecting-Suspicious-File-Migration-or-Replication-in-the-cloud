<%@ page  import="java.sql.*" import="databaseconnection.*,databaseconnection1.*,databaseconnection2.*,databaseconnection3.*"%>

<html>
<head>
<meta http-equiv="content-type" content="text/html; charset=iso-8859-1" />
<title>Multi Cloud</title>
  <meta charset='utf-8'>
   <meta http-equiv="X-UA-Compatible" content="IE=edge">
   <meta name="viewport" content="width=device-width, initial-scale=1">
   <link rel="stylesheet" href="styles_1.css">
   <link href="css/table.css" rel="stylesheet" type="text/css">
<link href="css/tabzoom.css" rel="stylesheet" type="text/css">
   <script src="http://code.jquery.com/jquery-latest.min.js" type="text/javascript"></script>
   <script src="script.js"></script>
   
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
    <li class="active"><a href="#" >User Home</a></li>
      <li><a href="file_upload.jsp" >File Upload</a></li>
    
       <li><a href="file_request2.jsp" >User Requests</a></li>
       <li><a href="file_alert.jsp" >File Alerts</a></li>
       <li><a href="index.html" >Logout</a></li>
       <li><BR></li>
</ul>
  
    
    </div>
  <div id="menubottom"></div>
  <div id="content"> 
    <!-- Normal content: Stuff that's not going to be put in the left or right column. -->
    <p><img src="images/home.jpg" height="20" width="20">&nbsp;&nbsp; <strong><em><font color="#990000" size="+1" face="Verdana, Arial, Helvetica, sans-serif" style="text-decoration:underline">Owner
                Home</font></em></strong> &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<font color="red" size="4" style="margin-left:300px;"><B>Welcome to&nbsp;&nbsp;</font><font color="blue" size="6" ><strong><%=name%></em></strong></font><br/>
      <br/>
    </p>
    <!-- Primary content: Stuff that goes in the primary content column (by default, the left column) -->
    <div id="primarycontainer"> 
      <!-- Primary content area start -->
      <div > 
        <form>
             <tr> 
                <td colspan="2" align="center"><font size="2"><b> 
                  <%
                                                       String message=request.getParameter("message");
                                                       if(message!=null && message.equalsIgnoreCase("success"))
                                                       {
                                                               out.println("<font color='red'><blink>File is Deleted !</blink></font>");
                                                       }
                                               %>
                  </b></font></td>
              </tr>
              <table class="CSSTableGenerator" >
        
            <tr > 
              <td ><strong>User ID</strong></font></td>
        
             
              <td ><strong>File ID</strong></font></td>
              <td ><strong>File Name</strong></font></td>
                <td ><strong>Secret Sharing Key1</strong></font></td>
                 <td ><strong>Secret Sharing Key2</strong></font></td>
                  <td ><strong>Secret Sharing Key3</strong></font></td>
              <td ><strong>File Size</strong></font></td>
               <td ><strong>Uploaded Date</strong></font></td>
              <td ><strong>File Delete</strong></font></td>
            </tr>
            <%
			String u=(String)session.getAttribute("u");
			
			String uname=(String)session.getAttribute("name");
			String date=null,fid=null,fname=null,fsize=null,uid=null;
ResultSet rs=null;ResultSet rs1=null;ResultSet rs2=null;
String all="allowed";
try
{
	Class.forName("com.mysql.jdbc.Driver");	
                    Connection	con = DriverManager.getConnection("jdbc:mysql://localhost:3306/cloudserver1","root","root");
	Statement st = con.createStatement();	
                   Connection con2 = DriverManager.getConnection("jdbc:mysql://localhost:3306/cloudserver2","root","root");
	Connection con3 = DriverManager.getConnection("jdbc:mysql://localhost:3306/cloudserver3","root","root");
                  	
    String qry="select * from filestore where uid='"+u+"' && name='"+uname+"' && status='"+all+"'";
		rs =st.executeQuery(qry);
	while(rs.next())
	{    
            PreparedStatement p1 = con2.prepareStatement("select * from filestore where  fid='"+rs.getString("fid")+"'");
	
            rs1 =p1.executeQuery();
                        while(rs1.next())
	{  PreparedStatement p2 = con3.prepareStatement("select * from filestore  where  fid='"+rs.getString("fid")+"'");
	
                         rs2 =p2.executeQuery();
                         while(rs2.next())
	{ 
	fid=rs.getString("fid");
	uid=rs.getString("uid");
	
	uname=rs.getString("name");
	fname=rs.getString("fname");
	fsize=rs.getString("fsize");
	date=rs.getString("date");
	
	 
%>
            <tr> 
              <td align="center"> <strong><font color="#6300C6"> <%=uid%> </font></strong></td>
           
            
              <td align="center"><strong><font color="#FF3300"> <%=fid%> </font></strong></td>
              <td align="center"><strong><font color="#6300C6"> <%=fname%> </font></strong></td>
                 <td align="center"><strong><font color="#6300C6"> <%=rs.getString("shamirshare1")%> </font></strong></td>
                    <td align="center"><strong><font color="#6300C6"> <%=rs1.getString("shamirshare2")%> </font></strong></td>
                       <td align="center"><strong><font color="#6300C6"><%=rs2.getString("shamirshare3")%></font></strong></td>
              <td align="center"> <strong><font color="#6300C6"> <%=fsize%>&nbsp;&nbsp;</font><font color="#333333">KB</font></strong> 
              </td>
                <td align="center"><strong><font color="#6300C6"> <%=date%> </font></strong></td>
              <td align="center"><a href="file_delete.jsp?<%=fid%>"><strong><font color="#6300C6" class="big"> 
                Delete</font></strong></a></td>
            </tr>
            <%
	   }
	   }}}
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
