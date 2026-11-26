<%@page import="Action.mail_Senddd"%>
<%@ page  import="java.sql.*" import="databaseconnection.*,databaseconnection1.*,databaseconnection2.*,databaseconnection3.*"%>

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
<script>
    function myFunction() {
    var txt;
    var person = prompt("Enter the Cloud Proxy Given Shamir secret sharing Keys:", "(Ex. SharingKey1-SharingKey2-SharingKey3) ");
   
    if (person == null || person == "") {
        txt = "INvalid Input..! Try Again.!..";
    } else {
       
          var queryString = "?"+person;
window.location.href = "file_result1.jsp"+queryString;
    }
 
}
</script>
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
      <li><BR><font color="red" size="4">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Welcome to&nbsp;&nbsp;</font><font color="#99FFFF" size="6" ><strong><em><%=name%></em></strong></font></li>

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

   
    String f_name=null;
    String rido=request.getQueryString();
    String[] list=rido.split("-");
    System.out.println(list[0]);System.out.println(list[1]);
       session.setAttribute("fmid", list[0]);
    session.setAttribute("fmkey", list[1]);
     Connection conq=databasecon.getconnection();
    
		
                                                                                                                                                                                                                                       
                         Class.forName("com.mysql.jdbc.Driver");
	Connection con1 = DriverManager.getConnection("jdbc:mysql://localhost:3306/cloudserver1","root","root");
	Connection con2 = DriverManager.getConnection("jdbc:mysql://localhost:3306/cloudserver2","root","root");
	Connection con3 = DriverManager.getConnection("jdbc:mysql://localhost:3306/cloudserver3","root","root");
                    Connection con4 = DriverManager.getConnection("jdbc:mysql://localhost:3306/multi-cloud","root","root");
		
                    PreparedStatement p1 = con1.prepareStatement("select * from filestore where fid='"+list[0]+"'  and status='allowed'");
	PreparedStatement p2 = con2.prepareStatement("select * from filestore where fid='"+list[0]+"'  and status='allowed'");
	PreparedStatement p3 = con3.prepareStatement("select * from filestore where fid='"+list[0]+"'  and status='allowed'");
	PreparedStatement p4= con4.prepareStatement("select * from tpafile where fileid='"+list[0]+"' and fkey='"+list[1]+"' ");
	 PreparedStatement p5= con4.prepareStatement("select * from user where name='"+name+"' ");
	 
                    ResultSet r1 = p1.executeQuery();
                    ResultSet r2 = p2.executeQuery();
                    ResultSet r3= p3.executeQuery();
                      ResultSet r4= p4.executeQuery();    ResultSet r5= p5.executeQuery();
	if(r1.next() && r2.next() && r3.next())
	{                             
                                                                         if(r4.next() && r5.next())
                                                                         {
                                                                              new mail_Senddd().sendMailTo(list[0], name,r5.getString("email"));
                                              
	%>
       
          <table width="689" height="200" align="center" cellpadding="20" cellspacing="20">
            
              
               <tr> 
                 <td width="166"><font size="+1"><strong>&nbsp;&nbsp;File 
                  Name&nbsp;&nbsp;&nbsp;:</strong></font></td>
               <td width="351">&nbsp;&nbsp;&nbsp;&nbsp; <em><strong><input type="text" name="f_name" size="30" value="<%=r4.getString("fname")%>"></font></strong></em></td>
            </tr>
             <tr> 
              <td><font size="+1"><strong>&nbsp;&nbsp;Symmetric Key
                &nbsp;&nbsp;&nbsp;:</strong></font></td>
              <td>&nbsp;&nbsp;&nbsp;&nbsp; <strong><input type="text" name="s_key" size="30" value="<%=r4.getString("fkey")%>"></font></strong><em><strong><font face="Times New Roman, Times, serif" color="#000000" size="+1">&nbsp;&nbsp;</font></strong></em><strong></strong></td>
            </tr>
            
          
            
            <tr> 
              <td><font size="+1"><strong>&nbsp;&nbsp;Re-Encryption
               Data &nbsp;:</strong></font></td>
              <td>&nbsp;&nbsp;&nbsp;&nbsp; <textarea name="f_data" cols="45" rows="12" class="b" readonly><%=r1.getString("b1")%>+<%=r2.getString("b2")%>+<%=r3.getString("b3")%></textarea></td>
            </tr>

           
              
               
              <tr> 
              <td></td>
              <td></td>
            </tr>
           
            
            <tr> 
              <td></td>
              <td align="center"><input type="submit"  value="File Decryption" onclick='myFunction()' style="height: 30px;width: 200px;background-color:bisque"> 
                &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
                <a href="user_all_requests.jsp">
                <font color="#FF0000" size="+1"><strong>Back</strong></font></a></td>
            </tr>
                </form>
            <%
	  } }else{  response.sendRedirect("file_request.jsp?mess=fail");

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
