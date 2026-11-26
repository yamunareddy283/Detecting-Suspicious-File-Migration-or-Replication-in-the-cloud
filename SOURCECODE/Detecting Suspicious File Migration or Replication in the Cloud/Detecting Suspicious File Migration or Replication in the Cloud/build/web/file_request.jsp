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
    var person = prompt("Enter the FileID and Encrption Key to Search:", "(Ex. FileID-EncrptionKey) ");
    if (person == null || person == "") {
        txt = "INvalid Input..! Try Again.!..";
    } else {
       
          var queryString = "?"+person;
window.location.href = "results.jsp"+queryString;
    }
 
}
</script>
</head>
<body>
    <%
String name=(String)session.getAttribute("name");
%>
     <%
                                                       String message1=request.getParameter("mes");
                                                           String message=request.getParameter("message");
                                                             String message2=request.getParameter("mess");
                                                            
                                                       if(message1!=null && message1.equalsIgnoreCase("success"))
                                                       {
                                                                 out.println("<script>alert('Request is Already Existed!')</script>");
                                                       }
                                                   
                                                       if(message!=null && message.equalsIgnoreCase("success"))
                                                       {
                                                                out.println("<script>alert('File Request is Sended to Owner !')</script>");
                                                       }
                                                      
                                                        if(message2!=null && message2.equalsIgnoreCase("fail"))
                                                       {         System.out.println("kkk"+message2);
                                                           %><script>alert('Invalid File ID/Encryption Key  \n\ or\n The file is not approved by Cloud Proxy!')</script>");
                                                     <%  }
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
        <li><a href="Downloadfiles.jsp" >Download Files</a></li>
      <li><a href="index.html">Logout</a></li>
      <li><BR><font color="red" size="4">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Welcome to&nbsp;&nbsp;</font><font color="#99FFFF" size="6" ><strong><%=name%></em></strong></font></li>

    </ul>  </div>
  <div id="menubottom"></div>
  <div id="content"> 
    <!-- Normal content: Stuff that's not going to be put in the left or right column. -->
    <p><img src="images/home.jpg" height="20" width="20">&nbsp;&nbsp; <strong><em><font color="#990000" size="+1" face="Verdana, Arial, Helvetica, sans-serif" style="text-decoration:underline">New File 
      Request</font></em></strong> <br/>
      <br/>
    </p>
    <!-- Primary content: Stuff that goes in the primary content column (by default, the left column) -->
    <div id="primarycontainer"> 
      <!-- Primary content area start -->
      <div class="box"> 
    
      <br/>
    </p>
<form name="s" action="file_request1.jsp" method="post" onsubmit="return valid()">
      
    <table width="500" height="200" align="center" cellpadding="20" cellspacing="20"  style="margin-left: 200px;border-radius: 20px;margin-top: 10px;background: #47c9af">
  
  

                         
            
            
            
            <tr> 
              <td><font size="+1"><strong>&nbsp;&nbsp;File ID
                &nbsp;:</strong></font></td>
              <td>&nbsp;&nbsp;&nbsp;&nbsp; <select name="fid">
                      
                     <option>-------Select File ID-------</option> 
                     <% 
String uid=null,uname=null,date=null,fid=null,fname=null,fsize=null,sta=null;
String u=(String)session.getAttribute("u");
try
{
	
			Class.forName("com.mysql.jdbc.Driver");
	Connection cona = DriverManager.getConnection("jdbc:mysql://localhost:3306/cloudserver1","root","root");
	Statement staa = cona.createStatement();	
	String cspprivatekey=null;
                     String qrya="select * from filestore";
		ResultSet rsa =staa.executeQuery(qrya);
	while(rsa.next())
	{
    
     cspprivatekey=rsa.getString("fid");
    
    
    
        
	 %>
                      <option value="<%=cspprivatekey%>"><%=cspprivatekey%> </option> 
                 <%}
	   
	   }
	   catch(Exception e1)
	   {
	     out.println(e1.getMessage());
	   }
 %>%>     
                      
                  </select></td>
            </tr>
              
                          <tr> 
              <td><font size="+1"><strong>&nbsp;&nbsp;User ID
                &nbsp;:</strong></font></td>
              <td>&nbsp;&nbsp;&nbsp;&nbsp;     <input type="text" name="uid" size="20" value="<%=u%>"   readonly>             </td>
            </tr>
                 
                           <tr> 
              <td><font size="+1"><strong>&nbsp;&nbsp;Access Rights
                &nbsp;:</strong></font></td>
              <td>&nbsp;&nbsp;&nbsp;&nbsp; <select name="arw">
                      
                     <option>------Select Access------</option> 
                     <option value="Download">Download</option>
                     <option value="Read">Read Only</option> 
                      
                      
                  </select></td>
            </tr>  
               
             
            <tr> 
              <td></td>
              <td></td>
            </tr>
            
            
            
            <tr> 
              <td></td>
              <td ><input type="submit"  value="Send File Request" style="height: 30px;width: 200px;background-color:orange"> 
                &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
                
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
