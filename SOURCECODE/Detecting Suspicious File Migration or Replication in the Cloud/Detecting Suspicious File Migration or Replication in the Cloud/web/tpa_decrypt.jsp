<%@page import="Action.AES"%>
<%@ page  import="java.sql.*" import="databaseconnection.*"%>
<%
String fid=(String)session.getAttribute("fid");
out.println(fid);
String fkey=request.getParameter("fkey");
session.setAttribute("fkey", fkey);
out.println(fkey);
String fk=null;
try
{
    
			Class.forName("com.mysql.jdbc.Driver");	
		Connection	con1 = DriverManager.getConnection("jdbc:mysql://localhost:3306/multi-cloud","root","root");
	PreparedStatement ps1 = con1.prepareStatement("select * from tpafile where fileid='"+fid+"'");
	ResultSet rs1= ps1.executeQuery();
	if(rs1.next())
		{
		fk=rs1.getString("fkey");
		
		%>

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
<style type="text/css">
textarea{
	border: 3px solid green;
	padding: 5px;
	background-color:#F4FFF4;
	}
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
</head>
<body>
<%

String name=(String)session.getAttribute("tname");
	//System.out.println(a);
	Blob file1= null,file2=null,file3=null;
	String uid=null,uname=null,fs=null,fn=null;
	String data1=null,data2=null,data3=null;
	Connection con = null;
	PreparedStatement ps = null;
	ResultSet rs = null;
        
                     data1=AES.decrypt(rs1.getString("b1"), request.getParameter("fkey"));
            data2=AES.decrypt(rs1.getString("b2"), request.getParameter("fkey"));
            data3=AES.decrypt(rs1.getString("b3"),request.getParameter("fkey"));
                    
			String sql="select fileid,uid,name,fname,fsize,b1,b2,b3,fkey,date,status from tpafile where fileid ='"+fid+"'";

	try
	{
		
			Class.forName("com.mysql.jdbc.Driver");	
			con = DriverManager.getConnection("jdbc:mysql://localhost:3306/multi-cloud","root","root");
		ps = con.prepareStatement(sql);
		rs = ps.executeQuery();
		while(rs.next())
		{
		uid=rs.getString(2);
		uname=rs.getString(3);
		fn=rs.getString(4);
		fs=rs.getString(5);
		
		file1 = rs.getBlob(6);
		file2 = rs.getBlob(7);
		file3 = rs.getBlob(8);
		fkey=rs.getString(9);
		}
		
	}
		catch(Exception e)
	{
	out.println("Exception :"+e);
	}
	finally
	{
		if(con != null)
			con.close();
		if(ps != null)
			ps.close();
		if(rs != null)
			rs.close();
	}
	//session.setAttribute("resumeBlob",file);
    //response.sendRedirect("view_proof.jsp");
	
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
      <li class="active" ><a href="tpa_home.jsp" >Tpa Home</a></li>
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
    <p><img src="images/upload.png" width="40" height="40">&nbsp;&nbsp; <strong><em><font color="#990000" size="+1" face="Verdana, Arial, Helvetica, sans-serif" style="text-decoration:underline">File 
      Upload</font></em></strong> <br/>
      <br/>
    </p>
    <!-- Primary content: Stuff that goes in the primary content column (by default, the left column) -->
    <div id="primarycontainer"> 
      <!-- Primary content area start -->
      <div class="box"> 
        <form name="s" action="tpa_to_cloud1.jsp" method="post" >
          <table width="799" height="400" align="center" cellpadding="20" cellspacing="20">
            <tr> 
              <td width="166"><FONT face="Lucida Calligraphy"><strong>&nbsp;&nbsp;File  
                Name&nbsp;&nbsp;&nbsp;:</strong></FONT></td>
              <td width="351">&nbsp;&nbsp;&nbsp;&nbsp; <em><strong><%=fn%></strong></em></td>
            </tr>
            <tr> 
              <td><FONT face="Lucida Calligraphy"><strong>&nbsp;&nbsp;File  
                Size&nbsp;&nbsp;&nbsp;:</strong></FONT></td>
              <td>&nbsp;&nbsp;&nbsp;&nbsp; <strong><%=fs%></strong><em><strong>&nbsp;&nbsp;</strong></em><FONT color="#ff8000"><strong><em>KB</em></strong></FONT></td>
            </tr>
            <tr> 
              <td><FONT face="Lucida Calligraphy"><strong>&nbsp;&nbsp;Fragment 1&nbsp;:</strong></FONT></td>
              <td>&nbsp;&nbsp;&nbsp;&nbsp; <textarea name="b1" cols="45" rows="4" class="b"  readonly><%=data1%></textarea></td>
            </tr>
            <tr> 
              <td><FONT face="Lucida Calligraphy"><strong>&nbsp;&nbsp;Fragment 2&nbsp;:</strong></FONT></td>
              <td>&nbsp;&nbsp;&nbsp;&nbsp; <textarea name="b2" cols="45" rows="4" class="b"  readonly><%=data2%></textarea></td>
            </tr>
            <tr> 
              <td><FONT face="Lucida Calligraphy"><strong>&nbsp;&nbsp;Fragment 3&nbsp;:</strong></FONT></td>
              <td>&nbsp;&nbsp;&nbsp;&nbsp; <textarea name="b3" cols="45" rows="4" class="b" readonly><%=data3%></textarea></td>
            </tr>
            <tr> 
              <td></td>
              <td>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
               <input type="submit" name="s" value="Upload to Cloud" class="b1" > </td>
            </tr>
          </table>
        </form>
      </div>
      <!-- Primary content area end -->
    </div>
    <!-- Secondary content: Stuff that goes in the secondary content column (by default, the narrower right column) -->
  </div>
  <div id="footer"> <strong><br /></strong></div>
  <!--  <div class="right">Design by <a href="http://www.nodethirtythree.com/">NodeThirtyThree 
      Design</a></div>-->
</div>

<%

		}
		else
		{
		response.sendRedirect("tpa_key.jsp?message=fail");
		}
		}
		catch(Exception e1)
         {
		 out.println(e1.getMessage());
		 }
		%>
	</body>
</html>
	

	

