<%@page import="Action.AES"%>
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
<meta charset='utf-8'>
   <meta http-equiv="X-UA-Compatible" content="IE=edge">
   <meta name="viewport" content="width=device-width, initial-scale=1">
<link rel="stylesheet" href="styles_1.css">
   <script src="http://code.jquery.com/jquery-latest.min.js" type="text/javascript"></script>
   <script src="script.js"></script>
</head>
<body>
<%
String name=(String)session.getAttribute("name");
%>
<div id="upbg"></div>

<div id="outer"> 
  <div id="header"> 
 <div id="headercontent" style="top: 12px; height: 46px; left: 10px; width: 959px;"> 
      <h2 ><FONT><FONT><FONT><FONT size="4" color="orange"><img src="images/Cool276907228248920.png" width="1059"></FONT></FONT></FONT></FONT></h2> </div>
  
  </div>

  <div id="cssmenu"> 
    <!-- HINT: Set the class of any menu link below to "active" to make it appear active -->
    <ul>
      <li><a href="user1_home.jsp"  >User Home</a></li>
      <li class="active"><a href="file_request.jsp" >File Request</a></li>
      <li><a href="user1_home.jsp" >View Files</a></li>
      <li><a href="index.html">Logout</a></li>
      <li><BR><font color="red" size="4">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Welcome to&nbsp;&nbsp;</font><font color="#99FFFF" size="6" ><strong><%=name%></em></strong></font></li>

    </ul>   </div>
  <div id="menubottom"></div>
  <div id="content"> 
    <!-- Normal content: Stuff that's not going to be put in the left or right column. -->
    <p><img src="images/home.jpg" height="20" width="20">&nbsp;&nbsp; <strong><em><font color="#990000" size="+1" face="Verdana, Arial, Helvetica, sans-serif" style="text-decoration:underline">User 
      Home</font></em></strong> <br/>
      <br/>
    </p>
    <!-- Primary content: Stuff that goes in the primary content column (by default, the left column) -->
    <div id="primarycontainer"> 
      <!-- Primary content area start -->
      <div class="box"> 
       <%
    
    String getFile = request.getQueryString();
    System.out.println("getFileis  "+getFile); 
    String[] list=getFile.split("-");
    
    
    
    String f_name=request.getParameter("f_name");
     String s_key=request.getParameter("s_key");
    String u_name=(String)session.getAttribute("sname");
String userid=(String)session.getAttribute("userid");
String fmid=(String)session.getAttribute("fmid");
String fmkey=(String)session.getAttribute("fmkey");
    System.out.println("fid is "+fmid); System.out.println("fkey uis is "+fmkey);
                   Class.forName("com.mysql.jdbc.Driver");
	Connection con1 = DriverManager.getConnection("jdbc:mysql://localhost:3306/cloudserver1","root","root");
	Connection con2 = DriverManager.getConnection("jdbc:mysql://localhost:3306/cloudserver2","root","root");
	Connection con3 = DriverManager.getConnection("jdbc:mysql://localhost:3306/cloudserver3","root","root");
                   PreparedStatement p1 = con1.prepareStatement("select * from filestore where fid='"+fmid+"'  and status='allowed'");
	PreparedStatement p2 = con2.prepareStatement("select * from filestore where fid='"+fmid+"'  and status='allowed'");
	PreparedStatement p3 = con3.prepareStatement("select * from filestore where fid='"+fmid+"'  and status='allowed'");
	
	 ResultSet r1 = p1.executeQuery();
                    ResultSet r2 = p2.executeQuery();
                    ResultSet r3= p3.executeQuery();
                     if(r1.next() && r2.next() && r3.next() )
	{

                                   String b1=new AES().decrypt(r1.getString("b1"),list[0]);
                                   String b2=new AES().decrypt(r2.getString("b2"),list[1]);
                                   String b3=new AES().decrypt(r3.getString("b3"),list[2]);
                                   String b11=new AES().decrypt(b1,fmkey);
                                   String b22=new AES().decrypt(b2,fmkey);
                                   String b33=new AES().decrypt(b3,fmkey);
                                   String plain=b11+""+b22+""+b33;
                                   
    %>
         <form name="s" action="download1.jsp" method="post" onsubmit="return valid()">
          <table width="689" height="200" align="center" cellpadding="20" cellspacing="20">
            
              
               <tr> 
                 <td width="166"><font size="+1"><strong>&nbsp;&nbsp;File 
                  Name&nbsp;&nbsp;&nbsp;:</strong></font></td>
               <td width="351">&nbsp;&nbsp;&nbsp;&nbsp; <em><strong><input type="text" name="f_name" size="30" value="<%=r1.getString(4)%>"></font></strong></em></td>
            </tr>
             <tr> 
              <td><font size="+1"><strong>&nbsp;&nbsp;Symmetric Key
                &nbsp;&nbsp;&nbsp;:</strong></font></td>
              <td>&nbsp;&nbsp;&nbsp;&nbsp; <strong><input type="text" name="s_key" size="30" value="<%=fmkey%>"></font></strong><em><strong><font face="Times New Roman, Times, serif" color="#000000" size="+1">&nbsp;&nbsp;</font></strong></em><strong></strong></td>
            </tr>
            
          
            
            <tr> 
              <td><font size="+1"><strong>&nbsp;&nbsp;Decryption
               Data &nbsp;:</strong></font></td>
              <td>&nbsp;&nbsp;&nbsp;&nbsp; <textarea name="f_data" cols="45" rows="12" class="b" readonly><%=plain%></textarea></td>
            </tr>

      
            
             <tr> 
              <td></td>
              <td align="center"><input type="submit"  value="Download" style="height: 30px;width: 200px;background-color:bisque"> 
                &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
               </td>
            </tr>
                </form>

        <%

    

     }else{
 response.sendRedirect("file_request.jsp?mess=fail");
}
%>
 </table>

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
