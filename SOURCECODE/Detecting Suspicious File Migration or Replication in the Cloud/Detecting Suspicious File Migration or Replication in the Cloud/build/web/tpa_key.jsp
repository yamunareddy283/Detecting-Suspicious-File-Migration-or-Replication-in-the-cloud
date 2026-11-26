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
   <meta http-equiv="X-UA-Compatible" content="IE=edge">
   <meta name="viewport" content="width=device-width, initial-scale=1">
   <link rel="stylesheet" href="styles_2.css">
   <script src="http://code.jquery.com/jquery-latest.min.js" type="text/javascript"></script>
   <script src="script.js"></script>
<script type="text/javascript">
function valid()
{
var a=document.s.fkey.value;
if(a=="")
{
alert("Enter File Key");
document.s.fkey.focus()
return false;
}
}
</script>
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
String fid=(String)session.getAttribute("fid");
	//System.out.println(a);
	Blob file1= null,file2=null,file3=null;
	String uid=null,uname=null,fs=null,fn=null,fkey=null;
	String data1=null,data2=null,data3=null;
	Connection con = null;
	PreparedStatement ps = null;
	ResultSet rs = null;
		String sql=null;
	 sql = "select * from tpafile where fileid ='"+fid+"'";
	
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
		byte[] bdata = file1.getBytes(1, (int)file1.length());
        data1 = new String(bdata);
        
		byte[] bdata1 = file2.getBytes(1, (int)file2.length());
        data2 = new String(bdata1);
		
		byte[] bdata2 = file3.getBytes(1, (int)file3.length());
        data3 = new String(bdata2);
	
	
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
       <h2 ><FONT><FONT><FONT><FONT size="4" color="orange"><img src="images/Cool276907228248920.png" width="1022"></FONT></FONT></FONT></FONT></h2> </div>
  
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
        <form name="s" action="tpa_decrypt.jsp" method="post" onsubmit="return valid()">
          <table width="799" height="400" align="center" cellpadding="20" cellspacing="20">
            <tr> 
              <td width="166"><font face="Lucida Calligraphy" size="+1"><strong>&nbsp;&nbsp;File 
                Name&nbsp;&nbsp;&nbsp;:</strong></font></td>
              <td width="351">&nbsp;&nbsp;&nbsp;&nbsp; <em><strong><font color="#FF3333" size="+1"><%=fn%></font></strong></em></td>
            </tr>
            <tr> 
              <td><font face="Lucida Calligraphy" size="+1"><strong>&nbsp;&nbsp;File 
                Size&nbsp;&nbsp;&nbsp;:</strong></font></td>
              <td>&nbsp;&nbsp;&nbsp;&nbsp; <strong><font color="#333300" size="+1" face="Arial, Helvetica, sans-serif"><%=fs%></font></strong><em><strong><font face="Times New Roman, Times, serif" color="#000000" size="+1">&nbsp;&nbsp;</font></strong></em><strong><font color="#EF4B5B" face="Times New Roman, Times, serif" size="+1"><em>KB</em></font></strong></td>
            </tr>
            <tr> 
              <td><font face="Lucida Calligraphy" size="+1"><strong>&nbsp;&nbsp;Fragment 1&nbsp;:</strong></font></td>
              <td>&nbsp;&nbsp;&nbsp;&nbsp; <textarea name="b1" cols="45" rows="4" class="b"><%=data1%></textarea></td>
            </tr>
            <tr> 
              <td><font face="Lucida Calligraphy" size="+1"><strong>&nbsp;&nbsp;Fragment 2&nbsp;:</strong></font></td>
              <td>&nbsp;&nbsp;&nbsp;&nbsp; <textarea name="b2" cols="45" rows="4" class="b"><%=data2%></textarea></td>
            </tr>
            <tr> 
              <td><font face="Lucida Calligraphy" size="+1"><strong>&nbsp;&nbsp;Fragment 3&nbsp;:</strong></font></td>
              <td>&nbsp;&nbsp;&nbsp;&nbsp; <textarea name="b3" cols="45" rows="4" class="b"><%=data3%></textarea></td>
            </tr>
            <tr> 
              <td><img src="images/key.png" height="30" width="45"><em><strong><font color="#333333" size="3" face="Courier New, Courier, mono"> 
                File Key</font></strong></em>&nbsp;&nbsp;:&nbsp;&nbsp;&nbsp;&nbsp;<em> 
                <strong><font face="Times New Roman, Times, serif" size="+1" color="#FF0000"><%=fkey%></font></strong></em></td>
              <td> &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
                <strong><font color="#333333" size="+1" face="Times New Roman, Times, serif"><em>Enter 
                Key </em></font></strong> &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
                <input type="text" name="fkey" class="b"> &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
                <input type="submit" name="s" value="Decrypt" class="b1" > </td>
            </tr>
            <tr> 
              <td colspan="2" align="center"><font size="2"><b> 
                <%
                                                       String message=request.getParameter("message");
                                                       if(message!=null && message.equalsIgnoreCase("fail"))
                                                       {
                                                               out.println("<font color='red'><blink>File Key Is Incorrect !</blink></font>");
                                                       }
                                               %>
                </b></font></td>
            </tr>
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

